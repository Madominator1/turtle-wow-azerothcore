// Port of the supplied Lower Karazhan Halls scripts to the module's AC helpers.
// Creature_text groups are supplied by mod_turtle_989_lower_karazhan_halls_combats.sql.
#include "turtle_boss_common.h"
#include "InstanceScript.h"
#include "Map.h"
#include "MotionMaster.h"
#include "ScriptMgr.h"
#include "ScriptedGossip.h"
#include "TemporarySummon.h"
#include "CellImpl.h"
#include "GridNotifiers.h"
#include "GridNotifiersImpl.h"
#include <iterator>
#include <utility>
#include <array>

namespace
{
using namespace TurtleBoss;

enum LowerEncounter : uint32
{
    Queen, Blackwald, Howlfang, Grizikil, Moroes, Champion, EncounterCount
};

// Dedicated instance storage. Bind the map only after confirming its existing
// instance_template.script; see REPORT.md. Never replace an unknown script.
struct LowerInstance final : InstanceScript
{
    explicit LowerInstance(InstanceMap* map) : InstanceScript(map)
    {
        SetHeaders("LKH"); // CHECK-API (base save/load format)
        SetBossNumber(EncounterCount); // CHECK-API (initialization, boss state persistence)
    }

    ObjectGuid queenGuid, blackwaldGuid, championGuid;

    void OnCreatureCreate(Creature* c) override
    {
        switch (c->GetEntry())
        {
            case 61221: queenGuid = c->GetGUID(); break;
            case 61222: blackwaldGuid = c->GetGUID(); break;
            case 61204: championGuid = c->GetGUID(); break;
            default: break;
        }
    }

    bool AllHostsDefeated() const
    {
        for (uint32 i = Queen; i <= Grizikil; ++i)
            if (GetBossState(i) != DONE)
                return false;
        return true;
    }
};

class lower_instance_registration final : public InstanceMapScript
{
public:
    lower_instance_registration() : InstanceMapScript("instance_turtle_lower_karazhan_exact", 832) {}
    InstanceScript* GetInstanceScript(InstanceMap* map) const override // CHECK-API
    {
        return new LowerInstance(map);
    }
};

LowerInstance* Lower(Creature* c)
{
    return dynamic_cast<LowerInstance*>(c->GetInstanceScript()); // CHECK-API (RTTI and instance initialization order)
}

template<class AI>
CreatureAI* LowerFactory(Creature* c)
{
    // Fail closed to the existing SmartAI if the instance is not installed.
    return c->GetMapId() == 832 && Lower(c) ? new AI(c) : nullptr;
}

struct LowerAI : TurtleBossAI
{
    explicit LowerAI(Creature* c) : TurtleBossAI(c) {}

    LowerInstance* Raid() const { return Lower(me); }

    void State(LowerEncounter encounter, EncounterState state)
    {
        if (auto* raid = Raid())
            if (raid->GetBossState(encounter) != DONE)
                raid->SetBossState(encounter, state); // CHECK-API (instance persistence and state transition)
    }

    // Source uses SelectAttackingTarget without a LOS or spell-range flag.
    Unit* PlayerTarget(bool melee = false)
    {
        return RandomTarget(0, false, true, melee);
    }

    // Source calls DoSpawnCreature(entry, radius, ...) whose implementation
    // is not in the kit. AC's random point is the closest available analogue.
    Creature* SpawnNear(uint32 entry, float radius, TempSummonType type, uint32 ms)
    {
        Position p;
        p = me->GetRandomPoint(*me, radius); // CHECK-API
        return me->SummonCreature(entry, p, type, ms);
    }

    // Turtle EnterEvadeIfOutOfCombatArea: checked every 2.5 s; in Karazhan
    // only level 63 creatures evade, more than 120 yd away from home.
    uint32 lastLeashCheck = 0;
    void CheckLeash()
    {
        uint32 const now = getMSTime();
        if (getMSTimeDiff(lastLeashCheck, now) < 2500)
            return;
        lastLeashCheck = now;
        Position const home = me->GetHomePosition();
        if (me->GetLevel() == 63 && me->GetExactDist(&home) > 120.0f)
            EnterEvadeMode(EVADE_REASON_BOUNDARY);
    }
};

// Araxxna + Skitterweb Egg (boss_brood_queen_araxxna.cpp).
struct AraxxnaAI final : LowerAI
{
    explicit AraxxnaAI(Creature* c) : LowerAI(c) {}
    uint32 venom, bite, eggs;
    std::vector<ObjectGuid> tracked;

    void JustSummoned(Creature* c) override { tracked.push_back(c->GetGUID()); }
    void ClearEncounterSummons()
    {
        auto pending = std::move(tracked);
        tracked.clear();
        for (ObjectGuid guid : pending)
            if (Creature* c = ObjectAccessor::GetCreature(*me, guid))
                c->DespawnOrUnsummon();
    }

    void Reset() override
    {
        tracked.clear();
        venom = urand(9000, 11000);
        bite = 11000;
        eggs = 30000;
        State(Queen, NOT_STARTED);
    }

    void JustEngagedWith(Unit*) override
    {
        Talk(0);
        State(Queen, IN_PROGRESS);
    }

    void SpawnEggs()
    {
        Talk(1);
        for (uint8 i = 0; i < 2; ++i)
            SpawnNear(9995203, 15.0f, TEMPSUMMON_CORPSE_TIMED_DESPAWN, 2000);
    }

    void EnterEvadeMode(EvadeReason why) override
    {
        ClearEncounterSummons();
        State(Queen, FAIL);
        LowerAI::EnterEvadeMode(why);
    }

    void JustDied(Unit*) override
    {
        Talk(2);
        State(Queen, DONE);
        // Deliberately do not despawn eggs/spiders on death.
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;
        if (venom < diff)
        {
            if (TryCast(me, 665206))
                venom = urand(9000, 12000);
        }
        else venom -= diff;
        if (bite < diff)
        {
            if (Unit* p = PlayerTarget(true))
                if (TryCast(p, 665200))
                    bite = urand(12000, 15000);
        }
        else bite -= diff;
        if (eggs < diff)
        {
            SpawnEggs();
            eggs = urand(28000, 34000);
        }
        else eggs -= diff;
        DoMeleeAttackIfReady();
        CheckLeash();
    }
};

struct EggAI final : LowerAI
{
    explicit EggAI(Creature* c) : LowerAI(c) { me->SetCombatMovement(false); }
    uint32 hatch;
    void Reset() override { hatch = 20000; me->SetReactState(REACT_PASSIVE); }
    void AttackStart(Unit*) override {}
    void MoveInLineOfSight(Unit*) override {}

    void UpdateAI(uint32 diff) override
    {
        if (hatch < diff)
        {
            me->KillSelf(); // CHECK-API
            hatch = DAY * IN_MILLISECONDS;
            return;
        }
        hatch -= diff;
    }

    void JustDied(Unit* killer) override
    {
        // Only the egg's own timed death spawns a spider.
        if (killer != me)
            return;
        if (auto* raid = Raid())
            if (Creature* queen = ObjectAccessor::GetCreature(*me, raid->queenGuid))
            {
                constexpr std::array<uint32, 3> entries{61206, 61207, 61209};
                if (Creature* spider = me->SummonCreature(entries[urand(0, entries.size()-1)],
                        *me, TEMPSUMMON_CORPSE_TIMED_DESPAWN, 5000))
                {
                    if (spider->AI())
                        spider->AI()->DoZoneInCombat(); // CHECK-API
                    if (queen->AI())
                        queen->AI()->JustSummoned(spider);
                }
            }
    }
};

// Blackwald is pre-spawned by the supplied SQL, unlike Turtle.
struct BlackwaldAI final : LowerAI
{
    explicit BlackwaldAI(Creature* c) : LowerAI(c) {}
    uint32 storm, soul, boon, help;
    bool revealed = false;
    std::vector<ObjectGuid> tracked;

    void JustSummoned(Creature* c) override { tracked.push_back(c->GetGUID()); }
    void ClearEncounterSummons()
    {
        auto pending = std::move(tracked);
        tracked.clear();
        for (ObjectGuid guid : pending)
            if (Creature* c = ObjectAccessor::GetCreature(*me, guid))
                c->DespawnOrUnsummon();
    }

    void Hide()
    {
        me->SetVisible(false); // CHECK-API
        me->SetUnitFlag(UNIT_FLAG_NON_ATTACKABLE);
        me->SetUnitFlag(UNIT_FLAG_NOT_SELECTABLE);
        me->SetReactState(REACT_PASSIVE);
        revealed = false;
    }

    void Reveal()
    {
        me->SetVisible(true); // CHECK-API
        me->RemoveUnitFlag(UNIT_FLAG_NON_ATTACKABLE);
        me->RemoveUnitFlag(UNIT_FLAG_NOT_SELECTABLE);
        me->SetReactState(REACT_AGGRESSIVE);
        revealed = true;
        Talk(3);
        me->SetRespawnDelay(7 * DAY); // CHECK-API (seconds vs chrono on target commit)
    }

    void Reset() override
    {
        tracked.clear();
        storm = urand(6000, 11000);
        soul = urand(27000, 40000);
        boon = 20000;
        help = 31000;
        State(Blackwald, NOT_STARTED);
        if (!revealed || Raid()->GetBossState(Champion) != DONE)
            Hide();
    }

    void JustEngagedWith(Unit*) override
    {
        Talk(0);
        State(Blackwald, IN_PROGRESS);
    }

    void EnterEvadeMode(EvadeReason why) override
    {
        ClearEncounterSummons();
        State(Blackwald, FAIL);
        LowerAI::EnterEvadeMode(why);
    }

    void JustDied(Unit*) override
    {
        Talk(2);
        State(Blackwald, DONE);
    }

    void CallForHelp()
    {
        constexpr std::array<uint32, 4> entries{61192, 61193, 61194, 61211};
        if (Creature* guard = SpawnNear(entries[urand(0, entries.size()-1)],
                15.0f, TEMPSUMMON_CORPSE_TIMED_DESPAWN, 5000))
            if (guard->AI())
                guard->AI()->DoZoneInCombat(); // CHECK-API
    }

    void UpdateAI(uint32 diff) override
    {
        if (Raid()->GetBossState(Blackwald) == DONE)
        {
            me->DespawnOrUnsummon();
            return;
        }
        if (!revealed)
        {
            if (Raid()->GetBossState(Champion) != DONE)
                return;
            Reveal();
        }

        if (!UpdateVictim())
            return;
        if (storm < diff)
        {
            if (TryCast(me, 665208))
                storm = urand(6000, 12000);
        }
        else storm -= diff;
        if (boon < diff)
        {
            if (Unit* p = PlayerTarget())
                if (TryCast(p, 665213))
                    if (TryCast(me, 665214, true))
                        boon = 22000;
        }
        else boon -= diff;
        if (soul < diff)
        {
            if (Unit* p = PlayerTarget())
                if (TryCast(p, 665215))
                    soul = urand(26000, 42000);
        }
        else soul -= diff;
        if (help < diff)
        {
            Talk(1);
            CallForHelp();
            help = urand(44000, 51000);
        }
        else help -= diff;
        DoMeleeAttackIfReady();
        // Turtle explicitly comments out its extra area-evade check.
    }
};

// Champion and apprentices, from instance_lower_karazhan_halls.cpp.
struct ChampionAI final : LowerAI
{
    explicit ChampionAI(Creature* c) : LowerAI(c) {}
    std::array<ObjectGuid, 2> apprentices{};
    uint32 storm, scream, hamstring, check;

    void InitializeAI() override // CHECK-API (must be called with the creature in world)
    {
        LowerAI::InitializeAI();
        for (auto& guid : apprentices)
            if (Creature* a = me->SummonCreature(61203, *me, TEMPSUMMON_DEAD_DESPAWN, 60000))
                guid = a->GetGUID();
    }

    void Reset() override
    {
        storm = urand(3000, 5000);
        scream = urand(15000, 20000);
        hamstring = urand(8000, 12000);
        check = 5000;
        // Leaves TO_BE_DECIDED, otherwise the later DONE is not saved.
        State(Champion, NOT_STARTED);
    }
    void JustDied(Unit*) override { State(Champion, DONE); }

    void CheckApprentices()
    {
        Creature* first = ObjectAccessor::GetCreature(*me, apprentices[0]);
        Creature* second = ObjectAccessor::GetCreature(*me, apprentices[1]);
        // Turtle stops completely if either GUID is missing.
        if (!first || !second)
            return;
        if (!first->IsAlive())
            first->Respawn(); // CHECK-API (Turtle uses this on temporary summons)
        if (!second->IsAlive())
            second->Respawn(); // CHECK-API
        float a = PET_FOLLOW_ANGLE + M_PI; // CHECK-API (constant availability)
        float b = PET_FOLLOW_ANGLE + 2 * M_PI; // CHECK-API
        while (a > 2 * M_PI) a -= 2 * M_PI;
        while (b > 2 * M_PI) b -= 2 * M_PI;
        if (first->GetMotionMaster()->GetCurrentMovementGeneratorType() != FOLLOW_MOTION_TYPE)
            first->GetMotionMaster()->MoveFollow(me, PET_FOLLOW_DIST, a); // CHECK-API
        if (second->GetMotionMaster()->GetCurrentMovementGeneratorType() != FOLLOW_MOTION_TYPE)
            second->GetMotionMaster()->MoveFollow(me, PET_FOLLOW_DIST, b); // CHECK-API
    }

    void UpdateAI(uint32 diff) override
    {
        if (me->IsAlive() && !me->IsInCombat())
        {
            if (check < diff)
            {
                CheckApprentices();
                check = 1000;
            }
            else check -= diff;
        }
        if (!UpdateVictim())
            return;
        if (storm < diff)
        {
            if (TryCast(me, 665208))
                storm = 7000;
        }
        else storm -= diff;
        if (scream < diff)
        {
            if (TryCast(me, 665209))
                scream = urand(20000, 24000);
        }
        else scream -= diff;
        if (hamstring < diff)
        {
            if (TryCast(me->GetVictim(), 26211))
                hamstring = urand(11000, 14000);
        }
        else hamstring -= diff;
        DoMeleeAttackIfReady();
    }
};

struct ApprenticeAI final : LowerAI
{
    explicit ApprenticeAI(Creature* c) : LowerAI(c) {}
    uint32 soul;
    void Reset() override { soul = urand(7000, 14000); }
    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;
        if (soul < diff)
        {
            if (auto* raid = Raid())
            {
                if (Creature* master = ObjectAccessor::GetCreature(*me, raid->championGuid))
                    TryCast(master, 665207);
                // Reset even if cast failed or master not found (Turtle).
                soul = urand(7000, 14000);
            }
        }
        else soul -= diff;
        DoMeleeAttackIfReady();
    }
};

// Clawlord Howlfang.
struct HowlfangAI final : LowerAI
{
    explicit HowlfangAI(Creature* c) : LowerAI(c) {}
    uint32 presence, bite, curse;
    bool phase, frenzy;

    void Reset() override
    {
        presence = 2000;
        bite = urand(8000, 10000);
        curse = 50000;
        phase = false;
        frenzy = false;
        State(Howlfang, NOT_STARTED);
    }
    void JustEngagedWith(Unit*) override { Talk(0); State(Howlfang, IN_PROGRESS); }
    void JustDied(Unit*) override { Talk(2); State(Howlfang, DONE); }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;
        if (!phase && me->GetHealthPct() <= 50.0f)
        {
            phase = true;
            Talk(1);
        }
        if (!frenzy && me->GetHealthPct() <= 30.0f)
        {
            frenzy = true;
            TryCast(me, 665222); // No retry if this one attempt fails.
        }
        if (presence < diff)
        {
            if (TryCast(me, 665223))
                presence = 1000;
        }
        else presence -= diff;
        if (bite < diff)
        {
            if (Unit* p = PlayerTarget(true))
                if (TryCast(p, 665216))
                    bite = urand(8000, 11000);
        }
        else bite -= diff;
        if (curse < diff)
        {
            if (TryCast(me, 665224))
                curse = 48000;
        }
        else curse -= diff;
        DoMeleeAttackIfReady();
        CheckLeash();
    }
};

// Grizikil.
struct GrizikilAI final : LowerAI
{
    explicit GrizikilAI(Creature* c) : LowerAI(c) {}
    uint32 fireball, rain, weave;
    bool phase;

    void Reset() override
    {
        fireball = 2000;
        rain = 15000;
        weave = 30000;
        phase = false;
        State(Grizikil, NOT_STARTED);
    }
    void JustEngagedWith(Unit*) override
    {
        Talk(0);
        for (uint32 entry : {61195u, 61196u, 61197u})
        {
            std::list<Creature*> grellkins;
            GetCreatureListWithEntryInGrid(grellkins, me, entry, 190.0f); // CHECK-API
            for (Creature* c : grellkins)
                if (c->IsAlive() && c->AI())
                    c->AI()->DoZoneInCombat(); // CHECK-API
        }
        State(Grizikil, IN_PROGRESS);
    }
    void JustDied(Unit*) override { Talk(2); State(Grizikil, DONE); }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;
        if (!phase && me->GetHealthPct() <= 50.0f)
        {
            phase = true;
            Talk(1);
        }
        if (fireball < diff)
        {
            if (TryCast(me->GetVictim(), 665232))
                fireball = urand(4000, 6000);
        }
        else fireball -= diff;
        if (rain < diff)
        {
            if (Unit* p = PlayerTarget())
                if (TryCast(p, 665231))
                    rain = urand(11000, 14000);
        }
        else rain -= diff;
        if (weave < diff)
        {
            if (TryCast(me, 665229))
                weave = urand(25000, 34000);
        }
        else weave -= diff;
        DoMeleeAttackIfReady();
        CheckLeash();
    }
};

// Moroes: MOROES_DIRECTORCUT is commented out in the supplied source.
// The two-stage theatrical branch is not active and is not enabled here.
struct MoroesAI final : LowerAI
{
    explicit MoroesAI(Creature* c) : LowerAI(c) {}
    uint32 dust, smoke, kick, blast, curse, reflection;
    bool spoke;

    void ResetBattleTimers()
    {
        dust = urand(20000, 26000);
        smoke = urand(15000, 18000);
        kick = urand(7000, 13000);
        blast = urand(10000, 16000);
        curse = urand(35000, 48000);
        reflection = 25000;
    }

    void Reset() override
    {
        spoke = false;
        ResetBattleTimers();
        State(Moroes, NOT_STARTED);
    }
    void JustEngagedWith(Unit*) override
    {
        DoZoneInCombat(); // CHECK-API (Turtle SetInCombatWithZone semantics)
        ResetBattleTimers();
        State(Moroes, IN_PROGRESS);
    }
    void StartBattle()
    {
        Talk(0);
        me->SetFaction(14);
        DoZoneInCombat(); // CHECK-API
        me->PlayDirectMusic(60418); // CHECK-API
    }
    void EnterEvadeMode(EvadeReason why) override
    {
        LowerAI::EnterEvadeMode(why);
        me->RestoreFaction(); // CHECK-API (Turtle temporary hostile faction)
    }
    void JustDied(Unit*) override
    {
        Talk(2);
        State(Moroes, DONE);
    }

    void TryCastGlitteringDust(uint32 diff)
    {
        if (dust < diff)
        {
            if (TryCast(me->GetVictim(), 665233))
            {
                Unit* second = SelectTarget(SelectTargetMethod::MaxThreat, 1,
                    [](Unit* p) { return p && p->IsPlayer(); }); // CHECK-API (offset before filtering)
                me->GetThreatMgr().ModifyThreatByPercent(me->GetVictim(), -100); // CHECK-API
                if (second)
                    AttackStart(second);
                dust = urand(20000, 26000);
            }
        }
        else dust -= diff;
    }

    void TryCastSmokeBomb(uint32 diff)
    {
        if (smoke < diff)
        {
            if (Unit* p = PlayerTarget())
                if (TryCast(p, 665234))
                    smoke = urand(15000, 18000);
        }
        else smoke -= diff;
    }

    void TryCastShuffleKick(uint32 diff, uint32 minDelay, uint32 maxDelay)
    {
        if (kick < diff)
        {
            if (Unit* p = PlayerTarget(true))
            {
                if (TryCast(p, 665235))
                    kick = urand(minDelay, maxDelay);
                // Turtle triggers concussion even when Shuffle Kick failed.
                TryCast(p, 665236, true);
            }
        }
        else kick -= diff;
    }

    void UpdateAI(uint32 diff) override
    {
        // Turtle calls the ScriptedAI base before encounter-specific logic.
        if (UpdateVictim())
            DoMeleeAttackIfReady();
        if (!me->HasAura(9617))
            me->AddAura(9617, me); // CHECK-API (source aura is absent from remap CSV)
        if (!me->IsInCombat())
            me->SetNpcFlag(UNIT_NPC_FLAG_GOSSIP); // CHECK-API
        if (!me->GetVictim())
            return;

        CheckLeash();
        if (!me->GetVictim())
            return;

        bool const firstPhase = me->GetHealthPct() > 50.0f;
        if (!firstPhase && !spoke)
        {
            spoke = true;
            Talk(1);
        }
        TryCastGlitteringDust(diff);
        TryCastSmokeBomb(diff);
        // One continuous countdown: crossing 50% must not re-roll kick.
        TryCastShuffleKick(diff, firstPhase ? 7000 : 9000, firstPhase ? 13000 : 15000);
        if (firstPhase)
            return;

        // These three clocks do not tick while health is greater than 50%.
        if (blast < diff)
        {
            if (Unit* p = PlayerTarget())
                if (TryCast(p, 665237))
                    blast = urand(8000, 15000);
        }
        else blast -= diff;
        if (curse < diff)
        {
            if (TryCast(me, 665238))
                curse = urand(43000, 49000);
        }
        else curse -= diff;
        if (reflection < diff)
        {
            if (TryCast(me, 27564))
                reflection = urand(33000, 45000);
        }
        else reflection -= diff;
    }
};

class MoroesGossip final : public AllCreatureScript
{
public:
    MoroesGossip() : AllCreatureScript("turtle_lower_moroes_gossip") {}

    bool CanCreatureGossipHello(Player* player, Creature* creature) override
    {
        if (!creature || creature->GetMapId() != 832 || creature->GetEntry() != 61225 ||
            !dynamic_cast<MoroesAI*>(creature->AI()))
            return false;
        auto* raid = Lower(creature);
        ClearGossipMenuFor(player); // CHECK-API
        if (raid->AllHostsDefeated())
        {
            // Reuse the option text and metadata in SQL, not a separate string.
            AddGossipItemFor(player, 92100300, 0, GOSSIP_SENDER_MAIN, GOSSIP_ACTION_INFO_DEF + 1); // CHECK-API
            SendGossipMenuFor(player, 61226, creature->GetGUID()); // CHECK-API
        }
        else
            SendGossipMenuFor(player, 61225, creature->GetGUID()); // CHECK-API
        return true;
    }

    bool CanCreatureGossipSelect(Player* player, Creature* creature, uint32 /*sender*/, uint32 action) override
    {
        if (!creature || creature->GetMapId() != 832 || creature->GetEntry() != 61225)
            return false;
        auto* ai = dynamic_cast<MoroesAI*>(creature->AI());
        if (!ai)
            return false;
        creature->RemoveNpcFlag(UNIT_NPC_FLAG_GOSSIP); // CHECK-API
        CloseGossipMenuFor(player); // CHECK-API
        if (action == GOSSIP_ACTION_INFO_DEF + 1 && Lower(creature)->AllHostsDefeated())
            ai->StartBattle();
        return true;
    }
};

// Friendly-target helpers: the implementation of Turtle's two selectors was
// not supplied. Preserve the caller's radius and threshold, including the
// 500 ms retry if a random chosen friendly already has the buff.
std::list<Unit*> FriendlyUnits(Creature* source, float range)
{
    std::list<Unit*> units;
    Acore::AnyFriendlyUnitInObjectRangeCheck check(source, source, range); // CHECK-API
    Acore::UnitListSearcher<Acore::AnyFriendlyUnitInObjectRangeCheck> searcher(source, units, check); // CHECK-API
    Cell::VisitObjects(source, searcher, range);
    units.remove_if([](Unit* u) { return !u || !u->IsAlive(); });
    return units;
}

// Turtle SelectRandomFriendlyTarget(..., inCombat = true): in combat and in sight.
Unit* RandomFriendly(Creature* c, float range)
{
    auto units = FriendlyUnits(c, range);
    units.remove_if([c](Unit* u) { return !u->IsInCombat() || !c->IsWithinLOSInMap(u); });
    if (units.empty())
        return nullptr;
    auto it = units.begin();
    std::advance(it, urand(0, units.size() - 1));
    return *it;
}

Unit* LowestFriendly(Creature* c, float range, float missingPct)
{
    // Turtle FindLowestHpFriendlyUnit: against a player, the first ally which has
    // that player on its threat list; otherwise the most wounded one around.
    Unit* victim = c->GetVictim();
    if (victim && victim->IsPlayer())
    {
        for (Unit* u : FriendlyUnits(c, range))
            if (u->CanHaveThreatList() && u->GetThreatMgr().IsThreatenedBy(victim) &&
                100.0f - u->GetHealthPct() > missingPct)
                return u;
        return nullptr;
    }

    Unit* result = nullptr;
    for (Unit* u : FriendlyUnits(c, range))
        if (100.0f - u->GetHealthPct() > missingPct &&
            (!result || u->GetHealthPct() < result->GetHealthPct()))
            result = u;
    return result;
}

// instance_lower_karazhan_halls.cpp:141-183
struct shadowbane_gluttonAI : public LowerAI
{
    explicit shadowbane_gluttonAI(Creature* pCreature) : LowerAI(pCreature) {}

    uint32 m_SlaveringBiteTimer;
    uint32 m_DevouringHungerTimer;

    void Reset() override
    {
        m_SlaveringBiteTimer = urand(12 * IN_MILLISECONDS, 15 * IN_MILLISECONDS);
        m_DevouringHungerTimer = urand(15 * IN_MILLISECONDS, 25 * IN_MILLISECONDS);
    }

    void UpdateAI(const uint32 uiDiff) override
    {
        if (!UpdateVictim())
            return;

        if (m_SlaveringBiteTimer < uiDiff)
        {
            if (Unit* pTarget = PlayerTarget(true))
            {
                if (TryCast(pTarget, 665216))
                    m_SlaveringBiteTimer = urand(12 * IN_MILLISECONDS, 15 * IN_MILLISECONDS);
            }
        }
        else
            m_SlaveringBiteTimer -= uiDiff;

        if (m_DevouringHungerTimer < uiDiff)
        {
            if (TryCast(me->GetVictim(), 665217))
                m_DevouringHungerTimer = urand(15 * IN_MILLISECONDS, 25 * IN_MILLISECONDS);
        }
        else
            m_DevouringHungerTimer -= uiDiff;

        DoMeleeAttackIfReady();
    }
};

// instance_lower_karazhan_halls.cpp:190-222
struct phantom_cookAI : public LowerAI
{
    explicit phantom_cookAI(Creature* pCreature) : LowerAI(pCreature) {}

    uint32 m_FireBlastTimer;

    void Reset() override
    {
        m_FireBlastTimer = urand(15 * IN_MILLISECONDS, 30 * IN_MILLISECONDS);
    }

    void UpdateAI(const uint32 uiDiff) override
    {
        if (!UpdateVictim())
            return;

        if (m_FireBlastTimer < uiDiff)
        {
            if (Unit* pTarget = PlayerTarget())
            {
                if (TryCast(pTarget, 20623))
                    m_FireBlastTimer = urand(15 * IN_MILLISECONDS, 30 * IN_MILLISECONDS);
            }
        }
        else
            m_FireBlastTimer -= uiDiff;

        DoMeleeAttackIfReady();
    }
};

// instance_lower_karazhan_halls.cpp:229-261
struct shadowbane_alphaAI : public LowerAI
{
    explicit shadowbane_alphaAI(Creature* pCreature) : LowerAI(pCreature) {}

    uint32 m_ShadowbaneRoarTimer;

    void Reset() override
    {
        m_ShadowbaneRoarTimer = urand(14 * IN_MILLISECONDS, 20 * IN_MILLISECONDS);

        if (!me->HasAura(665218))
            TryCast(me, 665218, true);
    }

    void UpdateAI(const uint32 uiDiff) override
    {
        if (!UpdateVictim())
            return;

        if (m_ShadowbaneRoarTimer < uiDiff)
        {
            if (TryCast(me, 665219))
                m_ShadowbaneRoarTimer = urand(14 * IN_MILLISECONDS, 20 * IN_MILLISECONDS);
        }
        else
            m_ShadowbaneRoarTimer -= uiDiff;

        DoMeleeAttackIfReady();
    }
};

// instance_lower_karazhan_halls.cpp:268-300
struct shadowbane_darkcasterAI : public LowerAI
{
    explicit shadowbane_darkcasterAI(Creature* pCreature) : LowerAI(pCreature) {}

    uint32 m_DarkboltTimer;

    void Reset() override
    {
        m_DarkboltTimer = 8 * IN_MILLISECONDS;
    }

    void UpdateAI(const uint32 uiDiff) override
    {
        if (!UpdateVictim())
            return;

        if (m_DarkboltTimer < uiDiff)
        {
            if (Unit* pTarget = PlayerTarget())
            {
                if (TryCast(pTarget, 665220))
                    m_DarkboltTimer = 8 * IN_MILLISECONDS;
            }
        }
        else
            m_DarkboltTimer -= uiDiff;

        DoMeleeAttackIfReady();
    }
};

// instance_lower_karazhan_halls.cpp:307-344
struct shadowbane_ragefangAI : public LowerAI
{
    explicit shadowbane_ragefangAI(Creature* pCreature) : LowerAI(pCreature) {}

    bool frenzy;
    uint32 m_ClawFurryTimer;

    void Reset() override
    {
        frenzy = false;
        m_ClawFurryTimer = urand(11 * IN_MILLISECONDS, 14 * IN_MILLISECONDS);
    }

    void UpdateAI(const uint32 uiDiff) override
    {
        if (!UpdateVictim())
            return;

        if (me->GetHealthPct() <= 30.0f && !frenzy)
        {
            frenzy = true;
            TryCast(me, 665222);
        }

        if (m_ClawFurryTimer < uiDiff)
        {
            if (TryCast(me, 665221))
                m_ClawFurryTimer = urand(11 * IN_MILLISECONDS, 14 * IN_MILLISECONDS);
        }
        else
            m_ClawFurryTimer -= uiDiff;

        DoMeleeAttackIfReady();
    }
};

// instance_lower_karazhan_halls.cpp:351-388
struct haunted_blacksmithAI : public LowerAI
{
    explicit haunted_blacksmithAI(Creature* pCreature) : LowerAI(pCreature) {}

    uint32 m_SpectralArmorTimer;

    void Reset() override
    {
        m_SpectralArmorTimer = urand(6 * IN_MILLISECONDS, 9 * IN_MILLISECONDS);
    }

    void UpdateAI(const uint32 uiDiff) override
    {
        if (!UpdateVictim())
            return;

        if (m_SpectralArmorTimer < uiDiff)
        {
            if (Unit* pFriendlyTarget = RandomFriendly(me, 20.0f))
            {
                if (pFriendlyTarget->HasAura(665210))
                    m_SpectralArmorTimer = 500;
                else
                {
                    if (TryCast(pFriendlyTarget, 665210))
                        m_SpectralArmorTimer = urand(6 * IN_MILLISECONDS, 9 * IN_MILLISECONDS);
                }
            }
        }
        else
            m_SpectralArmorTimer -= uiDiff;

        DoMeleeAttackIfReady();
    }
};

// instance_lower_karazhan_halls.cpp:395-437
struct phantom_guardsmanAI : public LowerAI
{
    explicit phantom_guardsmanAI(Creature* pCreature) : LowerAI(pCreature) {}

    uint32 m_ShieldBlockTimer;
    uint32 m_CurseOfWeaknessTimer;

    void Reset() override
    {
        m_ShieldBlockTimer = 5 * IN_MILLISECONDS;
        m_CurseOfWeaknessTimer = urand(14 * IN_MILLISECONDS, 20 * IN_MILLISECONDS);
    }

    void UpdateAI(const uint32 uiDiff) override
    {
        if (!UpdateVictim())
            return;

        if (m_ShieldBlockTimer < uiDiff)
        {
            if (TryCast(me, 665400, true))
                m_ShieldBlockTimer = 5 * IN_MILLISECONDS;
        }
        else
            m_ShieldBlockTimer -= uiDiff;

        if (m_CurseOfWeaknessTimer < uiDiff)
        {
            if (Unit* pTarget = PlayerTarget())
            {
                if (TryCast(pTarget, 12493, true))
                    m_CurseOfWeaknessTimer = urand(14 * IN_MILLISECONDS, 20 * IN_MILLISECONDS);
            }
        }
        else
            m_CurseOfWeaknessTimer -= uiDiff;

        DoMeleeAttackIfReady();
    }
};

// instance_lower_karazhan_halls.cpp:444-473
struct haunted_stable_tenderAI : public LowerAI
{
    explicit haunted_stable_tenderAI(Creature* pCreature) : LowerAI(pCreature) {}

    uint32 m_CallSpectralSteedTimer;

    void Reset() override
    {
        m_CallSpectralSteedTimer = urand(14 * IN_MILLISECONDS, 18 * IN_MILLISECONDS);
    }

    // The converted 665211 is a dummy: the summon is done here (it was done
    // by the SmartAI rows this AI replaces).
    void SpellHit(Unit* caster, SpellInfo const* spell) override
    {
        if (caster == me && spell && spell->Id == 665211)
            me->SummonCreature(61220, Position(me->GetPositionX(), me->GetPositionY() + 3.0f, me->GetPositionZ(), me->GetOrientation()),
                TEMPSUMMON_TIMED_OR_CORPSE_DESPAWN, 60000);
    }

    void EnterEvadeMode(EvadeReason why) override
    {
        summons.DespawnEntry(61220);
        LowerAI::EnterEvadeMode(why);
    }

    void UpdateAI(const uint32 uiDiff) override
    {
        if (!UpdateVictim())
            return;

        if (m_CallSpectralSteedTimer < uiDiff)
        {
            if (TryCast(me, 665211))
                m_CallSpectralSteedTimer = urand(14 * IN_MILLISECONDS, 18 * IN_MILLISECONDS);
        }
        else
            m_CallSpectralSteedTimer -= uiDiff;

        DoMeleeAttackIfReady();
    }
};

// instance_lower_karazhan_halls.cpp:480-512
struct shattercage_spearmanAI : public LowerAI
{
    explicit shattercage_spearmanAI(Creature* pCreature) : LowerAI(pCreature) {}

    uint32 m_ShattercageImpaleTimer;

    void Reset() override
    {
        m_ShattercageImpaleTimer = urand(10 * IN_MILLISECONDS, 12 * IN_MILLISECONDS);
    }

    void UpdateAI(const uint32 uiDiff) override
    {
        if (!UpdateVictim())
            return;

        if (m_ShattercageImpaleTimer < uiDiff)
        {
            if (Unit* pTarget = PlayerTarget())
            {
                if (TryCast(pTarget, 665212))
                    m_ShattercageImpaleTimer = urand(10 * IN_MILLISECONDS, 12 * IN_MILLISECONDS);
            }
        }
        else
            m_ShattercageImpaleTimer -= uiDiff;

        DoMeleeAttackIfReady();
    }
};

// instance_lower_karazhan_halls.cpp:519-548
struct shattercage_magiskullAI : public LowerAI
{
    explicit shattercage_magiskullAI(Creature* pCreature) : LowerAI(pCreature) {}

    uint32 m_ArcaneExplosionTimer;

    void Reset() override
    {
        m_ArcaneExplosionTimer = urand(8 * IN_MILLISECONDS, 12 * IN_MILLISECONDS);
    }

    void UpdateAI(const uint32 uiDiff) override
    {
        if (!UpdateVictim())
            return;

        if (m_ArcaneExplosionTimer < uiDiff)
        {
            if (TryCast(me, 25679))
                m_ArcaneExplosionTimer = urand(8 * IN_MILLISECONDS, 12 * IN_MILLISECONDS);
        }
        else
            m_ArcaneExplosionTimer -= uiDiff;

        DoMeleeAttackIfReady();
    }
};

// instance_lower_karazhan_halls.cpp:555-584
struct skitterweb_crawlerAI : public LowerAI
{
    explicit skitterweb_crawlerAI(Creature* pCreature) : LowerAI(pCreature) {}

    uint32 m_LeechingBiteTimer;

    void Reset() override
    {
        m_LeechingBiteTimer = urand(2 * IN_MILLISECONDS, 5 * IN_MILLISECONDS);
    }

    void UpdateAI(const uint32 uiDiff) override
    {
        if (!UpdateVictim())
            return;

        if (m_LeechingBiteTimer < uiDiff)
        {
            if (TryCast(me->GetVictim(), 665200))
                m_LeechingBiteTimer = 15 * IN_MILLISECONDS;
        }
        else
            m_LeechingBiteTimer -= uiDiff;

        DoMeleeAttackIfReady();
    }
};

// instance_lower_karazhan_halls.cpp:591-656
struct skitterweb_darkfangAI : public LowerAI
{
    explicit skitterweb_darkfangAI(Creature* pCreature) : LowerAI(pCreature) {}

    uint32 m_DarkfangVenomTimer;
    uint32 m_VenomInfluxTimer;
    uint32 m_ReStealthTimer;

    void Reset() override
    {
        if (me->HasAura(665240))
            TryCast(me, 665240, true);

        m_DarkfangVenomTimer = 1 * IN_MILLISECONDS;
        m_VenomInfluxTimer = 5 * IN_MILLISECONDS;
        m_ReStealthTimer = 0;
    }

    void UpdateAI(const uint32 uiDiff) override
    {
        if (!me->IsInCombat() && !me->HasAura(665240) && !m_ReStealthTimer)
            m_ReStealthTimer = 2000;

        if (m_ReStealthTimer)
        {
            if (m_ReStealthTimer < uiDiff)
            {
                if (!me->IsInCombat())
                    TryCast(me, 665240, true);
                m_ReStealthTimer = 0;
            }
            else
                m_ReStealthTimer -= uiDiff;
        }

        if (!UpdateVictim())
            return;

        if (m_DarkfangVenomTimer < uiDiff)
        {
            if (Unit* pTarget = PlayerTarget())
            {
                if (TryCast(pTarget, 665201))
                    m_DarkfangVenomTimer = urand(5 * IN_MILLISECONDS, 7 * IN_MILLISECONDS);
            }
        }
        else
            m_DarkfangVenomTimer -= uiDiff;

        if (m_VenomInfluxTimer < uiDiff)
        {
            if (Unit* pTarget = PlayerTarget())
            {
                if (TryCast(pTarget, 665202))
                    m_VenomInfluxTimer = urand(12 * IN_MILLISECONDS, 14 * IN_MILLISECONDS);
            }
        }
        else
            m_VenomInfluxTimer -= uiDiff;

        DoMeleeAttackIfReady();
    }
};

// instance_lower_karazhan_halls.cpp:663-705
struct skitterweb_venomfangAI : public LowerAI
{
    explicit skitterweb_venomfangAI(Creature* pCreature) : LowerAI(pCreature) {}

    uint32 m_PoisonBoltVolleyTimer;
    uint32 m_CorrosiveBoltTimer;

    void Reset() override
    {
        m_PoisonBoltVolleyTimer = urand(14 * IN_MILLISECONDS, 18 * IN_MILLISECONDS);
        m_CorrosiveBoltTimer = 2 * IN_MILLISECONDS;
    }

    void UpdateAI(const uint32 uiDiff) override
    {
        if (!UpdateVictim())
            return;

        if (m_PoisonBoltVolleyTimer < uiDiff)
        {
            if (TryCast(me, 665206))
                m_PoisonBoltVolleyTimer = urand(23 * IN_MILLISECONDS, 26 * IN_MILLISECONDS);
        }
        else
            m_PoisonBoltVolleyTimer -= uiDiff;

        if (m_CorrosiveBoltTimer < uiDiff)
        {
            if (Unit* pTarget = PlayerTarget())
            {
                if (TryCast(pTarget, 665239))
                    m_CorrosiveBoltTimer = urand(6 * IN_MILLISECONDS, 8 * IN_MILLISECONDS);
            }
        }
        else
            m_CorrosiveBoltTimer -= uiDiff;

        DoMeleeAttackIfReady();
    }
};

// instance_lower_karazhan_halls.cpp:712-744
struct skitterweb_leaperAI : public LowerAI
{
    explicit skitterweb_leaperAI(Creature* pCreature) : LowerAI(pCreature) {}

    uint32 m_SkitterLeapTimer;

    void Reset() override
    {
        m_SkitterLeapTimer = urand(15 * IN_MILLISECONDS, 22 * IN_MILLISECONDS);
    }

    void UpdateAI(const uint32 uiDiff) override
    {
        if (!UpdateVictim())
            return;

        if (m_SkitterLeapTimer < uiDiff)
        {
            if (Unit* pTarget = SelectTarget(SelectTargetMethod::MaxDistance, 0, [](Unit* u) { return u && u->IsPlayer(); })) // CHECK-API
            {
                if (TryCast(pTarget, 665203))
                    m_SkitterLeapTimer = DAY * IN_MILLISECONDS;
            }
        }
        else
            m_SkitterLeapTimer -= uiDiff;

        DoMeleeAttackIfReady();
    }
};

// instance_lower_karazhan_halls.cpp:751-790
struct phantom_servantAI : public LowerAI
{
    explicit phantom_servantAI(Creature* pCreature) : LowerAI(pCreature) {}

    uint32 m_ServantsCurseTimer;
    uint32 m_PhantomScreamTimer;

    void Reset() override
    {
        m_ServantsCurseTimer = urand(25 * IN_MILLISECONDS, 35 * IN_MILLISECONDS);
        m_PhantomScreamTimer = urand(7 * IN_MILLISECONDS, 12 * IN_MILLISECONDS);
    }

    void UpdateAI(const uint32 uiDiff) override
    {
        if (!UpdateVictim())
            return;

        if (m_ServantsCurseTimer < uiDiff)
        {
            if (TryCast(me, 665204))
                m_ServantsCurseTimer = 3600 * IN_MILLISECONDS;
        }
        else
            m_ServantsCurseTimer -= uiDiff;

        if (m_PhantomScreamTimer < uiDiff)
        {
            if (TryCast(me, 665205))
                m_PhantomScreamTimer = 11 * IN_MILLISECONDS;
        }
        else
            m_PhantomScreamTimer -= uiDiff;

        DoMeleeAttackIfReady();
    }
};

// instance_lower_karazhan_halls.cpp:797-849
struct shadowbane_ambusherAI : public LowerAI
{
    explicit shadowbane_ambusherAI(Creature* pCreature) : LowerAI(pCreature) {}

    uint32 m_ReStealthTimer;
    uint32 m_RendTimer;

    void Reset() override
    {
        if (me->HasAura(665240))
            TryCast(me, 665240, true);

        m_RendTimer = 1 * IN_MILLISECONDS;
        m_ReStealthTimer = 0;
    }

    void UpdateAI(const uint32 uiDiff) override
    {
        if (!me->IsInCombat() && !me->HasAura(665240) && !m_ReStealthTimer)
            m_ReStealthTimer = 2000;

        if (m_ReStealthTimer)
        {
            if (m_ReStealthTimer < uiDiff)
            {
                if (!me->IsInCombat())
                    TryCast(me, 665240, true);
                m_ReStealthTimer = 0;
            }
            else
                m_ReStealthTimer -= uiDiff;
        }

        if (!UpdateVictim())
            return;

        if (m_RendTimer < uiDiff)
        {
            if (Unit* pTarget = PlayerTarget(true))
            {
                if (TryCast(pTarget, 18106))
                    m_RendTimer = urand(7 * IN_MILLISECONDS, 13 * IN_MILLISECONDS);
            }
        }
        else
            m_RendTimer -= uiDiff;

        DoMeleeAttackIfReady();
    }
};

// instance_lower_karazhan_halls.cpp:856-901
struct grellkin_shadow_weaverAI : public LowerAI
{
    explicit grellkin_shadow_weaverAI(Creature* pCreature) : LowerAI(pCreature) {}

    uint32 m_DrainManaTimer;
    uint32 m_DarkboltTimer;

    void Reset() override
    {
        m_DrainManaTimer = urand(6 * IN_MILLISECONDS, 9 * IN_MILLISECONDS);
        m_DarkboltTimer = urand(2 * IN_MILLISECONDS, 4 * IN_MILLISECONDS);
    }

    void UpdateAI(const uint32 uiDiff) override
    {
        if (!UpdateVictim())
            return;

        if (m_DrainManaTimer < uiDiff)
        {
            if (Unit* pTarget = SelectTarget(SelectTargetMethod::Random, 0, [](Unit* u) { return u && u->IsPlayer() && u->getPowerType() == POWER_MANA; })) // CHECK-API
            {
                if (TryCast(pTarget, 17682))
                    m_DrainManaTimer = urand(8 * IN_MILLISECONDS, 11 * IN_MILLISECONDS);
            }
        }
        else
            m_DrainManaTimer -= uiDiff;

        if (m_DarkboltTimer < uiDiff)
        {
            if (Unit* pTarget = PlayerTarget())
            {
                if (TryCast(pTarget, 665220))
                    m_DarkboltTimer = urand(5 * IN_MILLISECONDS, 7 * IN_MILLISECONDS);
            }
        }
        else
            m_DarkboltTimer -= uiDiff;

        DoMeleeAttackIfReady();
    }
};

// instance_lower_karazhan_halls.cpp:908-971
struct grellkin_primalistAI : public LowerAI
{
    explicit grellkin_primalistAI(Creature* pCreature) : LowerAI(pCreature) {}

    uint32 m_EarthShieldTimer;
    uint32 m_LightningStormTimer;
    uint32 m_FrostShockTimer;

    void Reset() override
    {
        m_FrostShockTimer = urand(3 * IN_MILLISECONDS, 5 * IN_MILLISECONDS);
        m_EarthShieldTimer = urand(1 * IN_MILLISECONDS, 2 * IN_MILLISECONDS);
        m_LightningStormTimer = 25 * IN_MILLISECONDS;
    }

    void UpdateAI(const uint32 uiDiff) override
    {
        if (!UpdateVictim())
            return;

        if (m_EarthShieldTimer < uiDiff)
        {
            if (Unit* pFriendlyTarget = RandomFriendly(me, 50.0f))
            {
                if (pFriendlyTarget->HasAura(665225))
                    m_EarthShieldTimer = 500;
                else
                {
                    if (TryCast(pFriendlyTarget, 665225))
                        m_EarthShieldTimer = urand(12 * IN_MILLISECONDS, 17 * IN_MILLISECONDS);
                }
            }
        }
        else
            m_EarthShieldTimer -= uiDiff;

        if (m_FrostShockTimer < uiDiff)
        {
            if (Unit* pTarget = PlayerTarget())
            {
                if (TryCast(pTarget, 23115))
                    m_FrostShockTimer = urand(5 * IN_MILLISECONDS, 7 * IN_MILLISECONDS);
            }
        }
        else
            m_FrostShockTimer -= uiDiff;

        if (m_LightningStormTimer < uiDiff)
        {
            if (Unit* pTarget = PlayerTarget())
            {
                if (TryCast(pTarget, 665226))
                    m_LightningStormTimer = urand(28 * IN_MILLISECONDS, 36 * IN_MILLISECONDS);
            }
        }
        else
            m_LightningStormTimer -= uiDiff;

        DoMeleeAttackIfReady();
    }
};

// instance_lower_karazhan_halls.cpp:978-1031
struct grellkin_channelerAI : public LowerAI
{
    explicit grellkin_channelerAI(Creature* pCreature) : LowerAI(pCreature) {}

    uint32 m_GrellFireTimer;
    uint32 m_GrellkinHealTimer;
    bool shielded;

    void Reset() override
    {
        m_GrellkinHealTimer = urand(9 * IN_MILLISECONDS, 11 * IN_MILLISECONDS);
        m_GrellFireTimer = urand(1 * IN_MILLISECONDS, 3 * IN_MILLISECONDS);
        shielded = false;
    }

    void UpdateAI(const uint32 uiDiff) override
    {
        if (!UpdateVictim())
            return;

        if (m_GrellkinHealTimer < uiDiff)
        {
            if (Unit* pFriendlyTarget = LowestFriendly(me, 50.0f, 30))
            {
                if (TryCast(pFriendlyTarget, 665228))
                    m_GrellkinHealTimer = urand(9 * IN_MILLISECONDS, 11 * IN_MILLISECONDS);
            }
        }
        else
            m_GrellkinHealTimer -= uiDiff;

        if (m_GrellFireTimer < uiDiff)
        {
            if (Unit* pTarget = PlayerTarget())
            {
                if (TryCast(pTarget, 665227))
                    m_GrellFireTimer = urand(8 * IN_MILLISECONDS, 14 * IN_MILLISECONDS);
            }
        }
        else
            m_GrellFireTimer -= uiDiff;

        if (me->GetHealthPct() <= 50.0f && !shielded)
        {
            shielded = true;
            TryCast(me, 13874);
        }

        DoMeleeAttackIfReady();
    }
};

} // namespace

void AddSC_turtle_lower_karazhan_halls()
{
    new lower_instance_registration();
    new MoroesGossip();
    TurtleBoss::RegisterAI(61221, &LowerFactory<AraxxnaAI>);
    TurtleBoss::RegisterAI(9995203, &LowerFactory<EggAI>);
    TurtleBoss::RegisterAI(61222, &LowerFactory<BlackwaldAI>);
    TurtleBoss::RegisterAI(61204, &LowerFactory<ChampionAI>);
    TurtleBoss::RegisterAI(61203, &LowerFactory<ApprenticeAI>);
    TurtleBoss::RegisterAI(61223, &LowerFactory<HowlfangAI>);
    TurtleBoss::RegisterAI(61224, &LowerFactory<GrizikilAI>);
    TurtleBoss::RegisterAI(61225, &LowerFactory<MoroesAI>);
    TurtleBoss::RegisterAI(61211, &LowerFactory<shadowbane_gluttonAI>);
    TurtleBoss::RegisterAI(61210, &LowerFactory<phantom_cookAI>);
    TurtleBoss::RegisterAI(61191, &LowerFactory<shadowbane_alphaAI>);
    TurtleBoss::RegisterAI(61192, &LowerFactory<shadowbane_darkcasterAI>);
    TurtleBoss::RegisterAI(61194, &LowerFactory<shadowbane_ragefangAI>);
    TurtleBoss::RegisterAI(61202, &LowerFactory<haunted_blacksmithAI>);
    TurtleBoss::RegisterAI(61200, &LowerFactory<phantom_guardsmanAI>);
    TurtleBoss::RegisterAI(61201, &LowerFactory<haunted_stable_tenderAI>);
    TurtleBoss::RegisterAI(61198, &LowerFactory<shattercage_spearmanAI>);
    TurtleBoss::RegisterAI(61199, &LowerFactory<shattercage_magiskullAI>);
    TurtleBoss::RegisterAI(61206, &LowerFactory<skitterweb_crawlerAI>);
    TurtleBoss::RegisterAI(61207, &LowerFactory<skitterweb_darkfangAI>);
    TurtleBoss::RegisterAI(61208, &LowerFactory<skitterweb_venomfangAI>);
    TurtleBoss::RegisterAI(61209, &LowerFactory<skitterweb_leaperAI>);
    TurtleBoss::RegisterAI(61205, &LowerFactory<phantom_servantAI>);
    TurtleBoss::RegisterAI(61193, &LowerFactory<shadowbane_ambusherAI>);
    TurtleBoss::RegisterAI(61195, &LowerFactory<grellkin_shadow_weaverAI>);
    TurtleBoss::RegisterAI(61196, &LowerFactory<grellkin_primalistAI>);
    TurtleBoss::RegisterAI(61197, &LowerFactory<grellkin_channelerAI>);
}
