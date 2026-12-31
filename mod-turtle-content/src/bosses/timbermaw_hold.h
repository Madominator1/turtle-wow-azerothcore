/*
 * mod-turtle-content - Timbermaw Hold (map 819), the raid of Turtle WoW 1.18.1: what its files share.
 *
 * What the enemies do and when follows the research of Thorsten42
 * (https://github.com/Thorsten42/vmangos, branch tortoise-1181, GPL-2.0), written
 * again for AzerothCore. Values he marks as estimated are marked here too.
 */

#ifndef MOD_TURTLE_CONTENT_TIMBERMAW_HOLD_H
#define MOD_TURTLE_CONTENT_TIMBERMAW_HOLD_H

#include "InstanceScript.h"
#include "timbermaw_hold_spells.h"
#include "tower_of_karazhan.h"

namespace TimbermawHold
{
    constexpr uint32 MapTimbermawHold = 819;

    enum Encounter : uint32
    {
        TYPE_KARRSH = 0,
        TYPE_ROTGROWL,
        TYPE_LOKTANAG,
        TYPE_ORMANOS,
        TYPE_KRONN,
        TYPE_PARTATH,
        TYPE_TRIOCH,
        TYPE_SELENAXX,
        TYPE_URSOL,
        TYPE_PEROTHARN,
        MAX_ENCOUNTER,
        MAX_BRAZIER = 4
    };

    enum Entries : uint32
    {
        NPC_KARRSH           = 62934,
        NPC_SENTINEL         = 51297,
        NPC_ROTGROWL         = 62936,
        NPC_KODIAK           = 62937,
        NPC_LOKTANAG         = 2139,
        NPC_GLOBULE          = 2141,
        NPC_ORMANOS          = 62935,
        NPC_TREMOR           = 51608,
        NPC_SON_OF_ORMANOS   = 51609,
        NPC_KRONN            = 62938,
        NPC_DREADFUL_MIASMA  = 57646,
        NPC_INVADING_MIASMA  = 57647,
        NPC_XAVIAN_IMAGE     = 57648,
        NPC_XAVIAN_FORM      = 57649,
        NPC_DREAMFORM        = 60699,
        NPC_PARTATH          = 62941,
        NPC_ILLUMINATOR      = 62942,
        NPC_SHADOWKEEPER     = 62943,
        NPC_TRIOCH           = 62946,
        NPC_EXPULSION        = 65152,
        NPC_SELENAXX         = 62940,
        NPC_GEODE            = 59816,
        NPC_WARLOCK          = 62944,
        NPC_FLAMESLINGER     = 62970,
        NPC_URSOL            = 62947,
        NPC_CORRUPTER        = 9995301,
        NPC_URSAN_HORROR     = 9995302,
        NPC_NIGHTMARE_FIEND  = 9995303,
        NPC_CORRUPTION_TOTEM = 9995304,
        NPC_PEROTHARN        = 60686,
        NPC_MANIPULATOR      = 60684,

        GO_BRAZIER_FIRST     = 300602,
        GO_BARRIER_OF_URSOL  = 300606,
        GO_DREAM_PORTAL      = 210287
    };

    constexpr uint32 PHASE_DREAM = 2;

    using TurtleTower::AlivePlayers;
    using TurtleTower::IsRealPlayer;

    template<class T> CreatureAI* TimbermawFactory(Creature* c)
    {
        return c->GetMapId() == MapTimbermawHold ? new T(c) : nullptr;
    }

    // What everything that fights here can do.
    struct TimbermawAI : public TurtleTower::HallsAI
    {
        explicit TimbermawAI(Creature* creature) : HallsAI(creature) { }

        // Up to count different players of the fight.
        std::vector<Player*> RandomPlayers(uint32 count, float range = 100.0f)
        {
            std::vector<Player*> players;
            for (Player* player : AlivePlayers(me, range))
                if (!player->IsGameMaster() && me->IsValidAttackTarget(player))
                    players.push_back(player);
            while (players.size() > count)
                players.erase(players.begin() + urand(0, players.size() - 1));
            return players;
        }

        // Somebody has to stay free, or the enemies lose the fight's last opponent.
        bool CanBeCharmed(Player const* target)
        {
            if (!target || target->IsCharmed() || !target->IsAlive())
                return false;
            for (Player* player : AlivePlayers(me, 100.0f))
                if (player != target && !player->IsCharmed() && !player->IsGameMaster())
                    return true;
            return false;
        }

        // He stays where he is and strikes nobody, but the fight goes on.
        void Hold(bool hold)
        {
            if (hold)
            {
                me->StopMoving();
                me->SetControlled(true, UNIT_STATE_ROOT);
            }
            else if (me->HasUnitState(UNIT_STATE_ROOT))
                me->SetControlled(false, UNIT_STATE_ROOT);
        }

        Position Around(float distance, float angle)
        {
            Position pos = me->GetPosition();
            me->GetNearPoint(me, pos.m_positionX, pos.m_positionY, pos.m_positionZ, 0.0f, distance, angle);
            return pos;
        }
    };

    // The bosses also keep the state of their encounter.
    struct TimbermawBossAI : public TimbermawAI
    {
        TimbermawBossAI(Creature* creature, uint32 type) : TimbermawAI(creature), encounter(type), instance(creature->GetInstanceScript()) { }

        uint32 const encounter;
        InstanceScript* const instance;

        void SetEncounter(EncounterState state)
        {
            if (instance && instance->GetBossState(encounter) != DONE)
                instance->SetBossState(encounter, state);
        }

        void JustEngagedWith(Unit* /*who*/) override
        {
            SetEncounter(IN_PROGRESS);
            DoZoneInCombat();
        }

        void EnterEvadeMode(EvadeReason why) override
        {
            SetEncounter(FAIL);
            TimbermawAI::EnterEvadeMode(why);
        }

        void JustDied(Unit* killer) override
        {
            SetEncounter(DONE);
            TimbermawAI::JustDied(killer);
        }
    };
}

#endif