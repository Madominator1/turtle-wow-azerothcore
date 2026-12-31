/*
 * mod-turtle-content - the switches of mod_turtle_content.conf : every land, dungeon and raid can be
 * turned off, and the monsters of the new dungeons can be made weaker or stronger.
 *
 * With every switch on (the default) nothing here changes the world. `turtle_content_areas` says which
 * area each creature and object of the module belongs to; what is off is taken out of the grids before
 * the first map runs, so the server never loads it.
 */

#include "AllCreatureScript.h"
#include "AllGameObjectScript.h"
#include "Chat.h"
#include "Config.h"
#include "Creature.h"
#include "DatabaseEnv.h"
#include "GameObject.h"
#include "Log.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "PlayerScript.h"
#include "ScriptMgr.h"
#include "UnitScript.h"
#include "WorldScript.h"
#include "WorldSession.h"
#include <algorithm>
#include <array>
#include <cmath>
#include <map>
#include <set>
#include <string>
#include <unordered_set>

namespace
{
    struct Dungeon
    {
        uint32 map;
        char const* name;
        bool on = true;
        float health = 1.f;
        float damage = 1.f;
    };

    std::array<Dungeon, 14> Dungeons =
    {{
        { 35,  "StormwindVault" },     { 800, "KarazhanCrypt" },      { 802, "CrescentGrove" },   { 807, "EmeraldSanctum" },
        { 808, "HateforgeQuarry" },    { 814, "TowerOfKarazhan" },    { 815, "GilneasCity" },     { 816, "DragonmawRetreat" },
        { 818, "StormwroughtRuins" },  { 819, "TimbermawHold" },      { 820, "WindhornCanyon" },  { 822, "FrostmaneHollow" },
        { 832, "LowerKarazhanHalls" }, { 833, "BlackMorass" }
    }};

    bool AnyHealth = false;
    bool AnyDamage = false;
    constexpr uint32 PHASE_NOWHERE = 0x40000000;
    std::array<std::unordered_set<uint32>, 2> Off;          // spawns of the areas that are off : creatures, objects

    Dungeon const* FindDungeon(uint32 map)
    {
        for (Dungeon const& d : Dungeons)
            if (d.map == map)
                return &d;
        return nullptr;
    }

    float ReadFactor(std::string const& name)
    {
        float const value = sConfigMgr->GetOption<float>(name, 1.f, false);
        if (std::isfinite(value) && value >= 0.01f && value <= 100.f)
            return value;
        LOG_ERROR("server.loading", "mod_turtle_content.conf: {} must be between 0.01 and 100, 1 is used", name);
        return 1.f;
    }

    void ReadDungeons()
    {
        AnyHealth = AnyDamage = false;
        for (Dungeon& d : Dungeons)
        {
            std::string const name = std::string("TurtleContent.Dungeon.") + d.name;
            d.on = sConfigMgr->GetOption<bool>(name, true, false);
            d.health = ReadFactor(name + ".Health");
            d.damage = ReadFactor(name + ".Damage");
            AnyHealth = AnyHealth || d.health != 1.f;
            AnyDamage = AnyDamage || d.damage != 1.f;
        }
    }

    // A quest whose only enders are gone is not offered any more.
    uint32 HideQuests(std::array<std::set<uint32>, 2> const& gone)
    {
        std::map<uint32, bool> endable;                     // quest -> somebody still takes it back
        for (auto const& [entry, quest] : *sObjectMgr->GetCreatureQuestInvolvedRelationMap())
            endable[quest] = endable[quest] || !gone[0].contains(entry);
        for (auto const& [entry, quest] : *sObjectMgr->GetGOQuestInvolvedRelationMap())
            endable[quest] = endable[quest] || !gone[1].contains(entry);

        std::set<uint32> hidden;
        auto lost = [&](auto const& relation)
        {
            auto itr = endable.find(relation.second);
            if (itr == endable.end() || itr->second)
                return false;
            hidden.insert(relation.second);
            return true;
        };
        std::erase_if(*sObjectMgr->GetCreatureQuestRelationMap(), lost);
        std::erase_if(*sObjectMgr->GetGOQuestRelationMap(), lost);
        return hidden.size();
    }

    void ApplyAreas()
    {
        QueryResult result = WorldDatabase.Query("SELECT `part`, `kind`, `first`, `last` FROM `turtle_content_areas` ORDER BY `part`");
        if (!result)
            return;

        std::map<std::string, bool> parts;
        do
        {
            Field* f = result->Fetch();
            std::string const part = f[0].Get<std::string>();
            auto itr = parts.find(part);
            if (itr == parts.end())
                itr = parts.emplace(part, sConfigMgr->GetOption<bool>("TurtleContent." + part, true, false)).first;
            uint8 const kind = f[1].Get<uint8>();
            if (itr->second || kind > 1)
                continue;
            for (uint32 guid = f[2].Get<uint32>(), last = f[3].Get<uint32>(); guid <= last; ++guid)
                if (kind ? sObjectMgr->GetGameObjectData(guid) != nullptr : sObjectMgr->GetCreatureData(guid) != nullptr)
                    Off[kind].insert(guid);
        } while (result->NextRow());

        if (Off[0].empty() && Off[1].empty())
            return;

        std::array<std::set<uint32>, 2> gone, stay;
        for (auto const& [guid, data] : sObjectMgr->GetAllCreatureData())
        {
            bool const off = Off[0].contains(guid);
            (off ? gone : stay)[0].insert(data.id);
            if (off)
                sObjectMgr->RemoveCreatureFromGrid(guid, &data);
        }
        for (auto const& [guid, data] : sObjectMgr->GetAllGOData())
        {
            bool const off = Off[1].contains(guid);
            (off ? gone : stay)[1].insert(data.id);
            if (off)
                sObjectMgr->RemoveGameobjectFromGrid(guid, &data);
        }
        for (uint8 kind = 0; kind < 2; ++kind)
            std::erase_if(gone[kind], [&](uint32 entry) { return stay[kind].contains(entry); });

        uint32 const quests = HideQuests(gone);
        std::string names;
        for (auto const& [part, on] : parts)
            if (!on)
                names += (names.empty() ? "" : ", ") + part;
        LOG_INFO("server.loading", ">> mod-turtle-content: off: {} ({} creatures, {} objects and {} quests left out)", names, Off[0].size(), Off[1].size(), quests);
    }

    void ScaleDamage(Unit const* attacker, Unit const* target, double& damage)
    {
        if (!attacker || !target || attacker == target || !attacker->IsCreature() || attacker->IsControlledByPlayer())
            return;
        if (Dungeon const* d = FindDungeon(attacker->GetMapId()))
            damage *= d->damage;
    }
}

class turtle_switches_world : public WorldScript
{
public:
    turtle_switches_world() : WorldScript("turtle_switches_world", { WORLDHOOK_ON_AFTER_CONFIG_LOAD, WORLDHOOK_ON_BEFORE_WORLD_INITIALIZED }) { }

    void OnAfterConfigLoad(bool /*reload*/) override { ReadDungeons(); }
    void OnBeforeWorldInitialized() override { ApplyAreas(); }
};

class turtle_switches_player : public PlayerScript
{
public:
    turtle_switches_player() : PlayerScript("turtle_switches_player") { }

    [[nodiscard]] bool OnPlayerCanEnterMap(Player* player, MapEntry const* entry, InstanceTemplate const* /*instance*/, MapDifficulty const* /*mapDiff*/, bool /*loginCheck*/) override
    {
        Dungeon const* d = entry ? FindDungeon(entry->MapID) : nullptr;
        if (!d || d->on || player->IsGameMaster())
            return true;
        if (player->GetSession())
            ChatHandler(player->GetSession()).SendNotification("This dungeon is closed on this server.");
        return false;
    }
};

// Seasonal events put their own creatures in place later : those of an area that is off stay out of sight.
class turtle_switches_creature : public AllCreatureScript
{
public:
    turtle_switches_creature() : AllCreatureScript("turtle_switches_creature") { }

    void OnCreatureAddWorld(Creature* creature) override
    {
        if (!Off[0].empty() && Off[0].contains(creature->GetSpawnId()))
            creature->SetPhaseMask(PHASE_NOWHERE, false);
    }

    void OnCreatureSelectLevel(CreatureTemplate const* /*cinfo*/, Creature* creature) override
    {
        if (!AnyHealth || creature->IsPet() || creature->IsControlledByPlayer())
            return;
        Dungeon const* d = FindDungeon(creature->GetMapId());
        if (!d || d->health == 1.f)
            return;
        uint32 const health = uint32(std::clamp(std::round(double(creature->GetMaxHealth()) * d->health), 1.0, 2000000000.0));
        creature->SetCreateHealth(health);
        creature->SetStatFlatModifier(UNIT_MOD_HEALTH, BASE_VALUE, float(health));
        creature->SetMaxHealth(health);
        creature->SetHealth(health);
    }
};

class turtle_switches_gameobject : public AllGameObjectScript
{
public:
    turtle_switches_gameobject() : AllGameObjectScript("turtle_switches_gameobject") { }

    void OnGameObjectAddWorld(GameObject* go) override
    {
        if (!Off[1].empty() && Off[1].contains(go->GetSpawnId()))
            go->SetPhaseMask(PHASE_NOWHERE, false);
    }
};

class turtle_switches_damage : public UnitScript
{
public:
    turtle_switches_damage() : UnitScript("turtle_switches_damage", true, { UNITHOOK_MODIFY_PERIODIC_DAMAGE_AURAS_TICK, UNITHOOK_MODIFY_MELEE_DAMAGE, UNITHOOK_MODIFY_SPELL_DAMAGE_TAKEN }) { }

    void ModifyPeriodicDamageAurasTick(Unit* target, Unit* attacker, uint32& damage, SpellInfo const* /*spellInfo*/) override { Scale(target, attacker, damage); }
    void ModifyMeleeDamage(Unit* target, Unit* attacker, uint32& damage) override { Scale(target, attacker, damage); }
    void ModifySpellDamageTaken(Unit* target, Unit* attacker, int32& damage, SpellInfo const* /*spellInfo*/) override
    {
        if (damage > 0)
            Scale(target, attacker, damage);
    }

private:
    template<class T>
    static void Scale(Unit* target, Unit* attacker, T& damage)
    {
        if (!AnyDamage)
            return;
        double value = double(damage);
        ScaleDamage(attacker, target, value);
        damage = T(std::min(std::round(value), 2000000000.0));
    }
};

void AddSC_mod_turtle_content_switches()
{
    new turtle_switches_world();
    new turtle_switches_player();
    new turtle_switches_creature();
    new turtle_switches_gameobject();
    new turtle_switches_damage();
}