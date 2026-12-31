/*
 * mod-turtle-content - Timbermaw Hold (map 819): Archdruid Kronn, Trioch, Selenaxx Foulheart,
 * Ursol and Peroth'arn. See timbermaw_hold.h for the source.
 */

#include "timbermaw_hold.h"
#include "DataMap.h"
#include "GameObject.h"
#include "GameObjectScript.h"
#include "Group.h"
#include "MotionMaster.h"
#include "PlayerScript.h"
#include "Spell.h"
#include "SpellScript.h"
#include "SpellScriptLoader.h"
#include "TemporarySummon.h"
#include "UnitScript.h"
#include <algorithm>
#include <array>

using namespace TurtleBoss;
using namespace TimbermawHold;

namespace
{
// ---------------------------------------------------------------------------
// Archdruid Kronn
//
// Half of the raid fights him, the other half goes through the portals into the
// Grotto of Dreams: the same room in another phase, with his Dreamform in it. The
// dream wears down everybody but druids. A miasma that is left alone there comes
// out stronger. His body falls, but it reforms within ten seconds unless his
// Dreamform returns to it in that time; it starts to return once it is healed.
// ---------------------------------------------------------------------------
constexpr int32 DreamformStart = 35; // percent; after a failed return estimated
constexpr int32 ReformedHealth = 30; // percent, estimated
constexpr uint32 MaxBotCompanions = 4;

// In the corners of the room; the miasma comes out at the same places.
std::array<Position, 4> const Portals =
{{
    { -7461.2f, -3656.4f, 261.8f, 2.22f },
    { -7463.2f, -3587.9f, 263.2f, 4.19f },
    { -7517.8f, -3654.5f, 261.6f, 0.72f },
    { -7512.4f, -3589.6f, 262.8f, 5.36f }
}};

struct DreamState : public DataMap::Base { bool inside = false; };

bool IsInDream(Player const* player) { return player->GetPhaseMask() == PHASE_DREAM; }

void SetInDream(Player* player, bool inside)
{
    player->CustomData.GetDefault<DreamState>("mod-turtle-dream")->inside = inside;
    player->SetPhaseMask(inside ? uint32(PHASE_DREAM) : uint32(PHASEMASK_NORMAL), true);
}

// Whoever dies in the dream and leaves the raid must not take it along.
class turtle_timbermaw_dream_leaver final : public PlayerScript
{
public:
    turtle_timbermaw_dream_leaver() : PlayerScript("turtle_timbermaw_dream_leaver", { PLAYERHOOK_ON_MAP_CHANGED }) { }

    void OnPlayerMapChanged(Player* player) override
    {
        if (player->GetMapId() == MapTimbermawHold)
            return;
        DreamState* dream = player->CustomData.Get<DreamState>("mod-turtle-dream");
        if (!dream || !dream->inside)
            return;
        dream->inside = false;
        if (IsInDream(player))
            player->SetPhaseMask(PHASEMASK_NORMAL, true);
    }
};

struct KronnAI final : TimbermawBossAI
{
    explicit KronnAI(Creature* c) : TimbermawBossAI(c, TYPE_KRONN) { }

    bool fallen = false;
    bool ending = false;
    uint32 reform, dreamform, returning;
    uint32 burst, thorns, intruder, nightmare, dreadful, image, form, healers;
    ObjectGuid dreamformGuid;
    std::vector<ObjectGuid> portals;
    std::vector<std::pair<ObjectGuid, uint32>> miasmas; // in the dream, and the time until they come out

    void Reset() override
    {
        Rise();
        reform = 0;
        returning = 0;
        dreamform = 7500;
        burst = 5000;
        thorns = 8000;
        intruder = 10000;
        nightmare = 18000;
        dreadful = 17000;
        image = 17000;
        form = 55000;
        healers = 1500;
        dreamformGuid.Clear();
        CloseDream();
    }

    void EnterEvadeMode(EvadeReason why) override
    {
        CloseDream();
        TimbermawBossAI::EnterEvadeMode(why);
    }

    void JustDied(Unit* killer) override
    {
        CloseDream();
        TimbermawBossAI::JustDied(killer);
    }

    std::vector<Player*> GetDreamers()
    {
        std::vector<Player*> players;
        if (Map* map = me->FindMap())
            for (auto const& ref : map->GetPlayers())
                if (Player* player = ref.GetSource())
                    if (IsInDream(player))
                        players.push_back(player);
        return players;
    }

    void OpenPortals()
    {
        for (Position const& spot : Portals)
            if (GameObject* portal = me->SummonGameObject(GO_DREAM_PORTAL, spot.GetPositionX(), spot.GetPositionY(), spot.GetPositionZ(), spot.GetOrientation(), 0.0f, 0.0f, 0.0f, 0.0f, HOUR, true, GO_SUMMON_TIMED_DESPAWN))
            {
                portal->SetPhaseMask(uint32(PHASEMASK_NORMAL) | uint32(PHASE_DREAM), true);
                portals.push_back(portal->GetGUID());
            }
    }

    void CloseDream()
    {
        for (Player* player : GetDreamers())
        {
            SetInDream(player, false);
            player->RemoveAurasDueToSpell(SPELL_INTRUDER_OF_THE_DREAM_34767);
        }
        if (Map* map = me->FindMap())
            for (ObjectGuid const& guid : portals)
                if (GameObject* portal = map->GetGameObject(guid))
                    RemoveSummonedObject(portal);
        portals.clear();
        miasmas.clear();
    }

    Creature* SummonInDream(uint32 entry, Position const& pos, TempSummonType type, uint32 lifetime)
    {
        Creature* summon = me->SummonCreature(entry, pos, type, lifetime);
        if (summon)
            summon->SetPhaseMask(PHASE_DREAM, true);
        return summon;
    }

    Position NearHome(float distance, float angle)
    {
        Position pos = me->GetHomePosition();
        pos.m_positionX += distance * std::cos(angle);
        pos.m_positionY += distance * std::sin(angle);
        me->UpdateGroundPositionZ(pos.m_positionX, pos.m_positionY, pos.m_positionZ);
        return pos;
    }

    void Rise()
    {
        if (!fallen)
            return;
        fallen = false;
        me->RemoveUnitFlag(UNIT_FLAG_NOT_SELECTABLE);
        me->SetStandState(UNIT_STAND_STATE_STAND);
        Hold(false);
    }

    void Fall()
    {
        fallen = true;
        reform = 10000;
        me->InterruptNonMeleeSpells(true);
        me->SetHealth(1);
        Hold(true);
        me->SetStandState(UNIT_STAND_STATE_KNEEL);
        me->SetUnitFlag(UNIT_FLAG_NOT_SELECTABLE);
        me->CastSpell(me, SPELL_REFORM_BODY_34780, false);
    }

    void DamageTaken(Unit* /*dealer*/, uint32& damage, DamageEffectType /*type*/, SpellSchoolMask /*school*/) override
    {
        if (ending)
            return;
        if (fallen)
            damage = 0;
        else if (damage >= me->GetHealth())
        {
            damage = 0;
            Fall();
        }
    }

    // His Dreamform is home again: the corrupted body gives up.
    void EndFight()
    {
        ending = true;
        CloseDream();
        Yell(me, "The Nightmare has ended!");
        Rise(); // or the corpse goes on kneeling
        Unit* killer = me->GetVictim() ? me->GetVictim() : RandomPlayer();
        Unit::Kill(killer ? killer : me, me);
        ending = false;
    }

    // What the dreamers leave alive until it has drifted to a portal comes out there.
    void UpdateMiasmas(uint32 diff)
    {
        for (auto itr = miasmas.begin(); itr != miasmas.end();)
        {
            Creature* miasma = ObjectAccessor::GetCreature(*me, itr->first);
            bool const alive = miasma && miasma->IsAlive();
            bool out = Ready(itr->second, diff);
            if (alive && !out)
                for (Position const& portal : Portals)
                    if (miasma->GetExactDist2d(&portal) < 2.0f)
                        out = true;
            if (alive && !out)
            {
                ++itr;
                continue;
            }
            itr = miasmas.erase(itr);
            if (!alive)
                continue;
            Position const pos = miasma->GetPosition();
            miasma->DespawnOrUnsummon();
            if (Creature* invader = me->SummonCreature(NPC_INVADING_MIASMA, pos, TEMPSUMMON_TIMED_OR_DEAD_DESPAWN, 60000))
                invader->SetInCombatWithZone();
        }
    }

    // Every ten seconds the dream turns on its guests; druids are at home there.
    void PunishIntruders()
    {
        std::vector<Player*> const dreamers = GetDreamers();
        bool led = false;
        for (Player* player : dreamers)
            led |= player->IsAlive() && IsRealPlayer(player);
        for (Player* player : dreamers)
        {
            if (!led)
                SetInDream(player, false); // bots do not find the way back alone
            else if (player->IsAlive() && !player->IsGameMaster() && !player->IsClass(CLASS_DRUID) && !player->HasAura(SPELL_EMERALD_DREAM_WELCOME_58117))
                player->CastSpell(player, SPELL_INTRUDER_OF_THE_DREAM_34767, true, nullptr, nullptr, me->GetGUID());
        }
    }

    // Bots heal nobody outside of their group: the healers among them who came along
    // take care of the Dreamform (our own rule).
    void UpdateHiredHealers(uint32 diff, Creature* dream)
    {
        if (!Ready(healers, diff))
            return;
        healers = 1500;
        for (Player* player : GetDreamers())
        {
            if (IsRealPlayer(player) || !player->IsAlive() || !player->HasHealSpec() || player->HasUnitState(UNIT_STATE_CASTING) || !player->IsWithinDistInMap(dream, 40.0f))
                continue;
            uint32 spell = 0;
            switch (player->getClass())
            {
                case CLASS_PRIEST:  spell = 10965; break; // Greater Heal
                case CLASS_PALADIN: spell = 10329; break; // Holy Light
                case CLASS_SHAMAN:  spell = 10396; break; // Healing Wave
                case CLASS_DRUID:   spell = 9889;  break; // Healing Touch
                default: continue;
            }
            player->StopMoving();
            player->CastSpell(dream, spell, false);
        }
    }

    void UpdateDreamform(uint32 diff)
    {
        if (dreamform)
        {
            if (!Ready(dreamform, diff))
                return;
            Creature* dream = SummonInDream(NPC_DREAMFORM, me->GetHomePosition(), TEMPSUMMON_MANUAL_DESPAWN, 0);
            if (!dream)
                return;
            if (portals.empty())
            {
                OpenPortals();
                Yell(me, "You will not awaken him.");
            }
            dream->SetHealth(dream->CountPctFromMaxHealth(DreamformStart));
            dreamformGuid = dream->GetGUID();
            return;
        }

        Creature* dream = ObjectAccessor::GetCreature(*me, dreamformGuid);
        if (!dream || !dream->IsAlive())
        {
            // The nightmare has eaten it: a new one comes after a while (estimated).
            returning = 0;
            dreamform = 15000;
            return;
        }
        if (!returning)
        {
            UpdateHiredHealers(diff, dream);
            if (dream->IsFullHealth())
            {
                returning = 10000;
                Yell(dream, "I can feel it... my strength... returning...");
                dream->CastSpell(dream, SPELL_RETURN_TO_BODY_34781, false);
            }
        }
        else if (Ready(returning, diff))
        {
            if (fallen)
                EndFight();
            else
                dream->SetHealth(dream->CountPctFromMaxHealth(DreamformStart));
        }
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        UpdateDreamform(diff);
        if (!me->IsAlive())
            return;
        UpdateMiasmas(diff);
        if (Ready(intruder, diff))
        {
            PunishIntruders();
            intruder = 10000;
        }

        if (fallen)
        {
            // A Dreamform that is on its way in time still gets there.
            if (!Ready(reform, diff) || returning)
                return;
            Rise();
            me->SetHealth(me->CountPctFromMaxHealth(ReformedHealth));
            Yell(me, "The Nightmare conquers all!");
            return;
        }

        CastWhenReady(burst, diff, me, SPELL_NIGHTMARE_BURST_34775, 30000);
        CastWhenReady(thorns, diff, me->GetVictim(), SPELL_THORN_BURST_34773, 12000);
        if (Ready(nightmare, diff))
        {
            Unit* target = SelectTarget(SelectTargetMethod::Random, 0, [this](Unit* u) { return u->IsPlayer() && u->IsAlive() && !me->IsWithinMeleeRange(u); });
            if (target && TryCast(target, SPELL_LUCID_NIGHTMARE_34774))
                nightmare = 20000;
        }
        if (Ready(dreadful, diff))
        {
            Position const& home = me->GetHomePosition();
            for (Position const& portal : Portals)
            {
                float const angle = std::atan2(portal.GetPositionY() - home.GetPositionY(), portal.GetPositionX() - home.GetPositionX());
                if (Creature* miasma = SummonInDream(NPC_DREADFUL_MIASMA, NearHome(3.0f, angle), TEMPSUMMON_TIMED_OR_DEAD_DESPAWN, 90000))
                {
                    miasma->SetWalk(true);
                    miasma->SetSpeed(MOVE_WALK, 0.28f, true); // 0.7 yards a second
                    miasma->GetMotionMaster()->MovePoint(0, portal);
                    miasmas.emplace_back(miasma->GetGUID(), 80000);
                }
            }
            dreadful = 16000;
        }
        if (Ready(image, diff))
        {
            SummonInDream(NPC_XAVIAN_IMAGE, NearHome(6.0f, frand(0.0f, 2 * float(M_PI))), TEMPSUMMON_TIMED_OR_DEAD_DESPAWN, 300000);
            image = 35000;
        }
        if (Ready(form, diff))
        {
            if (Creature* xavian = me->SummonCreature(NPC_XAVIAN_FORM, Around(12.0f, frand(0.0f, 2 * float(M_PI))), TEMPSUMMON_TIMED_OR_DEAD_DESPAWN, 60000))
                xavian->SetInCombatWithZone();
            form = 35000;
        }
        DoMeleeAttackIfReady();
    }
};

// Its health is the players' work.
struct DreamformAI final : TurtleTower::StillAI
{
    explicit DreamformAI(Creature* c) : StillAI(c) { }

    void Reset() override
    {
        StillAI::Reset();
        me->SetRegeneratingHealth(false);
    }
    void EnterEvadeMode(EvadeReason /*why*/) override { }
};

// Rises around the Dreamform, chokes it for some seconds and drifts away.
struct DreadfulMiasmaAI final : TimbermawAI
{
    explicit DreadfulMiasmaAI(Creature* c) : TimbermawAI(c) { }

    bool started = false;

    void Reset() override { me->SetReactState(REACT_PASSIVE); }
    void EnterEvadeMode(EvadeReason /*why*/) override { }
    void AttackStart(Unit* /*who*/) override { }
    void MoveInLineOfSight(Unit* /*who*/) override { }
    void UpdateAI(uint32 /*diff*/) override
    {
        if (started)
            return;
        started = true;
        TryCast(me, SPELL_MIASMA_34770, true);
    }
};

struct InvadingMiasmaAI final : TimbermawAI
{
    explicit InvadingMiasmaAI(Creature* c) : TimbermawAI(c) { }

    uint32 strike;

    void Reset() override { strike = 2000; }
    void UpdateAI(uint32 diff) override
    {
        if (UpdateVictim())
            CastWhenReady(strike, diff, RandomTarget(SPELL_DECAYING_MIASMA_34776, true, true), SPELL_DECAYING_MIASMA_34776, 2000);
    }
};

struct XavianAI final : TimbermawAI
{
    explicit XavianAI(Creature* c) : TimbermawAI(c) { }

    uint32 strike, sacrifice, search = 0;

    void Reset() override
    {
        strike = 2500;
        sacrifice = 9500;
    }

    void UpdateAI(uint32 diff) override
    {
        // The dream may be empty when the Image comes, so it goes on looking for somebody.
        if (!me->IsInCombat() && Ready(search, diff))
        {
            search = 1000;
            std::vector<Player*> players = RandomPlayers(1, 60.0f);
            if (!players.empty())
                AttackStart(players.front());
        }
        if (!UpdateVictim())
            return;
        if (me->GetEntry() == NPC_XAVIAN_FORM)
        {
            CastWhenReady(strike, diff, me->GetVictim(), SPELL_SATYR_STRIKE_34778, 10000);
            CastWhenReady(sacrifice, diff, me->FindNearestCreature(NPC_KRONN, 100.0f), SPELL_ULTIMATE_SACRIFICE_34779, 9500);
        }
        DoMeleeAttackIfReady();
    }
};

// 34779 - Ultimate Sacrifice: gives its life to restore Kronn.
class spell_turtle_ultimate_sacrifice final : public SpellScript
{
    PrepareSpellScript(spell_turtle_ultimate_sacrifice);
    void Restore(SpellEffIndex /*effIndex*/)
    {
        Unit* kronn = GetHitUnit();
        if (kronn && kronn->GetEntry() == NPC_KRONN && kronn->IsAlive() && !kronn->HasUnitFlag(UNIT_FLAG_NOT_SELECTABLE))
            kronn->CastSpell(kronn, SPELL_RESTORED_STRENGTH_34777, true);
    }
    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_turtle_ultimate_sacrifice::Restore, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// Dimensional Portal: into the dream and back, once in thirty seconds.
class turtle_go_dimensional_portal final : public GameObjectScript
{
public:
    turtle_go_dimensional_portal() : GameObjectScript("turtle_go_dimensional_portal") { }

    bool OnGossipHello(Player* player, GameObject* portal) override
    {
        if (!player->IsAlive() || player->GetMapId() != MapTimbermawHold || player->HasAura(SPELL_PHASEBOUND_34766))
            return true;

        // Bots cannot take a portal themselves: four go with their player (our own rule),
        // but not the one who holds Kronn. Healers first, the Dreamform needs them; yet no
        // more than two, because the raid outside needs some as well.
        bool const inside = !IsInDream(player);
        Creature* kronn = portal->FindNearestCreature(NPC_KRONN, 200.0f);
        std::vector<Player*> bots;
        if (Group const* group = IsRealPlayer(player) ? player->GetGroup() : nullptr)
            for (auto const& ref : player->GetMap()->GetPlayers())
                if (Player* bot = ref.GetSource())
                    if (bot != player && bot->GetGroup() == group && !IsRealPlayer(bot) && bot->IsAlive() && IsInDream(bot) != inside &&
                        bot->GetExactDist(player) < 60.0f && (!kronn || kronn->GetVictim() != bot))
                        bots.push_back(bot);
        std::sort(bots.begin(), bots.end(), [player](Player* a, Player* b)
        {
            bool const healsA = a->HasHealSpec();
            bool const healsB = b->HasHealSpec();
            return healsA != healsB ? healsA : player->GetExactDist(a) < player->GetExactDist(b);
        });
        std::vector<Player*> travellers;
        uint32 healers = 0;
        for (Player* bot : bots)
        {
            if (inside && (travellers.size() >= MaxBotCompanions || (bot->HasHealSpec() && ++healers > MaxBotCompanions / 2)))
                continue;
            travellers.push_back(bot);
        }
        travellers.push_back(player);
        for (Player* traveller : travellers)
        {
            traveller->InterruptNonMeleeSpells(false);
            traveller->AttackStop();
            SetInDream(traveller, inside);
            traveller->CastSpell(traveller, SPELL_PHASEBOUND_34766, true);
        }
        return true;
    }
};

// ---------------------------------------------------------------------------
// Trioch the Devourer
// ---------------------------------------------------------------------------
struct TriochAI final : TimbermawBossAI
{
    explicit TriochAI(Creature* c) : TimbermawBossAI(c, TYPE_TRIOCH) { }

    uint32 phase; // 0 fire, 1 poison, 2 frost, 3 all of them
    uint32 strike, flameSpit, corrosiveSpit, frozenSpit, spew, ooze;

    void Reset() override
    {
        RemoveElement();
        phase = 0;
        strike = 13900;
        flameSpit = 10000;
        corrosiveSpit = 15900;
        frozenSpit = 16000;
        spew = 5900;
        ooze = 8000;
    }

    void RemoveElement()
    {
        for (uint32 spell = SPELL_SEARING_SURGE_34724; spell <= SPELL_ELEMENTAL_ONSLAUGHT_34727; ++spell)
            me->RemoveAurasDueToSpell(spell);
    }

    void SetPhase(uint32 next)
    {
        RemoveElement();
        phase = next;
        TryCast(me, SPELL_SEARING_SURGE_34724 + phase, true);
        if (phase == 1 || phase == 3)
            ooze = 8000;
        if (phase == 3)
            spew = 6000;
    }

    void JustEngagedWith(Unit* who) override
    {
        TimbermawBossAI::JustEngagedWith(who);
        SetPhase(0);
    }

    // Strikes his victim and two others in reach; one alone takes ever harder blows.
    void CoordinatedStrike()
    {
        std::vector<Player*> targets;
        for (Player* player : RandomPlayers(40, 25.0f))
            if (me->IsWithinMeleeRange(player))
                targets.push_back(player);
        if (targets.empty())
            return;
        if (targets.size() == 1)
            TryCast(me, SPELL_FOCUSED_ASSAULT_34711, true);
        auto const victim = std::find(targets.begin(), targets.end(), me->GetVictim());
        bool const hasVictim = victim != targets.end();
        if (hasVictim)
            std::iter_swap(targets.begin(), victim);
        while (targets.size() > 3)
            targets.erase(targets.begin() + urand(hasVictim ? 1 : 0, targets.size() - 1));
        for (Player* player : targets)
            TryCast(player, SPELL_COORDINATED_STRIKE_34710, true);
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        float const health = me->GetHealthPct();
        uint32 const next = health > 75.0f ? 0 : health > 50.0f ? 1 : health > 25.0f ? 2 : 3;
        if (next > phase)
            SetPhase(next);

        if (phase == 0 || phase == 3)
            CastWhenReady(spew, diff, me, urand(0, 1) ? SPELL_FLAME_SPEW_34712 : SPELL_FLAME_SPEW_34713, 19000);
        if (phase == 1 || phase == 3)
            CastWhenReady(ooze, diff, me, SPELL_OOZING_EXPULSION_34719, 40000);
        CastWhenReady(flameSpit, diff, RandomPlayer(), SPELL_FLAME_SPIT_34715, 10000);
        CastWhenReady(corrosiveSpit, diff, RandomPlayer(), SPELL_CORROSIVE_SPIT_34720, 10000);
        CastWhenReady(frozenSpit, diff, me->GetVictim(), SPELL_FROZEN_SPIT_34723, 10000);
        if (Ready(strike, diff) && !me->HasUnitState(UNIT_STATE_CASTING))
        {
            CoordinatedStrike();
            strike = 6000;
        }
        DoMeleeAttackIfReady();
    }
};

struct ExpulsionAI final : TimbermawAI
{
    explicit ExpulsionAI(Creature* c) : TimbermawAI(c) { }

    void Reset() override { TryCast(me, SPELL_POISON_SHOCK_34718, true); }
    void JustDied(Unit* /*killer*/) override { me->CastSpell(me, SPELL_NOXIOUS_CLOUD_34716, true); }
    void UpdateAI(uint32 /*diff*/) override
    {
        if (UpdateVictim())
            DoMeleeAttackIfReady();
    }
};

// 34712, 34713 - Flame Spew: three heads, three cones; the free one lies behind or at the sides.
class spell_turtle_flame_spew final : public SpellScript
{
    PrepareSpellScript(spell_turtle_flame_spew);
    void Burn(SpellEffIndex /*effIndex*/)
    {
        Unit* caster = GetCaster();
        if (!caster->IsCreature())
            return;
        float const pi = float(M_PI);
        bool const sides = GetSpellInfo()->Id == SPELL_FLAME_SPEW_34712;
        for (Player* player : AlivePlayers(caster->ToCreature(), 40.0f))
        {
            float const angle = std::abs(Position::NormalizeOrientation(caster->GetAngle(player) - caster->GetOrientation() + pi) - pi);
            if (angle < pi / 4 || (sides ? angle < 3 * pi / 4 : angle > 3 * pi / 4))
                caster->CastSpell(player, SPELL_FLAME_SPEW_34714, true);
        }
    }
    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_turtle_flame_spew::Burn, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// 34719 - Oozing Expulsion.
class spell_turtle_oozing_expulsion final : public SpellScript
{
    PrepareSpellScript(spell_turtle_oozing_expulsion);
    void Expel(SpellEffIndex /*effIndex*/)
    {
        Unit* caster = GetCaster();
        for (uint32 i = 0; i < 3; ++i)
        {
            Position pos = caster->GetPosition();
            caster->GetNearPoint(caster, pos.m_positionX, pos.m_positionY, pos.m_positionZ, 0.0f, 8.0f, caster->GetOrientation() + i * 2 * float(M_PI) / 3);
            // The body stays: the cloud comes out of it.
            if (Creature* ooze = caster->SummonCreature(NPC_EXPULSION, pos, TEMPSUMMON_TIMED_DESPAWN_OUT_OF_COMBAT, 60000))
                ooze->SetInCombatWithZone();
        }
    }
    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_turtle_oozing_expulsion::Expel, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// ---------------------------------------------------------------------------
// Selenaxx Foulheart
// ---------------------------------------------------------------------------
struct SelenaxxAI final : TimbermawBossAI
{
    explicit SelenaxxAI(Creature* c) : TimbermawBossAI(c, TYPE_SELENAXX) { }

    uint32 wave, rain, corruption, claws, beam;
    bool beamOn = false;
    ObjectGuid catcherGuid;

    void Reset() override
    {
        wave = 0;
        rain = 2000;
        corruption = 24000;
        claws = 20000;
        beam = 4900;
        me->RemoveAurasDueToSpell(SPELL_SATYR_CLAWS_41374);
        StopBeam();
    }

    void JustSummoned(Creature* summon) override
    {
        TimbermawBossAI::JustSummoned(summon);
        summon->SetInCombatWithZone();
    }

    void JustDied(Unit* killer) override
    {
        StopBeam();
        TimbermawBossAI::JustDied(killer);
    }

    void SetBeam(Creature* geode, ObjectGuid target)
    {
        geode->SetGuidValue(UNIT_FIELD_CHANNEL_OBJECT, target);
        geode->SetUInt32Value(UNIT_CHANNEL_SPELL, target.IsEmpty() ? 0 : uint32(SPELL_MIND_FLAY_VISUAL_36764));
    }

    void StopBeam()
    {
        bool const wasOn = beamOn;
        beamOn = false;
        ReleaseCatcher();
        me->RemoveAurasDueToSpell(SPELL_EMPOWERED_41367);
        if (wasOn)
            if (Creature* geode = me->FindNearestCreature(NPC_GEODE, 200.0f))
                SetBeam(geode, ObjectGuid::Empty);
    }

    void ReleaseCatcher()
    {
        if (catcherGuid.IsEmpty())
            return;
        me->RemoveAurasDueToSpell(SPELL_ADDICTIVE_POWER_41371);
        if (Player* catcher = ObjectAccessor::GetPlayer(*me, catcherGuid))
            catcher->RemoveAurasDueToSpell(SPELL_EMPOWERED_41367);
        catcherGuid.Clear();
    }

    // The first player who stands between the geode and Selenaxx catches the beam.
    Player* FindCatcher(Creature* geode)
    {
        float const angle = geode->GetAngle(me);
        float nearest = geode->GetExactDist2d(me);
        Player* catcher = nullptr;
        for (Player* player : RandomPlayers(40, 60.0f))
        {
            float const distance = geode->GetExactDist2d(player);
            float const offset = geode->GetAngle(player) - angle;
            float const along = distance * std::cos(offset);
            if (along > 0.0f && along < nearest && distance * std::abs(std::sin(offset)) <= 2.0f)
            {
                nearest = along;
                catcher = player;
            }
        }
        return catcher;
    }

    // Once a second. The beam empowers whoever stands in it, and doom gathers on Selenaxx while nobody does.
    void UpdateBeam()
    {
        Creature* geode = me->FindNearestCreature(NPC_GEODE, 50.0f); // the limit is estimated
        if (!geode)
        {
            if (beamOn)
                StopBeam();
            return;
        }
        if (!beamOn)
        {
            beamOn = true;
            geode->CastSpell(geode, SPELL_OVERFLOWING_ENERGY_41366, true);
            return;
        }

        Player* catcher = FindCatcher(geode);
        SetBeam(geode, catcher ? catcher->GetGUID() : me->GetGUID());
        if (!catcher)
        {
            ReleaseCatcher();
            if (!me->HasAura(SPELL_EMPOWERED_41367))
                geode->CastSpell(me, SPELL_EMPOWERED_41367, true);
            me->CastSpell(me, SPELL_DOOM_41369, true);
            if (me->GetAuraCount(SPELL_DOOM_41369) >= 12)
            {
                me->RemoveAurasDueToSpell(SPELL_DOOM_41369);
                me->CastSpell(me, SPELL_DOOMSDAY_41368, true);
            }
            return;
        }

        me->RemoveAurasDueToSpell(SPELL_EMPOWERED_41367);
        catcher->CastSpell(catcher, SPELL_TAINT_OF_THE_SATYR_41370, true);
        if (catcherGuid != catcher->GetGUID())
        {
            ReleaseCatcher();
            catcherGuid = catcher->GetGUID();
            catcher->CastSpell(me, SPELL_ADDICTIVE_POWER_41371, true);
            geode->CastSpell(catcher, SPELL_EMPOWERED_41367, true);
        }
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        if (wave < 4 && me->GetHealthPct() <= 80.0f - 20.0f * wave)
            if (TryCast(me, SPELL_IMPISH_FIENDS_41376, true))
                ++wave;
        if (Ready(beam, diff))
        {
            UpdateBeam();
            beam = 1000;
        }
        // on whoever stands farthest away
        CastWhenReady(rain, diff, SelectTarget(SelectTargetMethod::MaxDistance, 0, 100.0f, true), SPELL_RAIN_OF_DESTRUCTION_41372, 10000);
        CastWhenReady(claws, diff, me, SPELL_SATYR_CLAWS_41374, DAY * IN_MILLISECONDS, true);
        if (Ready(corruption, diff))
        {
            for (Player* player : RandomPlayers(8))
                TryCast(player, SPELL_CORRUPTION_41373, true);
            corruption = 24000;
        }
        DoMeleeAttackIfReady();
    }
};

// The waves: flameslingers throw fire, warlocks fear and throw shadow.
struct ImpishFiendAI final : TimbermawAI
{
    explicit ImpishFiendAI(Creature* c) : TimbermawAI(c) { }

    uint32 bolt, fear;

    void Reset() override
    {
        bolt = urand(500, 3000);
        fear = urand(5000, 9000);
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;
        bool const warlock = me->GetEntry() == NPC_WARLOCK;
        if (warlock)
            CastWhenReady(fear, diff, me, SPELL_FEAR_41378, 18000);
        CastWhenReady(bolt, diff, me->GetVictim(), warlock ? SPELL_SHADOW_BOLT_41379 : SPELL_IMPISH_FIRE_41377, 3000);
        DoMeleeAttackIfReady();
    }
};

// ---------------------------------------------------------------------------
// Ursol
// ---------------------------------------------------------------------------
// They stand beside him; he sleeps on until they are dead or somebody strikes him.
std::array<Position, 2> const UrsolGuards =
{{
    { -7552.0f, -3700.3f, 375.6f, 2.5f },
    { -7559.6f, -3693.7f, 375.6f, 5.5f }
}};

struct UrsolAI final : TimbermawBossAI
{
    explicit UrsolAI(Creature* c) : TimbermawBossAI(c, TYPE_URSOL) { }

    enum Phase : uint32
    {
        PHASE_CORRUPTED = 0,
        PHASE_PRESENCE,  // all are held while the real Ursol speaks
        PHASE_HORRORS,   // blessed players against the nightmare
        PHASE_LAST
    };

    uint32 phase, phaseTimer, clock;
    uint32 thrash, rumble, fire, corrupter, pool, fiends, horror, roar;
    bool corrupterCalled, guarded;
    std::array<ObjectGuid, 2> guards;
    std::vector<std::pair<Position, uint32>> pools; // and when they dry up

    void Reset() override
    {
        Hold(false);
        me->RemoveAurasDueToSpell(SPELL_PRESENCE_OF_THE_WILD_GOD_37088);
        phase = PHASE_CORRUPTED;
        phaseTimer = 0;
        clock = 0;
        thrash = 6000;
        rumble = 10000;
        fire = 24000;
        corrupter = 36000;
        corrupterCalled = false;
        guarded = false;
        pool = 57800;
        fiends = 0;
        horror = 2000;
        roar = 14000;
        pools.clear();
    }

    void SummonAttacker(uint32 entry, Position const& pos)
    {
        if (Creature* summon = me->SummonCreature(entry, pos, TEMPSUMMON_TIMED_OR_DEAD_DESPAWN, 300000))
            summon->SetInCombatWithZone();
    }

    void SummonAttacker(uint32 entry, float minDistance, float maxDistance)
    {
        SummonAttacker(entry, Around(frand(minDistance, maxDistance), frand(0.0f, 2 * float(M_PI))));
    }

    // They come again after a failed fight.
    void CallGuards()
    {
        guarded = true;
        for (uint32 i = 0; i < guards.size(); ++i)
            if (Creature* guard = me->SummonCreature(NPC_CORRUPTER, UrsolGuards[i], TEMPSUMMON_DEAD_DESPAWN))
                guards[i] = guard->GetGUID();
    }

    bool IsGuarded()
    {
        for (ObjectGuid const& guid : guards)
            if (Creature* guard = ObjectAccessor::GetCreature(*me, guid))
                if (guard->IsAlive())
                    return true;
        return false;
    }

    void JustEngagedWith(Unit* who) override
    {
        me->SetReactState(REACT_AGGRESSIVE);
        TimbermawBossAI::JustEngagedWith(who);
    }

    // The held ones cannot be attacked, so ask the map and not the threat list.
    std::vector<Player*> GetPlayers()
    {
        std::vector<Player*> players;
        if (Map* map = me->FindMap())
            for (auto const& ref : map->GetPlayers())
                if (Player* player = ref.GetSource())
                    players.push_back(player);
        return players;
    }

    void ReleasePlayers()
    {
        for (Player* player : GetPlayers())
            player->RemoveAurasDueToSpell(SPELL_PRESENCE_OF_THE_WILD_GOD_37088);
    }

    void HoldBreath()
    {
        phase = PHASE_PRESENCE;
        phaseTimer = 30000;
        me->InterruptNonMeleeSpells(true);
        summons.DespawnAll();
        pools.clear();
        Hold(true);
        me->CastSpell(me, SPELL_PRESENCE_OF_THE_WILD_GOD_37088, true);
        for (Player* player : RandomPlayers(40, 150.0f))
            player->CastSpell(player, SPELL_PRESENCE_OF_THE_WILD_GOD_37088, true);
    }

    void Bless()
    {
        phase = PHASE_HORRORS;
        phaseTimer = 98000;
        horror = 2000;
        ReleasePlayers();
        for (Player* player : GetPlayers())
        {
            // or the blessing itself, which heals, would hurt them
            player->RemoveAurasDueToSpell(SPELL_MIND_SHATTERING_RUMBLE_37081);
            if (player->IsAlive())
                player->CastSpell(player, SPELL_BLESSING_OF_THE_BEAR_GOD_37089, true);
        }
    }

    void Resume()
    {
        phase = PHASE_LAST;
        me->RemoveAurasDueToSpell(SPELL_PRESENCE_OF_THE_WILD_GOD_37088);
        Hold(false);
        thrash = 6000;
        rumble = 20000;
        fire = 12000;
        pool = 24000;
        fiends = 0;
        horror = 1000;
        roar = 14000;
        DoZoneInCombat();
    }

    bool IsTalking() const { return phase == PHASE_PRESENCE || phase == PHASE_HORRORS; }

    void EnterEvadeMode(EvadeReason why) override
    {
        // While he is held nobody can be fought; the script itself sees when all are dead.
        if (IsTalking() && IsAnybodyAlive())
            return;
        ReleasePlayers();
        TimbermawBossAI::EnterEvadeMode(why);
    }

    void JustDied(Unit* killer) override
    {
        ReleasePlayers();
        TimbermawBossAI::JustDied(killer);
    }

    void DamageTaken(Unit* /*dealer*/, uint32& damage, DamageEffectType /*type*/, SpellSchoolMask /*school*/) override
    {
        if (IsTalking())
            damage = 0;
        // Nobody skips the talk with the real Ursol.
        else if (phase == PHASE_CORRUPTED && damage >= me->GetHealth())
            damage = me->GetHealth() - 1;
    }

    bool IsAnybodyAlive()
    {
        for (Player* player : AlivePlayers(me, 150.0f))
            if (!player->IsGameMaster())
                return true;
        return false;
    }

    void UpdateTalk(uint32 diff)
    {
        if (!IsAnybodyAlive())
        {
            EnterEvadeMode(EVADE_REASON_NO_HOSTILES);
            return;
        }
        bool const over = Ready(phaseTimer, diff);
        if (phase == PHASE_PRESENCE)
        {
            if (over)
                Bless();
        }
        else if (over)
            Resume();
        else if (phaseTimer > 10000 && Ready(horror, diff))
        {
            horror = 3000;
            SummonAttacker(NPC_URSAN_HORROR, 20.0f, 30.0f);
        }
    }

    void UpdateAI(uint32 diff) override
    {
        if (IsTalking())
        {
            UpdateTalk(diff);
            return;
        }

        if (!me->IsInCombat() && !me->IsInEvadeMode())
        {
            if (!guarded)
                CallGuards();
            ReactStates const react = IsGuarded() ? REACT_PASSIVE : REACT_AGGRESSIVE;
            if (!me->HasReactState(react))
                me->SetReactState(react);
        }
        if (!UpdateVictim())
            return;

        clock += diff;
        if (phase == PHASE_CORRUPTED)
        {
            if (me->GetHealthPct() <= 30.0f)
            {
                HoldBreath();
                return;
            }
            if (!corrupterCalled && Ready(corrupter, diff))
            {
                corrupterCalled = true;
                SummonAttacker(NPC_CORRUPTER, 25.0f, 30.0f);
            }
        }
        else
        {
            if (roar && Ready(roar, diff))
            {
                if (TryCast(me, SPELL_ROAR_OF_TERROR_37087))
                    me->TextEmote("Ursol bellows a mighty roar!", nullptr, true);
                else
                    roar = 1000;
            }
            if (Ready(horror, diff))
            {
                horror = 10000;
                SummonAttacker(NPC_URSAN_HORROR, 20.0f, 30.0f);
                SummonAttacker(NPC_URSAN_HORROR, 20.0f, 30.0f);
            }
        }

        CastWhenReady(thrash, diff, me, SPELL_BRUTALIZING_THRASH_37079, 16000);
        if (CastWhenReady(rumble, diff, me, SPELL_MIND_SHATTERING_RUMBLE_37081, 34000))
            me->TextEmote("Ursol bellows a tormented roar!", nullptr, true);
        CastWhenReady(fire, diff, me->GetVictim(), SPELL_NIGHTMARE_FIRE_37078, 24000);

        // One rises from every pool, and a pool stays for a minute.
        if (fiends && Ready(fiends, diff))
        {
            pools.erase(std::remove_if(pools.begin(), pools.end(), [this](auto const& p) { return p.second <= clock; }), pools.end());
            for (auto const& entry : pools)
                SummonAttacker(NPC_NIGHTMARE_FIEND, entry.first);
        }
        if (Ready(pool, diff))
        {
            for (Player* player : RandomPlayers(2))
                if (TryCast(player, SPELL_POOL_OF_NIGHTMARES_37084, true))
                    pools.emplace_back(player->GetPosition(), clock + 60000);
            fiends = 3000;
            pool = 15000;
        }
        DoMeleeAttackIfReady();
    }
};

struct CorrupterAI final : TimbermawAI
{
    explicit CorrupterAI(Creature* c) : TimbermawAI(c) { }

    uint32 lightning, chain, totem, shock;

    void Reset() override
    {
        lightning = 600;
        chain = 13000;
        totem = 19000;
        shock = 23000;
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;
        CastWhenReady(totem, diff, me, SPELL_TOTEM_OF_CORRUPTION_37075, 20500);
        CastWhenReady(shock, diff, me->GetVictim(), SPELL_ROTTEN_EARTH_SHOCK_37077, 24000);
        Unit* target = RandomTarget(SPELL_CHAIN_LIGHTNING_37076, true, true);
        CastWhenReady(chain, diff, target, SPELL_CHAIN_LIGHTNING_37076, 15000);
        CastWhenReady(lightning, diff, target, SPELL_TWISTED_LIGHTNING_37073, 3200);
        DoMeleeAttackIfReady();
    }
};

struct CorruptionTotemAI final : TimbermawAI
{
    explicit CorruptionTotemAI(Creature* c) : TimbermawAI(c) { }

    uint32 nova = 200;

    void Reset() override { me->SetCombatMovement(false); }
    void EnterEvadeMode(EvadeReason /*why*/) override { }
    void AttackStart(Unit* /*who*/) override { }
    void MoveInLineOfSight(Unit* /*who*/) override { }
    void UpdateAI(uint32 diff) override { CastWhenReady(nova, diff, me, SPELL_SHADOW_NOVA_37074, 3200); }
};

// Walks after one player and takes that player over when it gets there.
struct NightmareFiendAI final : TimbermawAI
{
    explicit NightmareFiendAI(Creature* c) : TimbermawAI(c) { }

    ObjectGuid preyGuid;
    uint32 reach = 1000;

    void MoveInLineOfSight(Unit* /*who*/) override { }

    void UpdateAI(uint32 diff) override
    {
        Player* prey = ObjectAccessor::GetPlayer(*me, preyGuid);
        if (prey && prey->GetCharmerGUID() == me->GetGUID())
            return;

        if (!prey || !prey->IsAlive() || prey->IsCharmed())
        {
            preyGuid.Clear();
            std::vector<Player*> players;
            for (Player* player : RandomPlayers(40, 60.0f))
                if (!player->IsCharmed())
                    players.push_back(player);
            if (players.empty())
                return;
            prey = players[urand(0, players.size() - 1)];
            preyGuid = prey->GetGUID();
            reach = 1000;
            me->CastSpell(prey, SPELL_FIXATE_37085, true);
            me->GetThreatMgr().AddThreat(prey, 1.0f, nullptr, true, true);
            me->GetThreatMgr().FixateTarget(prey);
            AttackStart(prey);
        }
        if (!UpdateVictim())
            return;
        if (Ready(reach, diff) && me->IsWithinMeleeRange(prey) && CanBeCharmed(prey))
        {
            prey->RemoveAurasDueToSpell(SPELL_FIXATE_37085, me->GetGUID());
            me->CastSpell(prey, SPELL_POSSESS_37086, true);
            reach = 5000;
        }
    }
};

struct UrsanHorrorAI final : TimbermawAI
{
    explicit UrsanHorrorAI(Creature* c) : TimbermawAI(c) { }

    uint32 sweep, gaze;

    void Reset() override
    {
        sweep = urand(4000, 7000);
        gaze = urand(6000, 12000);
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;
        CastWhenReady(sweep, diff, me->GetVictim(), SPELL_CORRUPTED_SWEEP_37091, urand(7000, 10000));
        if (Ready(gaze, diff))
        {
            Unit* target = SelectTarget(SelectTargetMethod::Random, 0, [this](Unit* u) { return u->IsPlayer() && u->GetMaxPower(POWER_MANA) && me->IsWithinDistInMap(u, 30.0f); });
            TryCast(target, SPELL_GAZE_INTO_THE_VOID_37090);
            gaze = urand(10000, 15000);
        }
        DoMeleeAttackIfReady();
    }
};

// 37081 - Mind-Shattering Rumble: while it lasts, healing spells hurt.
class turtle_mind_shattering_rumble final : public UnitScript
{
public:
    turtle_mind_shattering_rumble() : UnitScript("turtle_mind_shattering_rumble", true, { UNITHOOK_MODIFY_HEAL_RECEIVED }) { }

    // The core names healer and target the wrong way round for direct healing, but not for healing over time.
    void ModifyHealReceived(Unit* first, Unit* second, uint32& heal, SpellInfo const* spell) override
    {
        if (!first || !second || !spell || !heal || first->GetMapId() != MapTimbermawHold)
            return;
        bool const direct = spell->HasEffect(SPELL_EFFECT_HEAL) || spell->HasEffect(SPELL_EFFECT_HEAL_PCT) || !spell->HasAura(SPELL_AURA_PERIODIC_HEAL);
        Unit* healer = direct ? first : second;
        Unit* target = direct ? second : first;
        if (!healer->IsPlayer() || !target->IsPlayer())
            return;
        Aura* rumble = healer->GetAura(SPELL_MIND_SHATTERING_RUMBLE_37081);
        Unit* ursol = rumble ? rumble->GetCaster() : nullptr;
        if (!ursol)
            return;
        ursol->CastCustomSpell(SPELL_MIND_SHATTERING_RUMBLE_37080, SPELLVALUE_BASE_POINT0, int32(heal), target, true);
        heal = 0;
    }
};

// ---------------------------------------------------------------------------
// Peroth'arn
// ---------------------------------------------------------------------------
constexpr uint32 DirkPoints = 15;
constexpr uint32 DirkDirections = 24;

// Where he stands while he throws the dirks.
Position const DirkCenter = { -7564.3f, -3707.0f, 375.6f, 3.75f };

// In a ring around the clearing.
std::array<Position, 6> const Manipulators =
{{
    { -7498.3f, -3678.0f, 376.3f, 3.56f },
    { -7550.7f, -3652.4f, 377.3f, 4.47f },
    { -7592.2f, -3672.1f, 378.3f, 5.38f },
    { -7608.5f, -3711.5f, 376.5f, 0.10f },
    { -7558.6f, -3754.9f, 375.7f, 1.69f },
    { -7515.3f, -3717.4f, 376.5f, 2.93f }
}};

struct PerotharnAI final : TimbermawBossAI
{
    explicit PerotharnAI(Creature* c) : TimbermawBossAI(c, TYPE_PEROTHARN) { }

    enum Phase : uint32 { PHASE_HERALD = 0, PHASE_DIRKS, PHASE_VULNERABLE };
    enum HiredSpells : uint32 { SPELL_DISARM = 676, SPELL_INTERCEPT = 20252 };

    uint32 phase;
    uint32 spiral, spiralTick, flames, miasma, burst, dirk, pause, hiredDisarm, hiredLeap;
    bool dirkThrown;
    float dirkAngle;
    ObjectGuid spiralTarget;

    void Reset() override
    {
        Hold(false);
        me->RemoveAurasDueToSpell(SPELL_NIGHTMARISH_ABSORPTION_36832);
        me->RemoveAurasDueToSpell(SPELL_TAINTED_BLADE_36839);
        phase = PHASE_HERALD;
        spiral = 5000;
        spiralTick = 2000;
        flames = 8000;
        miasma = 30000;
        burst = 38000;
        dirk = 0;
        pause = 0;
        hiredDisarm = 4000;
        hiredLeap = 0;
        dirkThrown = false;
        dirkAngle = 0.0f;
        spiralTarget.Clear();
    }

    void EnterEvadeMode(EvadeReason why) override
    {
        // The torch calls him again.
        TimbermawBossAI::EnterEvadeMode(why);
        me->DespawnOrUnsummon(5s);
    }

    // Whoever stands beside the carrier burns.
    void UpdateSpiral(uint32 diff)
    {
        if (!Ready(spiralTick, diff))
            return;
        spiralTick = 2000;
        Player* carrier = ObjectAccessor::GetPlayer(*me, spiralTarget);
        if (!carrier || !carrier->HasAura(SPELL_SPIRAL_OF_HELLFIRE_36759))
            return;
        for (Player* player : AlivePlayers(me, 200.0f))
            if (player != carrier && player->IsWithinDistInMap(carrier, 5.0f))
                TryCast(player, SPELL_SPIRAL_OF_HELLFIRE_36761, true);
    }

    void BeginDirks()
    {
        phase = PHASE_DIRKS;
        dirk = 2000;
        dirkThrown = false;
        hiredDisarm = 4000;
        me->InterruptNonMeleeSpells(true);
        me->NearTeleportTo(DirkCenter.GetPositionX(), DirkCenter.GetPositionY(), DirkCenter.GetPositionZ(), me->GetOrientation());
        Hold(true);
        me->SetTarget(ObjectGuid::Empty);
        me->CastSpell(me, SPELL_NIGHTMARISH_ABSORPTION_36832, true);
    }

    void CastAlongDirk(uint32 spell)
    {
        for (uint32 i = 1; i <= DirkPoints; ++i)
        {
            float const x = DirkCenter.GetPositionX() + i * 3.0f * std::cos(dirkAngle);
            float const y = DirkCenter.GetPositionY() + i * 3.0f * std::sin(dirkAngle);
            float z = DirkCenter.GetPositionZ() + 2.0f;
            me->UpdateGroundPositionZ(x, y, z);
            me->CastSpell(x, y, z, spell, true);
        }
    }

    // A line is marked on the ground; two seconds later the dirk flies along it.
    void UpdateDirks(uint32 diff)
    {
        if (!Ready(dirk, diff))
            return;

        if (!dirkThrown)
        {
            // One of 24 directions, wherever the players are.
            dirkAngle = urand(0, DirkDirections - 1) * 2 * float(M_PI) / DirkDirections;
            me->SetFacingTo(dirkAngle);
            CastAlongDirk(SPELL_DIRK_OF_THE_BEAST_36834);
            dirkThrown = true;
            dirk = 2000;
            return;
        }

        dirkThrown = false;
        dirk = 500;
        CastAlongDirk(SPELL_DIRK_OF_THE_BEAST_36835);
        for (Player* player : RandomPlayers(40))
        {
            float const dx = player->GetPositionX() - DirkCenter.GetPositionX();
            float const dy = player->GetPositionY() - DirkCenter.GetPositionY();
            float const along = dx * std::cos(dirkAngle) + dy * std::sin(dirkAngle);
            float const beside = std::abs(dy * std::cos(dirkAngle) - dx * std::sin(dirkAngle));
            if (along < 0.0f || along > DirkPoints * 3.0f + 2.0f || beside > 2.5f)
                continue;
            me->CastSpell(player, SPELL_DIRK_OF_THE_BEAST_36836, true);
            if (!CanBeCharmed(player))
                continue;
            // The spell has ten seconds, in the fight it lasts until the next dirk.
            me->CastSpell(player, SPELL_SATYR_CURSE_36833, true);
            TuneAura(player->GetAura(SPELL_SATYR_CURSE_36833), 2500);
        }
        TryCast(me, SPELL_DIRK_OF_THE_BEAST_36837, true);
    }

    // Bots do not know this trick by themselves. Without a real warrior in the raid one of
    // them disarms him, a few seconds after the shield is broken (our own rule).
    void UpdateHiredDisarm(uint32 diff)
    {
        if (me->HasAura(SPELL_NIGHTMARISH_ABSORPTION_36832))
        {
            hiredDisarm = 4000;
            return;
        }
        Ready(hiredLeap, diff);
        if (!Ready(hiredDisarm, diff))
            return;

        Player* hired = nullptr;
        for (Player* player : RandomPlayers(40))
        {
            if (!player->IsClass(CLASS_WARRIOR) || player->IsCharmed())
                continue;
            if (IsRealPlayer(player))
                return;
            if (!hired || player->GetExactDist(me) < hired->GetExactDist(me))
                hired = player;
        }
        if (!hired)
            return;
        if (hired->IsWithinMeleeRange(me))
        {
            hired->CastSpell(me, SPELL_DISARM, true);
            hiredDisarm = 1500;
        }
        // His own movement leads him away again, so he strikes as soon as he lands.
        else if (!hiredLeap)
        {
            hiredLeap = 4000;
            if (hired->CastSpell(me, SPELL_INTERCEPT, true) != SPELL_CAST_OK)
                hired->GetMotionMaster()->MoveChase(me);
        }
    }

    // His shield keeps the dirk in his hand. Once it is broken, a disarm ends his throwing.
    void SpellHit(Unit* /*caster*/, SpellInfo const* spell) override
    {
        if (phase == PHASE_DIRKS && !me->HasAura(SPELL_NIGHTMARISH_ABSORPTION_36832) && spell->HasAura(SPELL_AURA_MOD_DISARM))
            BecomeVulnerable();
    }

    void BecomeVulnerable()
    {
        phase = PHASE_VULNERABLE;
        me->TextEmote("Peroth'arn becomes vulnerable!", nullptr, true);
        TryCast(me, SPELL_TAINTED_BLADE_36839, true);
        Hold(false);
        if (Unit* victim = me->GetVictim())
            me->SetTarget(victim->GetGUID());
        // The other timers go on where the dirks stopped them.
        pause = 8000;
        burst = 33300;
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        UpdateSpiral(diff);
        // The last line is still struck after the disarm.
        if (phase == PHASE_DIRKS || dirkThrown)
            UpdateDirks(diff);
        if (phase == PHASE_DIRKS)
        {
            UpdateHiredDisarm(diff);
            return;
        }
        if (pause)
        {
            Ready(pause, diff);
            DoMeleeAttackIfReady();
            return;
        }
        if (phase == PHASE_HERALD && me->GetHealthPct() <= 50.0f)
        {
            BeginDirks();
            return;
        }

        if (phase == PHASE_VULNERABLE)
            CastWhenReady(burst, diff, me, SPELL_NIGHTMARE_BURST_36840, 30000);
        if (CastWhenReady(miasma, diff, me, SPELL_NIGHTMARE_MIASMA_36763, 50000))
            for (Position const& spot : Manipulators)
                if (Creature* manipulator = me->SummonCreature(NPC_MANIPULATOR, spot, TEMPSUMMON_TIMED_DESPAWN_OUT_OF_COMBAT, 60000))
                    manipulator->SetInCombatWithZone();
        if (Ready(spiral, diff))
            // it reaches only fifteen yards
            if (Unit* target = RandomTarget(SPELL_SPIRAL_OF_HELLFIRE_36759, false, true))
                if (TryCast(target, SPELL_SPIRAL_OF_HELLFIRE_36759, true))
                {
                    spiralTarget = target->GetGUID();
                    spiral = 15000;
                }
        if (Ready(flames, diff))
        {
            for (Player* player : RandomPlayers(4))
                TryCast(player, SPELL_FLAMES_OF_PURGATION_36825, true);
            me->TextEmote("Peroth'arn casts Flames of Purgation!", nullptr, true);
            flames = 27000;
        }
        DoMeleeAttackIfReady();
    }
};

struct ManipulatorAI final : TimbermawAI
{
    explicit ManipulatorAI(Creature* c) : TimbermawAI(c) { }

    uint32 bolt, charm;

    void Reset() override
    {
        me->SetCombatMovement(false);
        bolt = 200;
        charm = urand(6000, 16000);
    }

    void JustDied(Unit* /*killer*/) override { me->CastSpell(me, SPELL_ENERGY_EXPULSION_36831, true); }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;
        if (Ready(charm, diff))
        {
            Unit* target = SelectTarget(SelectTargetMethod::Random, 1, 0.0f, true);
            if (target && CanBeCharmed(target->ToPlayer()) && TryCast(target, SPELL_ALLURING_POWER_36827))
                charm = 20000;
        }
        CastWhenReady(bolt, diff, RandomTarget(SPELL_TEARING_DARKNESS_36830, true, true), SPELL_TEARING_DARKNESS_36830, 2000);
    }
};

// 36825 - Flames of Purgation: bursts at the end, and everybody near runs in fear.
class spell_turtle_flames_of_purgation final : public AuraScript
{
    PrepareAuraScript(spell_turtle_flames_of_purgation);
    void Removed(AuraEffect const*, AuraEffectHandleModes)
    {
        Unit* caster = GetCaster();
        if (GetTargetApplication()->GetRemoveMode() != AURA_REMOVE_BY_EXPIRE || !caster || !caster->IsAlive() || !caster->IsCreature())
            return;
        for (Player* player : AlivePlayers(caster->ToCreature(), 200.0f))
            if (player->IsWithinDistInMap(GetTarget(), 8.0f))
                caster->CastSpell(player, SPELL_FLAMES_OF_PURGATION_36826, true);
    }
    void Register() override
    {
        AfterEffectRemove += AuraEffectRemoveFn(spell_turtle_flames_of_purgation::Removed, EFFECT_0, SPELL_AURA_ANY, AURA_EFFECT_HANDLE_REAL);
    }
};
} // namespace

void AddSC_turtle_timbermaw_hold_deep()
{
    RegisterAI(NPC_KRONN, &TimbermawFactory<KronnAI>);
    RegisterAI(NPC_DREAMFORM, &TimbermawFactory<DreamformAI>);
    RegisterAI(NPC_DREADFUL_MIASMA, &TimbermawFactory<DreadfulMiasmaAI>);
    RegisterAI(NPC_INVADING_MIASMA, &TimbermawFactory<InvadingMiasmaAI>);
    RegisterAI(NPC_XAVIAN_IMAGE, &TimbermawFactory<XavianAI>);
    RegisterAI(NPC_XAVIAN_FORM, &TimbermawFactory<XavianAI>);
    RegisterAI(NPC_TRIOCH, &TimbermawFactory<TriochAI>);
    RegisterAI(NPC_EXPULSION, &TimbermawFactory<ExpulsionAI>);
    RegisterAI(NPC_SELENAXX, &TimbermawFactory<SelenaxxAI>);
    RegisterAI(NPC_WARLOCK, &TimbermawFactory<ImpishFiendAI>);
    RegisterAI(NPC_FLAMESLINGER, &TimbermawFactory<ImpishFiendAI>);
    RegisterAI(NPC_URSOL, &TimbermawFactory<UrsolAI>);
    RegisterAI(NPC_CORRUPTER, &TimbermawFactory<CorrupterAI>);
    RegisterAI(NPC_CORRUPTION_TOTEM, &TimbermawFactory<CorruptionTotemAI>);
    RegisterAI(NPC_NIGHTMARE_FIEND, &TimbermawFactory<NightmareFiendAI>);
    RegisterAI(NPC_URSAN_HORROR, &TimbermawFactory<UrsanHorrorAI>);
    RegisterAI(NPC_PEROTHARN, &TimbermawFactory<PerotharnAI>);
    RegisterAI(NPC_MANIPULATOR, &TimbermawFactory<ManipulatorAI>);
    RegisterSpellScript(spell_turtle_ultimate_sacrifice);
    RegisterSpellScript(spell_turtle_flame_spew);
    RegisterSpellScript(spell_turtle_oozing_expulsion);
    RegisterSpellScript(spell_turtle_flames_of_purgation);
    new turtle_timbermaw_dream_leaver();
    new turtle_go_dimensional_portal();
    new turtle_mind_shattering_rumble();
}
