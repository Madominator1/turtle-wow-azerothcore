/*
 * mod-turtle-content - Tower of Karazhan: the Queen, Rupturan the Broken,
 * Mephistroth, and the ways through the raid. See tower_of_karazhan.h for the
 * source of the fights.
 */

#include "tower_of_karazhan.h"
#include "AreaTriggerScript.h"
#include "Chat.h"
#include "Config.h"
#include "CreatureScript.h"
#include "GameObjectAI.h"
#include "GameObjectScript.h"
#include "GameTime.h"
#include "Group.h"
#include "InstanceMapScript.h"
#include "InstanceScript.h"
#include "MotionMaster.h"
#include "ScriptedGossip.h"
#include "SpellScript.h"
#include "SpellScriptLoader.h"
#include <algorithm>
#include <array>

namespace
{
using namespace TurtleBoss;
using namespace TurtleTower;

// ---------------------------------------------------------------------------
// The Queen
// ---------------------------------------------------------------------------
enum QueenData : uint32
{
    NPC_QUEEN_IMAGE          = 59954,
    SPELL_CHARMING_PRESENCE  = 665919, // 41644
    SPELL_DARK_SUBSERVIENCE  = 665920, // 41647
    SPELL_QUEENS_FURY        = 665921, // 41649
    SPELL_QUEENS_FURY_DAMAGE = 665922  // 41648
};

// Her image charms one player and fades when that ends, at the latest when he is badly hurt.
struct QueenImageAI final : StillAI
{
    explicit QueenImageAI(Creature* c) : StillAI(c) { }

    ObjectGuid charmed;
    uint32 wait = 500;
    bool fading = false;

    bool Charm(Unit* player)
    {
        SpellCastResult const result = me->CastSpell(player, SPELL_CHARMING_PRESENCE, true);
        if (result != SPELL_CAST_OK)
            return false;
        charmed = player->GetGUID();
        return true;
    }

    void UpdateAI(uint32 diff) override
    {
        if (!me->IsAlive() || !HallsAI::Ready(wait, diff))
            return;
        wait = 500;
        if (fading)
        {
            me->KillSelf();
            return;
        }
        Player* player = ObjectAccessor::GetPlayer(*me, charmed);
        bool const held = player && player->IsAlive() && player->HasAura(SPELL_CHARMING_PRESENCE);
        if (held && player->GetHealthPct() >= 30.0f)
            return;
        if (held)
            player->RemoveAurasDueToSpell(SPELL_CHARMING_PRESENCE);
        fading = true;
        wait = 1500;
    }
};

// She cannot be hurt. Whoever bears her Dark Subservience has eight seconds to
// /bow or /kneel before her.
struct QueenAI final : HallsAI
{
    explicit QueenAI(Creature* c) : HallsAI(c) { }

    uint32 subservience, image, fury, furyTick, look;

    void Reset() override
    {
        me->SetCombatMovement(false);
        subservience = urand(8000, 10000);
        image = urand(12000, 16500);
        fury = 0;
        furyTick = 2000;
        look = 1000;
    }

    void ReceiveEmote(Player* player, uint32 emote) override
    {
        if ((emote == TEXT_EMOTE_BOW || emote == TEXT_EMOTE_KNEEL) && player->IsWithinDistInMap(me, 10.0f))
            player->RemoveAurasDueToSpell(SPELL_DARK_SUBSERVIENCE);
    }

    // Bots do not know the custom: they bow from where they stand.
    void LetBotsBow()
    {
        for (Player* player : AlivePlayers(me, 200.0f))
        {
            if (IsRealPlayer(player))
                continue;
            Aura* aura = player->GetAura(SPELL_DARK_SUBSERVIENCE);
            if (!aura || aura->GetDuration() > 4000)
                continue;
            player->HandleEmoteCommand(EMOTE_ONESHOT_BOW);
            player->RemoveAurasDueToSpell(SPELL_DARK_SUBSERVIENCE);
        }
    }

    uint32 LivingPieces()
    {
        uint32 count = 0;
        for (uint32 entry : { 59971u, 59968u, 59970u })
            if (me->FindNearestCreature(entry, 100.0f, true))
                ++count;
        return count;
    }

    void JustSummoned(Creature* summon) override
    {
        HallsAI::JustSummoned(summon);
        if (auto* ai = dynamic_cast<QueenImageAI*>(summon->AI()))
            // Another one if this one cannot be charmed.
            for (uint32 attempt = 0; attempt < 5; ++attempt)
                if (Unit* target = RandomPlayer())
                    if (ai->Charm(target))
                        break;
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        if (Ready(look, diff))
        {
            look = 1000;
            DoZoneInCombat(); // a charmed player leaves the fight, and she cannot be hurt
            LetBotsBow();
        }
        if (Ready(image, diff))
        {
            image = 12100;
            float x, y, z;
            me->GetNearPoint(me, x, y, z, 1.0f, 3.0f, me->GetOrientation());
            me->SummonCreature(NPC_QUEEN_IMAGE, Position(x, y, z, me->GetOrientation()), TEMPSUMMON_TIMED_OR_CORPSE_DESPAWN, 60000);
        }
        CastWhenReady(subservience, diff, RandomPlayer(), SPELL_DARK_SUBSERVIENCE, 12000);
        if (LivingPieces() < 2)
            CastWhenReady(fury, diff, me, SPELL_QUEENS_FURY, 10000, true);

        // Each stack of her fury burns the raid a little more.
        if (Aura* aura = me->GetAura(SPELL_QUEENS_FURY))
            if (Ready(furyTick, diff))
            {
                furyTick = 2000;
                CustomSpellValues values;
                values.AddSpellMod(SPELLVALUE_BASE_POINT0, BasePointsFor(me, SPELL_QUEENS_FURY_DAMAGE, EFFECT_0, 70.0f * aura->GetStackAmount()));
                TryCastCustom(me, SPELL_QUEENS_FURY_DAMAGE, values, true);
            }
    }
};

// ---------------------------------------------------------------------------
// Rupturan the Broken
// ---------------------------------------------------------------------------
enum RupturanData : uint32
{
    SPELL_SPLINTERED_EXILE  = 664818, // 51285
    SPELL_RUPTURE           = 664816, // 51283
    SPELL_SHIFTING_ROCK     = 664817, // 51284
    SPELL_MOLTEN_SURGE      = 664819, // 51286
    SPELL_CRUSHED_ARMOR     = 664821, // 51288
    SPELL_THROW_BOULDER     = 664822, // 51289
    SPELL_EARTHQUAKE        = 664824, // 51291
    SPELL_CREATE_EXILE      = 664826, // 51293
    SPELL_SPLINTERED_ARMOR  = 664827, // 51294
    SPELL_FRAGMENTAL_CLEAVE = 664828, // 51295
    SPELL_THROW_ROCK        = 664829, // 51296
    SPELL_BURNING_FLESH     = 664830, // 51297
    SPELL_IGNITE_ROCK       = 664831, // 51298
    SPELL_REFORM            = 664832, // 51299
    SPELL_IGNITE_EARTH      = 665957, // 52040
    SPELL_ERUPTION          = 665958, // 52041
    SPELL_DIRT_MOUND        = 665965, // 26092
    SPELL_GENERATE_ENERGY   = 665923, // 42021
    SPELL_ENERGY_EMISSION   = 665924, // 42022

    NPC_FELHEART            = 59901,
    NPC_DIRT_MOUND          = 59956,
    NPC_FRAGMENT            = 59957,
    NPC_CRUMBLING_EXILE     = 59960
};

constexpr int32 ACTION_REFORMED = 1;

// The highest threat that stands further than 15 yards away.
Unit* GetBoulderTarget(Creature* thrower)
{
    for (ThreatReference const* ref : thrower->GetThreatMgr().GetSortedThreatList())
        if (Unit* target = ref->GetVictim())
            if (target->IsPlayer() && target->IsAlive() && thrower->GetDistance(target) > 15.0f && thrower->GetDistance(target) < 45.0f && thrower->IsWithinLOSInMap(target))
                return target;
    return nullptr;
}

// He starts with four Crumbling Exiles. When he breaks, three fragments and the
// Felheart take his place. A fragment that sees another one die begins to
// Reform: the others have to fall before it is done.
struct RupturanAI final : HallsAI
{
    explicit RupturanAI(Creature* c) : HallsAI(c) { }

    bool broken = false;
    uint32 armor, ignite, boulder, earthquake, mound, heart, check;

    void Reset() override
    {
        Appear();
        armor = 6000;
        ignite = urand(12000, 14000);
        boulder = urand(15000, 17000);
        earthquake = 33000;
        mound = 13000;
        heart = 0;
        check = 2000;
    }

    void Appear()
    {
        if (!broken)
            return;
        broken = false;
        me->SetVisible(true);
        me->RemoveUnitFlag(UNIT_FLAG_NOT_SELECTABLE);
        me->SetCombatMovement(true);
    }

    std::list<Creature*> Exiles(float range)
    {
        std::list<Creature*> exiles;
        me->GetCreatureListWithEntryInGrid(exiles, NPC_CRUMBLING_EXILE, range);
        exiles.remove_if([](Creature* exile) { return !exile->GetSpawnId(); });
        return exiles;
    }

    void EnterEvadeMode(EvadeReason why) override
    {
        Appear();
        HallsAI::EnterEvadeMode(why);
        for (Creature* exile : Exiles(200.0f)) // the exiles belong to the fight
            if (!exile->IsAlive())
                exile->Respawn(true);
    }

    void JustEngagedWith(Unit* who) override
    {
        HallsAI::JustEngagedWith(who);
        for (Creature* exile : Exiles(60.0f))
            if (exile->IsAlive() && !exile->IsInCombat() && exile->IsAIEnabled)
                exile->AI()->AttackStart(who);
    }

    void Break()
    {
        broken = true;
        Yell(me, "Let the cracks of this world destroy you!");
        me->InterruptNonMeleeSpells(true);
        me->RemoveAurasDueToSpell(SPELL_EARTHQUAKE);
        me->SetHealth(1);
        me->SetCombatMovement(false);
        me->AttackStop();
        me->GetMotionMaster()->MoveIdle();
        me->StopMoving();
        me->SetUnitFlag(UNIT_FLAG_NOT_SELECTABLE);
        me->SetVisible(false);
        for (uint32 i = 0; i < 3; ++i)
        {
            float x, y, z;
            me->GetNearPoint(me, x, y, z, 1.0f, 3.0f, i * 2.0f * float(M_PI) / 3.0f);
            if (Creature* fragment = me->SummonCreature(NPC_FRAGMENT, Position(x, y, z, me->GetOrientation()), TEMPSUMMON_CORPSE_TIMED_DESPAWN, 10000))
                if (fragment->IsAIEnabled)
                    fragment->AI()->DoZoneInCombat();
        }
        heart = 1800;
    }

    void DamageTaken(Unit* /*attacker*/, uint32& damage, DamageEffectType, SpellSchoolMask) override
    {
        if (broken)
            damage = 0;
        else if (damage >= me->GetHealth())
        {
            damage = 0;
            Break();
        }
    }

    std::vector<Creature*> LivingFragments()
    {
        std::vector<Creature*> fragments;
        for (ObjectGuid const& guid : summons)
            if (Creature* summon = ObjectAccessor::GetCreature(*me, guid))
                if (summon->GetEntry() == NPC_FRAGMENT && summon->IsAlive())
                    fragments.push_back(summon);
        return fragments;
    }

    void SummonedCreatureDies(Creature* summon, Unit* killer) override
    {
        if (!broken || summon->GetEntry() != NPC_FRAGMENT)
            return;
        std::vector<Creature*> const fragments = LivingFragments();
        if (fragments.empty())
        {
            EndFight(killer);
            return;
        }
        // Whoever is left starts over with each death.
        for (Creature* fragment : fragments)
        {
            fragment->InterruptNonMeleeSpells(true);
            fragment->CastSpell(fragment, SPELL_REFORM, false);
        }
    }

    void EndFight(Unit* killer)
    {
        broken = false;
        me->SetVisible(true);
        me->RemoveUnitFlag(UNIT_FLAG_NOT_SELECTABLE);
        if (!killer || killer->IsCreature())
            if (Unit* player = RandomPlayer())
                killer = player;
        Unit::Kill(killer ? killer : me, me);
    }

    void DoAction(int32 action) override
    {
        if (action != ACTION_REFORMED || !broken)
            return;
        summons.DespawnAll();
        Appear();
        me->SetHealth(me->CountPctFromMaxHealth(50)); // estimated
        heart = 0;
        if (Unit* victim = SelectTarget(SelectTargetMethod::MaxThreat, 0))
            AttackStart(victim);
    }

    void SummonDirtMound()
    {
        Unit* target = SelectTarget(SelectTargetMethod::Random, 0, [this](Unit* u) { return u && u->IsPlayer() && !me->IsWithinMeleeRange(u); });
        if (!target)
            target = RandomPlayer();
        if (!target)
            return;
        // It breaks out of the ground at the edge of the fight.
        float x, y, z;
        target->GetNearPoint(me, x, y, z, 1.0f, 15.0f, frand(0.0f, 2.0f * float(M_PI)));
        if (Creature* earth = me->SummonCreature(NPC_DIRT_MOUND, Position(x, y, z, 0.0f), TEMPSUMMON_TIMED_DESPAWN, 15000))
        {
            if (earth->IsAIEnabled)
                earth->AI()->AttackStart(target);
            me->TextEmote("Rupturan commands the earth to crush " + target->GetName() + "!", target, true);
        }
    }

    void UpdateAI(uint32 diff) override
    {
        if (broken)
        {
            if (heart && Ready(heart, diff))
                if (Creature* felheart = me->SummonCreature(NPC_FELHEART, me->GetPosition(), TEMPSUMMON_MANUAL_DESPAWN))
                    if (felheart->IsAIEnabled)
                        felheart->AI()->DoZoneInCombat();
            // He is hidden: the raid is gone when nobody alive is left nearby.
            if (Ready(check, diff))
            {
                check = 2000;
                auto players = AlivePlayers(me, 150.0f);
                if (std::none_of(players.begin(), players.end(), [](Player* p) { return !p->IsGameMaster(); }))
                    EnterEvadeMode(EVADE_REASON_NO_HOSTILES);
            }
            return;
        }
        if (!UpdateVictim())
            return;

        if (Ready(mound, diff))
        {
            SummonDirtMound();
            mound = 7500;
        }
        CastWhenReady(armor, diff, me->GetVictim(), SPELL_CRUSHED_ARMOR, urand(6000, 9000));
        CastWhenReady(ignite, diff, RandomPlayer(), SPELL_IGNITE_EARTH, urand(14000, 17500));
        if (Ready(boulder, diff))
        {
            if (Unit* target = GetBoulderTarget(me))
                CastWhenReady(boulder, 0, target, SPELL_THROW_BOULDER, urand(14500, 17500));
            else
                boulder = 1000;
        }
        CastWhenReady(earthquake, diff, me, SPELL_EARTHQUAKE, 60000); // repeat estimated
        DoMeleeAttackIfReady();
    }
};

struct RupturanFragmentAI final : HallsAI
{
    explicit RupturanFragmentAI(Creature* c) : HallsAI(c) { }

    uint32 rock, armor, cleave, flesh, ignite, exile;

    void Reset() override
    {
        rock = 4300;
        armor = 5500;
        cleave = 13500;
        flesh = 19000;
        ignite = 24600;
        exile = urand(40000, 90000);
    }

    void JustSummoned(Creature* summon) override
    {
        HallsAI::JustSummoned(summon);
        if (summon->IsAIEnabled)
            summon->AI()->DoZoneInCombat();
    }

    // What it threw stays in the fight after its death; Rupturan's end clears the rest.
    void JustDied(Unit* /*killer*/) override { }

    void SpellHit(Unit* caster, SpellInfo const* spell) override
    {
        if (caster != me || !spell || spell->Id != SPELL_REFORM)
            return;
        if (TempSummon* self = me->ToTempSummon())
            if (Unit* owner = self->GetSummonerUnit())
                if (Creature* rupturan = owner->ToCreature())
                    rupturan->AI()->DoAction(ACTION_REFORMED);
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;
        if (me->HasUnitState(UNIT_STATE_CASTING))
        {
            for (uint32* timer : { &armor, &cleave, &flesh, &ignite, &exile, &rock })
                Ready(*timer, diff);
            return;
        }

        CastWhenReady(armor, diff, me->GetVictim(), SPELL_SPLINTERED_ARMOR, urand(6500, 14500));
        CastWhenReady(cleave, diff, me->GetVictim(), SPELL_FRAGMENTAL_CLEAVE, 13000);
        CastWhenReady(flesh, diff, RandomPlayer(), SPELL_BURNING_FLESH, 20000);  // repeat estimated
        CastWhenReady(ignite, diff, RandomPlayer(), SPELL_IGNITE_ROCK, 20000);   // repeat estimated
        CastWhenReady(exile, diff, RandomPlayer(), SPELL_CREATE_EXILE, 40000);   // repeat estimated
        if (Ready(rock, diff))
        {
            if (Unit* target = GetBoulderTarget(me))
                CastWhenReady(rock, 0, target, SPELL_THROW_ROCK, urand(14500, 17500));
            else
                rock = 1000;
        }
        DoMeleeAttackIfReady();
    }
};

// Fills with mana and burns the raid when it is full. Draining it helps.
struct FelheartAI final : HallsAI
{
    explicit FelheartAI(Creature* c) : HallsAI(c) { }

    uint32 generate, emission;

    void Reset() override
    {
        me->SetCombatMovement(false);
        me->setPowerType(POWER_MANA);
        me->SetMaxPower(POWER_MANA, 12000);
        me->SetPower(POWER_MANA, 0);
        me->SetRegeneratingPower(false);
        generate = 7800;
        emission = 0;
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;
        if (me->GetPower(POWER_MANA) >= me->GetMaxPower(POWER_MANA))
        {
            CastWhenReady(emission, diff, me, SPELL_ENERGY_EMISSION, 2000, true); // repeat estimated
            return;
        }
        if (CastWhenReady(generate, diff, me, SPELL_GENERATE_ENERGY, 30000))
            me->TextEmote("The Felheart begins to siphon the energy of Outland!", nullptr, true);
    }
};

struct CrumblingExileAI final : HallsAI
{
    explicit CrumblingExileAI(Creature* c) : HallsAI(c) { }

    uint32 rupture, rock, surge;

    void Reset() override
    {
        me->CastSpell(me, SPELL_SPLINTERED_EXILE, true);
        rupture = urand(16000, 26000);
        rock = urand(30000, 45000);
        surge = urand(4000, 15000);
    }

    void JustDied(Unit* /*killer*/) override { me->CastSpell(me, SPELL_ERUPTION, true); }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;
        CastWhenReady(rupture, diff, me->GetVictim(), SPELL_RUPTURE, urand(16000, 26000));
        CastWhenReady(rock, diff, me, SPELL_SHIFTING_ROCK, urand(30000, 45000));
        if (Ready(surge, diff))
            CastWhenReady(surge, 0, RandomTarget(SPELL_MOLTEN_SURGE, true, true), SPELL_MOLTEN_SURGE, urand(13000, 20000));
        DoMeleeAttackIfReady();
    }
};

// Follows the player it was called on and shakes the ground below it.
struct DirtMoundAI final : StillAI
{
    explicit DirtMoundAI(Creature* c) : StillAI(c) { }

    ObjectGuid target;
    bool shaking = false;

    void AttackStart(Unit* who) override
    {
        if (!target.IsEmpty() || !who)
            return;
        target = who->GetGUID();
        me->GetMotionMaster()->MoveFollow(who, 0.5f, 0.0f, MOTION_SLOT_ACTIVE, false, false);
    }

    void UpdateAI(uint32 /*diff*/) override
    {
        if (shaking)
            return;
        shaking = true;
        me->CastSpell(me, SPELL_DIRT_MOUND, true);
    }
};

// ---------------------------------------------------------------------------
// Mephistroth
// ---------------------------------------------------------------------------
enum MephistrothData : uint32
{
    SPELL_INSATIABLE_HUNGER    = 665925, // 51901
    SPELL_PAINFUL_INSOMNIA     = 665927, // 51903
    SPELL_CARRION_SWARM        = 665929, // 51906
    SPELL_NATHREZIM_TERROR     = 665930, // 51907
    SPELL_NIGHTMARE_CRAWLER    = 665931, // 51908
    SPELL_WAKING_NIGHTMARE     = 665932, // 51909
    SPELL_VAMPIRIC_CORRUPTION  = 665933, // 51910
    SPELL_VAMPIRIC_AURA        = 665934, // 51911
    SPELL_DOOM_OF_OUTLAND      = 665935, // 51912
    SPELL_DREAD_OF_OUTLAND     = 665936, // 51913
    SPELL_SLEEP_PARALYSIS_BURST = 665937, // 51914
    SPELL_SLEEP_PARALYSIS      = 665938, // 51915
    SPELL_SHACKLES             = 665939, // 51916
    SPELL_SHACKLE_SHATTER      = 665940, // 51917
    SPELL_DOOM_DOOMGUARD       = 665941, // 51918
    SPELL_DREAD_IMP            = 665942, // 51919
    SPELL_DOOM_DEATH           = 665943, // 51920
    SPELL_DREAD_DEATH          = 665944, // 51921
    SPELL_SHARDS_OF_HELLFURY   = 665945, // 51942
    SPELL_UNFATHOMED_HATRED    = 665946, // 51944
    SPELL_BURNING_HATRED       = 665948, // 51946
    SPELL_HELLFURY_CONVERGENCE = 665950, // 51947
    SPELL_RAIN_OF_OUTLAND      = 665952, // 51982
    SPELL_RAIN_IMPS            = 665953, // 51983
    SPELL_RAIN_START           = 665962, // 52672
    SPELL_ANTI_MAGIC_VISUAL    = 665956, // 52028

    NPC_MEPHISTROTH            = 93333,
    NPC_DEMONIC_EYE            = 93334,
    NPC_NIGHTMARE_CRAWLER      = 93335,
    NPC_HELLFIRE_DOOMGUARD     = 93336,
    NPC_HELLFURY_SHARD         = 93338
};

Position const ArenaCentre = { -7072.0f, -2944.0f, 356.2f, 0.0f };

// Where the shards stood in the original fights.
std::array<Position, 6> const ShardPositions =
{{
    { -7078.2f, -2990.3f, 357.1f, 1.45f }, { -7032.8f, -2922.8f, 357.1f, 3.6f }, { -7071.8f, -2896.6f, 357.1f, 4.75f },
    { -7036.0f, -2969.7f, 357.1f, 2.45f }, { -7117.2f, -2964.1f, 357.1f, 0.5f }, { -7114.0f, -2917.2f, 357.1f, 5.65f }
}};

// The timers are those of two original kills. At half health he takes the centre
// of his arena for 22 seconds and cannot be hurt; afterwards Shackles, Doom,
// Dread and Terror come faster.
struct MephistrothAI final : HallsAI
{
    explicit MephistrothAI(Creature* c) : HallsAI(c) { }

    bool rained, raining;
    uint32 nightmare, paralysis, swarm, vampiric, shards, terror, shackles, doom, hatred;
    uint32 landing, wipe, imps, rainEnd, shackled;
    std::vector<std::pair<ObjectGuid, Position>> shackledPlayers;

    void Reset() override
    {
        rained = raining = false;
        nightmare = urand(8000, 10000);
        swarm = urand(16000, 19000);
        shards = urand(17000, 22000);
        vampiric = urand(21500, 25000);
        paralysis = urand(28000, 30000);
        shackles = urand(75000, 85000);
        doom = shackles + 4000;
        terror = shackles + 7000;
        hatred = 1000;
        landing = wipe = imps = rainEnd = shackled = 0;
        shackledPlayers.clear();
        me->SetCombatMovement(true);
        me->RemoveAurasDueToSpell(SPELL_UNFATHOMED_HATRED);
        me->RemoveAurasDueToSpell(SPELL_RAIN_OF_OUTLAND);
    }

    void JustEngagedWith(Unit* who) override
    {
        HallsAI::JustEngagedWith(who);
        Yell(me, "I foresaw your arrival. Your defeat was written long before you set foot in this place!");
    }

    void JustSummoned(Creature* summon) override
    {
        HallsAI::JustSummoned(summon);
        if (summon->IsAIEnabled && summon->GetEntry() != NPC_HELLFURY_SHARD && summon->GetEntry() != NPC_DEMONIC_EYE)
            summon->AI()->DoZoneInCombat();
    }

    void SpellHit(Unit* caster, SpellInfo const* spell) override
    {
        if (caster != me || !spell)
            return;
        if (spell->Id == SPELL_SHARDS_OF_HELLFURY)
            landing = 2000;
        else if (spell->Id == SPELL_RAIN_OF_OUTLAND)
        {
            raining = true;
            imps = 3000;
            rainEnd = 26500;
            for (float angle : { 1.2f, 1.2f + float(M_PI) })
            {
                float x, y, z;
                me->GetNearPoint(me, x, y, z, 1.0f, 7.0f, angle);
                me->SummonCreature(NPC_HELLFIRE_DOOMGUARD, Position(x, y, z, angle), TEMPSUMMON_CORPSE_TIMED_DESPAWN, 10000);
            }
        }
        else if (spell->Id == SPELL_VAMPIRIC_AURA)
            me->CastSpell(me, SPELL_ANTI_MAGIC_VISUAL, true);
    }

    void SpellHitTarget(Unit* target, SpellInfo const* spell) override
    {
        if (!target || !spell || !target->IsPlayer())
            return;
        // Bots cannot hold still: only real players can shatter their shackles.
        if (spell->Id == SPELL_SHACKLES && IsRealPlayer(target->ToPlayer()))
        {
            shackled = 6000;
            shackledPlayers.emplace_back(target->GetGUID(), target->GetPosition());
        }
        else if (spell->Id == SPELL_SLEEP_PARALYSIS)
        {
            float x, y, z;
            target->GetNearPoint(me, x, y, z, 1.0f, 20.0f, frand(0.0f, 2.0f * float(M_PI))); // distance estimated
            if (Creature* eye = me->SummonCreature(NPC_DEMONIC_EYE, Position(x, y, z, 0.0f), TEMPSUMMON_TIMED_DESPAWN, 60000))
                if (eye->IsAIEnabled)
                    eye->AI()->AttackStart(target);
        }
    }

    void UpdateShackles(uint32 diff)
    {
        if (!shackled)
            return;
        for (auto itr = shackledPlayers.begin(); itr != shackledPlayers.end();)
        {
            Player* player = ObjectAccessor::GetPlayer(*me, itr->first);
            if (!player || !player->IsAlive() || !player->HasAura(SPELL_SHACKLES))
                itr = shackledPlayers.erase(itr);
            else if (player->GetExactDist(&itr->second) > 0.5f && !player->HasUnitState(UNIT_STATE_LOST_CONTROL))
            {
                player->RemoveAurasDueToSpell(SPELL_SHACKLES);
                player->CastSpell(player, SPELL_SHACKLE_SHATTER, true);
                itr = shackledPlayers.erase(itr);
            }
            else
                ++itr;
        }
        if (Ready(shackled, diff))
            shackledPlayers.clear();
    }

    bool IsShardAlive()
    {
        for (ObjectGuid const& guid : summons)
            if (Creature* shard = ObjectAccessor::GetCreature(*me, guid))
                if (shard->GetEntry() == NPC_HELLFURY_SHARD && shard->IsAlive())
                    return true;
        return false;
    }

    void UpdateShards(uint32 diff)
    {
        if (landing && Ready(landing, diff))
        {
            for (Position const& pos : ShardPositions)
                me->SummonCreature(NPC_HELLFURY_SHARD, pos, TEMPSUMMON_CORPSE_TIMED_DESPAWN, 5000);
            wipe = 26000;
        }
        // The shards have finished their work.
        if (wipe && Ready(wipe, diff) && IsShardAlive())
            me->CastSpell(me, SPELL_UNFATHOMED_HATRED, true);
    }

    bool UpdateRain(uint32 diff)
    {
        if (!raining)
            return false;
        if (Ready(imps, diff) && me->HasAura(SPELL_RAIN_OF_OUTLAND))
        {
            if (Unit* target = RandomPlayer())
                me->CastSpell(target, SPELL_RAIN_IMPS, true);
            imps = 3000;
        }
        if (!Ready(rainEnd, diff))
            return true;
        raining = false;
        me->SetCombatMovement(true);
        if (Unit* victim = me->GetVictim())
            me->GetMotionMaster()->MoveChase(victim);
        return false;
    }

    void CastDoomAndDread()
    {
        Unit* doomed = RandomPlayer();
        if (!doomed)
            return;
        me->CastSpell(doomed, SPELL_DOOM_OF_OUTLAND, true);
        if (Unit* dreaded = SelectTarget(SelectTargetMethod::Random, 0, [doomed](Unit* u) { return u && u->IsPlayer() && u->IsAlive() && u != doomed; }))
            me->CastSpell(dreaded, SPELL_DREAD_OF_OUTLAND, true);
    }

    void StartRain()
    {
        me->SetCombatMovement(false);
        me->AttackStop();
        me->GetMotionMaster()->MoveIdle();
        me->StopMoving();
        me->NearTeleportTo(ArenaCentre.GetPositionX(), ArenaCentre.GetPositionY(), ArenaCentre.GetPositionZ(), me->GetOrientation());
        if (me->CastSpell(me, SPELL_RAIN_START, false) != SPELL_CAST_OK)
            me->CastSpell(me, SPELL_RAIN_OF_OUTLAND, true);
        rained = true;
        rainEnd = 26500;
        imps = 5000;
        raining = true;
        // Counted from the end of the rain.
        shackles = 500;
        doom = 4000;
        terror = 6000;
        swarm = 4000;
        shards = std::max<uint32>(shards, 20000);
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        UpdateShackles(diff);
        UpdateShards(diff);
        if (UpdateRain(diff))
            return;

        // He spreads his spells: one at a time, and never into the middle of another.
        // The timers go on meanwhile.
        if (me->HasUnitState(UNIT_STATE_CASTING))
        {
            for (uint32* timer : { &shackles, &shards, &terror, &vampiric, &swarm, &nightmare, &paralysis, &doom })
                Ready(*timer, diff);
            return;
        }

        if (!rained && me->GetHealthPct() < 50.0f && !landing && !IsShardAlive())
        {
            StartRain();
            return;
        }

        CastWhenReady(shackles, diff, me, SPELL_SHACKLES, urand(40000, 70000));
        if (shards > diff || me->GetHealthPct() > (rained ? 5.0f : 55.0f))
            CastWhenReady(shards, diff, me, SPELL_SHARDS_OF_HELLFURY, urand(102000, 114000));
        CastWhenReady(terror, diff, me, SPELL_NATHREZIM_TERROR, 31500);
        if (me->GetHealthPct() < 20.0f)
            CastWhenReady(hatred, diff, me, SPELL_BURNING_HATRED, 30000); // repeat estimated
        CastWhenReady(vampiric, diff, me, SPELL_VAMPIRIC_AURA, urand(23000, 29000));
        CastWhenReady(swarm, diff, me, SPELL_CARRION_SWARM, urand(16000, 23000));
        CastWhenReady(nightmare, diff, RandomPlayer(), SPELL_WAKING_NIGHTMARE, urand(9000, 16000));
        CastWhenReady(paralysis, diff, RandomPlayer(), SPELL_SLEEP_PARALYSIS, urand(18000, 37000));
        if (Ready(doom, diff))
        {
            CastDoomAndDread();
            doom = urand(14000, 26000);
        }
        DoMeleeAttackIfReady();
    }
};

// They channel into Mephistroth from the edge of the arena.
struct HellfuryShardAI final : StillAI
{
    explicit HellfuryShardAI(Creature* c) : StillAI(c) { }

    uint32 start = 800;

    void UpdateAI(uint32 diff) override
    {
        if (!start || !HallsAI::Ready(start, diff))
            return;
        if (Creature* mephistroth = me->FindNearestCreature(NPC_MEPHISTROTH, 150.0f))
            me->CastSpell(mephistroth, SPELL_HELLFURY_CONVERGENCE, true);
    }
};

// Walks slowly to the sleeper. It bursts where it is when he is woken, or it kills him.
struct DemonicEyeAI final : StillAI
{
    explicit DemonicEyeAI(Creature* c) : StillAI(c) { }

    ObjectGuid sleeper;
    uint32 check = 1000;
    bool burst = false;

    void AttackStart(Unit* who) override
    {
        if (!sleeper.IsEmpty() || !who)
            return;
        sleeper = who->GetGUID();
        me->SetWalk(true);
        me->SetSpeed(MOVE_WALK, 0.8f); // estimated
        me->GetMotionMaster()->MoveFollow(who, 0.5f, 0.0f, MOTION_SLOT_ACTIVE, false, false);
    }

    void UpdateAI(uint32 diff) override
    {
        if (burst || !HallsAI::Ready(check, diff))
            return;
        check = 250;
        Player* player = ObjectAccessor::GetPlayer(*me, sleeper);
        bool const asleep = player && player->IsAlive() && player->HasAura(SPELL_SLEEP_PARALYSIS);
        if (asleep && me->GetDistance(player) > 1.0f)
            return;
        burst = true;
        me->CastSpell(me, SPELL_SLEEP_PARALYSIS_BURST, true);
        if (asleep)
            player->CastSpell(player, SPELL_DOOM_DEATH, true);
        me->DespawnOrUnsummon(1s);
    }
};

struct NightmareCrawlerAI final : HallsAI
{
    explicit NightmareCrawlerAI(Creature* c) : HallsAI(c) { }

    uint32 insomnia, hunger;

    void Reset() override
    {
        insomnia = urand(2700, 4900);
        hunger = 6000;
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;
        CastWhenReady(insomnia, diff, RandomPlayer(), SPELL_PAINFUL_INSOMNIA, 12000); // repeat estimated
        CastWhenReady(hunger, diff, me, SPELL_INSATIABLE_HUNGER, 10000);              // repeat estimated
        DoMeleeAttackIfReady();
    }
};

// 51909 - Waking Nightmare: the sleeper wakes, and a crawler comes out of his dream.
class spell_turtle_waking_nightmare final : public AuraScript
{
    PrepareAuraScript(spell_turtle_waking_nightmare);
    void Removed(AuraEffect const*, AuraEffectHandleModes)
    {
        if (GetTargetApplication()->GetRemoveMode() == AURA_REMOVE_BY_DEATH)
            return;
        if (Unit* caster = GetCaster())
            if (caster->IsAlive() && caster->IsInCombat())
                caster->CastSpell(GetTarget(), SPELL_NIGHTMARE_CRAWLER, true);
    }
    void Register() override
    {
        AfterEffectRemove += AuraEffectRemoveFn(spell_turtle_waking_nightmare::Removed, EFFECT_0, SPELL_AURA_ANY, AURA_EFFECT_HANDLE_REAL);
    }
};

// 51911 - Vampiric Aura: whoever dispels it makes him faster.
class spell_turtle_vampiric_aura final : public AuraScript
{
    PrepareAuraScript(spell_turtle_vampiric_aura);
    void Removed(AuraEffect const*, AuraEffectHandleModes)
    {
        Unit* target = GetTarget();
        if (GetCasterGUID() != target->GetGUID())
            return;
        target->RemoveAurasDueToSpell(SPELL_ANTI_MAGIC_VISUAL);
        if (GetTargetApplication()->GetRemoveMode() == AURA_REMOVE_BY_ENEMY_SPELL)
            target->CastSpell(target, SPELL_VAMPIRIC_CORRUPTION, true);
    }
    void Register() override
    {
        AfterEffectRemove += AuraEffectRemoveFn(spell_turtle_vampiric_aura::Removed, EFFECT_0, SPELL_AURA_ANY, AURA_EFFECT_HANDLE_REAL);
    }
};

// 51912 - Doom of Outland: kills unless it is dispelled, which calls a doomguard.
// 51913 - Dread of Outland: kills when it is dispelled, otherwise an imp comes.
class spell_turtle_curse_of_outland final : public AuraScript
{
    PrepareAuraScript(spell_turtle_curse_of_outland);
    void Removed(AuraEffect const*, AuraEffectHandleModes)
    {
        AuraRemoveMode const mode = GetTargetApplication()->GetRemoveMode();
        if (mode != AURA_REMOVE_BY_ENEMY_SPELL && mode != AURA_REMOVE_BY_EXPIRE)
            return;
        Unit* target = GetTarget();
        Unit* caster = GetCaster();
        if (!caster || !caster->IsAlive() || !caster->IsInCombat())
            return;
        bool const doom = GetId() == SPELL_DOOM_OF_OUTLAND;
        if (doom == (mode == AURA_REMOVE_BY_EXPIRE))
            target->CastSpell(target, doom ? SPELL_DOOM_DEATH : SPELL_DREAD_DEATH, true);
        else
            caster->CastSpell(target, doom ? SPELL_DOOM_DOOMGUARD : SPELL_DREAD_IMP, true);
    }
    void Register() override
    {
        AfterEffectRemove += AuraEffectRemoveFn(spell_turtle_curse_of_outland::Removed, EFFECT_0, SPELL_AURA_ANY, AURA_EFFECT_HANDLE_REAL);
    }
};

// 51982 - Rain of Outland: the boss script sends the imps, each time to another player.
class spell_turtle_rain_of_outland final : public AuraScript
{
    PrepareAuraScript(spell_turtle_rain_of_outland);
    void Tick(AuraEffect const*) { PreventDefaultAction(); }
    void Register() override
    {
        OnEffectPeriodic += AuraEffectPeriodicFn(spell_turtle_rain_of_outland::Tick, EFFECT_2, SPELL_AURA_PERIODIC_TRIGGER_SPELL);
    }
};

// 40006 - Doom of Medivh (Echo): dispelling it hurts and leaves an enemy behind.
class spell_turtle_doom_of_medivh final : public AuraScript
{
    PrepareAuraScript(spell_turtle_doom_of_medivh);
    void Removed(AuraEffect const*, AuraEffectHandleModes)
    {
        if (GetTargetApplication()->GetRemoveMode() != AURA_REMOVE_BY_ENEMY_SPELL)
            return;
        Unit* target = GetTarget();
        Unit* caster = GetCaster();
        if (!caster || !caster->IsAlive() || !caster->IsInCombat())
            return;
        caster->CastSpell(target, SpellDoomDispelled, true);
        caster->SummonCreature(NpcLingeringDoom, target->GetPosition(), TEMPSUMMON_TIMED_OR_CORPSE_DESPAWN, 30000);
    }
    void Register() override
    {
        AfterEffectRemove += AuraEffectRemoveFn(spell_turtle_doom_of_medivh::Removed, EFFECT_0, SPELL_AURA_ANY, AURA_EFFECT_HANDLE_REAL);
    }
};

// ---------------------------------------------------------------------------
// Resonating Crystal of a Manascale Suppressor: friends around it are immune to
// all but arcane damage, the crystal itself is not.
// ---------------------------------------------------------------------------
struct ManascaleCrystalAI final : StillAI
{
    explicit ManascaleCrystalAI(Creature* c) : StillAI(c) { }

    bool shielding = false;

    void UpdateAI(uint32 /*diff*/) override
    {
        if (!shielding)
        {
            shielding = true;
            me->CastSpell(me, 665959, true);
        }
        me->ApplySpellImmune(665959, IMMUNITY_SCHOOL, SPELL_SCHOOL_MASK_ALL & ~SPELL_SCHOOL_MASK_ARCANE, false);
    }
};

// ---------------------------------------------------------------------------
// The ways through the raid
// ---------------------------------------------------------------------------
enum TowerEncounter : uint32
{
    TYPE_GNARLMOON = 0,
    TYPE_INCANTAGOS,
    TYPE_ANOMALUS,
    TYPE_ECHO,
    TYPE_KING,
    TYPE_SANV,
    TYPE_RUPTURAN,
    TYPE_KRUUL,
    TYPE_MEPHISTROTH,
    TYPE_ORB, // the Scepter of Medivh has opened the way to Outland
    MAX_TYPE
};

constexpr std::array<uint32, 9> BossEntries = { 61939, 61946, 61951, 61958, 59967, 59981, 59961, 59991, 93333 };

enum TowerWays : uint32
{
    GO_GATE_OF_DESOLATION  = 5000241,
    ITEM_SCEPTER_OF_MEDIVH = 1041415,
    ITEM_TOWER_KEY         = 61234,
    TEXT_ORB               = 98301321,
    TEXT_PADAL             = 62030
};

Position const RockOfDesolation = { -6081.6f, -2358.3f, 56.1f, 4.0f };
Position const SeatOfDesolation = { -7016.0f, -2930.6f, 354.8f, 3.4f };

struct TowerInstance final : InstanceScript
{
    explicit TowerInstance(Map* map) : InstanceScript(map)
    {
        SetHeaders("TK");
        SetPersistentDataCount(MAX_TYPE);
    }

    ObjectGuid gate;

    bool IsDone(uint32 type)
    {
        if (type >= MAX_TYPE)
            return false;
        if (GetPersistentData(type))
            return true;
        // A raid begun before this script existed: the respawn times know who is dead.
        if (type < BossEntries.size())
            for (auto const& [spawnId, time] : instance->GetCreatureRespawnTimes())
                if (time > GameTime::GetGameTime().count())
                    if (CreatureData const* data = sObjectMgr->GetCreatureData(spawnId))
                        if (data->id == BossEntries[type])
                            return true;
        return false;
    }

    void OnUnitDeath(Unit* unit) override
    {
        if (!unit || !unit->IsCreature())
            return;
        for (uint32 type = 0; type < BossEntries.size(); ++type)
            if (unit->GetEntry() == BossEntries[type])
            {
                StorePersistentData(type, 1);
                if (type == TYPE_KRUUL)
                    if (GameObject* go = instance->GetGameObject(gate))
                        go->SetPhaseMask(PHASEMASK_NORMAL, true);
            }
    }

    // The gate is there from the start, but nobody sees it before Kruul is dead.
    void OnGameObjectCreate(GameObject* go) override
    {
        if (go->GetEntry() == GO_GATE_OF_DESOLATION)
        {
            gate = go->GetGUID();
            go->SetPhaseMask(IsDone(TYPE_KRUUL) ? PHASEMASK_NORMAL : 2, true);
        }
        InstanceScript::OnGameObjectCreate(go);
    }
};

class turtle_instance_tower_of_karazhan final : public InstanceMapScript
{
public:
    turtle_instance_tower_of_karazhan() : InstanceMapScript("turtle_instance_tower_of_karazhan", MapTower) { }
    InstanceScript* GetInstanceScript(InstanceMap* map) const override { return new TowerInstance(map); }
};

TowerInstance* GetTower(Player* player)
{
    return player->GetMapId() == MapTower ? dynamic_cast<TowerInstance*>(player->GetInstanceScript()) : nullptr;
}

// Bots do not click on portals: those of the group that stand near come along.
void SendThrough(Player* player, Position const& to)
{
    std::vector<Player*> companions;
    if (Group const* group = player->GetGroup())
        for (auto const& ref : player->GetMap()->GetPlayers())
            if (Player* other = ref.GetSource())
                if (other != player && other->GetGroup() == group && other->IsAlive() && !IsRealPlayer(other) &&
                    !other->IsInCombat() && other->IsWithinDistInMap(player, 40.0f))
                    companions.push_back(other);
    companions.push_back(player);
    for (Player* traveller : companions)
        traveller->TeleportTo(MapTower, to.GetPositionX(), to.GetPositionY(), to.GetPositionZ(), to.GetOrientation());
}

bool CanTravel(Player* player)
{
    if (player->GetMapId() != MapTower || !player->IsAlive())
        return false;
    if (player->IsInCombat())
    {
        ChatHandler(player->GetSession()).SendNotification(LANG_YOU_IN_COMBAT);
        return false;
    }
    return true;
}

// One raider with the scepter opens the way for the whole raid. The last steps
// to the scepter go through Naxxramas, which 3.3.5 keeps for level 80: the way
// is open as well once the King has fallen.
class turtle_go_medivhs_translocation_orb final : public GameObjectScript
{
public:
    turtle_go_medivhs_translocation_orb() : GameObjectScript("turtle_go_medivhs_translocation_orb") { }

    bool OnGossipHello(Player* player, GameObject* go) override
    {
        if (!CanTravel(player))
            return true;
        TowerInstance* tower = GetTower(player);
        if (tower && (tower->IsDone(TYPE_ORB) || tower->IsDone(TYPE_KING)))
        {
            SendThrough(player, RockOfDesolation);
            return true;
        }
        ClearGossipMenuFor(player);
        if (player->HasItemCount(ITEM_SCEPTER_OF_MEDIVH, 1))
            AddGossipItemFor(player, GOSSIP_ICON_CHAT, "Place Medivh's Scepter against the Translocation Orb.", GOSSIP_SENDER_MAIN, GOSSIP_ACTION_INFO_DEF);
        SendGossipMenuFor(player, TEXT_ORB, go->GetGUID());
        return true;
    }

    bool OnGossipSelect(Player* player, GameObject* /*go*/, uint32 /*sender*/, uint32 /*action*/) override
    {
        CloseGossipMenuFor(player);
        if (!CanTravel(player) || !player->HasItemCount(ITEM_SCEPTER_OF_MEDIVH, 1))
            return true;
        if (TowerInstance* tower = GetTower(player))
            tower->StorePersistentData(TYPE_ORB, 1);
        SendThrough(player, RockOfDesolation);
        return true;
    }
};

class turtle_go_gate_of_desolation final : public GameObjectScript
{
public:
    turtle_go_gate_of_desolation() : GameObjectScript("turtle_go_gate_of_desolation") { }

    bool OnGossipHello(Player* player, GameObject* /*go*/) override
    {
        TowerInstance* tower = GetTower(player);
        if (tower && tower->IsDone(TYPE_KRUUL) && CanTravel(player))
            SendThrough(player, SeatOfDesolation);
        return true;
    }
};

// Pa'dal at the entrance brings raiders to the bosses that are dead. The places
// for the Echo, Incantagos and Gnarlmoon come from recordings, the others are
// estimated.
struct Rift
{
    uint32 encounter;
    char const* option;
    Position to;
};

std::array<Rift, 6> const Rifts =
{{
    { TYPE_KRUUL,      "I have defeated Kruul, Highlord of the Burning Legion, and put his terror to an end.", { -7180.0f, -2878.3f, 13.5f, 3.1f } },
    { TYPE_SANV,       "I have braved outland, and have defeated the corrupted leader of the Draenei.", { -6447.0f, -2726.0f, 22.5f, 3.9f } },
    { TYPE_ECHO,       "The drifting echo of Medivh's spirit has been put to rest.", { -11230.0f, -1700.0f, 290.6f, 0.7f } },
    { TYPE_ANOMALUS,   "The unstable ley-lines within Karazhan have been eased, for now.", { -11318.7f, -1898.1f, 240.8f, 0.7f } },
    { TYPE_INCANTAGOS, "I have purged the Blue Dragonflights influence on the tower.", { -11334.2f, -1782.6f, 180.0f, 5.4f } },
    { TYPE_GNARLMOON,  "I have defeated the worgen keeper.", { -11129.1f, -1876.7f, 165.8f, 3.8f } }
}};

class turtle_npc_padal final : public CreatureScript
{
public:
    turtle_npc_padal() : CreatureScript("turtle_npc_padal") { }

    bool OnGossipHello(Player* player, Creature* creature) override
    {
        ClearGossipMenuFor(player);
        if (creature->IsQuestGiver())
            player->PrepareQuestMenu(creature->GetGUID());
        if (TowerInstance* tower = GetTower(player))
            for (uint32 i = 0; i < Rifts.size(); ++i)
                if (tower->IsDone(Rifts[i].encounter))
                    AddGossipItemFor(player, GOSSIP_ICON_CHAT, Rifts[i].option, GOSSIP_SENDER_MAIN, GOSSIP_ACTION_INFO_DEF + i);
        SendGossipMenuFor(player, TEXT_PADAL, creature->GetGUID());
        return true;
    }

    bool OnGossipSelect(Player* player, Creature* /*creature*/, uint32 /*sender*/, uint32 action) override
    {
        CloseGossipMenuFor(player);
        uint32 const rift = action - GOSSIP_ACTION_INFO_DEF;
        TowerInstance* tower = GetTower(player);
        if (tower && rift < Rifts.size() && tower->IsDone(Rifts[rift].encounter) && CanTravel(player))
            SendThrough(player, Rifts[rift].to);
        return true;
    }
};

// The entrance shares its portal with the Karazhan of The Burning Crusade:
// from level 68 this trigger does nothing, as before. When it lets the player
// through, the core's own teleport row does the rest (also for ghosts).
class turtle_at_tower_of_karazhan final : public AreaTriggerScript
{
public:
    turtle_at_tower_of_karazhan() : AreaTriggerScript("turtle_at_tower_of_karazhan") { }

    bool OnTrigger(Player* player, AreaTrigger const* /*trigger*/) override
    {
        if (!player->IsAlive())
            return false;
        if (player->GetLevel() > 67)
            return true;
        if (!player->IsGameMaster() && IsRealPlayer(player) && sConfigMgr->GetOption<bool>("TurtleContent.KarazhanTowerKey", true) &&
            (player->GetLevel() < 60 || !player->HasItemCount(ITEM_TOWER_KEY, 1)))
        {
            player->GetSession()->SendAreaTriggerMessage("You must be at least level 60 and have the Upper Karazhan Tower Key to enter.");
            return true;
        }
        return false;
    }
};
} // namespace

void AddSC_turtle_tower_of_karazhan_outland()
{
    RegisterAI(59953, &TowerFactory<QueenAI>);
    RegisterAI(NPC_QUEEN_IMAGE, &TowerFactory<QueenImageAI>);
    RegisterAI(52099, &TowerFactory<StillAI>);
    RegisterAI(59961, &TowerFactory<RupturanAI>);
    RegisterAI(NPC_FRAGMENT, &TowerFactory<RupturanFragmentAI>);
    RegisterAI(NPC_FELHEART, &TowerFactory<FelheartAI>);
    RegisterAI(NPC_CRUMBLING_EXILE, &TowerFactory<CrumblingExileAI>);
    RegisterAI(NPC_DIRT_MOUND, &TowerFactory<DirtMoundAI>);
    RegisterAI(NPC_MEPHISTROTH, &TowerFactory<MephistrothAI>);
    RegisterAI(NPC_HELLFURY_SHARD, &TowerFactory<HellfuryShardAI>);
    RegisterAI(NPC_DEMONIC_EYE, &TowerFactory<DemonicEyeAI>);
    RegisterAI(NPC_NIGHTMARE_CRAWLER, &TowerFactory<NightmareCrawlerAI>);
    RegisterAI(60061, &TowerFactory<ManascaleCrystalAI>);
    RegisterSpellScript(spell_turtle_waking_nightmare);
    RegisterSpellScript(spell_turtle_vampiric_aura);
    RegisterSpellScript(spell_turtle_curse_of_outland);
    RegisterSpellScript(spell_turtle_rain_of_outland);
    RegisterSpellScript(spell_turtle_doom_of_medivh);
    new turtle_instance_tower_of_karazhan();
    new turtle_go_medivhs_translocation_orb();
    new turtle_go_gate_of_desolation();
    new turtle_npc_padal();
    new turtle_at_tower_of_karazhan();
}
