/*
 * mod-turtle-shop - the shop window of Turtle WoW, paid with gold, reputation or quests. Never real money.
 *
 * The window (addon TurtleShop) only shows what this file tells it and only asks. Every purchase is
 * checked again here. They talk with addon messages, prefix TW_SHOP, that the player sends to themself:
 *   window: Categories | Entries:<counter> | Buy:<item>
 *   server: Categories:... | Entries:... | Needs:... | BuyResult:...
 */

#include "Chat.h"
#include "Config.h"
#include "DBCStores.h"
#include "DatabaseEnv.h"
#include "GameObject.h"
#include "GameObjectScript.h"
#include "Item.h"
#include "Log.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "PlayerScript.h"
#include "QuestDef.h"
#include "Random.h"
#include "ReputationMgr.h"
#include "ScriptedGossip.h"
#include "SpellAuraEffects.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "SpellScript.h"
#include "SpellScriptLoader.h"
#include "StringConvert.h"
#include "StringFormat.h"
#include "Tokenize.h"
#include "UnitScript.h"
#include "Util.h"
#include "World.h"
#include "WorldScript.h"
#include "WorldSession.h"
#include <algorithm>
#include <cctype>
#include <cmath>
#include <limits>
#include <map>
#include <optional>
#include <string>
#include <unordered_map>
#include <vector>

namespace
{
    std::string const Prefix = "TW_SHOP\t";
    constexpr std::size_t MaxMessage = 255;

    enum State : uint8 { STATE_NEEDS = 0, STATE_OPEN = 1, STATE_OWNED = 2, STATE_NOT_FOR_YOU = 3 };
    enum class NeedType : uint8 { Reputation, Quest, Level };
    constexpr double MaxGold = 214000.0;                      // the most a character can carry

    struct Need
    {
        NeedType type;
        uint32 id;
        int32 amount;
    };

    struct Article
    {
        uint32 item = 0;
        uint8 category = 0;
        std::optional<uint32> price;
        std::string description;
        uint32 previewCreature = 0;
        uint32 previewItem = 0;
        float x = 0.f, y = 0.f, z = 0.f, rotation = 0.f;
        std::vector<Need> needs;
    };

    struct Category
    {
        std::string name;
        std::string icon;
        std::vector<uint32> articles;
    };

    struct Look
    {
        uint8 side;
        uint32 display;
    };

    bool Enabled = false;
    std::map<uint8, Category> Categories;
    std::unordered_map<uint32, Article> Articles;
    std::unordered_map<uint32, std::map<uint8, std::vector<Look>>> Looks;   // spell -> druid form (0 = disguise) -> displays

    // "500", "500, revered 72", "quest 783"... : see the top of mod_turtle_shop.conf. False when a part is not understood.
    bool ReadPrice(std::string const& text, Article& a, std::string& wrong)
    {
        for (std::string_view part : Acore::Tokenize(text, ',', false))
        {
            wrong = std::string(part);
            std::vector<std::string_view> const words = Acore::Tokenize(part, ' ', false);
            if (words.empty())
                continue;
            std::string first(words[0]);
            std::transform(first.begin(), first.end(), first.begin(), [](unsigned char x) { return char(std::tolower(x)); });

            Optional<double> const gold = Acore::StringTo<double>(first);
            if (gold)
            {
                if (a.price || *gold < 0.0 || *gold > MaxGold || words.size() > 2 || (words.size() == 2 && !StringEqualI(words[1], "gold")))
                    return false;
                a.price = uint32(std::llround(*gold * double(GOLD)));
                continue;
            }

            Optional<uint32> const number = words.size() == 2 ? Acore::StringTo<uint32>(words[1]) : std::nullopt;
            if (!number)
                return false;
            if (first == "quest")
            {
                if (!sObjectMgr->GetQuestTemplate(*number))
                    return false;
                a.needs.push_back({ NeedType::Quest, *number, 0 });
            }
            else if (first == "level")
            {
                if (*number > STRONG_MAX_LEVEL)
                    return false;
                a.needs.push_back({ NeedType::Level, 0, int32(*number) });
            }
            else
            {
                int32 const points = first == "friendly" ? 3000 : first == "honored" ? 9000 : first == "revered" ? 21000 : first == "exalted" ? 42000 : 0;
                if (!points || !sFactionStore.LookupEntry(*number))
                    return false;
                a.needs.push_back({ NeedType::Reputation, *number, points });
            }
        }
        return true;
    }

    std::string Setting(std::string const& name)
    {
        std::string const value = sConfigMgr->GetOption<std::string>("TurtleShop." + name, "", false);
        return std::string(Acore::String::Trim(value));
    }

    void LoadShop()
    {
        Categories.clear();
        Articles.clear();
        Looks.clear();

        if (QueryResult result = WorldDatabase.Query("SELECT spell, form, side, display FROM turtle_shop_looks"))
            do
            {
                Field* f = result->Fetch();
                Looks[f[0].Get<uint32>()][f[1].Get<uint8>()].push_back({ f[2].Get<uint8>(), f[3].Get<uint32>() });
            } while (result->NextRow());

        Enabled = sConfigMgr->GetOption<bool>("TurtleShop.Enable", true);
        if (!Enabled)
        {
            LOG_INFO("server.loading", ">> mod-turtle-shop: the shop is closed (TurtleShop.Enable = 0)");
            return;
        }

        if (QueryResult result = WorldDatabase.Query("SELECT id, name, icon FROM turtle_shop_categories ORDER BY id"))
            do
            {
                Field* f = result->Fetch();
                std::string const name = f[1].Get<std::string>();
                if (sConfigMgr->GetOption<bool>("TurtleShop." + name, true, false))
                    Categories[f[0].Get<uint8>()] = { name, f[2].Get<std::string>(), {} };
            } while (result->NextRow());

        uint32 forSale = 0;
        if (QueryResult result = WorldDatabase.Query("SELECT item, category, setting, description, preview_creature, preview_item, x, y, z, rotation "
            "FROM turtle_shop_items ORDER BY category, position, item"))
            do
            {
                Field* f = result->Fetch();
                Article a;
                a.item = f[0].Get<uint32>();
                a.category = f[1].Get<uint8>();
                auto category = Categories.find(a.category);
                if (category == Categories.end())
                    continue;
                if (!sObjectMgr->GetItemTemplate(a.item))
                {
                    LOG_ERROR("sql.sql", "Table `turtle_shop_items` has item {} that does not exist, skipped", a.item);
                    continue;
                }

                std::string key = category->second.name + "." + f[2].Get<std::string>();
                std::string text = Setting(key);
                if (text.empty())
                {
                    key = category->second.name + ".AllPrices";
                    text = Setting(key);
                }
                if (StringEqualI(text, "off"))
                    continue;
                std::string wrong;
                if (!ReadPrice(text, a, wrong))
                {
                    LOG_ERROR("server.loading", "mod_turtle_shop.conf: TurtleShop.{} = {} : \"{}\" is not understood, {} is closed", key, text, Acore::String::Trim(wrong), f[2].Get<std::string>());
                    a.price.reset();
                    a.needs.clear();
                }
                a.description = f[3].Get<std::string>();
                a.previewCreature = f[4].Get<uint32>();
                a.previewItem = f[5].Get<uint32>();
                a.x = f[6].Get<float>();
                a.y = f[7].Get<float>();
                a.z = f[8].Get<float>();
                a.rotation = f[9].Get<float>();
                forSale += a.price || !a.needs.empty() ? 1 : 0;
                category->second.articles.push_back(a.item);
                Articles.emplace(a.item, std::move(a));
            } while (result->NextRow());

        std::erase_if(Categories, [](auto const& c) { return c.second.articles.empty(); });
        LOG_INFO("server.loading", ">> mod-turtle-shop: {} articles in {} counters, {} of them for sale (prices: mod_turtle_shop.conf)", Articles.size(), Categories.size(), forSale);
    }
    // ---- messages

    bool IsFrench(Player const* player)
    {
        return player->GetSession()->GetSessionDbLocaleIndex() == LOCALE_frFR;
    }

    void Send(Player* player, std::string const& text)
    {
        WorldPacket data;
        ChatHandler::BuildChatPacket(data, CHAT_MSG_WHISPER, LANG_ADDON, player->GetGUID(), player->GetGUID(), Prefix + text, 0, player->GetName(), player->GetName());
        player->SendDirectMessage(&data);
    }

    // '=' and ';' separate the fields for the window
    std::string Clean(std::string text)
    {
        for (char& c : text)
            if (c == '=' || c == ';' || c == '\n' || c == '\r' || c == '\t')
                c = ' ';
        return text;
    }

    // never cuts a letter in two
    void Shorten(std::string& text, std::size_t length)
    {
        if (text.size() <= length)
            return;
        while (length && (static_cast<unsigned char>(text[length]) & 0xC0) == 0x80)
            --length;
        text.resize(length);
    }

    // ---- what a player may have

    uint32 LearnedSpell(ItemTemplate const* proto)
    {
        for (uint8 i = 1; i < MAX_ITEM_PROTO_SPELLS; ++i)
            if (proto->Spells[i].SpellTrigger == ITEM_SPELLTRIGGER_LEARN_SPELL_ID && proto->Spells[i].SpellId > 0)
                return uint32(proto->Spells[i].SpellId);
        return 0;
    }

    bool Owns(Player const* player, ItemTemplate const* proto)
    {
        uint32 const spell = LearnedSpell(proto);
        return (spell && player->HasSpell(spell)) || player->HasItemCount(proto->ItemId, 1, true);
    }

    bool IsMet(Player const* player, Need const& need)
    {
        switch (need.type)
        {
            case NeedType::Reputation:
                if (FactionEntry const* faction = sFactionStore.LookupEntry(need.id))
                    return player->GetReputationMgr().GetReputation(faction) >= need.amount;
                return false;
            case NeedType::Quest:
                return player->GetQuestRewardStatus(need.id);
            case NeedType::Level:
                return int32(player->GetLevel()) >= need.amount;
        }
        return false;
    }

    char const* RankName(int32 points, bool french)
    {
        if (points >= 42000) return french ? "Exalté" : "Exalted";
        if (points >= 21000) return french ? "Révéré" : "Revered";
        if (points >= 9000)  return french ? "Honoré" : "Honored";
        if (points >= 3000)  return french ? "Amical" : "Friendly";
        return french ? "Neutre" : "Neutral";
    }

    std::string NeedText(Player const* player, Need const& need)
    {
        bool const french = IsFrench(player);
        LocaleConstant const locale = player->GetSession()->GetSessionDbcLocale();
        switch (need.type)
        {
            case NeedType::Reputation:
            {
                FactionEntry const* faction = sFactionStore.LookupEntry(need.id);
                return Acore::StringFormat("{}: {}", faction ? faction->name[locale] : "?", RankName(need.amount, french));
            }
            case NeedType::Quest:
            {
                Quest const* quest = sObjectMgr->GetQuestTemplate(need.id);
                return Acore::StringFormat("{}: {}", french ? "Quête" : "Quest", quest ? quest->GetTitle() : "?");
            }
            case NeedType::Level:
                return Acore::StringFormat("{} {}", french ? "Niveau" : "Level", need.amount);
        }
        return "?";
    }

    struct Line
    {
        bool met;
        std::string text;
    };

    State GetState(Player const* player, Article const& a, std::vector<Line>* lines)
    {
        ItemTemplate const* proto = sObjectMgr->GetItemTemplate(a.item);
        bool const french = IsFrench(player);

        if (Owns(player, proto))
            return STATE_OWNED;
        if (!(proto->AllowableClass & player->getClassMask()) || !(proto->AllowableRace & player->getRaceMask()))
            return STATE_NOT_FOR_YOU;

        bool open = true;
        auto add = [&](bool met, std::string text)
        {
            open = open && met;
            if (lines)
                lines->push_back({ met, std::move(text) });
        };

        for (Need const& need : a.needs)
            add(IsMet(player, need), NeedText(player, need));
        if (proto->RequiredLevel > 1)
            add(player->GetLevel() >= proto->RequiredLevel, Acore::StringFormat("{} {}", french ? "Niveau" : "Level", proto->RequiredLevel));
        if (proto->RequiredSkill)
            if (SkillLineEntry const* skill = sSkillLineStore.LookupEntry(proto->RequiredSkill))
                add(player->GetSkillValue(proto->RequiredSkill) >= proto->RequiredSkillRank,
                    Acore::StringFormat("{} {}", skill->name[player->GetSession()->GetSessionDbcLocale()], proto->RequiredSkillRank));
        if (!a.price && a.needs.empty())
            add(false, french ? "Pas encore en vente : le prix n'est pas décidé." : "Not for sale yet: the price is not decided.");

        return open ? STATE_OPEN : STATE_NEEDS;
    }

    // ---- answers

    void SendCategories(Player* player)
    {
        std::string text = "Categories:";
        for (auto const& [id, c] : Categories)
            text += Acore::StringFormat("{}=0={}={};", id, Clean(c.name), c.icon);
        Send(player, text);
    }

    void SendEntries(Player* player, uint8 id)
    {
        auto category = Categories.find(id);
        if (category == Categories.end())
            return;

        Send(player, Acore::StringFormat("Entries:{}=start", id));
        LocaleConstant const locale = player->GetSession()->GetSessionDbLocaleIndex();
        for (uint32 item : category->second.articles)
        {
            Article const& a = Articles.at(item);
            ItemTemplate const* proto = sObjectMgr->GetItemTemplate(item);
            std::string name = proto->Name1;
            if (ItemLocale const* names = sObjectMgr->GetItemLocale(item))
                ObjectMgr::GetLocaleString(names->Name, locale, name);

            // the client can only draw a creature it already heard of
            if (a.previewCreature)
                if (CreatureTemplate const* creature = sObjectMgr->GetCreatureTemplate(a.previewCreature))
                    player->SendDirectMessage(&creature->queryData);

            std::vector<Line> lines;
            State const state = GetState(player, a, &lines);
            std::string const head = Acore::StringFormat("Entries:{}=0={}={}=", id, Clean(name), a.price.value_or(0));
            std::string const tail = Acore::StringFormat("={}={}={}={:.3f}={:.3f}={:.3f}={:.3f}={}={}", item, a.previewCreature, a.previewItem,
                a.x, a.y, a.z, a.rotation, 0, uint32(state));
            std::string description = Clean(a.description);
            std::size_t const used = Prefix.size() + head.size() + tail.size();
            Shorten(description, used < MaxMessage ? MaxMessage - used : 0);
            Send(player, head + description + tail);

            for (Line const& line : lines)
            {
                std::string text = Acore::StringFormat("Needs:{}={}={}", item, line.met ? 1 : 0, Clean(line.text));
                Shorten(text, MaxMessage - Prefix.size());
                Send(player, text);
            }
        }
        Send(player, Acore::StringFormat("Entries:{}=end", id));
    }

    // the answer for the window ; "ok" only when the player has the item
    std::string Buy(Player* player, uint32 item)
    {
        auto itr = Articles.find(item);
        if (itr == Articles.end())
            return "itemnotinshop";
        Article const& a = itr->second;

        if (!player->IsAlive() || player->IsInCombat() || player->IsBeingTeleported() || player->GetTradeData())
        {
            ChatHandler(player->GetSession()).SendNotification(IsFrench(player) ? "Vous ne pouvez pas faire cela maintenant." : "You can't do that right now.");
            return "needs";
        }

        switch (GetState(player, a, nullptr))
        {
            case STATE_OPEN: break;
            case STATE_OWNED: return "owned";
            default: return "needs";
        }

        uint32 const price = a.price.value_or(0);
        if (price > uint32(std::numeric_limits<int32>::max()) || !player->HasEnoughMoney(price))
            return "notenoughtokens";

        ItemPosCountVec dest;
        if (player->CanStoreNewItem(NULL_BAG, NULL_SLOT, dest, item, 1) != EQUIP_ERR_OK)
            return "bagsfulloralreadyhaveitem";

        if (price && !player->ModifyMoney(-int32(price)))
            return "notenoughtokens";
        Item* bought = player->StoreNewItem(dest, item, true);
        if (!bought)
        {
            player->ModifyMoney(int32(price));
            return "bagsfulloralreadyhaveitem";
        }
        player->SendNewItem(bought, 1, true, false);

        CharacterDatabaseTransaction trans = CharacterDatabase.BeginTransaction();
        player->SaveInventoryAndGoldToDB(trans);
        trans->Append("INSERT INTO turtle_shop_log (guid, item, price) VALUES ({}, {}, {})", player->GetGUID().GetCounter(), item, price);
        CharacterDatabase.CommitTransaction(trans);
        return "ok";
    }

    // ---- looks

    // sex of the character itself: a disguise changes the one the others read
    uint8 RealSex(Player const* player)
    {
        return player->GetByteValue(PLAYER_BYTES_3, 0);
    }

    uint32 PickLook(std::vector<Look> const& looks, uint8 side)
    {
        std::vector<uint32> mine;
        for (Look const& look : looks)
            if (look.side == side)
                mine.push_back(look.display);
        return mine.empty() ? 0 : mine[urand(0, mine.size() - 1)];
    }
}

class turtle_shop_world : public WorldScript
{
public:
    turtle_shop_world() : WorldScript("turtle_shop_world", { WORLDHOOK_ON_STARTUP, WORLDHOOK_ON_AFTER_CONFIG_LOAD }) { }

    void OnStartup() override { LoadShop(); }

    void OnAfterConfigLoad(bool reload) override
    {
        if (reload)
            LoadShop();
    }
};

class turtle_shop_player : public PlayerScript
{
public:
    turtle_shop_player() : PlayerScript("turtle_shop_player") { }

    [[nodiscard]] bool OnPlayerCanUseChat(Player* player, uint32 type, uint32 language, std::string& msg, Player* receiver) override
    {
        if (language != LANG_ADDON || type != CHAT_MSG_WHISPER || receiver != player || !msg.starts_with(Prefix))
            return true;
        if (!Enabled)
            return false;                                   // no answer: the window says that the shop is closed

        std::string_view const text = std::string_view(msg).substr(Prefix.size());
        if (text == "Categories")
            SendCategories(player);
        else if (text.starts_with("Entries:"))
        {
            if (Optional<uint8> id = Acore::StringTo<uint8>(text.substr(8)))
                SendEntries(player, *id);
        }
        else if (text.starts_with("Buy:"))
        {
            if (Optional<uint32> item = Acore::StringTo<uint32>(text.substr(4)))
                Send(player, "BuyResult:" + Buy(player, *item));
        }
        return false;
    }
};

// Druid glyphs and the disguises that have more looks than a creature can hold, or one look per sex.
class turtle_shop_looks : public UnitScript
{
public:
    turtle_shop_looks() : UnitScript("turtle_shop_looks", true, { UNITHOOK_ON_DISPLAYID_CHANGE }) { }

    void OnDisplayIdChange(Unit* unit, uint32 displayId) override
    {
        Player* player = unit->ToPlayer();
        if (!player || Looks.empty() || displayId == player->GetNativeDisplayId())
            return;

        if (uint8 const form = uint8(player->GetShapeshiftForm()))
        {
            Unit::AuraEffectList const& shapes = player->GetAuraEffectsByType(SPELL_AURA_MOD_SHAPESHIFT);
            if (!player->IsClass(CLASS_DRUID) || shapes.empty() || displayId != player->GetModelForForm(ShapeshiftForm(form), shapes.front()->GetId()))
                return;
            for (auto const& [spell, forms] : Looks)
            {
                auto look = forms.find(form);
                if (look == forms.end() || !player->HasAura(spell))
                    continue;
                uint32 const display = PickLook(look->second, player->GetTeamId(true) == TEAM_HORDE ? 1 : 0);
                player->SetUInt32Value(UNIT_FIELD_DISPLAYID, display ? display : player->GetNativeDisplayId());
                return;
            }
            return;
        }

        for (AuraEffect const* effect : player->GetAuraEffectsByType(SPELL_AURA_TRANSFORM))
        {
            auto itr = Looks.find(effect->GetId());
            if (itr == Looks.end())
                continue;
            auto look = itr->second.find(0);
            CreatureTemplate const* creature = sObjectMgr->GetCreatureTemplate(effect->GetMiscValue());
            if (look == itr->second.end() || !creature)
                continue;
            bool mine = false;                              // is it this disguise that is being put on ?
            for (CreatureModel const& model : creature->Models)
                mine = mine || model.CreatureDisplayID == displayId;
            if (!mine)
                continue;
            if (uint32 const display = PickLook(look->second, RealSex(player)))
                player->SetUInt32Value(UNIT_FIELD_DISPLAYID, display);
            return;
        }
    }
};

// Using a disguise or a glyph again takes it off, like on Turtle. Two glyphs of the same form do not stay together.
class spell_turtle_shop_toggle : public SpellScript
{
    PrepareSpellScript(spell_turtle_shop_toggle);

    SpellCastResult CheckCast()
    {
        Unit* caster = GetCaster();
        if (!caster->HasAura(GetSpellInfo()->Id))
            return SPELL_CAST_OK;
        caster->RemoveAurasDueToSpell(GetSpellInfo()->Id);
        return SPELL_FAILED_DONT_REPORT;
    }

    void RemoveOthers()
    {
        Unit* caster = GetCaster();
        auto mine = Looks.find(GetSpellInfo()->Id);
        for (auto const& [spell, forms] : Looks)
        {
            if (mine == Looks.end() || spell == GetSpellInfo()->Id || forms.contains(0) || !caster->HasAura(spell))
                continue;
            for (auto const& [form, look] : mine->second)
                if (forms.contains(form))
                {
                    caster->RemoveAurasDueToSpell(spell);
                    break;
                }
        }
    }

    void Register() override
    {
        OnCheckCast += SpellCheckCastFn(spell_turtle_shop_toggle::CheckCast);
        BeforeCast += SpellCastFn(spell_turtle_shop_toggle::RemoveOthers);
    }
};

// Goblin Brainwashing Device. 3.3.5 keeps two specializations by itself: the device opens the second one and changes between them.
class go_turtle_shop_brainwashing_device : public GameObjectScript
{
public:
    go_turtle_shop_brainwashing_device() : GameObjectScript("go_turtle_shop_brainwashing_device") { }

    enum Actions { ACTION_RESET = 1, ACTION_FIRST = 2, ACTION_SECOND = 3, ACTION_OPEN_SECOND = 4 };

    static bool MayUse(Player const* player, GameObject const* go)
    {
        return player->GetLevel() >= 10 && go->GetSpellId() && player->HasSpell(go->GetSpellId());
    }

    bool OnGossipHello(Player* player, GameObject* go) override
    {
        ClearGossipMenuFor(player);
        if (MayUse(player, go))
        {
            bool const french = IsFrench(player);
            AddGossipItemFor(player, GOSSIP_ICON_TRAINER, french ? "Réinitialiser mes talents." : "Reset my talents.", GOSSIP_SENDER_MAIN, ACTION_RESET,
                french ? "Voulez-vous vraiment réinitialiser vos talents ?" : "Do you really want to reset your talents?", player->resetTalentsCost(), false);
            if (player->GetSpecsCount() < 2)
                AddGossipItemFor(player, GOSSIP_ICON_TRAINER, french ? "Ouvrir la 2e spécialisation." : "Open the 2nd Specialization.", GOSSIP_SENDER_MAIN, ACTION_OPEN_SECOND);
            else if (player->GetActiveSpec() == 0)
                AddGossipItemFor(player, GOSSIP_ICON_INTERACT_1, french ? "Activer la 2e spécialisation." : "Activate 2nd Specialization.", GOSSIP_SENDER_MAIN, ACTION_SECOND);
            else
                AddGossipItemFor(player, GOSSIP_ICON_INTERACT_1, french ? "Activer la 1re spécialisation." : "Activate 1st Specialization.", GOSSIP_SENDER_MAIN, ACTION_FIRST);
        }
        SendGossipMenuFor(player, DEFAULT_GOSSIP_MESSAGE, go->GetGUID());
        return true;
    }

    bool OnGossipSelect(Player* player, GameObject* go, uint32 /*sender*/, uint32 action) override
    {
        CloseGossipMenuFor(player);
        if (!MayUse(player, go) || player->IsInCombat() || !player->IsAlive() || player->InBattleground() || player->InArena())
            return true;
        switch (action)
        {
            case ACTION_RESET:
                if (player->resetTalents(false))
                    player->SendTalentsInfoData(false);
                break;
            case ACTION_OPEN_SECOND:
                if (player->GetSpecsCount() == 1)
                {
                    player->CastSpell(player, 63680, true);
                    player->CastSpell(player, 63624, true);
                }
                break;
            case ACTION_FIRST:
            case ACTION_SECOND:
                if (player->GetSpecsCount() > 1 && player->GetActiveSpec() != action - ACTION_FIRST)
                    player->ActivateSpec(uint8(action - ACTION_FIRST));
                break;
            default:
                break;
        }
        return true;
    }
};

void AddSC_mod_turtle_shop()
{
    new turtle_shop_world();
    new turtle_shop_player();
    new turtle_shop_looks();
    new go_turtle_shop_brainwashing_device();
    RegisterSpellScript(spell_turtle_shop_toggle);
}