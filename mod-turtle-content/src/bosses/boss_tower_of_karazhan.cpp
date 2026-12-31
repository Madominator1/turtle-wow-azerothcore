// Tower source-port candidates; converted spell and auxiliary SmartAI
// dependencies are explicitly documented in REPORT.md.
#include "tower_of_karazhan.h"
#include "ScriptMgr.h"
#include "UnitScript.h"
#include "AllSpellScript.h"
#include "Spell.h"
#include "SpellScript.h"
#include "SpellScriptLoader.h"
#include "SpellAuraEffects.h"
#include <array>
#include <algorithm>
#include <utility>
#include <set>
#include "Map.h"

void AddSC_turtle_tower_of_karazhan_outland();

namespace
{
using namespace TurtleBoss;
using namespace TurtleTower;

enum : uint32
{
    NpcEcho = 61958,
    NpcInfernal = 59995,
    NpcBloodRaven = 59999,
    BlueMoon = 664703,          // 51080
    GuardianIre = 664731,       // 51109
    MedivhFury = 664732,       // 51110
    Gaze = 664733,             // 51111
    Pyroblast = 664734,        // 51112
    Flamestrike = 664735,      // 51113
    FrostNova = 664736,        // 51114
    ArcaneBlast = 664738,      // 51116
    Frostbolt = 664740,        // 51118
    Shadowbolt = 664743,       // 51122
    Shadowform = 664746,       // 51125
    Enrage = 8269
};

// boss_keeper_gnarlmoon.cpp and supplied creature_spells 619390.
struct GnarlmoonAI final : TurtleBossAI
{
    explicit GnarlmoonAI(Creature* c) : TurtleBossAI(c) {}
    bool first, second;
    uint32 deadOwls, boil, flock, siphon, shift, castingDelay;

    void Reset() override
    {
        first = second = false;
        deadOwls = 0;
        boil = urand(9000, 10000);
        flock = urand(14000, 15000);
        siphon = urand(5000, 6000);
        shift = urand(29000, 32000);
        castingDelay = 1200;
    }

    void JustEngagedWith(Unit*) override
    {
        auto players = AlivePlayers(me, 100.0f);
        uint32 count = 0;
        for (Player* p : players)
            me->AddAura(count++ > players.size() / 2 ? 664703 : 664704, p);
    }

    void BeginIntermission()
    {
        me->CastSpell(me, 664719, true);
        deadOwls = 0;
        struct Owl { uint32 entry; float x, y, z, o; };
        static constexpr Owl owls[] = {
            {59998,-11123.232f,-1849.593f,165.766f,5.375f},
            {59998,-11094.944f,-1827.316f,165.766f,5.375f},
            {59997,-11101.063f,-1877.609f,165.766f,2.194f},
            {59997,-11073.061f,-1855.183f,165.765f,2.194f}
        };
        for (auto const& owl : owls)
            if (Creature* add = me->SummonCreature(owl.entry, Position(owl.x,owl.y,owl.z,owl.o),
                                                  TEMPSUMMON_TIMED_OR_CORPSE_DESPAWN, 60000)) // CHECK-API: lifetime parameter type on target fork
                add->AI()->DoZoneInCombat(); // CHECK-API: original SetInCombatWithZone
    }

    void SummonedCreatureDies(Creature* add, Unit*) override // CHECK-API: target fork death notification
    {
        if (add->GetEntry() == 59997 || add->GetEntry() == 59998)
            if (++deadOwls >= 4)
                me->RemoveAurasDueToSpell(664719);
    }

    // Converted 664706 has no summon effect. The supplied conversion retains
    // raw EffectBasePoints=11 and MiscValue=59999: preserve count-- < 0.
    void SummonFlock()
    {
        int32 count = 11;
        for (Player* p : AlivePlayers(me, 100.0f))
        {
            if (count-- < 0)
                break;
            Position pos = p->GetRandomPoint(*p, 5.0f); // CHECK-API: Turtle random point geometry
            pos.SetOrientation(p->GetOrientation()); // CHECK-API: position setter
            if (Creature* raven = me->SummonCreature(59999, pos, TEMPSUMMON_TIMED_OR_CORPSE_DESPAWN, 30000)) // CHECK-API: lifetime parameter type on target fork
                raven->AI()->AttackStart(p);
        }
    }

    // Converted Lunar Shift already triggers 664862/664863 -> 664861,
    // including -100% threat and triggered 664708. Do not duplicate those
    // effects. Exact target/order semantics remain dependent on conversion.
    bool TryShift() { return TryCast(me, 664709); }

    // Turtle DoSpellsListCasts on creature_spells 619390: in list order, one
    // cast per pass, nothing while casting, a failed cast is retried next pass.
    void SpellPass(uint32 elapsed)
    {
        bool dontCast = false;
        auto ready = [&](uint32& timer)
        {
            if (timer > elapsed)
            {
                timer -= elapsed;
                return false;
            }
            timer = 0;
            return !dontCast && !me->IsNonMeleeSpellCast(false);
        };

        if (ready(boil) && TryCast(me, 664705))
        {
            dontCast = true;
            boil = urand(11000, 12000);
        }
        if (ready(flock) && TryCast(me, 664706))
        {
            SummonFlock();
            dontCast = true;
            flock = 35000;
        }
        if (ready(siphon))
            if (Unit* p = RandomTarget(664707))
                if (!p->HasAura(664707) && TryCast(p, 664707)) // cast flag 32: aura not present
                {
                    dontCast = true;
                    siphon = urand(6000, 13000);
                }
        if (ready(shift) && TryShift())
            shift = 27000;
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;
        if (!first && me->GetHealthPct() < 66.6f)
        {
            first = true;
            BeginIntermission();
            return;
        }
        if (!second && me->GetHealthPct() < 33.3f)
        {
            second = true;
            BeginIntermission();
            return;
        }
        // Turtle UpdateSpellsList: the list is only evaluated every 1.2 s.
        if (castingDelay >= 1200)
        {
            SpellPass(castingDelay);
            castingDelay = 0;
        }
        else
            castingDelay += diff;
        DoMeleeAttackIfReady();
    }
};

// boss_incantagos.cpp. Original summon rows 51178/51179 supplied separately.
// The imported spells are dummy effects: summon on completed self-hit, not
// at cast preparation. Keep SmartAI untouched for config-off fallback.
struct IncantagosAI final : TurtleBossAI
{
    explicit IncantagosAI(Creature* c) : TurtleBossAI(c) {}
    std::set<ObjectGuid> watchers;
    std::set<ObjectGuid> guardians;
    uint32 seeker,whelps,missiles,gaze,blizzard,disturbance,curse,phase;
    bool needWatchers=false;
    uint32 beam=0;
    ObjectGuid marked;

    void RemoveTracked(std::set<ObjectGuid>& group)
    {
        auto copy = group;
        group.clear();
        for (ObjectGuid const& guid : copy)
            if (Creature* add = ObjectAccessor::GetCreature(*me, guid))
                add->DespawnOrUnsummon();
    }

    void Reset() override
    {
        seeker = urand(45000,55000);
        whelps = urand(30000,35000);
        missiles = urand(8000,12000);
        gaze = 7000;
        blizzard = urand(14000,17000);
        disturbance = 30000;
        curse = 13000;
        phase = 0;
        beam = 0;
        marked.Clear();
        RemoveTracked(guardians);
    }

    void InitializeAI() override // CHECK-API: initial spawned-in-world callback
    {
        TurtleBossAI::InitializeAI();
        needWatchers = me->IsAlive();
    }

    void JustEngagedWith(Unit*) override { Talk(0); }
    void AffinityConsumed() { me->CastSpell(me,26662,true); Talk(4); }
    void JustReachedHome() override
    {
        RemoveTracked(watchers);
        SummonWatchers();
    }
    void JustDied(Unit*) override { RemoveTracked(watchers); }

    void UpdateCharges()
    {
        me->RemoveAurasDueToSpell(664760);
        if (watchers.empty())
        {
            Talk(1);
            phase = 1;
            return;
        }
        phase = 0;
        if (Aura* aura = me->AddAura(664760, me))
            aura->SetStackAmount(uint8(watchers.size())); // CHECK-API: actual cap and effect recalculation
    }

    void SummonWatchers()
    {
        static constexpr float offsets[4][2] = {{-20,0},{20,0},{0,20},{0,-20}};
        for (auto const& offset : offsets)
        {
            float x = me->GetPositionX()+offset[0], y = me->GetPositionY()+offset[1];
            if (Creature* add = me->SummonCreature(9995201, Position(x,y,me->GetPositionZ(),me->GetAngle(x,y)),
                                                   TEMPSUMMON_MANUAL_DESPAWN,HOUR*IN_MILLISECONDS)) // CHECK-API: lifetime parameter type on target fork
            {
                add->SetFacingToObject(me); // CHECK-API: facing and channel after initialization
                // Existing guardian SmartAI casts 664771 on spawn; do not duplicate the link.
                watchers.insert(add->GetGUID());
            }
        }
        UpdateCharges();
    }

    void SummonedCreatureDies(Creature* add, Unit*) override // CHECK-API: target fork death notification
    {
        if (add->GetEntry() == 9995201 && watchers.erase(add->GetGUID()))
        {
            add->DespawnOrUnsummon(10s);
            UpdateCharges();
        }
        guardians.erase(add->GetGUID());
    }

    void JustSummoned(Creature* add) override
    {
        TurtleBossAI::JustSummoned(add);
        if (add->GetEntry() >= 59982 && add->GetEntry() <= 59987)
        {
            Talk(3, add); // CHECK-API: Talk target and emote
            me->CastSpell(add, 664771, true);
        }
        else if (add->GetEntry() == 59989 || add->GetEntry() == 59955)
            guardians.insert(add->GetGUID());
    }

    void SpellHit(Unit* caster, SpellInfo const* spell) override // CHECK-API: converted dummy self-hit and cast completion
    {
        if (caster != me || !spell)
            return;
        if (spell->Id == 664762)
        {
            // Original effect 42, basePoints=0/baseDice=1, entry 59989.
            // Converted positioning/lifetime from SQL 983 row 28.
            Position pos(me->GetPositionX()+3.0f,me->GetPositionY(),me->GetPositionZ(),me->GetOrientation());
            me->SummonCreature(59989,pos,TEMPSUMMON_TIMED_OR_CORPSE_DESPAWN,60000); // CHECK-API: lifetime parameter type
        }
        else if (spell->Id == 664763)
        {
            // Original effect 42, basePoints=11/baseDice=1, entry 59955.
            // Converted radius/lifetime from SQL 983 row 30.
            for (uint32 i=0; i<12; ++i)
            {
                Position pos = me->GetRandomPoint(*me,8.0f); // CHECK-API: original EFFECT_SUMMON_GUARDIAN placement not supplied
                me->SummonCreature(59955,pos,TEMPSUMMON_TIMED_OR_CORPSE_DESPAWN,60000); // CHECK-API: lifetime parameter type
            }
        }
        else if (spell->Id == 664769)
        {
            static constexpr uint32 affinities[] = {59987,59986,59985,59984,59983,59982};
            Position pos = me->GetHomePosition();
            pos.SetOrientation(M_PI); // CHECK-API: position setter
            me->SummonCreature(affinities[urand(0,5)],pos,TEMPSUMMON_DEAD_DESPAWN,30000); // CHECK-API: lifetime parameter type
        }
    }

    bool Tick(uint32& timer,uint32 diff,uint32 spell,uint32 min,uint32 max,Unit* target)
    {
        if (timer <= diff)
        {
            if (TryCast(target,spell))
            {
                timer = min==max?min:urand(min,max);
                return true;
            }
        }
        else timer -= diff;
        return false;
    }

    void UpdateAI(uint32 diff) override
    {
        if (needWatchers)
        {
            needWatchers = false;
            SummonWatchers();
        }
        if (!UpdateVictim())
            return;
        // Five seconds after the mark the beam comes down where the marked one stands.
        if (beam)
        {
            if (beam > diff) { beam -= diff; return; }
            beam = 0;
            me->InterruptNonMeleeSpells(false);
            Unit* target = ObjectAccessor::GetUnit(*me, marked);
            if (target && target->IsAlive() && me->IsWithinDistInMap(target, 30.0f) && me->IsWithinLOSInMap(target))
                if (Creature* source = TriggerAt(target->GetPosition(), 12000))
                    if (SpellInfo const* info = sSpellMgr->GetSpellInfo(664766))
                    {
                        CustomSpellValues values;
                        if (TurtleScaledValues(source, info, values))
                            source->CastCustomSpell(664766, values, source, TRIGGERED_NONE);
                        else
                            source->CastSpell(source, 664766, false);
                    }
            return;
        }
        if (phase < 2 && me->GetHealthPct() < 40.0f)
        {
            Talk(2);
            phase = 2;
            return;
        }
        if (phase >= 1)
        {
            if (Tick(seeker,diff,664762,45000,55000,me)) return;
            if (Tick(whelps,diff,664763,30000,35000,me)) return;
            if (Tick(disturbance,diff,664769,30000,30000,me)) return;
            if (Tick(blizzard,diff,664764,14000,17000,blizzard<=diff?RandomTarget(664764,false):nullptr)) return;
        }
        if (phase >= 2)
            if (Tick(curse,diff,664770,13000,13000,me)) return;
        if (Tick(gaze,diff,664765,30000,35000,gaze<=diff?RandomTarget(664765,false):nullptr)) return;
        if (missiles<=diff)
        {
            Unit* tank=me->GetVictim();
            if (!urand(0,3) && me->IsWithinDistInMap(tank,30.0f) && me->IsWithinLOSInMap(tank))
            {
                if (TryCast(tank,665955))
                {
                    marked=tank->GetGUID();
                    beam=5000;
                    missiles=urand(8000,12000);
                    return;
                }
            }
            else if (TryCast(tank,664768))
            {
                missiles=urand(8000,12000);
                return;
            }
        }
        else missiles-=diff;
        DoMeleeAttackIfReady();
    }
};

// Affinity delay is independent of combat, on the summoned entity.
struct LeyAffinityAI final : TurtleBossAI
{
    explicit LeyAffinityAI(Creature* c) : TurtleBossAI(c) {}
    uint32 timer=15000;
    bool consumed=false;
    ObjectGuid summoner;
    void IsSummonedBy(WorldObject* owner) override // CHECK-API: actual fork callback
    {
        if (owner)
            summoner=owner->GetGUID();
    }
    void Reset() override
    {
        me->SetCombatMovement(false);
        me->SetReactState(REACT_PASSIVE);
    }
    void AttackStart(Unit*) override {}
    void MoveInLineOfSight(Unit*) override {}
    void UpdateAI(uint32 diff) override
    {
        if (consumed || !me->IsAlive()) return;
        if (timer>diff) { timer-=diff; return; }
        consumed=true;
        if (Creature* owner=ObjectAccessor::GetCreature(*me,summoner))
        {
            if (auto* ai=dynamic_cast<IncantagosAI*>(owner->AI())) // CHECK-API: RTTI and summoner lifetime
                ai->AffinityConsumed();
        }
        // Source sends only a visual SpellGo for 1449; intentionally do not
        // cast 1449 (would execute damage). Visual packet equivalence unresolved.
        me->KillSelf(); // CHECK-API
    }
};

// boss_anomalus.cpp:41–112; exact continuous cooldown multiplier.
// The unconverted 51099 row establishes endpoints, not the falloff equation.
// Exact source curve is handled by the SQL-bound Arcane Bomb scripts below.
struct AnomalusAI final : TurtleBossAI
{
    explicit AnomalusAI(Creature* c) : TurtleBossAI(c) {}
    uint32 overload, unstable, prison;
    void Reset() override
    {
        overload = 7500;
        unstable = 14000;
        prison = 3000;
    }
    float Multiplier() const
    {
        return std::max(30.0f,me->GetHealthPct())/100.0f;
    }
    bool SelectAndCast(uint32 spell)
    {
        std::vector<Unit*> victims;
        for (ThreatReference const* ref : me->GetThreatMgr().GetSortedThreatList())
            victims.push_back(ref->GetVictim());
        for (Unit* u : victims)
            if (u)
                if (u->IsPlayer() && u!=me->GetVictim() &&
                    !u->HasAura(664723) && !u->HasAura(664724) && !u->HasAura(664730))
                    if (TryCast(u,spell))
                        return true;
        return false;
    }
    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim()) return;
        if (overload<=diff)
        {
            if (SelectAndCast(664723)) overload=uint32(15000.0f*Multiplier());
        }
        else overload-=diff;
        if (unstable<=diff)
        {
            if (SelectAndCast(664725)) unstable=uint32(24000.0f*Multiplier());
        }
        else unstable-=diff;
        if (prison<=diff)
        {
            if (SelectAndCast(664730)) prison=uint32(9000.0f*Multiplier());
        }
        else prison-=diff;
        DoMeleeAttackIfReady();
    }
};

struct UnstableZoneAI final : TurtleBossAI
{
    explicit UnstableZoneAI(Creature* c) : TurtleBossAI(c) {}
    uint32 lifetime=8000;
    bool expired=false;
    void InitializeAI() override // CHECK-API: initialization after creature enters map
    {
        TurtleBossAI::InitializeAI();
        me->CastSpell(me,664726,true);
    }
    void Reset() override
    {
        me->SetCombatMovement(false);
        me->SetReactState(REACT_PASSIVE);
    }
    void AttackStart(Unit*) override {}
    void MoveInLineOfSight(Unit*) override {}
    void DamageTaken(Unit* attacker,uint32& damage,DamageEffectType,SpellSchoolMask) override
    {
        if (attacker!=me) damage=0;
    }
    void UpdateAI(uint32 diff) override
    {
        if (expired) return;
        if (lifetime>diff) { lifetime-=diff; return; }
        expired=true;
        me->KillSelf(); // CHECK-API: JustDied callback and self-kill semantics
    }
    void JustDied(Unit*) override
    {
        if (Player* p=me->SelectNearestPlayer(8.0f)) // CHECK-API: source nearest-player filter
        {
            me->CastSpell(p,664727,true);
            return;
        }
        for (Player* p:AlivePlayers(me,200.0f))
            me->CastSpell(p,664727,true);
    }
};

// boss_kings_council.cpp:71–514. Source uses one-second condition retries
// and non-triggered DoCastSpellIfCan; no forced cast interruption added.
struct CouncilAI : TurtleBossAI
{
    explicit CouncilAI(Creature* c) : TurtleBossAI(c) {}
    Creature* Nearest(uint32 entry,float range,bool alive=true)
    {
        return me->FindNearestCreature(entry,range,alive); // CHECK-API: dead search includes corpses
    }
    bool OnlyPiece()
    {
        for (uint32 entry:{59971u,59968u,59970u})
        {
            std::list<Creature*> pieces;
            GetCreatureListWithEntryInGrid(pieces,me,entry,100.0f); // CHECK-API: exclude self; source grid semantics
            for (Creature* piece:pieces)
                if (piece!=me && piece->IsAlive())
                    return false;
        }
        return true;
    }
    void JustDied(Unit*) override
    {
        if (Creature* king=Nearest(59967,100.0f))
            king->CastSpell(king,664813,false);
    }
    void Episcopacy()
    {
        if (!me->HasAura(664803) && OnlyPiece()) me->CastSpell(me,664803,true);
    }
};
struct BishopAI final : CouncilAI
{
    explicit BishopAI(Creature* c):CouncilAI(c){}
    uint32 heal,volley,redemption,silence;
    ObjectGuid redemptionTarget;
    void Reset() override
    {
        heal=12000; volley=15000; redemption=30000; silence=14000;
        redemptionTarget.Clear(); // CHECK-API
    }
    void SpellHit(Unit* caster,SpellInfo const* spell) override // CHECK-API: converted dummy self-hit
    {
        // Converted Redemption is self dummy. Preserve the target chosen by
        // the source before cast; perform existing SQL's respawn only on hit.
        if (caster==me && spell && spell->Id==664801)
        {
            if (Creature* pawn=ObjectAccessor::GetCreature(*me,redemptionTarget))
                if (!pawn->IsAlive())
                    pawn->Respawn(); // CHECK-API: source JUST_ALIVED differs from Respawn
            redemptionTarget.Clear(); // CHECK-API
        }
    }
    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim()) return;
        if (heal<=diff)
        {
            heal=1000;
            std::list<Creature*> pawns;
            GetCreatureListWithEntryInGrid(pawns,me,59972,40.0f); // CHECK-API: original grid ordering
            for (Creature* pawn:pawns)
                if (pawn->GetHealthPct()<75.0f && TryCast(pawn,664799))
                { heal=12000; return; }
        }
        else heal-=diff;
        if (volley<=diff)
        {
            if (TryCast(me->GetVictim(),664800)) { volley=15000; return; }
        }
        else volley-=diff;
        if (redemption<=diff)
        {
            redemption=1000;
            if (Nearest(59968,100.0f,false))
                if (Creature* pawn=Nearest(59972,40.0f,false))
                {
                    redemptionTarget=pawn->GetGUID();
                    if (TryCast(me,664801)) { redemption=30000; return; }
                    redemptionTarget.Clear(); // CHECK-API
                }
        }
        else redemption-=diff;
        if (silence<=diff)
        {
            silence=1000;
            if (Nearest(59970,100.0f,false))
            {
                Unit* p=SelectTarget(SelectTargetMethod::Random,0,[this](Unit* u)
                {
                    if (!u || !u->IsPlayer() || u->getPowerType()!=POWER_MANA) return false;
                    auto const* info=sSpellMgr->GetSpellInfo(664802);
                    return !info || me->IsWithinCombatRange(u,info->GetMaxRange(false));
                }); // CHECK-API: original target predicate
                if (TryCast(p,664802)) { silence=14000; return; }
            }
        }
        else silence-=diff;
        if (me->IsNonMeleeSpellCast(false)) return; // CHECK-API
        Episcopacy();
        me->CastSpell(me->GetVictim(),me->GetExactDist(me->GetVictim())<10.0f?664797:664798,false); // CHECK-API: center distance
        DoMeleeAttackIfReady();
    }
};

struct RookAI final : CouncilAI
{
    explicit RookAI(Creature* c):CouncilAI(c){}
    uint32 bash,advance,fortify,siege;
    void Reset() override { bash=11000; advance=20000; fortify=35000; siege=25000; }
    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim()) return;
        if (bash<=diff)
        {
            if (TryCast(me->GetVictim(),664804)) {bash=OnlyPiece()?5500:11000;return;}
        }
        else bash-=diff;
        if (advance<=diff)
        {
            advance=1000;
            // Source deliberately uses SILENCE spell for the selection filter.
            Unit* p=SelectTarget(SelectTargetMethod::Random,0,[this](Unit* u)
            {
                if (!u || !u->IsPlayer() || me->IsWithinMeleeRange(u)) return false;
                auto const* info=sSpellMgr->GetSpellInfo(664802);
                return !info || me->IsWithinCombatRange(u,info->GetMaxRange(false));
            }); // CHECK-API: source target predicate
            if (TryCast(p,664805)) {advance=OnlyPiece()?10000:20000;return;}
        }
        else advance-=diff;
        if (fortify<=diff)
        {
            fortify=1000;
            if (Nearest(59971,100.0f,false) && TryCast(me,664806)) {fortify=35000;return;}
        }
        else fortify-=diff;
        if (siege<=diff)
        {
            siege=1000;
            if (Nearest(59968,100.0f,false) && TryCast(me,664807)) {siege=OnlyPiece()?12500:25000;return;}
        }
        else siege-=diff;
        Episcopacy();
        DoMeleeAttackIfReady();
    }
};

struct KnightAI final : CouncilAI
{
    explicit KnightAI(Creature* c):CouncilAI(c){}
    uint32 cleave,trample,horsemen;
    void Reset() override
    {
        me->CastSpell(me,664808,true);
        cleave=1300; trample=11000; horsemen=urand(20000,30000);
    }
    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim()) return;
        if (trample<=diff)
        {
            trample=1000;
            if (Nearest(59970,100.0f,false) && TryCast(me->GetVictim(),664810)) {trample=11000;return;}
        }
        else trample-=diff;
        if (horsemen<=diff)
        {
            horsemen=1000;
            if (Nearest(59971,100.0f,false) && TryCast(me,664811))
            {
                bool alone=OnlyPiece();
                horsemen=alone?urand(10000,15000):urand(20000,30000);
                for (uint32 i=0;i<(alone?3u:1u);++i)
                    me->SummonCreature(59969,Position(me->GetPositionX(),me->GetPositionY(),me->GetPositionZ(),me->GetOrientation()),
                                       TEMPSUMMON_TIMED_OR_CORPSE_DESPAWN,30000); // CHECK-API: lifetime parameter type
                return;
            }
        }
        else horsemen-=diff;
        if (cleave<=diff)
        {
            if (TryCast(me->GetVictim(),664809)) {cleave=1300;return;}
        }
        else cleave-=diff;
        Episcopacy();
        DoMeleeAttackIfReady();
    }
};

struct KingAI final : CouncilAI
{
    explicit KingAI(Creature* c):CouncilAI(c){}
    uint32 zone,pawn,curse,look;
    ObjectGuid queen;
    void Reset() override { zone=19000;look=1000;pawn=urand(15000,18000);curse=urand(42500,51500); }
    void DismissQueen()
    {
        if (Creature* lady=ObjectAccessor::GetCreature(*me,queen))
        {
            if (auto* ai=dynamic_cast<TurtleBossAI*>(lady->AI()))
                ai->summons.DespawnAll(); // her images leave with her
            lady->DespawnOrUnsummon();
        }
        queen.Clear();
    }
    void EnterEvadeMode(EvadeReason why) override
    {
        DismissQueen();
        CouncilAI::EnterEvadeMode(why);
    }
    void JustDied(Unit*) override { DismissQueen(); }
    uint32 LivingPieces()
    {
        uint32 count=0;
        for (uint32 entry:{59971u,59968u,59970u})
            if (Nearest(entry,100.0f))
                ++count;
        return count;
    }
    void JustSummoned(Creature* add) override
    {
        TurtleBossAI::JustSummoned(add);
        if (add->GetEntry()!=59953) return;
        queen=add->GetGUID();
        add->CastSpell(add,664812,true);
        add->AI()->DoZoneInCombat();
    }
    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim()) return;
        // The Queen's charm takes players out of the fight: they come back.
        if (look<=diff) {look=1000;DoZoneInCombat();}
        else look-=diff;
        if (zone<=diff)
        {
            zone=1000;
            if (TryCast(RandomTarget(0,false),665961)) {zone=urand(20000,25000);return;}
        }
        else zone-=diff;
        if (pawn<=diff)
        {
            if (TryCast(me,664814)) {pawn=12000;return;}
        }
        else pawn-=diff;
        if (curse<=diff)
        {
            if (TryCast(me->GetVictim(),664815)) {curse=48000;return;}
        }
        else curse-=diff;
        // The Queen comes when the first piece falls.
        if (queen.IsEmpty() && LivingPieces()<3)
            me->SummonCreature(59953,Position(-11071.0f,-1893.0f,220.8f,5.4f),TEMPSUMMON_MANUAL_DESPAWN);
        if (me->HasAura(664812) && OnlyPiece()) me->RemoveAurasDueToSpell(664812);
        DoMeleeAttackIfReady();
    }
};

// King Void Zone: Turtle aura 28874 casts 28865 every second for 3960-4840.
// The 3.3.5 creature casts it every 2.5 s with the lowered 900-1100 damage.
struct KingVoidZoneAI final : TurtleBossAI
{
    explicit KingVoidZoneAI(Creature* c):TurtleBossAI(c){}
    uint32 pulse=1000;
    void Reset() override
    {
        me->SetCombatMovement(false);
        me->SetReactState(REACT_PASSIVE);
        // Otherwise spell_gen_consumption takes the damage of the summon spell.
        me->SetUInt32Value(UNIT_CREATED_BY_SPELL,0);
    }
    void AttackStart(Unit*) override {}
    void MoveInLineOfSight(Unit*) override {}
    void UpdateAI(uint32 diff) override
    {
        if (pulse>diff) {pulse-=diff;return;}
        pulse=1000;
        // The spell keeps its own die of about +-125 (level scaling) around this value.
        CustomSpellValues values;
        values.AddSpellMod(SPELLVALUE_BASE_POINT0,BasePointsFor(me,28865,EFFECT_0,float(urand(4085,4715))));
        TryCastCustom(me,28865,values,true);
    }
};

// boss_sanv_tasdal.cpp:83–324. The imported spell effects remain active;
// their original self-attributed damage and target metadata need verification.
struct SanvAI final : TurtleBossAI
{
    explicit SanvAI(Creature* c):TurtleBossAI(c){}
    uint32 phase,entangle,banish,curse,bolt,hatred,feedback;
    std::set<ObjectGuid> portals;
    void Reset() override
    {
        phase=0;entangle=1300;banish=1800;curse=5800;bolt=1500;hatred=6000;feedback=55000;
        for (ObjectGuid const& guid:portals)
            if (Creature* p=ObjectAccessor::GetCreature(*me,guid)) p->DespawnOrUnsummon();
        portals.clear();
        // Reset also removes source guardians. Only summons produced by this
        // AI are tracked; AC's guardian ownership needs separate verification.
        summons.DespawnAll();
    }
    void SummonPortals()
    {
        static float const pos[3][4]={{-6477.459f,-2749.203f,22.861f,0.6f},
            {-6434.794f,-2688.485f,16.567f,5.8f},{-6405.194f,-2729.056f,16.544f,1.5f}};
        for (auto const& p:pos)
            if (Creature* portal=me->SummonCreature(59973,Position(p[0],p[1],p[2],p[3]),TEMPSUMMON_DEAD_DESPAWN,30000)) // CHECK-API: lifetime parameter type
                portals.insert(portal->GetGUID());
    }
    bool Tick(uint32& timer,uint32 diff,uint32 spell,uint32 repeat,bool random)
    {
        if (timer<=diff)
        {
            if (TryCast(random?RandomTarget(spell,false,true):me,spell))
            {timer=repeat;return true;}
        }
        else timer-=diff;
        return false;
    }
    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim()) return;
        if (phase<1 && me->GetHealthPct()<80.0f) {phase=1;SummonPortals();return;}
        if (phase<2 && me->GetHealthPct()<40.0f)
        {
            phase=2;hatred=55000;feedback=64000;
            me->InterruptNonMeleeSpells(false);
            me->CastSpell(me,664793,false);
            return;
        }
        if (phase<3 && me->GetHealthPct()<20.0f)
        {
            phase=3;
            me->CastSpell(me,664791,true);
            me->CastSpell(me,664790,true);
            return;
        }
        if (phase!=1)
        {
            if (Tick(entangle,diff,664778,6500,true)) return;
            if (Tick(banish,diff,664779,11000,true)) return;
            if (Tick(curse,diff,664780,15000,false)) return;
            if (Tick(bolt,diff,664782,5500,true)) return;
        }
        if (phase>0)
        {
            if (hatred<=diff)
            {
                if (TryCast(me,664788))
                {hatred=phase==1?8500:urand(30000,37000);return;}
            }
            else hatred-=diff;
        }
        if (phase>1)
            if (Tick(feedback,diff,664789,45000,false)) return;
        DoMeleeAttackIfReady();
    }
};

struct RiftPortalAI final : TurtleBossAI
{
    explicit RiftPortalAI(Creature* c):TurtleBossAI(c){}
    uint32 lost,guard;
    void Reset() override
    {
        lost=7000;guard=urand(30000,50000);
        me->SetCombatMovement(false);
    }
    void AttackStart(Unit*) override {}
    void SummonRiftAdd(uint32 entry)
    {
        if (Creature* add=me->SummonCreature(entry,Position(me->GetPositionX(),me->GetPositionY(),me->GetPositionZ(),me->GetOrientation()),
                                             TEMPSUMMON_TIMED_OR_CORPSE_DESPAWN,30000)) // CHECK-API: lifetime parameter type
        {
            Player* closest=nullptr;
            for (Player* p:AlivePlayers(add,50.0f))
                if (add->IsHostileTo(p) && (!closest || add->GetExactDist(p)<add->GetExactDist(closest))) // CHECK-API: nearest hostile player distance
                    closest=p;
            if (closest) add->AI()->AttackStart(closest);
        }
    }
    void UpdateAI(uint32 diff) override
    {
        if (lost<=diff)
        {
            uint32 roll=urand(0,9);
            SummonRiftAdd(roll==0?59979:roll==1?59978:59975);
            lost=7000;
        }
        else lost-=diff;
        if (guard<=diff)
        {
            SummonRiftAdd(urand(0,1)==0?59977:59976);
            guard=urand(30000,50000);
        }
        else guard-=diff;
        // Source does not attack or melee.
    }
};

// boss_kruul.cpp:65–201. Mark spell's converted effect targets an AoE;
// applying its aura to the selected threat entries avoids an extra AoE cast.
struct KruulAI final : TurtleBossAI
{
    explicit KruulAI(Creature* c):TurtleBossAI(c){}
    bool enraged;
    uint32 strikes,mark,nether,volley;
    void Reset() override {enraged=false;strikes=2000;mark=28000;nether=23000;volley=7000;me->SetCombatMovement(true);}
    void JustEngagedWith(Unit*) override {Talk(0);}
    void CastMark()
    {
        std::vector<Player*> players;
        for (ThreatReference const* ref:me->GetThreatMgr().GetSortedThreatList())
            if (Unit* u=ref->GetVictim())
                if (Player* p=u->ToPlayer())
                    if (p->getPowerType()==POWER_MANA)
                        players.push_back(p);
        uint32 count=0;
        while (!players.empty() && count++<3)
        {
            auto itr=players.begin()+urand(0,uint32(players.size()-1));
            me->AddAura(664752,*itr); // CHECK-API: direct aura application substitutes converted area spell cast
            players.erase(itr);
        }
    }
    void JustSummoned(Creature* add) override
    {
        TurtleBossAI::JustSummoned(add);
        if (add->GetEntry()==59990)
            add->CastSpell(add,22707,true);
        // 51167 -> 664753 is already cast by imported Infernal SmartAI.
    }
    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim()) return;
        if (enraged)
        {
            if (volley<=diff)
            {
                if (TryCast(me->GetVictim(),664758)) {volley=5000;return;}
            }
            else volley-=diff;
            if (mark<=diff) {CastMark();mark=15000;} else mark-=diff;
            if (nether<=diff)
            {
                if (TryCast(RandomTarget(664754,true,true),664754)) nether=15000;
            }
            else nether-=diff;
        }
        else
        {
            if (me->GetHealthPct()<25.0f && TryCast(me,664756))
            {
                enraged=true;
                Talk(1);
                // From here on he stands still, and two more infernals fall.
                me->SetCombatMovement(false);
                me->GetMotionMaster()->MoveIdle();
                me->StopMoving();
                for (uint32 i=0;i<2;++i)
                    TryCast(RandomTarget(0,false,true),664754,true);
                return;
            }
            if (mark<=diff) {CastMark();mark=30000;} else mark-=diff;
            if (nether<=diff)
            {
                if (TryCast(me->GetVictim(),664754)) nether=25000;
            }
            else nether-=diff;
        }
        if (strikes<=diff)
        {
            if (TryCast(me->GetVictim(),664750))
            {
                // Original zero damage swing display; this overload is in AC master.
                me->SendAttackStateUpdate(HITINFO_AFFECTS_VICTIM,me->GetVictim(),0,SPELL_SCHOOL_MASK_NORMAL,0,0,0,VICTIMSTATE_HIT,0); // CHECK-API: client packet parity
                strikes=4000;
            }
        }
        else strikes-=diff;
        // No ordinary melee; Turtle commented out DoMeleeAttackIfReady.
    }
};

// The Echo casts his spells in a fixed order. Doom of Medivh and Corruption of
// Medivh run beside them. Order and timers: Thorsten42's work on combat logs.
struct EchoAI final : HallsAI
{
    explicit EchoAI(Creature* creature) : HallsAI(creature) {}

    bool phase2, phase3, phase4;
    uint32 nextSpell, shadowTimer, doomTimer, corruptionTimer, spreadTimer;
    ObjectGuid corrupted;

    void Reset() override
    {
        phase2 = phase3 = phase4 = false;
        nextSpell = 0;
        shadowTimer = 18000;
        doomTimer = urand(6500, 16000);
        corruptionTimer = urand(25000, 28000);
        spreadTimer = 0;
        corrupted.Clear();
    }

    // Turtle checks the interrupt EFFECT on every incoming spell hit,
    // not a successful interrupt event, not a fixed whitelist or a timer.
    void SpellHit(Unit* /*caster*/, SpellInfo const* spell) override
    {
        if (!spell || !spell->HasEffect(SPELL_EFFECT_INTERRUPT_CAST))
            return;
        InterruptPunished();
    }

    void InterruptPunished()
    {
        me->CastSpell(me, GuardianIre, true);
        if (Aura* ire = me->GetAura(GuardianIre))
            if (ire->GetStackAmount() >= 4)
                me->CastSpell(me, MedivhFury, true);
    }

    void SummonInfernal()
    {
        me->SummonCreature(NpcInfernal, me->GetPosition(), TEMPSUMMON_TIMED_OR_CORPSE_DESPAWN, 30000);
    }

    void JustSummoned(Creature* add) override
    {
        HallsAI::JustSummoned(add);
        if (add->IsAIEnabled)
            add->AI()->DoZoneInCombat();
    }

    // Every 21 seconds one more stack on the whole raid; the fifth tears it apart.
    void DoomOfMedivh()
    {
        std::vector<Player*> doomed;
        for (Player* player : AlivePlayers(me, 100.0f))
        {
            if (player->IsGameMaster())
                continue;
            me->CastSpell(player, SpellDoomOfMedivh, true);
            if (Aura* doom = player->GetAura(SpellDoomOfMedivh))
                if (doom->GetStackAmount() >= 5)
                    doomed.push_back(player);
        }
        for (Player* player : doomed)
        {
            player->RemoveAurasDueToSpell(SpellDoomOfMedivh);
            me->CastSpell(player, SpellDoomDispelled, true);
            if (Creature* doom = me->SummonCreature(NpcLingeringDoom, player->GetPosition(), TEMPSUMMON_TIMED_OR_CORPSE_DESPAWN, 30000))
                doom->CastSpell(doom, SpellDoomBlast, true);
        }
    }

    // It leaps over to those who stand close after six seconds (distance estimated).
    void SpreadCorruption()
    {
        Player* source = ObjectAccessor::GetPlayer(*me, corrupted);
        if (!source || !source->IsAlive() || !source->HasAura(SpellCorruption))
            return;
        for (Player* player : AlivePlayers(me, 200.0f))
            if (player != source && !player->IsGameMaster() && player->IsWithinDistInMap(source, 8.0f) && !player->HasAura(SpellCorruption))
                me->CastSpell(player, SpellCorruption, true);
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        if (Ready(doomTimer, diff))
        {
            doomTimer = 21000;
            DoomOfMedivh();
        }
        if (Ready(corruptionTimer, diff))
            if (Unit* target = RandomPlayer())
            {
                me->CastSpell(target, SpellCorruption, true);
                corrupted = target->GetGUID();
                corruptionTimer = urand(24500, 26700);
                spreadTimer = 6000;
            }
        if (spreadTimer && Ready(spreadTimer, diff))
            SpreadCorruption();

        bool const shadowform = me->HasAura(Shadowform);
        if (shadowform)
            Ready(shadowTimer, diff);

        if (me->HasUnitState(UNIT_STATE_CASTING))
            return;

        if (!phase2 && me->GetHealthPct() < 80.0f)
        {
            phase2 = true;
            SummonInfernal();
            return;
        }
        if (!phase3 && me->GetHealthPct() < 50.0f)
        {
            phase3 = true;
            me->CastSpell(me, Shadowform, true);
            SummonInfernal();
            return;
        }
        if (!phase4 && me->GetHealthPct() < 20.0f)
        {
            phase4 = true;
            me->CastSpell(me, Enrage, true);
            me->CastSpell(me, MedivhFury, true);
            SummonInfernal();
            return;
        }

        if (shadowform && !shadowTimer && TryCast(me->GetVictim(), Shadowbolt))
        {
            shadowTimer = 20000; // estimated
            return;
        }

        // Always the same order, one spell after the other.
        static constexpr std::array<uint32, 6> spells{Pyroblast, FrostNova, ArcaneBlast, Gaze, Flamestrike, Frostbolt};
        uint32 const spellId = spells[nextSpell];
        Unit* target = me->GetVictim();
        // Area spells around himself: AC refuses them on a victim out of "self" range.
        if (spellId == FrostNova || spellId == Gaze)
            target = me;
        else if (spellId != ArcaneBlast)
            if (Unit* other = RandomTarget(spellId, true, true))
                target = other;
        if (TryCast(target, spellId))
        {
            nextSpell = (nextSpell + 1) % spells.size();
            return;
        }

        DoMeleeAttackIfReady();
    }
};

// Medivh is immune to interrupts in both games. Turtle Kick, Pummel and Shield
// Bash also deal damage, so they still land and SpellHit starts Guardian's Ire.
// In 3.3.5 Kick and Pummel are a lone interrupt effect: the whole spell is
// refused and SpellHit is never called. Counterspell is refused in both games
// (its mechanic is on the spell itself).
class EchoInterruptWatcher final : public AllSpellScript
{
public:
    EchoInterruptWatcher() : AllSpellScript("turtle_echo_interrupt_watcher", {ALLSPELLHOOK_ON_CAST}) {}

    void OnSpellCast(Spell* spell, Unit* caster, SpellInfo const* info, bool /*skipCheck*/) override
    {
        if (!spell || !caster || !info || caster->GetMapId() != MapTower ||
            !info->HasEffect(SPELL_EFFECT_INTERRUPT_CAST) || info->Mechanic == MECHANIC_INTERRUPT)
            return;
        Unit* target = spell->m_targets.GetUnitTarget();
        Creature* echo = target ? target->ToCreature() : nullptr;
        if (!echo || echo->GetEntry() != NpcEcho || !echo->IsAlive() || !echo->IsInCombat())
            return;
        auto* ai = dynamic_cast<EchoAI*>(echo->AI());
        // Not fully refused: the normal SpellHit already does it.
        if (!ai || !echo->IsImmunedToSpell(info, spell))
            return;
        // A missed, dodged or parried kick does not count, as on Turtle.
        if (info->DmgClass == SPELL_DAMAGE_CLASS_MELEE &&
            caster->MeleeSpellHitResult(echo, info) != SPELL_MISS_NONE)
            return;
        ai->InterruptPunished();
    }
};

CreatureAI* EchoFactory(Creature* creature)
{
    if (creature->GetMapId() != MapTower)
        return nullptr;
    return new EchoAI(creature);
}

// Module-only spell hooks for the converted IDs. Load() leaves the installed
// spell/SmartAI fallback intact when the boss-script switch is off.
bool TowerSpellEnabled(Unit const* unit)
{
    return TurtleTowerScriptsEnabled() && unit && unit->GetMapId()==MapTower;
}

// Original 51099: spell_special.cpp:69-86, exact float expression.
// AC calculates school damage in LAUNCH_TARGET, before its default handler.
class spell_kit01_arcane_bomb final : public SpellScript
{
    PrepareSpellScript(spell_kit01_arcane_bomb);
    bool Load() override { return TowerSpellEnabled(GetCaster()); }
    void Targets(std::list<WorldObject*>& targets)
    {
        // CHECK-API: native B15 selects enemies of the *player* caster in AC.
        // The installed ring conditions selected living players. Preserve
        // that target population, not enemy-of-player selection.
        targets.clear();
        Unit* origin=GetCaster();
        if (!origin) return;
        float radius=GetSpellInfo()->Effects[EFFECT_0].CalcRadius(origin); // CHECK-API: converted radius index 22
        for (auto const& ref:origin->GetMap()->GetPlayers())
            if (Player* player=ref.GetSource())
                if (player!=origin && player->IsAlive() && origin->GetExactDist(player)<=radius)
                    targets.push_back(player);
    }
    void Calculate(SpellEffIndex eff)
    {
        Unit* target=GetHitUnit(); // CHECK-API: launch-target context, not hit phase
        Unit* caster=GetCaster();
        if (!target || !caster) return;
        if (caster==target)
        {
            PreventHitDefaultEffect(eff);
            return;
        }
        float const distance=caster->GetExactDist(target); // CHECK-API: 3D center, no combat reach
        float const damage=float(GetEffectValue())+
            std::max(0.0f,std::min(7000.0f,7000.0f-(distance-1.0f)*6900.0f/99.0f));
        SetEffectValue(int32(damage)); // CHECK-API: integer boundary before native bonuses/resist
    }
    void Register() override
    {
        OnObjectAreaTargetSelect += SpellObjectAreaTargetSelectFn(spell_kit01_arcane_bomb::Targets,EFFECT_0,TARGET_UNIT_SRC_AREA_ENEMY);
        OnEffectLaunchTarget += SpellEffectFn(spell_kit01_arcane_bomb::Calculate,EFFECT_0,SPELL_EFFECT_SCHOOL_DAMAGE);
    }
};

class spell_kit01_arcane_overload final : public AuraScript
{
    PrepareAuraScript(spell_kit01_arcane_overload);
    bool Load() override { return TowerSpellEnabled(GetUnitOwner()); }
    void Removed(AuraEffect const*, AuraEffectHandleModes)
    {
        Unit* target=GetTarget();
        if (!TowerSpellEnabled(target)) return;
        // Existing -664723 -> 664724 link supplies Dampening once; do not
        // cast it a second time. Ring scripts suppress all 20 ring damages.
        target->CastSpell(target,664722,TRIGGERED_FULL_MASK,nullptr,nullptr,GetCasterGUID()); // CHECK-API: original attribution and linked-aura removal order
    }
    void Register() override
    {
        AfterEffectRemove += AuraEffectRemoveFn(spell_kit01_arcane_overload::Removed,EFFECT_0,SPELL_AURA_MOD_DAMAGE_PERCENT_DONE,AURA_EFFECT_HANDLE_REAL); // CHECK-API: single callback per final removal
    }
};

class spell_kit01_arcane_ring_fallback final : public SpellScript
{
    PrepareSpellScript(spell_kit01_arcane_ring_fallback);
    bool Load() override { return TowerSpellEnabled(GetCaster()); }
    void Targets(std::list<WorldObject*>& targets) { targets.clear(); }
    void NoDamage(SpellEffIndex eff) { PreventHitDefaultEffect(eff); }
    void Register() override
    {
        // All ring records use B7. Keep the links, but leave no damage
        // targets in exact-script mode. With BossScripts=0 Load() is false.
        OnObjectAreaTargetSelect += SpellObjectAreaTargetSelectFn(spell_kit01_arcane_ring_fallback::Targets,EFFECT_0,TARGET_UNIT_SRC_AREA_ENTRY); // CHECK-API: no fallback implicit target after list clear
        OnEffectLaunchTarget += SpellEffectFn(spell_kit01_arcane_ring_fallback::NoDamage,EFFECT_0,SPELL_EFFECT_SCHOOL_DAMAGE); // CHECK-API: also suppress any implicit fallback target
    }
};

// 51203 / 51205: source self-attributed, raw DOT damage, one operation
// per effect; suppress AC's converted school damage at launch first.
class spell_kit01_sanv_damage final : public SpellScript
{
    PrepareSpellScript(spell_kit01_sanv_damage);
    bool Load() override { return TowerSpellEnabled(GetCaster()); }
    void NoNativeDamage(SpellEffIndex eff) { PreventHitDefaultEffect(eff); }
    void Damage(SpellEffIndex)
    {
        Unit* target=GetHitUnit();
        if (!target || target==GetCaster()) return;
        bool hatred=GetSpellInfo()->Id==664787;
        if ((hatred && target->GetEntry()==59974) || (!hatred && target->HasAura(664780))) return;
        Unit::DealDamage(target,target,hatred?6000u:12000u,nullptr,DOT,
            hatred?SPELL_SCHOOL_MASK_FIRE:SPELL_SCHOOL_MASK_ARCANE,GetSpellInfo(),false); // CHECK-API: source extra DealDamage flags and execution/miss order
    }
    void Register() override
    {
        OnEffectLaunchTarget += SpellEffectFn(spell_kit01_sanv_damage::NoNativeDamage,EFFECT_0,SPELL_EFFECT_SCHOOL_DAMAGE);
        OnEffectLaunchTarget += SpellEffectFn(spell_kit01_sanv_damage::NoNativeDamage,EFFECT_1,SPELL_EFFECT_SCHOOL_DAMAGE);
        OnEffectHitTarget += SpellEffectFn(spell_kit01_sanv_damage::Damage,EFFECT_0,SPELL_EFFECT_SCHOOL_DAMAGE);
        OnEffectHitTarget += SpellEffectFn(spell_kit01_sanv_damage::Damage,EFFECT_1,SPELL_EFFECT_SCHOOL_DAMAGE);
    }
};

// 51084 on a Red Moon player (shadow immunity): Turtle still applies the aura
// and its stun, only the drain is absorbed. SQL gives the spell the "no school
// immunities" attribute, so the immune drain has to be stopped here.
class spell_kit01_blood_siphon final : public AuraScript
{
    PrepareAuraScript(spell_kit01_blood_siphon);
    void Tick(AuraEffect const*)
    {
        if (GetTarget()->HasAura(664704))
            PreventDefaultAction();
    }
    void Register() override
    {
        OnEffectPeriodic += AuraEffectPeriodicFn(spell_kit01_blood_siphon::Tick,EFFECT_0,SPELL_AURA_PERIODIC_LEECH);
    }
};

// 51166: original tick-end checks remaining mana. Effect 1 is the
// converter's periodic trigger; effect 0 (mana leech) remains native.
class spell_kit01_kruul_mark final : public AuraScript
{
    PrepareAuraScript(spell_kit01_kruul_mark);
    bool Load() override { return TowerSpellEnabled(GetUnitOwner()); }
    void Tick(AuraEffect const* effect)
    {
        Unit* target=GetTarget();
        if (!TowerSpellEnabled(target)) return;
        PreventDefaultAction();
        if (target && target->GetPower(POWER_MANA)!=0)
            target->CastSpell(target,664751,TRIGGERED_FULL_MASK,nullptr,effect,GetCasterGUID()); // CHECK-API: tick order and original caster attribution
    }
    void Register() override
    {
        OnEffectPeriodic += AuraEffectPeriodicFn(spell_kit01_kruul_mark::Tick,EFFECT_1,SPELL_AURA_PERIODIC_TRIGGER_SPELL);
    }
};

// boss_keeper_gnarlmoon.cpp:235-239. This is deliberately a narrow
// module hook instead of replacing the Raven's SmartAI: spell-list 599990
// is now supplied and matches the imported 17153 / 1–3 s rotation. Check the attacker itself
// (not its controller); zero must remain zero, not 0.1 percent.
class TowerRavenImmunity final : public UnitScript
{
public:
    TowerRavenImmunity() : UnitScript("turtle_tower_raven_immunity", true,
        {UNITHOOK_ON_DAMAGE, UNITHOOK_MODIFY_MELEE_DAMAGE,
         UNITHOOK_MODIFY_SPELL_DAMAGE_TAKEN, UNITHOOK_MODIFY_PERIODIC_DAMAGE_AURAS_TICK}) {}

    static bool Blocks(Unit* attacker, Unit* target)
    {
        return TurtleTowerScriptsEnabled() && attacker && target &&
            target->GetMapId() == MapTower && target->IsCreature() &&
            target->GetEntry() == NpcBloodRaven && !attacker->HasAura(BlueMoon);
    }

    // CHECK-API: verify all four hooks run before the final health change and
    // that any subsequent modifier preserves zero, as in Turtle DamageTaken.
    void OnDamage(Unit* attacker, Unit* target, uint32& damage) override
    {
        if (Blocks(attacker, target))
            damage = 0;
    }

    void ModifyMeleeDamage(Unit* target, Unit* attacker, uint32& damage) override
    {
        if (Blocks(attacker, target))
            damage = 0;
    }

    void ModifySpellDamageTaken(Unit* target, Unit* attacker, int32& damage,
                                SpellInfo const* /*info*/) override
    {
        if (Blocks(attacker, target))
            damage = 0;
    }

    void ModifyPeriodicDamageAurasTick(Unit* target, Unit* attacker, uint32& damage,
                                       SpellInfo const* /*info*/) override
    {
        if (Blocks(attacker, target))
            damage = 0;
    }
};
} // namespace

void AddSC_turtle_tower_of_karazhan()
{
    TurtleBoss::RegisterAI(61939, &TowerFactory<GnarlmoonAI>);
    TurtleBoss::RegisterAI(61946, &TowerFactory<IncantagosAI>);
    for (uint32 entry : {59982u,59983u,59984u,59985u,59986u,59987u})
        TurtleBoss::RegisterAI(entry, &TowerFactory<LeyAffinityAI>);
    TurtleBoss::RegisterAI(61951, &TowerFactory<AnomalusAI>);
    TurtleBoss::RegisterAI(59996, &TowerFactory<UnstableZoneAI>);
    TurtleBoss::RegisterAI(NpcEcho, &EchoFactory);
    TurtleBoss::RegisterAI(59971, &TowerFactory<BishopAI>);
    TurtleBoss::RegisterAI(59970, &TowerFactory<RookAI>);
    TurtleBoss::RegisterAI(59968, &TowerFactory<KnightAI>);
    TurtleBoss::RegisterAI(59967, &TowerFactory<KingAI>);
    TurtleBoss::RegisterAI(16697, &TowerFactory<KingVoidZoneAI>);
    TurtleBoss::RegisterAI(59981, &TowerFactory<SanvAI>);
    TurtleBoss::RegisterAI(59973, &TowerFactory<RiftPortalAI>);
    TurtleBoss::RegisterAI(59991, &TowerFactory<KruulAI>);
    AddSC_turtle_tower_of_karazhan_outland();
    new TowerRavenImmunity();
    new EchoInterruptWatcher();
    RegisterSpellScript(spell_kit01_arcane_bomb); // CHECK-API: script registration against target revision
    RegisterSpellScript(spell_kit01_arcane_overload);
    RegisterSpellScript(spell_kit01_arcane_ring_fallback);
    RegisterSpellScript(spell_kit01_sanv_damage);
    RegisterSpellScript(spell_kit01_kruul_mark);
    RegisterSpellScript(spell_kit01_blood_siphon);
}
