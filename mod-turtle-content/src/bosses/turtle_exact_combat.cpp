// Turtle WoW creature damage, exact.
// - Melee: Turtle rolls dmg_min..dmg_max * dmg_multiplier, attack power counting for 30% of it.
//   AzerothCore rolls (base..1.5*base + AP/14*variance) * DamageModifier * attack time.
//   The table mod_turtle_creature_damage holds Turtle's values; the base weapon damage is
//   solved so that AzerothCore's own formula gives them back. Server damage rates still apply.
// - Spells with "level damage calculation": Turtle multiplies by 0.25 * exp(level * (70 - spell level) / 1000),
//   AzerothCore by the ratio of the class base damages. Only for casts whose values no script chose.
// - Creatures of the original world do not pay rage, energy or focus, nor mana when they have none
//   (Turtle Spell::CheckPower); AzerothCore refused the cast, so their Thunder Clap, Backstab... never came.
// - Council Pawn: base damage grows with the number of pawns (Turtle boss_kings_council.cpp).
#include "turtle_boss_common.h"
#include "AllCreatureScript.h"
#include "AllSpellScript.h"
#include "DatabaseEnv.h"
#include "Log.h"
#include "ObjectMgr.h"
#include "Spell.h"
#include "SpellInfo.h"
#include "WorldScript.h"
#include <mutex>
#include <unordered_map>

bool TurtleTowerScriptsEnabled();

namespace
{
constexpr uint32 MAP_TOWER_OF_KARAZHAN = 814;
constexpr uint32 MAP_LOWER_KARAZHAN = 832;
constexpr uint32 MAP_TIMBERMAW_HOLD = 819;
constexpr uint32 MAP_KARAZHAN_CRYPT = 800;
constexpr uint32 NPC_PAWN = 59972;
constexpr uint32 SPELL_PAWN_BONUS = 664794;

struct TurtleDamage { float Min; float Max; float AttackPower; };
std::unordered_map<uint64, TurtleDamage> s_damage;          // filled at startup, read-only afterwards

uint64 DamageKey(uint32 map, uint32 entry) { return (uint64(map) << 32) | entry; }

TurtleDamage const* GetDamage(Creature const* creature)
{
    Map const* map = creature->FindMap();
    if (!map || s_damage.empty())
        return nullptr;
    auto itr = s_damage.find(DamageKey(map->GetId(), creature->GetEntry()));
    return itr == s_damage.end() ? nullptr : &itr->second;
}

void ApplyDamage(Creature* creature, TurtleDamage const& damage, float multiplier)
{
    CreatureTemplate const* info = creature->GetCreatureTemplate();
    float const rate = Creature::_GetDamageMod(info->rank);     // already inside info->DamageModifier
    float const scale = info->DamageModifier * info->BaseAttackTime / 1000.0f;
    if (scale <= 0.0f)
        return;
    float const power = damage.AttackPower / 14.0f * info->BaseVariance;
    creature->SetStatFlatModifier(UNIT_MOD_ATTACK_POWER, BASE_VALUE, damage.AttackPower);
    creature->SetBaseWeaponDamage(BASE_ATTACK, MINDAMAGE, damage.Min * multiplier * rate / scale - power);
    creature->SetBaseWeaponDamage(BASE_ATTACK, MAXDAMAGE, damage.Max * multiplier * rate / scale - power);
}

class TurtleDamageLoader final : public WorldScript
{
public:
    TurtleDamageLoader() : WorldScript("turtle_exact_damage_loader", { WORLDHOOK_ON_STARTUP }) {}

    void OnStartup() override
    {
        if (!WorldDatabase.Query("SHOW TABLES LIKE 'mod_turtle_creature_damage'"))
            return;
        if (QueryResult result = WorldDatabase.Query("SELECT `map`, `entry`, `damage_min`, `damage_max`, `attack_power` FROM `mod_turtle_creature_damage`"))
            do
            {
                Field* fields = result->Fetch();
                s_damage[DamageKey(fields[0].Get<uint32>(), fields[1].Get<uint32>())] =
                    { fields[2].Get<float>(), fields[3].Get<float>(), fields[4].Get<float>() };
            } while (result->NextRow());
        LOG_INFO("module", ">> mod-turtle-content: exact melee damage for {} creatures", s_damage.size());
    }
};

class TurtleExactMelee final : public AllCreatureScript
{
public:
    TurtleExactMelee() : AllCreatureScript("turtle_exact_melee") {}

    void OnCreatureSelectLevel(CreatureTemplate const* /*info*/, Creature* creature) override
    {
        if (!TurtleTowerScriptsEnabled() || creature->IsPet())
            return;
        if (TurtleDamage const* damage = GetDamage(creature))
            ApplyDamage(creature, *damage, 1.0f);
    }

    void OnCreatureRemoveWorld(Creature* creature) override
    {
        if (creature->GetEntry() != NPC_PAWN)
            return;
        std::lock_guard<std::mutex> lock(_mutex);
        _timers.erase(creature);
    }

    void OnAllCreatureUpdate(Creature* creature, uint32 diff) override
    {
        if (creature->GetEntry() != NPC_PAWN || creature->GetMapId() != MAP_TOWER_OF_KARAZHAN || !TurtleTowerScriptsEnabled())
            return;
        {
            std::lock_guard<std::mutex> lock(_mutex);
            if (!creature->IsAlive() || !creature->HasAura(SPELL_PAWN_BONUS))
            {
                _timers.erase(creature);
                return;
            }
            uint32& timer = _timers.try_emplace(creature, 1000).first->second;
            if (timer > diff)
            {
                timer -= diff;
                return;
            }
            timer = 1000;
        }
        TurtleDamage const* damage = GetDamage(creature);
        if (!damage)
            return;
        std::list<Creature*> pawns;
        GetCreatureListWithEntryInGrid(pawns, creature, NPC_PAWN, 100.0f);
        ApplyDamage(creature, *damage, pawns.size() < 2 ? 1.0f : float(pawns.size() - 1) * 1.3f);
        creature->UpdateDamagePhysical(BASE_ATTACK);
    }

private:
    std::mutex _mutex;
    std::unordered_map<Creature*, uint32> _timers;
};

// Casts made by the database scripts (SmartAI). The C++ bosses already do this in TryCast.
class TurtleLevelSpells final : public AllSpellScript
{
public:
    TurtleLevelSpells() : AllSpellScript("turtle_level_spells", { ALLSPELLHOOK_CAN_PREPARE }) {}

    bool CanPrepare(Spell* spell, SpellCastTargets const* /*targets*/, AuraEffect const* /*triggeredByAura*/) override
    {
        SpellInfo const* info = spell ? spell->GetSpellInfo() : nullptr;
        if (!info || !info->SpellLevel || !info->HasAttribute(SPELL_ATTR0_SCALES_WITH_CREATURE_LEVEL) || !TurtleTowerScriptsEnabled())
            return true;
        Creature* caster = spell->GetCaster() ? spell->GetCaster()->ToCreature() : nullptr;
        if (!caster || caster->IsControlledByPlayer()
            || (caster->GetMapId() != MAP_TOWER_OF_KARAZHAN && caster->GetMapId() != MAP_LOWER_KARAZHAN
                && caster->GetMapId() != MAP_TIMBERMAW_HOLD && caster->GetMapId() != MAP_KARAZHAN_CRYPT))
            return true;
        // A script already chose the values: keep them.
        for (uint8 i = 0; i < MAX_SPELL_EFFECTS; ++i)
            if (spell->GetSpellValue()->EffectBasePoints[i] != info->Effects[i].BasePoints)
                return true;
        CustomSpellValues values;
        if (TurtleBoss::TurtleScaledValues(caster, info, values))
            for (auto const& value : values)
                spell->SetSpellValue(value.first, value.second);
        return true;
    }
};

class TurtleFreePower final : public AllSpellScript
{
public:
    TurtleFreePower() : AllSpellScript("turtle_free_power", { ALLSPELLHOOK_CAN_PREPARE, ALLSPELLHOOK_ON_SPELL_CHECK_CAST }) {}

    // The cost is computed between these two hooks: a large discount is lent, then taken back.
    bool CanPrepare(Spell* spell, SpellCastTargets const* /*targets*/, AuraEffect const* /*triggeredByAura*/) override
    {
        Creature* caster = GetCreature(spell);
        if (!caster)
            return true;
        TakeBack(caster, spell);
        SpellInfo const* info = spell->GetSpellInfo();
        if ((!info->ManaCost && !info->ManaCostPercentage) || caster->IsPet() || caster->IsControlledByPlayer())
            return true;
        bool const free = info->PowerType == POWER_RAGE || info->PowerType == POWER_ENERGY || info->PowerType == POWER_FOCUS
            || (info->PowerType == POWER_MANA && !caster->GetMaxPower(POWER_MANA));
        Map const* map = caster->FindMap();
        if (free && map && map->GetEntry() && map->GetEntry()->Expansion() == 0)
            caster->SetInt32Value(Field(spell), caster->GetInt32Value(Field(spell)) - DISCOUNT);
        return true;
    }

    void OnSpellCheckCast(Spell* spell, bool /*strict*/, SpellCastResult& /*res*/) override
    {
        if (Creature* caster = GetCreature(spell))
            TakeBack(caster, spell);
    }

private:
    static constexpr int32 DISCOUNT = 100000000;

    static Creature* GetCreature(Spell* spell)
    {
        return spell && spell->GetSpellInfo() && spell->GetCaster() ? spell->GetCaster()->ToCreature() : nullptr;
    }

    static uint16 Field(Spell* spell)
    {
        return static_cast<uint16>(UNIT_FIELD_POWER_COST_MODIFIER) + GetFirstSchoolInMask(spell->GetSpellInfo()->GetSchoolMask());
    }

    static void TakeBack(Creature* caster, Spell* spell)
    {
        int32 const value = caster->GetInt32Value(Field(spell));
        if (value < -DISCOUNT / 2)
            caster->SetInt32Value(Field(spell), value + DISCOUNT);
    }
};
}

void AddSC_turtle_exact_combat()
{
    new TurtleDamageLoader();
    new TurtleExactMelee();
    new TurtleLevelSpells();
    new TurtleFreePower();
}
