/*
 * mod-turtle-content - The Black Morass, Turtle version (map 833).
 *
 * Ported from tortoise-wow-main src/scripts/dungeons/black_morass/black_morass_trash.cpp
 * (npc_shadeAI): the echo Time-Lord Epochronos summons at half health. In SmartAI a cast
 * that fails waits for a whole new cycle, and Lady Vashj's Chain Lightning lost its turn to
 * her Lightning Bolts; Turtle tries again on the next update, in a fixed order.
 *
 * Kept from Turtle: the plague timer restarts even when nobody could be hit, Lightning Cloud
 * only picks someone within melee distance, the echoes never scream (its timer is reset on
 * every update there).
 */

#include "turtle_boss_common.h"

using namespace TurtleBoss;

namespace
{
    enum BlackMorassEchoes : uint32
    {
        NPC_ECHO_LICH_KING    = 65117,
        NPC_ECHO_KAELTHAS     = 65118,
        NPC_ECHO_VASHJ        = 65119,

        // 6657xx: Turtle spells of the module (mod_turtle_995_black_morass_sorts.sql)
        SPELL_PLAGUE          = 19280,
        SPELL_DEATH_AND_DECAY = 665712,
        SPELL_DEATH_COIL      = 28412,
        SPELL_DARK_STRIKE     = 19777,
        SPELL_CONE_OF_FIRE    = 19630,
        SPELL_AMPLIFY_FLAMES  = 9482,
        SPELL_PYROBLAST       = 20228,
        SPELL_LIGHTNING_SHIELD = 20545,
        SPELL_CHAIN_LIGHTNING = 665721,
        SPELL_LIGHTNING_CLOUD = 26550,
        SPELL_LIGHTNING_BOLT  = 665714,
    };

    constexpr uint32 PLAGUE_TARGETS = 2;
    constexpr float AMPLIFY_RADIUS = 10.0f;

    struct npc_black_morass_echoAI : public TurtleBossAI
    {
        explicit npc_black_morass_echoAI(Creature* creature) : TurtleBossAI(creature) { }

        uint32 _plague = 0, _decay = 0, _coil = 0, _strike = 0;
        uint32 _cone = 0, _amplify = 0, _pyroblast = 0;
        uint32 _chain = 0, _cloud = 0, _bolt = 0;

        void Reset() override
        {
            _plague = 15000; _decay = 8000; _coil = 5000; _strike = 6000;
            _cone = 8000; _amplify = 500; _pyroblast = 10000;
            _chain = 8000; _cloud = 18000; _bolt = 1000;
        }

        void IsSummonedBy(WorldObject* /*summoner*/) override { me->SetInCombatWithZone(); }

        // Turtle's timers: the action is tried on every update once its time has come.
        static bool Due(uint32& timer, uint32 diff)
        {
            if (timer < diff)
                return true;
            timer -= diff;
            return false;
        }

        bool Cast(Unit* target, uint32 spell) { return !me->IsNonMeleeSpellCast(false) && TryCast(target, spell); }

        void CastWhenDue(uint32& timer, uint32 diff, Unit* target, uint32 spell, uint32 repeat)
        {
            if (Due(timer, diff) && Cast(target, spell))
                timer = repeat;
        }

        Unit* CloseTarget()
        {
            Creature* self = me;
            return SelectTarget(SelectTargetMethod::Random, 0, [self](Unit* u) { return u && u->IsAlive() && self->IsWithinDistInMap(u, ATTACK_DISTANCE); });
        }

        void UpdateLichKing(uint32 diff)
        {
            if (Due(_plague, diff))
            {
                uint32 count = 0;
                for (auto const& itr : me->GetMap()->GetPlayers())
                {
                    if (count >= PLAGUE_TARGETS)
                        break;
                    Player* player = itr.GetSource();
                    if (player && player->IsAlive() && !player->IsGameMaster() && !player->HasAura(SPELL_PLAGUE) && Cast(player, SPELL_PLAGUE))
                        ++count;
                }
                _plague = 15000;
            }
            CastWhenDue(_decay, diff, me->GetVictim(), SPELL_DEATH_AND_DECAY, 25000);
            CastWhenDue(_coil, diff, me->GetVictim(), SPELL_DEATH_COIL, 10000);
            CastWhenDue(_strike, diff, me->GetVictim(), SPELL_DARK_STRIKE, 6000);
            DoMeleeAttackIfReady();
        }

        void UpdateKaelthas(uint32 diff)
        {
            CastWhenDue(_cone, diff, me->GetVictim(), SPELL_CONE_OF_FIRE, 8000);
            if (Due(_amplify, diff) && Cast(me->GetVictim(), SPELL_AMPLIFY_FLAMES))
            {
                _amplify = 30000;
                for (auto const& itr : me->GetMap()->GetPlayers())
                    if (Player* player = itr.GetSource())
                        if (player->IsAlive() && !player->IsGameMaster() && player->GetExactDist(me) < AMPLIFY_RADIUS)
                            me->AddAura(SPELL_AMPLIFY_FLAMES, player);
            }
            CastWhenDue(_pyroblast, diff, me->GetVictim(), SPELL_PYROBLAST, 10000);
            DoMeleeAttackIfReady();
        }

        // She never swings, she only casts.
        void UpdateVashj(uint32 diff)
        {
            if (!me->HasAura(SPELL_LIGHTNING_SHIELD))
                me->AddAura(SPELL_LIGHTNING_SHIELD, me);
            CastWhenDue(_chain, diff, me->GetVictim(), SPELL_CHAIN_LIGHTNING, 8000);
            CastWhenDue(_cloud, diff, CloseTarget(), SPELL_LIGHTNING_CLOUD, 18000);
            CastWhenDue(_bolt, diff, me->GetVictim(), SPELL_LIGHTNING_BOLT, 1000);
        }

        void UpdateAI(uint32 diff) override
        {
            if (!UpdateVictim())
                return;
            switch (me->GetEntry())
            {
                case NPC_ECHO_LICH_KING: UpdateLichKing(diff); break;
                case NPC_ECHO_KAELTHAS: UpdateKaelthas(diff); break;
                case NPC_ECHO_VASHJ: UpdateVashj(diff); break;
                default: break;
            }
        }
    };

    CreatureAI* EchoAI(Creature* creature) { return new npc_black_morass_echoAI(creature); }
}

void AddSC_turtle_black_morass()
{
    RegisterAI(NPC_ECHO_LICH_KING, &EchoAI);
    RegisterAI(NPC_ECHO_KAELTHAS, &EchoAI);
    RegisterAI(NPC_ECHO_VASHJ, &EchoAI);
}
