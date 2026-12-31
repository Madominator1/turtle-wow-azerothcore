/*
 * mod-turtle-content - Tower of Karazhan (map 814): what its boss files share.
 *
 * Rupturan, Mephistroth, the Queen, the ways through the raid and many timers
 * follow the research of Thorsten42 (https://github.com/Thorsten42/vmangos,
 * branch tortoise-1181, GPL-2.0), written again for AzerothCore. Values he
 * marks as estimated are marked here too.
 */

#ifndef MOD_TURTLE_CONTENT_TOWER_OF_KARAZHAN_H
#define MOD_TURTLE_CONTENT_TOWER_OF_KARAZHAN_H

#include "turtle_boss_common.h"
#include "Map.h"
#include "WorldSession.h"

// The BossScripts switch, defined in the registry.
bool TurtleTowerScriptsEnabled();

namespace TurtleTower
{
    constexpr uint32 MapTower = 814;

    enum : uint32
    {
        NpcLingeringDoom  = 60062,
        SpellDoomBlast    = 665916, // 40004
        SpellDoomDispelled = 665917, // 40005
        SpellDoomOfMedivh = 665918, // 40006
        SpellCorruption   = 665963  // 52674
    };

    template<class T> CreatureAI* TowerFactory(Creature* c)
    {
        return c->GetMapId() == MapTower ? new T(c) : nullptr;
    }

    inline std::vector<Player*> AlivePlayers(Creature* source, float range)
    {
        std::vector<Player*> result;
        for (auto const& ref : source->GetMap()->GetPlayers())
            if (Player* player = ref.GetSource())
                if (player->IsAlive() && source->IsWithinDistInMap(player, range))
                    result.push_back(player);
        return result;
    }

    // Bots cannot be asked to stand still, to bow or to click on a portal.
    inline bool IsRealPlayer(Player const* player)
    {
        return player && player->GetSession() && !player->GetSession()->IsBot();
    }

    // Helpers of the later bosses: casting on timers, summons that leave with their master.
    struct HallsAI : public TurtleBoss::TurtleBossAI
    {
        explicit HallsAI(Creature* creature) : TurtleBossAI(creature) { }

        void JustEngagedWith(Unit* /*who*/) override { DoZoneInCombat(); }

        void EnterEvadeMode(EvadeReason why) override
        {
            summons.DespawnAll();
            TurtleBossAI::EnterEvadeMode(why);
        }

        void JustDied(Unit* /*killer*/) override { summons.DespawnAll(); }

        Unit* RandomPlayer() { return RandomTarget(0, false, true); }

        // Counts a timer down; true when it has run out.
        static bool Ready(uint32& timer, uint32 diff)
        {
            if (timer > diff)
            {
                timer -= diff;
                return false;
            }
            timer = 0;
            return true;
        }

        // Casts when the timer has run out and starts it again if the cast went off.
        bool CastWhenReady(uint32& timer, uint32 diff, Unit* target, uint32 spell, uint32 repeat, bool triggered = false)
        {
            if (!Ready(timer, diff) || !target || !TryCast(target, spell, triggered))
                return false;
            timer = repeat;
            return true;
        }
    };

    // Summoned things that neither move nor fight.
    struct StillAI : public TurtleBoss::TurtleBossAI
    {
        explicit StillAI(Creature* creature) : TurtleBossAI(creature) { }

        void Reset() override
        {
            me->SetCombatMovement(false);
            me->SetReactState(REACT_PASSIVE);
        }
        void AttackStart(Unit* /*who*/) override { }
        void MoveInLineOfSight(Unit* /*who*/) override { }
        void UpdateAI(uint32 /*diff*/) override { }
    };
}

#endif
