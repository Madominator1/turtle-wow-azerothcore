/*
 * mod-turtle-content - Timbermaw Hold (map 819): the raid itself, Karrsh, Rotgrowl and
 * Kodiak, Loktanag, Ormanos, Partath. See timbermaw_hold.h for the source.
 */

#include "timbermaw_hold.h"
#include "GameObject.h"
#include "GameObjectScript.h"
#include "InstanceMapScript.h"
#include "Spell.h"
#include "SpellScript.h"
#include "SpellScriptLoader.h"
#include "TemporarySummon.h"
#include <array>

using namespace TurtleBoss;
using namespace TimbermawHold;

void AddSC_turtle_timbermaw_hold_deep();
void AddSC_turtle_timbermaw_hold_items();

namespace
{
// ---------------------------------------------------------------------------
// The raid: four braziers hold the barrier in front of Ursol, a torch calls Peroth'arn
// ---------------------------------------------------------------------------
constexpr std::array<uint32, MAX_ENCOUNTER> BossEntries = { NPC_KARRSH, NPC_ROTGROWL, NPC_LOKTANAG, NPC_ORMANOS, NPC_KRONN,
    NPC_PARTATH, NPC_TRIOCH, NPC_SELENAXX, NPC_URSOL, NPC_PEROTHARN };

// Each brazier belongs to the boss beside it.
constexpr std::array<uint32, MAX_BRAZIER> BrazierGuards = { TYPE_KARRSH, TYPE_ROTGROWL, TYPE_KRONN, TYPE_PARTATH };

Position const HeartOfTheNightmare = { -7556.6f, -3696.9f, 375.6f, 3.75f };

struct TimbermawInstance final : InstanceScript
{
    explicit TimbermawInstance(Map* map) : InstanceScript(map)
    {
        SetHeaders("TH");
        SetBossNumber(MAX_ENCOUNTER);
        SetPersistentDataCount(MAX_BRAZIER);
    }

    std::array<ObjectGuid, MAX_BRAZIER> braziers;
    ObjectGuid barrier;
    ObjectGuid perotharn;

    void OnGameObjectCreate(GameObject* go) override
    {
        uint32 const entry = go->GetEntry();
        if (entry >= GO_BRAZIER_FIRST && entry < GO_BRAZIER_FIRST + MAX_BRAZIER)
        {
            uint32 const brazier = entry - GO_BRAZIER_FIRST;
            braziers[brazier] = go->GetGUID();
            if (GetPersistentData(brazier))
                ShowDoused(go);
        }
        else if (entry == GO_BARRIER_OF_URSOL)
        {
            barrier = go->GetGUID();
            if (AreBraziersDoused())
                go->SetGoState(GO_STATE_ACTIVE);
        }
        InstanceScript::OnGameObjectCreate(go);
    }

    void OnUnitDeath(Unit* unit) override
    {
        if (!unit || !unit->IsCreature())
            return;
        for (uint32 type = 0; type < BossEntries.size(); ++type)
            if (unit->GetEntry() == BossEntries[type])
            {
                SetBossState(type, DONE);
                UpdateBarrier(); // an essence may have come before the last guardian
            }
    }

    static void ShowDoused(GameObject* go)
    {
        go->SetGoState(GO_STATE_ACTIVE);
        go->SetGameObjectFlag(GO_FLAG_NOT_SELECTABLE);
    }

    bool AreBraziersDoused() const
    {
        for (uint32 i = 0; i < MAX_BRAZIER; ++i)
            if (!GetPersistentData(i))
                return false;
        return true;
    }

    bool CanDouse(GameObject const* go) const
    {
        uint32 const brazier = go->GetEntry() - GO_BRAZIER_FIRST;
        return brazier < MAX_BRAZIER && !GetPersistentData(brazier) && GetBossState(BrazierGuards[brazier]) == DONE;
    }

    void Douse(uint32 brazier)
    {
        StorePersistentData(brazier, 1);
        if (GameObject* go = instance->GetGameObject(braziers[brazier]))
            ShowDoused(go);
    }

    // Every player owns one essence only, and bots own none. A group with fewer than four
    // real players needs no more braziers than it has players (our own rule); the others
    // go out with them once all four guardians are dead.
    void UpdateBarrier()
    {
        uint32 doused = 0;
        for (uint32 i = 0; i < MAX_BRAZIER; ++i)
        {
            if (GetBossState(BrazierGuards[i]) != DONE)
                return;
            if (GetPersistentData(i))
                ++doused;
        }
        uint32 players = 0;
        for (auto const& ref : instance->GetPlayers())
            if (IsRealPlayer(ref.GetSource()))
                ++players;
        if (doused < std::min<uint32>(std::max<uint32>(players, 1), MAX_BRAZIER))
            return;
        for (uint32 i = 0; i < MAX_BRAZIER; ++i)
            if (!GetPersistentData(i))
                Douse(i);
        if (GameObject* go = instance->GetGameObject(barrier))
            go->SetGoState(GO_STATE_ACTIVE);
    }

    bool CanCallPerotharn(Player const* player) const
    {
        if (GetBossState(TYPE_URSOL) != DONE || GetBossState(TYPE_PEROTHARN) == DONE || instance->GetCreature(perotharn))
            return false;
        return player->GetExactDist(&HeartOfTheNightmare) <= 60.0f;
    }

    void CallPerotharn(Player* player)
    {
        if (!CanCallPerotharn(player))
            return;
        if (Creature* boss = player->SummonCreature(NPC_PEROTHARN, HeartOfTheNightmare, TEMPSUMMON_CORPSE_TIMED_DESPAWN, HOUR * IN_MILLISECONDS))
            perotharn = boss->GetGUID();
    }
};

class turtle_instance_timbermaw_hold final : public InstanceMapScript
{
public:
    turtle_instance_timbermaw_hold() : InstanceMapScript("turtle_instance_timbermaw_hold", MapTimbermawHold) { }
    InstanceScript* GetInstanceScript(InstanceMap* map) const override { return new TimbermawInstance(map); }
};

TimbermawInstance* GetHold(Unit* unit)
{
    return unit && unit->GetMapId() == MapTimbermawHold ? dynamic_cast<TimbermawInstance*>(unit->GetInstanceScript()) : nullptr;
}

// A brazier does not go out by a click: it takes an Essence of Purification.
class turtle_go_corrupted_brazier final : public GameObjectScript
{
public:
    turtle_go_corrupted_brazier() : GameObjectScript("turtle_go_corrupted_brazier") { }
    bool OnGossipHello(Player* /*player*/, GameObject* /*go*/) override { return true; }
};

// 34764, 34765 - Essence of Purification: douses a brazier whose guardian is dead.
class spell_turtle_essence_of_purification final : public SpellScript
{
    PrepareSpellScript(spell_turtle_essence_of_purification);

    SpellCastResult Check()
    {
        // refused before it costs the charge
        GameObject* brazier = GetExplTargetGObj();
        TimbermawInstance* hold = GetHold(GetCaster());
        return brazier && hold && hold->CanDouse(brazier) ? SPELL_CAST_OK : SPELL_FAILED_BAD_TARGETS;
    }

    void Douse(SpellEffIndex /*effIndex*/)
    {
        GameObject* brazier = GetHitGObj();
        TimbermawInstance* hold = GetHold(GetCaster());
        if (!brazier || !hold || !hold->CanDouse(brazier))
            return;
        hold->Douse(brazier->GetEntry() - GO_BRAZIER_FIRST);
        hold->UpdateBarrier();
    }

    void Register() override
    {
        OnCheckCast += SpellCheckCastFn(spell_turtle_essence_of_purification::Check);
        OnEffectHitTarget += SpellEffectFn(spell_turtle_essence_of_purification::Douse, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// 52047 - Torch of Purifying Embers: draws Peroth'arn out once Ursol is dead.
class spell_turtle_torch_of_purifying_embers final : public SpellScript
{
    PrepareSpellScript(spell_turtle_torch_of_purifying_embers);

    SpellCastResult Check()
    {
        // refused at once and not after the cast
        Player* player = GetCaster()->ToPlayer();
        TimbermawInstance* hold = GetHold(player);
        return player && hold && hold->CanCallPerotharn(player) ? SPELL_CAST_OK : SPELL_FAILED_NOT_HERE;
    }

    void Call(SpellEffIndex /*effIndex*/)
    {
        if (Player* player = GetCaster()->ToPlayer())
            if (TimbermawInstance* hold = GetHold(player))
                hold->CallPerotharn(player);
    }

    void Register() override
    {
        OnCheckCast += SpellCheckCastFn(spell_turtle_torch_of_purifying_embers::Check);
        OnEffectHit += SpellEffectFn(spell_turtle_torch_of_purifying_embers::Call, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// ---------------------------------------------------------------------------
// Karrsh the Sentinel
// ---------------------------------------------------------------------------
struct KarrshAI final : TimbermawBossAI
{
    explicit KarrshAI(Creature* c) : TimbermawBossAI(c, TYPE_KARRSH) { }

    bool demon;
    uint32 maul, sweep, spear, roar, demonWithin, seed, felStomp;

    void Reset() override
    {
        demon = false;
        maul = 9000;
        sweep = 37500;
        spear = 45000;
        roar = 49500;
        demonWithin = 8000;
        seed = 5000;
        felStomp = 20000;
    }

    // Both blows push the target back and make him look for the next one.
    void SpellHitTarget(Unit* target, SpellInfo const* spell) override
    {
        if (spell->Id == SPELL_CRUSHING_MAUL_33034)
            me->GetThreatMgr().ModifyThreatByPercent(target, -100);
        else if (spell->Id == SPELL_FURIOUS_ROAR_33039 && target == me->GetVictim())
        {
            target->KnockbackFrom(me->GetPositionX(), me->GetPositionY(), 15.0f, 7.0f);
            me->GetThreatMgr().ModifyThreatByPercent(target, -100);
        }
    }

    void BecomeDemon()
    {
        me->InterruptNonMeleeSpells(false);
        if (!TryCast(me, SPELL_STOMP_33043, true))
            return;
        demon = true;
        me->RemoveAurasDueToSpell(SPELL_SPEAR_OF_TIMBERMAW_33037);
        for (float angle : { 1.6f, 4.7f })
            if (Creature* sentinel = me->SummonCreature(NPC_SENTINEL, Around(8.0f, me->GetOrientation() + angle), TEMPSUMMON_TIMED_OR_DEAD_DESPAWN, 120000))
                sentinel->SetInCombatWithZone();
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        if (!demon && me->GetHealthPct() < 50.0f)
            BecomeDemon();

        if (!demon)
        {
            CastWhenReady(maul, diff, me->GetVictim(), SPELL_CRUSHING_MAUL_33034, 20000);
            CastWhenReady(sweep, diff, me, SPELL_SWEEP_40712, 40000, true);
            CastWhenReady(spear, diff, me, SPELL_SPEAR_OF_TIMBERMAW_33037, HOUR * IN_MILLISECONDS);
            CastWhenReady(roar, diff, me, SPELL_FURIOUS_ROAR_33039, 12000);
        }
        else
        {
            CastWhenReady(demonWithin, diff, me, SPELL_DEMON_WITHIN_33045, 8000);
            Unit* target = RandomPlayer();
            if (target && !target->HasAura(SPELL_SEED_OF_CORRUPTION_33046))
                CastWhenReady(seed, diff, target, SPELL_SEED_OF_CORRUPTION_33046, urand(5000, 8000));
            else
                Ready(seed, diff);
            CastWhenReady(felStomp, diff, me, SPELL_FEL_STOMP_33048, 20000);
        }
        DoMeleeAttackIfReady();
    }
};

// 33046 - Seed of Corruption: bursts on the players around when it ends, however it ends.
class spell_turtle_seed_of_corruption final : public AuraScript
{
    PrepareAuraScript(spell_turtle_seed_of_corruption);
    void Removed(AuraEffect const*, AuraEffectHandleModes)
    {
        Unit* caster = GetCaster();
        if (!caster || !caster->IsAlive() || !caster->IsInCombat() || !caster->IsCreature() || !GetTarget()->IsInWorld())
            return;
        for (Player* player : AlivePlayers(caster->ToCreature(), 200.0f))
            if (player != GetTarget() && player->IsWithinDistInMap(GetTarget(), 10.0f))
                caster->CastSpell(player, SPELL_SEED_OF_CORRUPTION_33047, true);
    }
    void Register() override
    {
        AfterEffectRemove += AuraEffectRemoveFn(spell_turtle_seed_of_corruption::Removed, EFFECT_0, SPELL_AURA_ANY, AURA_EFFECT_HANDLE_REAL);
    }
};

// 40712 - Sweep: his blows also strike one of those beside the target.
// 41374 - Satyr Claws: they strike all in front of her.
class spell_turtle_timbermaw_cleave final : public AuraScript
{
    PrepareAuraScript(spell_turtle_timbermaw_cleave);
    void Proc(AuraEffect const*, ProcEventInfo& event)
    {
        PreventDefaultAction();
        Unit* owner = GetTarget();
        Unit* victim = event.GetActionTarget();
        DamageInfo* damage = event.GetDamageInfo();
        if (!victim || !damage || !damage->GetDamage() || !owner->IsCreature())
            return;
        bool const all = GetId() == SPELL_SATYR_CLAWS_41374;
        for (Player* player : AlivePlayers(owner->ToCreature(), 10.0f))
        {
            if (player == victim || !owner->HasInArc(float(M_PI), player) || !owner->IsValidAttackTarget(player))
                continue;
            owner->CastCustomSpell(all ? SPELL_SATYR_CLAWS_41375 : SPELL_SWEEP_40713, SPELLVALUE_BASE_POINT0, int32(damage->GetDamage()), player, true);
            if (!all)
                return;
        }
    }
    void Register() override
    {
        OnEffectProc += AuraEffectProcFn(spell_turtle_timbermaw_cleave::Proc, EFFECT_0, SPELL_AURA_DUMMY);
    }
};

// ---------------------------------------------------------------------------
// Rotgrowl and Kodiak
// ---------------------------------------------------------------------------
struct KodiakAI final : TimbermawAI
{
    explicit KodiakAI(Creature* c) : TimbermawAI(c) { }

    bool down = false;
    uint32 lacerate, roar, rage, hunt;
    ObjectGuid hunted;

    void Reset() override
    {
        SetDown(false);
        lacerate = 1000;
        roar = 12000;
        rage = 15800;
        hunt = 0;
        hunted.Clear();
    }

    Creature* GetRotgrowl() { return me->FindNearestCreature(NPC_ROTGROWL, 200.0f); }

    // He is not killed for good: he lies there until Rotgrowl calls him back or falls himself.
    void SetDown(bool fall)
    {
        if (down == fall)
            return;
        down = fall;
        if (down)
        {
            me->InterruptNonMeleeSpells(true);
            me->RemoveAllAuras();
            me->SetHealth(1);
            me->SetUnitFlag(UNIT_FLAG_NOT_SELECTABLE);
            me->SetStandState(UNIT_STAND_STATE_DEAD);
        }
        else
        {
            if (me->IsAlive())
                me->SetFullHealth();
            me->SetStandState(UNIT_STAND_STATE_STAND);
            me->RemoveUnitFlag(UNIT_FLAG_NOT_SELECTABLE);
        }
        Hold(down);
    }

    void Revive()
    {
        SetDown(false);
        TryCast(me, SPELL_RAGE_OF_THE_URSA_49043, true);
        rage = 40000;
        lacerate = 15000;
    }

    void Hunt(Unit* target)
    {
        hunted = target->GetGUID();
        hunt = 6000; // the length of Kill Command
        me->GetThreatMgr().AddThreat(target, 1.0f, nullptr, true, true);
        me->GetThreatMgr().FixateTarget(target);
    }

    void JustEngagedWith(Unit* who) override
    {
        DoZoneInCombat();
        if (Creature* rotgrowl = GetRotgrowl())
            if (rotgrowl->IsAlive() && !rotgrowl->IsInCombat())
                rotgrowl->AI()->AttackStart(who);
    }

    void DamageTaken(Unit* /*dealer*/, uint32& damage, DamageEffectType /*type*/, SpellSchoolMask /*school*/) override
    {
        if (down)
        {
            damage = 0;
            return;
        }
        if (damage < me->GetHealth())
            return;
        Creature* rotgrowl = GetRotgrowl();
        if (!rotgrowl || !rotgrowl->IsAlive())
            return;
        damage = 0;
        SetDown(true);
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim() || down)
            return;

        if (hunt)
        {
            Unit* target = ObjectAccessor::GetUnit(*me, hunted);
            if (Ready(hunt, diff) || !target || !target->IsAlive())
            {
                hunt = 0;
                me->GetThreatMgr().ClearFixate();
            }
        }
        CastWhenReady(lacerate, diff, me->GetVictim(), SPELL_LACERATE_49041, 15000);
        CastWhenReady(roar, diff, me, SPELL_FEARFUL_ROAR_49042, 45000);
        CastWhenReady(rage, diff, me, SPELL_RAGE_OF_THE_URSA_49043, 40000);
        DoMeleeAttackIfReady();
    }
};

struct RotgrowlAI final : TimbermawBossAI
{
    explicit RotgrowlAI(Creature* c) : TimbermawBossAI(c, TYPE_ROTGROWL) { }

    uint32 volley, mark, killCommand, revive;
    ObjectGuid marked, kodiakGuid;

    void Reset() override
    {
        volley = 7700;
        mark = 9800;
        killCommand = 25000; // estimated
        revive = 0;
        marked.Clear();
    }

    KodiakAI* GetKodiak()
    {
        Creature* kodiak = ObjectAccessor::GetCreature(*me, kodiakGuid);
        if (!kodiak)
        {
            kodiak = me->FindNearestCreature(NPC_KODIAK, 200.0f);
            kodiakGuid = kodiak ? kodiak->GetGUID() : ObjectGuid::Empty;
        }
        return kodiak && kodiak->IsAlive() ? dynamic_cast<KodiakAI*>(kodiak->AI()) : nullptr;
    }

    void JustEngagedWith(Unit* who) override
    {
        TimbermawBossAI::JustEngagedWith(who);
        TryCast(me, SPELL_SPIRIT_BOND_49039, true);
        if (KodiakAI* kodiak = GetKodiak())
            if (!kodiak->me->IsInCombat())
                kodiak->AttackStart(who);
    }

    void EnterEvadeMode(EvadeReason why) override
    {
        if (KodiakAI* kodiak = GetKodiak())
        {
            kodiak->SetDown(false);
            if (kodiak->me->IsInCombat())
                kodiak->EnterEvadeMode(why);
        }
        TimbermawBossAI::EnterEvadeMode(why);
    }

    void JustDied(Unit* killer) override
    {
        if (KodiakAI* kodiak = GetKodiak())
        {
            kodiak->SetDown(false);
            Unit::Kill(killer ? killer : kodiak->me, kodiak->me);
        }
        TimbermawBossAI::JustDied(killer);
    }

    void UpdateKodiak(uint32 diff)
    {
        KodiakAI* kodiak = GetKodiak();
        if (!kodiak)
            return;
        if (!kodiak->down)
        {
            if (Ready(killCommand, diff))
                if (Unit* target = RandomPlayer())
                {
                    me->CastSpell(target, SPELL_KILL_COMMAND_49044, true);
                    kodiak->Hunt(target);
                    killCommand = 30000;
                }
            return;
        }
        if (!revive)
        {
            revive = 25000; // estimated
            me->RemoveAurasDueToSpell(SPELL_SPIRIT_BOND_49039);
            TryCast(me, SPELL_BROKEN_BOND_49040, true);
        }
        else if (Ready(revive, diff))
        {
            me->CastSpell(kodiak->me, SPELL_REVIVE_PET_30208, true);
            kodiak->Revive();
            me->RemoveAurasDueToSpell(SPELL_BROKEN_BOND_49040);
            TryCast(me, SPELL_SPIRIT_BOND_49039, true);
        }
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        UpdateKodiak(diff);
        if (me->HasUnitState(UNIT_STATE_CASTING))
        {
            Ready(mark, diff);
            Ready(volley, diff);
        }
        else if (!marked.IsEmpty())
        {
            Unit* target = ObjectAccessor::GetUnit(*me, marked);
            marked.Clear();
            if (target && target->IsAlive())
                TryCast(target, SPELL_FIRE_SOAKED_ARROW_49569);
        }
        else if (Ready(mark, diff))
        {
            Unit* target = RandomPlayer();
            if (target && TryCast(target, SPELL_HUNTERS_MARK_49048, true))
            {
                marked = target->GetGUID();
                mark = 25000;
            }
        }
        else
            CastWhenReady(volley, diff, RandomPlayer(), SPELL_VOLLEY_OF_ARROWS_49047, 10000);
        DoMeleeAttackIfReady();
    }
};

// ---------------------------------------------------------------------------
// Loktanag the Vile
// ---------------------------------------------------------------------------
struct LoktanagAI final : TimbermawBossAI
{
    explicit LoktanagAI(Creature* c) : TimbermawBossAI(c, TYPE_LOKTANAG) { }

    uint32 vines, secretion, spores;

    void Reset() override
    {
        vines = 3100;
        secretion = 4700;
        spores = 45500;
    }

    void JustSummoned(Creature* summon) override
    {
        TimbermawBossAI::JustSummoned(summon);
        summon->SetInCombatWithZone();
    }

    void JustEngagedWith(Unit* who) override
    {
        TimbermawBossAI::JustEngagedWith(who);
        TryCast(me, SPELL_AURA_OF_INFECTION_52807, true);
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;
        CastWhenReady(vines, diff, me->GetVictim(), SPELL_VENOMOUS_VINES_52806, urand(11000, 14500));
        CastWhenReady(secretion, diff, RandomPlayer(), SPELL_INFECTED_SECRETION_52813, urand(12000, 14500));
        CastWhenReady(spores, diff, me, SPELL_SPORES_OF_CORRUPTION_52812, 45000);
        DoMeleeAttackIfReady();
    }
};

struct GlobuleAI final : TimbermawAI
{
    explicit GlobuleAI(Creature* c) : TimbermawAI(c) { }

    uint32 corrosion;

    void Reset() override
    {
        corrosion = urand(6000, 12000);
        TryCast(me, SPELL_SICKENING_SLUDGE_52809, true);
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;
        CastWhenReady(corrosion, diff, me->GetVictim(), SPELL_AGGRESSIVE_CORROSION_52811, urand(12000, 18000));
        DoMeleeAttackIfReady();
    }
};

// ---------------------------------------------------------------------------
// Ormanos the Cracked
// ---------------------------------------------------------------------------
struct OrmanosAI final : TimbermawBossAI
{
    explicit OrmanosAI(Creature* c) : TimbermawBossAI(c, TYPE_ORMANOS) { }

    uint32 erosion, crush, rampage, tremor, attune, rock;
    ObjectGuid rockTarget;

    void Reset() override
    {
        erosion = 4000;
        crush = 9000;
        rampage = 13900;
        tremor = 24000;
        attune = 1000;
        rock = 4000;
        rockTarget.Clear();
        for (uint32 spell = SPELL_ATTUNEMENT_OF_GRANITE_49032; spell <= SPELL_ATTUNEMENT_OF_MARBLE_49036; ++spell)
            me->RemoveAurasDueToSpell(spell);
    }

    // A Son of Ormanos lands where the rock hit.
    void SpellHitTarget(Unit* target, SpellInfo const* spell) override
    {
        if (spell->Id != SPELL_THROW_ROCK_49038 || target->GetGUID() != rockTarget)
            return;
        rockTarget.Clear();
        if (Creature* son = me->SummonCreature(NPC_SON_OF_ORMANOS, target->GetPosition(), TEMPSUMMON_TIMED_OR_DEAD_DESPAWN, 180000))
        {
            son->CastSpell(son, SPELL_CRASH_LANDING_50103, true);
            son->SetInCombatWithZone();
        }
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        CastWhenReady(erosion, diff, me->GetVictim(), SPELL_EROSION_49024, 20000);
        CastWhenReady(tremor, diff, me, SPELL_SPAWN_TREMOR_OF_ORMANOS_49028, 43000);
        if (Unit* target = RandomPlayer())
            if (CastWhenReady(rampage, diff, target, SPELL_RAMPAGING_EARTH_49030, 41000))
                me->TextEmote("Ormanos is preparing to charge " + target->GetName() + "!", target, true);
        CastWhenReady(crush, diff, RandomPlayer(), SPELL_CRUSH_EARTH_49026, 10000);

        if (me->GetHealthPct() < 50.0f)
        {
            CastWhenReady(attune, diff, me, SPELL_ATTUNE_TO_EARTH_49037, 20000);
            if (Unit* target = RandomPlayer())
                if (CastWhenReady(rock, diff, target, SPELL_THROW_ROCK_49038, 33000))
                    rockTarget = target->GetGUID();
        }
        DoMeleeAttackIfReady();
    }
};

// The tremor stands where it came up and shakes the ground for a minute.
struct TremorAI final : TimbermawAI
{
    explicit TremorAI(Creature* c) : TimbermawAI(c) { }

    uint32 start = 1200;

    void Reset() override
    {
        me->SetCombatMovement(false);
        me->SetReactState(REACT_PASSIVE);
    }

    void UpdateAI(uint32 diff) override
    {
        if (start && Ready(start, diff))
        {
            me->SetInCombatWithZone();
            if (!TryCast(me, SPELL_TREMORS_OF_ORMANOS_49027, true))
                start = 500;
        }
    }
};

// 49030 - Rampaging Earth: after the warning he charges; the closer the target the harder
// the impact, and everybody near the target shares it.
class spell_turtle_rampaging_earth final : public SpellScript
{
    PrepareSpellScript(spell_turtle_rampaging_earth);
    void Charge(SpellEffIndex /*effIndex*/)
    {
        Unit* caster = GetCaster();
        Unit* target = GetHitUnit();
        if (!target || !target->IsAlive() || !caster->IsCreature())
            return;
        std::vector<Player*> players;
        for (Player* player : AlivePlayers(caster->ToCreature(), 200.0f))
            if (player->IsWithinDistInMap(target, 10.0f) && caster->IsValidAttackTarget(player))
                players.push_back(player);
        if (players.empty())
            return;
        // The least damage is estimated.
        int32 const damage = int32(std::max(5000.0f, 50000.0f - 1150.0f * caster->GetExactDist2d(target)) / players.size());
        caster->CastSpell(target, SPELL_RAMPAGING_EARTH_49031, true);
        for (Player* player : players)
            caster->CastCustomSpell(SPELL_RAMPAGING_EARTH_49029, SPELLVALUE_BASE_POINT0, damage, player, true);
    }
    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_turtle_rampaging_earth::Charge, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// 49037 - Attune to Earth: one of the five attunements, also the same again.
class spell_turtle_attune_to_earth final : public SpellScript
{
    PrepareSpellScript(spell_turtle_attune_to_earth);
    void Attune(SpellEffIndex /*effIndex*/)
    {
        static std::array<char const*, 5> const kinds = { "Granite, becoming immune to Frost", "Slate, becoming immune to Fire",
            "Basalt, becoming immune to Shadow", "Quartz, becoming immune to Nature", "Marble, becoming immune to Arcane" };
        Unit* caster = GetCaster();
        for (uint32 i = 0; i < kinds.size(); ++i)
            caster->RemoveAurasDueToSpell(SPELL_ATTUNEMENT_OF_GRANITE_49032 + i);
        uint32 const kind = urand(0, kinds.size() - 1);
        caster->CastSpell(caster, SPELL_ATTUNEMENT_OF_GRANITE_49032 + kind, true);
        caster->TextEmote(std::string("Ormanos attunes to ") + kinds[kind] + " damage!", nullptr, true);
    }
    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_turtle_attune_to_earth::Attune, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// ---------------------------------------------------------------------------
// Chieftain Partath
// ---------------------------------------------------------------------------
struct PartathAI final : TimbermawBossAI
{
    explicit PartathAI(Creature* c) : TimbermawBossAI(c, TYPE_PARTATH) { }

    bool ritual;
    uint32 leech, strike, shade;

    void Reset() override
    {
        ritual = false;
        leech = 12200;
        strike = 19200;
        shade = 51300;
    }

    std::list<Creature*> GetIlluminators()
    {
        std::list<Creature*> illuminators;
        me->GetCreatureListWithEntryInGrid(illuminators, NPC_ILLUMINATOR, 100.0f);
        return illuminators;
    }

    void JustEngagedWith(Unit* who) override
    {
        TimbermawBossAI::JustEngagedWith(who);
        TryCast(me, SPELL_CHIEFTAIN_OF_WITHERMAW_34741, true);
        for (Creature* illuminator : GetIlluminators())
            if (illuminator->IsAlive() && !illuminator->IsInCombat())
                illuminator->AI()->AttackStart(who);
    }

    void EnterEvadeMode(EvadeReason why) override
    {
        TimbermawBossAI::EnterEvadeMode(why);
        for (Creature* illuminator : GetIlluminators())
            if (!illuminator->IsAlive())
                illuminator->Respawn(true);
    }

    // The light of the Illuminators burns the shade away.
    void SpellHit(Unit* /*caster*/, SpellInfo const* spell) override
    {
        if (spell->Id == SPELL_ILLUMINATION_AURA_34750)
            me->RemoveAurasDueToSpell(SPELL_SHADE_OF_THE_WITHERMAW_34748);
    }

    void JustSummoned(Creature* summon) override
    {
        TimbermawBossAI::JustSummoned(summon);
        summon->SetInCombatWithZone();
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;
        if (!ritual && me->GetHealthPct() < 50.0f)
            ritual = TryCast(me, SPELL_WITHERMAW_RITUAL_34742);
        CastWhenReady(shade, diff, me, SPELL_SHADE_OF_THE_WITHERMAW_34748, 52000);
        CastWhenReady(strike, diff, me->GetVictim(), SPELL_LEECHING_STRIKE_34743, 23500);
        CastWhenReady(leech, diff, RandomPlayer(), SPELL_DARK_LEECH_34745, urand(13500, 19500));
        DoMeleeAttackIfReady();
    }
};

struct IlluminatorAI final : TimbermawAI
{
    explicit IlluminatorAI(Creature* c) : TimbermawAI(c) { }

    uint32 fire, rejuvenation;

    void Reset() override
    {
        fire = urand(9000, 10000);
        rejuvenation = urand(24000, 30000);
    }

    Creature* GetPartath() { return me->FindNearestCreature(NPC_PARTATH, 100.0f); }

    void JustEngagedWith(Unit* who) override
    {
        DoZoneInCombat();
        TryCast(me, SPELL_ILLUMINATION_AURA_34751, true);
        if (Creature* partath = GetPartath())
            if (!partath->IsInCombat())
                partath->AI()->AttackStart(who);
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;
        if (Ready(rejuvenation, diff))
        {
            Creature* partath = GetPartath();
            if (TryCast(partath ? partath : me, SPELL_WITHERING_REJUVENATION_34753))
                rejuvenation = 28000;
        }
        CastWhenReady(fire, diff, RandomTarget(SPELL_CAUTERIZING_FIRE_34752, true, true), SPELL_CAUTERIZING_FIRE_34752, urand(9000, 11000));
        DoMeleeAttackIfReady();
    }
};

struct ShadowkeeperAI final : TimbermawAI
{
    explicit ShadowkeeperAI(Creature* c) : TimbermawAI(c) { }

    uint32 bolt;

    void Reset() override { bolt = 6000; }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;
        CastWhenReady(bolt, diff, RandomTarget(SPELL_WITHERBOLT_34754, true, true), SPELL_WITHERBOLT_34754, 6000);
        DoMeleeAttackIfReady();
    }
};

// 34745 - Dark Leech: hurts when it ends; run out it also heals Partath.
class spell_turtle_dark_leech final : public AuraScript
{
    PrepareAuraScript(spell_turtle_dark_leech);
    void Removed(AuraEffect const*, AuraEffectHandleModes)
    {
        AuraRemoveMode const mode = GetTargetApplication()->GetRemoveMode();
        Unit* caster = GetCaster();
        if (!caster || !caster->IsAlive() || (mode != AURA_REMOVE_BY_EXPIRE && mode != AURA_REMOVE_BY_ENEMY_SPELL))
            return;
        caster->CastSpell(GetTarget(), SPELL_DARK_LEECH_34746, true);
        if (mode == AURA_REMOVE_BY_EXPIRE)
            caster->CastSpell(caster, SPELL_DARK_LEECH_34747, true);
    }
    void Register() override
    {
        AfterEffectRemove += AuraEffectRemoveFn(spell_turtle_dark_leech::Removed, EFFECT_0, SPELL_AURA_ANY, AURA_EFFECT_HANDLE_REAL);
    }
};
} // namespace

void AddSC_turtle_timbermaw_hold()
{
    RegisterAI(NPC_KARRSH, &TimbermawFactory<KarrshAI>);
    RegisterAI(NPC_ROTGROWL, &TimbermawFactory<RotgrowlAI>);
    RegisterAI(NPC_KODIAK, &TimbermawFactory<KodiakAI>);
    RegisterAI(NPC_LOKTANAG, &TimbermawFactory<LoktanagAI>);
    RegisterAI(NPC_GLOBULE, &TimbermawFactory<GlobuleAI>);
    RegisterAI(NPC_ORMANOS, &TimbermawFactory<OrmanosAI>);
    RegisterAI(NPC_TREMOR, &TimbermawFactory<TremorAI>);
    RegisterAI(NPC_PARTATH, &TimbermawFactory<PartathAI>);
    RegisterAI(NPC_ILLUMINATOR, &TimbermawFactory<IlluminatorAI>);
    RegisterAI(NPC_SHADOWKEEPER, &TimbermawFactory<ShadowkeeperAI>);
    RegisterSpellScript(spell_turtle_essence_of_purification);
    RegisterSpellScript(spell_turtle_torch_of_purifying_embers);
    RegisterSpellScript(spell_turtle_seed_of_corruption);
    RegisterSpellScript(spell_turtle_timbermaw_cleave);
    RegisterSpellScript(spell_turtle_rampaging_earth);
    RegisterSpellScript(spell_turtle_attune_to_earth);
    RegisterSpellScript(spell_turtle_dark_leech);
    new turtle_instance_timbermaw_hold();
    new turtle_go_corrupted_brazier();
    AddSC_turtle_timbermaw_hold_deep();
    AddSC_turtle_timbermaw_hold_items();
}