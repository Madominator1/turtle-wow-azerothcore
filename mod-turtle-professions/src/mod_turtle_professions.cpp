/*
 * mod-turtle-professions - Turtle WoW jewelcrafting, survival and gardening for AzerothCore.
 * Every spawn, quest and supplier belongs to one internal game event per profession; the
 * settings of mod_turtle_professions.conf start or stop these events.
 */

#include "AllSpellScript.h"
#include "Cell.h"
#include "CellImpl.h"
#include "Chat.h"
#include "Config.h"
#include "CreatureScript.h"
#include "DBCStores.h"
#include "GameEventMgr.h"
#include "GameObject.h"
#include "GameObjectAI.h"
#include "GameObjectScript.h"
#include "GlobalScript.h"
#include "GridNotifiers.h"
#include "GridNotifiersImpl.h"
#include "Log.h"
#include "LootMgr.h"
#include "Map.h"
#include "NPCPackets.h"
#include "ObjectAccessor.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "PlayerScript.h"
#include "ScriptedGossip.h"
#include "ServerScript.h"
#include "Spell.h"
#include "SpellInfo.h"
#include "SpellScript.h"
#include "SpellScriptLoader.h"
#include "Trainer.h"
#include "World.h"
#include "WorldScript.h"
#include "WorldSession.h"
#include <algorithm>
#include <array>
#include <cmath>
#include <set>

namespace
{
    enum Profession { JEWELCRAFTING, SURVIVAL, GARDENING, PROFESSIONS };

    struct ProfessionInfo
    {
        char const* setting;
        uint16 event;
    };

    constexpr std::array<ProfessionInfo, PROFESSIONS> Info =
    {{
        { "TurtleProfessions.Jewelcrafting", 231 },
        { "TurtleProfessions.Survival",      232 },
        { "TurtleProfessions.Gardening",     233 }
    }};

    std::array<bool, PROFESSIONS> Enabled = {{ true, true, true }};

    constexpr uint32 SKILL_TURTLE_SURVIVAL = 142;

    enum Spells
    {
        SPELL_FIRST              = 667000,
        SPELL_LAST               = 667999,
        SPELL_CUT_WOOD_1         = 667039,
        SPELL_CUT_WOOD_4         = 667042,
        SPELL_GEMOLOGY           = 667335,
        SPELL_GOLDSMITH          = 667336,
        SPELL_COOKER             = 667373,
        SPELL_PRECISION_SICKLE   = 667406,
        SPELL_MAGNIFYING_LENS    = 667407,
        SPELL_FISHING_BOAT_LURE  = 8083
    };

    enum Items
    {
        ITEM_SPRING_WATER    = 159,
        ITEM_UNGORO_SOIL     = 11018,
        ITEM_ARCANE_CRYSTAL  = 12363,
        ITEM_BLACK_LOTUS     = 13468,
        ITEM_CABBAGE_SEEDS   = 1045000,
        ITEM_PUMPKIN_SEEDS   = 1051706,
        ITEM_BERRY_SEEDS     = 1051707,
        ITEM_MELON_SEEDS     = 1051708,
        ITEM_MUSHROOM_SPORES = 1051716
    };

    enum Objects
    {
        GO_TENT_ALLIANCE  = 1000001,
        GO_FISHING_BOAT   = 1000002,
        GO_TENT_HORDE     = 1000236,
        GO_PLANTER        = 1000334,
        GO_PLANTER_MUD    = 1000335,
        GO_WATER_SPLASH   = 1000357,
        GO_DUST_CLOUD     = 1000365,
        GO_GARDEN_ZONE    = 1000373
    };

    enum References
    {
        LOOT_JEWELCRAFTING_FIRST = 9170000,
        LOOT_SURVIVAL_FIRST      = 9175000,
        LOOT_LAST                = 9179999,
        TRAINER_FIRST            = 9000003,
        TRAINER_SURVIVAL_FIRST   = 9000030,
        TRAINER_LAST             = 9000039
    };

    enum Npcs
    {
        NPC_GOLDSMITH          = 73101,
        TEXT_GEMOLOGIST        = 9003875,
        TEXT_GOLDSMITH         = 9003876,
        TEXT_PLANTER           = 9090351
    };

    // one plant: first object of its growth, in order: sprout, thirsty, small, thirsty, medium, thirsty, harvest
    struct Plant
    {
        uint32 seeds;
        uint32 firstObject;
        char const* option;
    };

    constexpr std::array<Plant, 5> Plants =
    {{
        { ITEM_PUMPKIN_SEEDS,   1000336, "Plant Country Pumpkin Seeds." },
        { ITEM_BERRY_SEEDS,     1000343, "Plant Mountain Berries Seeds." },
        { ITEM_MELON_SEEDS,     1000350, "Plant Striped Melon Seeds." },
        { ITEM_MUSHROOM_SPORES, 1000358, "Plant Magic Mushroom Spores." },
        { ITEM_CABBAGE_SEEDS,   1000534, "Plant Ordinary Cabbage Seeds." }
    }};

    constexpr uint32 PLANTER_TIME = 60 * MINUTE;
    constexpr uint32 GROWING_TIME = 10 * MINUTE;
    constexpr uint32 GROWING_TICK = 9 * MINUTE * IN_MILLISECONDS;
    constexpr uint32 WAITING_TIME = 5 * MINUTE;

    // -1 when the object is not part of a plant
    int32 GrowthStep(uint32 entry)
    {
        for (Plant const& plant : Plants)
            if (entry >= plant.firstObject && entry <= plant.firstObject + 6)
                return int32(entry - plant.firstObject);
        return -1;
    }

    void ApplySettings()
    {
        for (uint8 i = 0; i < PROFESSIONS; ++i)
        {
            uint16 const event = Info[i].event;
            if (event >= sGameEventMgr->GetEventMap().size())
            {
                LOG_ERROR("module", "mod-turtle-professions: game event {} is missing, please import the SQL files.", event);
                continue;
            }
            bool const active = sGameEventMgr->IsActiveEvent(event);
            if (Enabled[i] && !active)
                sGameEventMgr->StartEvent(event);
            else if (!Enabled[i] && active)
                sGameEventMgr->StopEvent(event);
        }
        LOG_INFO("module", "mod-turtle-professions: jewelcrafting {}, survival {}, gardening {}.", Enabled[JEWELCRAFTING] ? "on" : "off",
            Enabled[SURVIVAL] ? "on" : "off", Enabled[GARDENING] ? "on" : "off");
    }

    void Notify(Player* player, char const* text)
    {
        ChatHandler(player->GetSession()).SendNotification(text);
    }

    bool IsBusy(Player* player)
    {
        return player->IsInCombat() || player->IsBeingTeleported() || !player->IsAlive() || player->isMoving();
    }

    // object in front of the player, turned towards the player
    GameObject* Place(Player* player, uint32 entry, float distance, uint32 seconds, float up = 0.0f, float turn = 0.0f)
    {
        float const angle = player->GetOrientation();
        float const facing = Position::NormalizeOrientation(angle + float(M_PI) + turn);
        return player->SummonGameObject(entry, player->GetPositionX() + distance * std::cos(angle), player->GetPositionY() + distance * std::sin(angle),
            player->GetPositionZ() + up, facing, 0.0f, 0.0f, std::sin(facing / 2), std::cos(facing / 2), seconds);
    }
}

class turtle_professions_world : public WorldScript
{
public:
    turtle_professions_world() : WorldScript("turtle_professions_world", { WORLDHOOK_ON_AFTER_CONFIG_LOAD, WORLDHOOK_ON_STARTUP }) { }

    void OnAfterConfigLoad(bool reload) override
    {
        for (uint8 i = 0; i < PROFESSIONS; ++i)
            Enabled[i] = sConfigMgr->GetOption<bool>(Info[i].setting, true);
        if (reload)
            ApplySettings();
    }

    void OnStartup() override
    {
        ApplySettings();
    }
};

class turtle_professions_loot : public GlobalScript
{
public:
    turtle_professions_loot() : GlobalScript("turtle_professions_loot", { GLOBALHOOK_ON_ITEM_ROLL }) { }

    bool OnItemRoll(Player const* player, LootStoreItem const* item, float& chance, Loot& /*loot*/, LootStore const& /*store*/) override
    {
        if (item->reference >= LOOT_JEWELCRAFTING_FIRST && item->reference <= LOOT_LAST)
            return Enabled[item->reference < LOOT_SURVIVAL_FIRST ? JEWELCRAFTING : SURVIVAL];

        // Spirited Precision Sickle and Prospector's Magnifying Lens: 50% more chance
        if (player && ((item->itemid == ITEM_BLACK_LOTUS && player->HasAura(SPELL_PRECISION_SICKLE)) ||
            (item->itemid == ITEM_ARCANE_CRYSTAL && player->HasAura(SPELL_MAGNIFYING_LENS))))
            chance *= 1.5f;
        return true;
    }
};

// Rations and fishing bags: 3.3.5 has no bag for meat or fish. The server keeps them in two categories it knows
// (see mod_turtle_professions_008_bags.sql), the game client is told the real ones.
class turtle_professions_bags : public ServerScript
{
public:
    turtle_professions_bags() : ServerScript("turtle_professions_bags", { SERVERHOOK_CAN_PACKET_SEND }) { }

    bool CanPacketSend(WorldSession* /*session*/, WorldPacket const& packet) override
    {
        // item id, class, subclass
        if (packet.GetOpcode() != SMSG_ITEM_QUERY_SINGLE_RESPONSE || packet.size() < 12)
            return true;

        uint32 subclass = 0;
        switch (packet.read<uint32>(0))
        {
            case 1033371:
            case 1033377:
                subclass = 9;                               // Fish Bag
                break;
            case 1033370:
            case 1033373:
            case 1033374:
            case 1033379:
                subclass = 10;                              // Meat Bag
                break;
            default:
                return true;
        }
        const_cast<WorldPacket&>(packet).put<uint32>(8, subclass);
        return true;
    }
};

class turtle_professions_player : public PlayerScript
{
public:
    turtle_professions_player() : PlayerScript("turtle_professions_player",
        { PLAYERHOOK_ON_BEFORE_RECEIVE_SPELL_LIST_FROM_TRAINER, PLAYERHOOK_ON_GET_TRAINER_SPELL_STATE }) { }

    // jewelers of the main module that stay in the world: they only keep the recipes of 3.3.5
    void OnPlayerBeforeReceiveSpellListFromTrainer(Player* /*player*/, Creature* /*trainer*/, WorldPackets::NPC::TrainerList& trainerList) override
    {
        if (Enabled[JEWELCRAFTING])
            return;
        std::erase_if(trainerList.Spells, [](WorldPackets::NPC::TrainerListSpell const& spell)
        {
            return spell.ReqSkillLine == SKILL_JEWELCRAFTING && uint32(spell.SpellID) >= SPELL_FIRST && uint32(spell.SpellID) <= SPELL_LAST;
        });
    }

    void OnPlayerGetTrainerSpellState(Player const* /*player*/, uint32 trainerId, uint32 spellId, Trainer::SpellState& state) override
    {
        if (!Enabled[JEWELCRAFTING] && trainerId >= TRAINER_FIRST && trainerId < TRAINER_SURVIVAL_FIRST && spellId >= SPELL_FIRST && spellId <= SPELL_LAST)
            state = Trainer::SpellState::Unavailable;
        if (!Enabled[SURVIVAL] && trainerId >= TRAINER_SURVIVAL_FIRST && trainerId <= TRAINER_LAST)
            state = Trainer::SpellState::Unavailable;
    }
};

// ---------------------------------------------------------------- trees

class turtle_professions_spells : public AllSpellScript
{
    // the cast time is read and changed here because no hook of the core gives it
    struct CastTime : Spell
    {
        static void Halve(Spell* spell)
        {
            spell->*(&CastTime::m_casttime) /= 2;
            spell->*(&CastTime::m_timer) = spell->*(&CastTime::m_casttime);
        }
    };

public:
    turtle_professions_spells() : AllSpellScript("turtle_professions_spells", { ALLSPELLHOOK_ON_SPELL_CHECK_CAST, ALLSPELLHOOK_ON_PREPARE }) { }

    void OnSpellCheckCast(Spell* spell, bool strict, SpellCastResult& res) override
    {
        uint32 const id = spell->GetSpellInfo()->Id;
        if (id < SPELL_CUT_WOOD_1 || id > SPELL_CUT_WOOD_4 || res != SPELL_CAST_OK)
            return;
        Player* player = spell->GetCaster()->ToPlayer();
        GameObject* tree = spell->m_targets.GetGOTarget();
        if (!player || !tree)
            return;

        uint32 const required = RequiredSkill(tree);
        uint32 const value = player->GetSkillValue(SKILL_TURTLE_SURVIVAL);
        if (required > value)
            res = SPELL_FAILED_LOW_CASTLEVEL;
        // like herbs and veins on Turtle WoW: an orange tree can resist, except at the highest skill
        else if (!strict && value < sWorld->GetConfigMaxSkillValue() && int32(required) > irand(int32(value) - 25, int32(value) + 37))
            res = SPELL_FAILED_TRY_AGAIN;
    }

    void OnSpellPrepare(Spell* spell, Unit* caster, SpellInfo const* spellInfo) override
    {
        if (!caster || !caster->IsPlayer() || !spell->GetCastTime() || !caster->HasAura(SPELL_COOKER))
            return;
        SkillLineAbilityMapBounds bounds = sSpellMgr->GetSkillLineAbilityMapBounds(spellInfo->Id);
        for (auto itr = bounds.first; itr != bounds.second; ++itr)
            if (itr->second->SkillLine == SKILL_COOKING)
            {
                CastTime::Halve(spell);
                spell->SendSpellStart();
                return;
            }
    }

    static uint32 RequiredSkill(GameObject const* tree)
    {
        LockEntry const* lock = sLockStore.LookupEntry(tree->GetGOInfo()->GetLockId());
        return lock ? lock->Skill[0] : 0;
    }
};

class spell_turtle_cut_wood : public SpellScript
{
    PrepareSpellScript(spell_turtle_cut_wood);

    void HandleCut(SpellEffIndex /*effIndex*/)
    {
        Player* player = GetCaster()->ToPlayer();
        GameObject* tree = GetHitGObj();
        if (!player || !tree || tree->IsInSkillupList(player->GetGUID()))
            return;
        uint32 const value = player->GetPureSkillValue(SKILL_TURTLE_SURVIVAL);
        if (!value)
            return;
        tree->AddToSkillupList(player->GetGUID());
        uint32 const red = turtle_professions_spells::RequiredSkill(tree);
        ServerConfigs color = value >= red + 100 ? CONFIG_SKILL_CHANCE_GREY : value >= red + 50 ? CONFIG_SKILL_CHANCE_GREEN :
            value >= red + 25 ? CONFIG_SKILL_CHANCE_YELLOW : CONFIG_SKILL_CHANCE_ORANGE;
        player->UpdateSkillPro(SKILL_TURTLE_SURVIVAL, int32(sWorld->getIntConfig(color) * 10), sWorld->getIntConfig(CONFIG_SKILL_GAIN_GATHERING));
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_turtle_cut_wood::HandleCut, EFFECT_0, SPELL_EFFECT_OPEN_LOCK);
    }
};

// ---------------------------------------------------------------- tent, boat, planter, fishing trap

class spell_turtle_travelers_tent : public SpellScript
{
    PrepareSpellScript(spell_turtle_travelers_tent);

    SpellCastResult CheckPlace()
    {
        Player* player = GetCaster()->ToPlayer();
        if (!player)
            return SPELL_FAILED_DONT_REPORT;
        static constexpr std::array<uint32, 6> cities = {{ 1497, 1519, 1537, 1637, 1638, 1657 }};
        if (player->IsInWater() || !player->IsOutdoors() || player->GetMap()->IsDungeon() ||
            std::find(cities.begin(), cities.end(), player->GetZoneId()) != cities.end())
        {
            Notify(player, "Can't build here.");
            return SPELL_FAILED_DONT_REPORT;
        }
        if (player->FindNearestGameObject(GO_TENT_ALLIANCE, 25.0f) || player->FindNearestGameObject(GO_TENT_HORDE, 25.0f))
        {
            Notify(player, "You cannot build tents too close to other tents.");
            return SPELL_FAILED_DONT_REPORT;
        }
        return SPELL_CAST_OK;
    }

    void HandleBuild(SpellEffIndex /*effIndex*/)
    {
        if (Player* player = GetCaster()->ToPlayer())
            Place(player, player->GetTeamId() == TEAM_ALLIANCE ? GO_TENT_ALLIANCE : GO_TENT_HORDE, 4.0f, 20 * MINUTE);
    }

    void Register() override
    {
        OnCheckCast += SpellCheckCastFn(spell_turtle_travelers_tent::CheckPlace);
        OnEffectHit += SpellEffectFn(spell_turtle_travelers_tent::HandleBuild, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

class spell_turtle_fishing_boat : public SpellScript
{
    PrepareSpellScript(spell_turtle_fishing_boat);

    SpellCastResult CheckWater()
    {
        Player* player = GetCaster()->ToPlayer();
        if (!player)
            return SPELL_FAILED_DONT_REPORT;
        if (!player->IsInWater() || player->IsUnderWater())
        {
            Notify(player, "You need to be in a body of water surface!");
            return SPELL_FAILED_DONT_REPORT;
        }
        return SPELL_CAST_OK;
    }

    void HandleBuild(SpellEffIndex /*effIndex*/)
    {
        Player* player = GetCaster()->ToPlayer();
        if (!player)
            return;
        float x, y, z;
        player->GetPosition(x, y, z);
        player->SummonGameObject(GO_FISHING_BOAT, x, y, z + 1.3f, 0.0f, 0.0f, 0.0f, 0.0f, 1.0f, HOUR);
        player->TeleportTo(player->GetMapId(), x, y, z + 3.5f, 3.0f);
        if (!player->HasAura(SPELL_FISHING_BOAT_LURE))
            player->AddAura(SPELL_FISHING_BOAT_LURE, player);
        ChatHandler(player->GetSession()).SendSysMessage("You've gained +50 skill bonus to Fishing!");
    }

    void Register() override
    {
        OnCheckCast += SpellCheckCastFn(spell_turtle_fishing_boat::CheckWater);
        OnEffectHit += SpellEffectFn(spell_turtle_fishing_boat::HandleBuild, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

class spell_turtle_wooden_planter : public SpellScript
{
    PrepareSpellScript(spell_turtle_wooden_planter);

    SpellCastResult CheckGarden()
    {
        Player* player = GetCaster()->ToPlayer();
        if (!player)
            return SPELL_FAILED_DONT_REPORT;
        char const* error = nullptr;
        if (IsBusy(player))
            error = "Can't build right now.";
        else if (!player->FindNearestGameObject(GO_GARDEN_ZONE, 25.0f))
            error = "Requires a garden or a farm.";
        else if (player->FindNearestGameObject(GO_PLANTER, 3.0f))
            error = "Can't place planters too close to each other.";
        if (!error)
            return SPELL_CAST_OK;
        Notify(player, error);
        return SPELL_FAILED_DONT_REPORT;
    }

    void HandleBuild(SpellEffIndex /*effIndex*/)
    {
        if (Player* player = GetCaster()->ToPlayer())
        {
            Place(player, GO_PLANTER, 2.0f, PLANTER_TIME, -0.1f);
            Place(player, GO_PLANTER_MUD, 2.0f, PLANTER_TIME, 0.1f, 1.6f);
        }
    }

    void Register() override
    {
        OnCheckCast += SpellCheckCastFn(spell_turtle_wooden_planter::CheckGarden);
        OnEffectHit += SpellEffectFn(spell_turtle_wooden_planter::HandleBuild, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

class spell_turtle_fishing_trap : public SpellScript
{
    PrepareSpellScript(spell_turtle_fishing_trap);

    struct Trap
    {
        uint32 spell;
        uint32 empty;       // the trap alone; its number + 3 is the full one
        std::array<uint32, 5> schools;
    };

    void HandleSet(SpellEffIndex /*effIndex*/)
    {
        static constexpr std::array<Trap, 3> traps =
        {{
            { 667374, 210351, {{ 180582, 180664, 180682, 180750, 180900 }} },   // Oily Blackmouth
            { 667375, 210352, {{ 180657, 180683, 180752, 180902, 0 }} },        // Firefin Snapper
            { 667376, 210353, {{ 180712, 0, 0, 0, 0 }} }                        // Stonescale Eel
        }};
        Player* player = GetCaster()->ToPlayer();
        if (!player)
            return;
        for (Trap const& trap : traps)
        {
            if (trap.spell != GetSpellInfo()->Id)
                continue;
            GameObject* school = nullptr;
            for (uint32 entry : trap.schools)
                if (entry && !school)
                    school = player->FindNearestGameObject(entry, 20.0f, true);
            Place(player, school ? trap.empty + 3 : trap.empty, 2.0f, MINUTE);
            if (school)
                school->SetLootState(GO_JUST_DEACTIVATED);
        }
    }

    void Register() override
    {
        OnEffectHit += SpellEffectFn(spell_turtle_fishing_trap::HandleSet, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// Players near the tent rest: each second gives a small part of a level, up to a quarter of the rested bar
class go_turtle_tent : public GameObjectScript
{
public:
    go_turtle_tent() : GameObjectScript("go_turtle_tent") { }

    struct go_turtle_tentAI : public GameObjectAI
    {
        go_turtle_tentAI(GameObject* go) : GameObjectAI(go), _timer(0) { }

        ~go_turtle_tentAI() override
        {
            for (ObjectGuid const& guid : _resting)
                Leave(guid);
        }

        void UpdateAI(uint32 diff) override
        {
            _timer += diff;
            if (_timer < IN_MILLISECONDS)
                return;
            _timer = 0;

            std::list<Player*> players;
            Acore::AnyPlayerInObjectRangeCheck check(me, 10.0f);
            Acore::PlayerListSearcher<Acore::AnyPlayerInObjectRangeCheck> searcher(me, players, check);
            Cell::VisitObjects(me, searcher, 10.0f);

            std::set<ObjectGuid> near10;
            for (Player* player : players)
            {
                near10.insert(player->GetGUID());
                player->SetPlayerFlag(PLAYER_FLAGS_RESTING);
                float const level = float(player->GetUInt32Value(PLAYER_NEXT_LEVEL_XP));
                float const cap = level * 0.25f * RESTED_CLIENT_RATIO;
                if (player->GetRestBonus() < cap)
                    player->SetRestBonus(std::min(player->GetRestBonus() + level * 0.000575f, cap));
            }
            for (ObjectGuid const& guid : _resting)
                if (!near10.count(guid))
                    Leave(guid);
            _resting = std::move(near10);
        }

    private:
        static constexpr float RESTED_CLIENT_RATIO = 0.5f;

        static void Leave(ObjectGuid const& guid)
        {
            Player* player = ObjectAccessor::FindPlayer(guid);
            if (player && !player->HasRestFlag(REST_FLAG_IN_TAVERN) && !player->HasRestFlag(REST_FLAG_IN_CITY) && !player->HasRestFlag(REST_FLAG_IN_FACTION_AREA))
                player->RemovePlayerFlag(PLAYER_FLAGS_RESTING);
        }

        uint32 _timer;
        std::set<ObjectGuid> _resting;
    };

    GameObjectAI* GetAI(GameObject* go) const override
    {
        return new go_turtle_tentAI(go);
    }
};

// ---------------------------------------------------------------- gardening

class go_turtle_planter : public GameObjectScript
{
public:
    go_turtle_planter() : GameObjectScript("go_turtle_planter") { }

    bool OnGossipHello(Player* player, GameObject* go) override
    {
        ClearGossipMenuFor(player);
        if (go->HasGameObjectFlag(GO_FLAG_IN_USE))
            return true;
        for (uint32 i = 0; i < Plants.size(); ++i)
            if (player->HasItemCount(Plants[i].seeds))
                AddGossipItemFor(player, GOSSIP_ICON_DOT, Plants[i].option, GOSSIP_SENDER_MAIN, GOSSIP_ACTION_INFO_DEF + 1 + i);
        SendGossipMenuFor(player, TEXT_PLANTER, go->GetGUID());
        return true;
    }

    bool OnGossipSelect(Player* player, GameObject* go, uint32 /*sender*/, uint32 action) override
    {
        CloseGossipMenuFor(player);
        uint32 const i = action - GOSSIP_ACTION_INFO_DEF - 1;
        if (i >= Plants.size() || go->HasGameObjectFlag(GO_FLAG_IN_USE) || !player->HasItemCount(Plants[i].seeds))
            return true;
        player->DestroyItemCount(Plants[i].seeds, 1, true);
        player->SummonGameObject(Plants[i].firstObject, go->GetPositionX(), go->GetPositionY(), go->GetPositionZ() + 0.4f, 0.0f, 0.0f, 0.0f, 0.0f, 1.0f, GROWING_TIME);
        go->UseDoorOrButton();
        return true;
    }
};

// a growing plant becomes thirsty after nine minutes
class go_turtle_growing : public GameObjectScript
{
public:
    go_turtle_growing() : GameObjectScript("go_turtle_growing") { }

    struct go_turtle_growingAI : public GameObjectAI
    {
        go_turtle_growingAI(GameObject* go) : GameObjectAI(go), _timer(GROWING_TICK) { }

        void UpdateAI(uint32 diff) override
        {
            if (!_timer)
                return;
            if (_timer > diff)
            {
                _timer -= diff;
                return;
            }
            _timer = 0;
            if (GrowthStep(me->GetEntry()) < 0)
                return;
            me->SummonGameObject(me->GetEntry() + 1, me->GetPositionX(), me->GetPositionY(), me->GetPositionZ(), 0.0f, 0.0f, 0.0f, 0.0f, 1.0f, WAITING_TIME);
            me->DespawnOrUnsummon();
        }

    private:
        uint32 _timer;
    };

    GameObjectAI* GetAI(GameObject* go) const override
    {
        return new go_turtle_growingAI(go);
    }
};

class go_turtle_thirsty : public GameObjectScript
{
public:
    go_turtle_thirsty() : GameObjectScript("go_turtle_thirsty") { }

    bool OnGossipHello(Player* player, GameObject* go) override
    {
        int32 const step = GrowthStep(go->GetEntry());
        if (step < 0 || !go->isSpawned())
            return true;
        uint32 const need = step == 1 ? ITEM_UNGORO_SOIL : ITEM_SPRING_WATER;
        if (!player->HasItemCount(need))
        {
            ChatHandler(player->GetSession()).SendSysMessage(need == ITEM_SPRING_WATER ? "You're out of Refreshing Spring Water! Find more." : "You're out of Un'Goro Soil! Find more.");
            return true;
        }
        player->DestroyItemCount(need, 1, true);
        float x, y, z;
        go->GetPosition(x, y, z);
        player->SummonGameObject(go->GetEntry() + 1, x, y, z, 0.0f, 0.0f, 0.0f, 0.0f, 1.0f, step == 5 ? WAITING_TIME : GROWING_TIME);
        player->SummonGameObject(need == ITEM_SPRING_WATER ? GO_WATER_SPLASH : GO_DUST_CLOUD, x, y, z, 0.0f, 0.0f, 0.0f, 0.0f, 1.0f, 2);
        go->DespawnOrUnsummon();
        return true;
    }
};

// the planter goes away with its harvest
class go_turtle_harvest : public GameObjectScript
{
public:
    go_turtle_harvest() : GameObjectScript("go_turtle_harvest") { }

    struct go_turtle_harvestAI : public GameObjectAI
    {
        go_turtle_harvestAI(GameObject* go) : GameObjectAI(go) { }

        void OnStateChanged(uint32 state, Unit* /*unit*/) override
        {
            if (state != GO_JUST_DEACTIVATED)
                return;
            for (uint32 entry : { GO_PLANTER, GO_PLANTER_MUD })
                if (GameObject* object = me->FindNearestGameObject(entry, 0.8f))
                    object->DespawnOrUnsummon();
        }
    };

    GameObjectAI* GetAI(GameObject* go) const override
    {
        return new go_turtle_harvestAI(go);
    }
};

// ---------------------------------------------------------------- master gemologist and goldsmith

class npc_turtle_jewelcrafter : public CreatureScript
{
public:
    npc_turtle_jewelcrafter() : CreatureScript("npc_turtle_jewelcrafter") { }

    static bool CanTrain(Player* player, Creature* creature)
    {
        return player->HasSpell(creature->GetEntry() == NPC_GOLDSMITH ? SPELL_GOLDSMITH : SPELL_GEMOLOGY);
    }

    bool OnGossipHello(Player* player, Creature* creature) override
    {
        ClearGossipMenuFor(player);
        if (CanTrain(player, creature))
            AddGossipItemFor(player, GOSSIP_ICON_TRAINER, "Train me.", GOSSIP_SENDER_MAIN, GOSSIP_ACTION_INFO_DEF + 1);
        if (creature->IsQuestGiver())
            player->PrepareQuestMenu(creature->GetGUID());
        SendGossipMenuFor(player, creature->GetEntry() == NPC_GOLDSMITH ? TEXT_GOLDSMITH : TEXT_GEMOLOGIST, creature->GetGUID());
        return true;
    }

    bool OnGossipSelect(Player* player, Creature* creature, uint32 /*sender*/, uint32 action) override
    {
        CloseGossipMenuFor(player);
        if (action == GOSSIP_ACTION_INFO_DEF + 1 && CanTrain(player, creature))
            player->GetSession()->SendTrainerList(creature);
        return true;
    }
};

void AddSC_mod_turtle_professions()
{
    new turtle_professions_world();
    new turtle_professions_loot();
    new turtle_professions_player();
    new turtle_professions_bags();
    new turtle_professions_spells();
    RegisterSpellScript(spell_turtle_cut_wood);
    RegisterSpellScript(spell_turtle_travelers_tent);
    RegisterSpellScript(spell_turtle_fishing_boat);
    RegisterSpellScript(spell_turtle_wooden_planter);
    RegisterSpellScript(spell_turtle_fishing_trap);
    new go_turtle_tent();
    new go_turtle_planter();
    new go_turtle_growing();
    new go_turtle_thirsty();
    new go_turtle_harvest();
    new npc_turtle_jewelcrafter();
}