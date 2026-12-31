/*
 * mod-turtle-content - scenes of the open world (995_*): Scythe of the Goddess, The Lost Tablets, the guards that
 * answer to emotes, the jukeboxes, the wishing fountains, the training camp of Durotar.
 *
 * Ported from tortoise-wow-main: src/scripts/custom/random_scripts_1, 2 and 3.cpp, src/scripts/kalimdor/durotar.cpp.
 */

#include "turtle_boss_common.h"
#include "AllCreatureScript.h"
#include "AllGameObjectScript.h"
#include "CellImpl.h"
#include "Chat.h"
#include "GameObject.h"
#include "GameObjectAI.h"
#include "GameObjectScript.h"
#include "GameTime.h"
#include "GridNotifiersImpl.h"
#include "Item.h"
#include "Map.h"
#include "MotionMaster.h"
#include "ObjectAccessor.h"
#include "PassiveAI.h"
#include "PlayerScript.h"
#include "ScriptedGossip.h"
#include "TemporarySummon.h"
#include "WorldSession.h"
#include "turtle_guard_emotes.h"
#include <mutex>
#include <unordered_map>

using namespace TurtleBoss;

namespace
{
enum WorldSceneIds : uint32
{
    NPC_VELINDE_STARSONG        = 3946,
    NPC_WATCHER_MAHAR_BA        = 5385,
    NPC_NETHERGARDE_RIFTWATCHER = 6002,
    NPC_ZEBRIAN_THE_MAD         = 50103,
    NPC_SPIRIT_OF_PALKEOTE      = 51598,
    NPC_KODO_CALFLING_SPIRIT    = 51599,
    NPC_TRAAZ_IRONFINGER        = 51601,
    NPC_DARK_RIDER              = 61608,
    NPC_BLOOD_OF_SHALLA_ARAN    = 70891,
    NPC_WHIRLING_WHIZZ_BOT      = 80112,
    NPC_CAGED_REFUGEE           = 80209,
    NPC_VOLDANA                 = 81044,
    NPC_HIGHBORNE_WRAITH        = 91808,
    NPC_DEN_TRAINEE_A           = 160100,
    NPC_DEN_TRAINEE_B           = 160101,
    NPC_DEN_COMMANDER           = 160102,
    NPC_DEN_ARCHER              = 160103,
    NPC_DEN_TARGET              = 160104,
    NPC_DEN_ARCHER_COMMANDER    = 160105,

    GO_JUKEBOX                  = 1000055,
    GO_STORMWIND_FOUNTAIN       = 1000312,
    GO_ORGRIMMAR_WATERFALL      = 1000314,
    GO_THALASSIAN_TABLET        = 1181583,  // Turtle 181583
    GO_SKELETON_OF_THALO        = 1181584,  // Turtle 181584
    GO_VELINDES_MEMORY          = 2020048,
    GO_SHORTWAVE_RADIO          = 3000105,
    GO_SHADOWFORGE_CAGE         = 3000203,
    GO_AMANIALOR_PORTAL         = 3000240,
    GO_AMANIALOR_PORTAL_GLOW    = 3000241,

    QUEST_FEL_ENERGY_III        = 40440,
    QUEST_FEL_ENERGY_IV         = 40441,
    QUEST_FEL_ENERGY_VII        = 40444,
    QUEST_SCYTHE_MEMORY         = 41064,
    QUEST_SCYTHE_RIDER          = 41065,
    QUEST_SCYTHE_LEAVE          = 41066,
    QUEST_LOST_TABLETS          = 80290,
    QUEST_SHADOW_WELL           = 80291,
    QUEST_TO_AMANIALOR          = 80302,
    QUEST_QUEL_DANIL            = 80393,

    TEXT_MURKY_BOWL             = 100304,
    TEXT_MINER_OFFER            = 9070000,  // Turtle 70000
    TEXT_MINER_STRANGER         = 9070001,
    TEXT_MINER_CUSTOMER         = 9070002,

    ITEM_LIGHT_LEATHER          = 2318,
    ITEM_MINING_PICK            = 2901,
    ITEM_ORNATE_SPYGLASS        = 5507,
    ITEM_HEAVY_LEATHER_BALL     = 18662,
    ITEM_FIRST_COIN             = 1051600,  // Turtle 51600 to 51645
    FACTION_OF_RATCHET          = 470,
    ENCHANT_TELESCOPIC_LENS     = 906,

    SPELL_SHOOT_BOW             = 6660,     // Turtle 2480
    SPELL_PARTY_TIME            = 8067,
    SPELL_THROW_LEATHER_BALL    = 23135,
    SPELL_CURSE_OF_WEAKNESS     = 11708,
    SPELL_PALKEOTE_FEAR         = 26580,
    SPELL_LENS_VISUAL           = 14867,

    SOUND_COIN                  = 1204
};

void SayTo(Creature* creature, Milliseconds when, char const* text, uint32 emote = 0)
{
    creature->m_Events.AddEventAtOffset([creature, text, emote]
    {
        creature->Say(text, LANG_UNIVERSAL);
        if (emote)
            creature->HandleEmoteCommand(emote);
    }, when);
}

// ---------------------------------------------------------------------------
// Music
// ---------------------------------------------------------------------------
struct Song
{
    uint32 object;
    uint32 sound;
    char const* option;
};

constexpr Song Songs[] =
{
    { GO_JUKEBOX, 4536, "Play 'Teldrassil'" }, { GO_JUKEBOX, 5355, "Play 'Brill's Tavern'" },
    { GO_JUKEBOX, 5532, "Play 'Ashenvale'" }, { GO_JUKEBOX, 8440, "Play 'Darkmoon Faire'" },
    { GO_JUKEBOX, 7077, "Play 'Thunderbluff'" }, { GO_JUKEBOX, 4516, "Play 'Goldshire Inn'" },
    { GO_JUKEBOX, 6669, "Play 'Magic'" }, { GO_JUKEBOX, 8485, "Play 'Baby Murloc Song'" },
    { GO_JUKEBOX, 2536, "Play 'Barrens'" }, { GO_JUKEBOX, 7196, "Play 'Tinker Town'" },
    { GO_JUKEBOX, 5376, "Play 'Dark Forest'" }, { GO_JUKEBOX, 8887, "Play 'Maexxna'" },
    { GO_JUKEBOX, 5055, "Play 'Orgrimmar'" }, { GO_JUKEBOX, 6836, "Play 'Soggy Night'" },
    // Turtle sounds 30221, 30220, 30218, 30217 and 30216
    { GO_SHORTWAVE_RADIO, 1010221, "Play 'Mudsprocket'" }, { GO_SHORTWAVE_RADIO, 1010220, "Play 'Emerald Forest'" },
    { GO_SHORTWAVE_RADIO, 1010218, "Play 'Pandaria'" }, { GO_SHORTWAVE_RADIO, 1010217, "Play 'Wilderness'" },
    { GO_SHORTWAVE_RADIO, 1010216, "Play 'Cozy Tavern'" }
};

class turtle_scene_objects final : public AllGameObjectScript
{
public:
    turtle_scene_objects() : AllGameObjectScript("turtle_scene_objects") { }

    static bool CanCallVelinde(Player* player, GameObject* go)
    {
        QuestStatus const status = player->GetQuestStatus(QUEST_SCYTHE_MEMORY);
        return (status == QUEST_STATUS_COMPLETE || status == QUEST_STATUS_REWARDED) && !player->GetQuestRewardStatus(QUEST_SCYTHE_LEAVE)
            && !go->FindNearestCreature(NPC_VELINDE_STARSONG, 40.0f);
    }

    static void Appear(Player* player, GameObject* go, uint32 entry)
    {
        go->SummonCreature(entry, player->GetPositionX() + 2.0f, player->GetPositionY() + 2.0f, player->GetPositionZ() + 1.0f, 0.0f,
            TEMPSUMMON_TIMED_DESPAWN_OUT_OF_COMBAT, 15 * IN_MILLISECONDS);
    }

    bool CanGameObjectGossipHello(Player* player, GameObject* go) override
    {
        switch (go->GetEntry())
        {
            case GO_JUKEBOX:
            case GO_SHORTWAVE_RADIO:
                ClearGossipMenuFor(player);
                for (std::size_t i = 0; i < std::size(Songs); ++i)
                    if (Songs[i].object == go->GetEntry())
                        AddGossipItemFor(player, GOSSIP_ICON_CHAT, Songs[i].option, GOSSIP_SENDER_MAIN, GOSSIP_ACTION_INFO_DEF + 1 + i);
                SendGossipMenuFor(player, DEFAULT_GOSSIP_MESSAGE, go->GetGUID());
                return true;
            case GO_VELINDES_MEMORY:
                if (!CanCallVelinde(player, go))
                    return false;
                ClearGossipMenuFor(player);
                AddGossipItemFor(player, GOSSIP_ICON_DOT, "Inspect this item.", GOSSIP_SENDER_MAIN, GOSSIP_ACTION_INFO_DEF + 1);
                SendGossipMenuFor(player, TEXT_MURKY_BOWL, go->GetGUID());
                return true;
            case GO_THALASSIAN_TABLET:
                if (player->GetQuestStatus(QUEST_LOST_TABLETS) == QUEST_STATUS_INCOMPLETE && !player->FindNearestCreature(NPC_HIGHBORNE_WRAITH, 20.0f))
                    Appear(player, go, NPC_HIGHBORNE_WRAITH);
                return true;
            case GO_SKELETON_OF_THALO:
                if (player->GetQuestStatus(QUEST_SHADOW_WELL) == QUEST_STATUS_INCOMPLETE && !player->FindNearestCreature(NPC_BLOOD_OF_SHALLA_ARAN, 20.0f))
                {
                    Appear(player, go, NPC_BLOOD_OF_SHALLA_ARAN);
                    ChatHandler(player->GetSession()).SendSysMessage("|cffF58CBAWhisper: He sees all. Indulge yourself in his voice, for there is no point in defying the inevitable. The day of reckoning is approaching...|r");
                }
                return true;
            case GO_STORMWIND_FOUNTAIN:
            case GO_ORGRIMMAR_WATERFALL:
                if (go->isSpawned() && player->AddItem(ITEM_FIRST_COIN + urand(0, 45), 1))
                {
                    player->PlayDirectSound(SOUND_COIN, player);
                    player->HandleEmoteCommand(EMOTE_ONESHOT_KNEEL);
                    go->DespawnOrUnsummon(0ms, Seconds(urand(30, 100) * MINUTE));
                }
                return true;
            case GO_AMANIALOR_PORTAL:
            case GO_AMANIALOR_PORTAL_GLOW:
                if (player->GetQuestRewardStatus(QUEST_TO_AMANIALOR))
                    player->TeleportTo(1, 2862.1f, 2450.4f, 148.33f, 0.33f);
                return true;
            case GO_SHADOWFORGE_CAGE:
                // The refugee held in the cage steps out and is gone; another one is there when the cage closes.
                if (Creature* refugee = go->FindNearestCreature(NPC_CAGED_REFUGEE, 5.0f))
                {
                    refugee->SetWalk(true);
                    refugee->GetMotionMaster()->MovePoint(0, -5884.42f, -4131.83f, 388.64f);
                    refugee->DespawnOrUnsummon(10s, 15s);
                }
                return false;
            default:
                return false;
        }
    }

    bool CanGameObjectGossipSelect(Player* player, GameObject* go, uint32 /*sender*/, uint32 action) override
    {
        switch (go->GetEntry())
        {
            case GO_JUKEBOX:
            case GO_SHORTWAVE_RADIO:
            {
                CloseGossipMenuFor(player);
                std::size_t const song = action - GOSSIP_ACTION_INFO_DEF - 1;
                if (action > GOSSIP_ACTION_INFO_DEF && song < std::size(Songs) && Songs[song].object == go->GetEntry())
                    player->PlayDirectMusic(Songs[song].sound, player);
                return true;
            }
            case GO_VELINDES_MEMORY:
                CloseGossipMenuFor(player);
                if (action == GOSSIP_ACTION_INFO_DEF + 1 && CanCallVelinde(player, go))
                    if (Creature* velinde = go->SummonCreature(NPC_VELINDE_STARSONG, go->GetPositionX(), go->GetPositionY(), go->GetPositionZ(),
                        Position::NormalizeOrientation(player->GetOrientation() + float(M_PI)), TEMPSUMMON_TIMED_DESPAWN, 5 * MINUTE * IN_MILLISECONDS))
                    {
                        // Her own script tells the scene of her journal: she must not play it here.
                        velinde->AIM_Initialize(new NullCreatureAI(velinde));
                        velinde->SetStandState(UNIT_STAND_STATE_STAND);
                    }
                return true;
            default:
                return false;
        }
    }
};

// ---------------------------------------------------------------------------
// People
// ---------------------------------------------------------------------------
class turtle_scene_people final : public AllCreatureScript
{
public:
    turtle_scene_people() : AllCreatureScript("turtle_scene_people") { }

    static Item* PickInHand(Player* player) { return player->GetItemByPos(INVENTORY_SLOT_BAG_0, EQUIPMENT_SLOT_MAINHAND); }

    bool CanCreatureGossipHello(Player* player, Creature* creature) override
    {
        if (creature->GetEntry() != NPC_TRAAZ_IRONFINGER)
            return false;
        ClearGossipMenuFor(player);
        uint32 text = TEXT_MINER_STRANGER;
        if (player->GetReputationRank(FACTION_OF_RATCHET) >= REP_FRIENDLY)
        {
            Item const* pick = PickInHand(player);
            bool const done = pick && pick->GetEnchantmentId(PERM_ENCHANTMENT_SLOT) == ENCHANT_TELESCOPIC_LENS;
            text = done ? TEXT_MINER_CUSTOMER : TEXT_MINER_OFFER;
            AddGossipItemFor(player, GOSSIP_ICON_CHAT, done ? "I don't think I want it anymore..." : "Please, install the telescopic lens!",
                GOSSIP_SENDER_MAIN, GOSSIP_ACTION_INFO_DEF + (done ? 1 : 2));
        }
        SendGossipMenuFor(player, text, creature->GetGUID());
        return true;
    }

    bool CanCreatureGossipSelect(Player* player, Creature* creature, uint32 /*sender*/, uint32 action) override
    {
        if (creature->GetEntry() != NPC_TRAAZ_IRONFINGER)
            return false;
        CloseGossipMenuFor(player);
        Item* pick = PickInHand(player);
        if (action == GOSSIP_ACTION_INFO_DEF + 1)
            Say(creature, "Sorry, no refunds.");
        else if (player->GetReputationRank(FACTION_OF_RATCHET) < REP_FRIENDLY)
            return true;
        else if (!pick || pick->GetEntry() != ITEM_MINING_PICK)
            Say(creature, "I can't inspect your pick if you don't equip it!");
        else if (!player->HasItemCount(ITEM_ORNATE_SPYGLASS) || !player->HasItemCount(ITEM_LIGHT_LEATHER, 10))
            Say(creature, "Either bring me the materials or quit wasting my time!");
        else
        {
            player->DestroyItemCount(ITEM_ORNATE_SPYGLASS, 1, true);
            player->DestroyItemCount(ITEM_LIGHT_LEATHER, 10, true);
            creature->CastSpell(creature, SPELL_LENS_VISUAL, true);
            player->ApplyEnchantment(pick, PERM_ENCHANTMENT_SLOT, false);
            pick->SetEnchantment(PERM_ENCHANTMENT_SLOT, ENCHANT_TELESCOPIC_LENS, 0, 0);
            player->ApplyEnchantment(pick, PERM_ENCHANTMENT_SLOT, true);
        }
        return true;
    }

    // 41065 - Scythe of the Goddess: a Dark Rider comes for the scythe.
    bool CanCreatureQuestAccept(Player* /*player*/, Creature* creature, Quest const* quest) override
    {
        if (quest->GetQuestId() == QUEST_SCYTHE_RIDER && creature->GetEntry() == NPC_VELINDE_STARSONG && !creature->FindNearestCreature(NPC_DARK_RIDER, 30.0f))
            creature->SummonCreature(NPC_DARK_RIDER, -11141.1318f, -1166.9799f, 42.8755f, 2.7963f, TEMPSUMMON_TIMED_OR_CORPSE_DESPAWN, 5 * MINUTE * IN_MILLISECONDS);
        return false;
    }

    bool CanCreatureQuestReward(Player* /*player*/, Creature* creature, Quest const* quest, uint32 /*choice*/) override
    {
        if (creature->GetEntry() == NPC_WATCHER_MAHAR_BA)
        {
            if (quest->GetQuestId() == QUEST_FEL_ENERGY_III)
                SayTo(creature, 1ms, "It is time to pray that the worst has not come.", EMOTE_ONESHOT_TALK);
            else if (quest->GetQuestId() == QUEST_FEL_ENERGY_VII)
                SayTo(creature, 1ms, "It is time to pray that the worst has not come.", EMOTE_ONESHOT_BOW);
            else if (quest->GetQuestId() == QUEST_FEL_ENERGY_IV)
            {
                if (Creature* riftwatcher = creature->FindNearestCreature(NPC_NETHERGARDE_RIFTWATCHER, 40.0f))
                    SayTo(riftwatcher, 1s, "It would appear that these items are potent with fel energy, they cannot have been lingering for very long.", EMOTE_ONESHOT_TALK);
                SayTo(creature, 10s, "So, it is as we suspected, but I need to be sure, and completely sure before we take action.", EMOTE_ONESHOT_TALK);
            }
        }
        else if (creature->GetEntry() == NPC_VOLDANA && quest->GetQuestId() == QUEST_QUEL_DANIL)
        {
            SayTo(creature, 3s, "Loania and her sister Lieren are the daughters of a Human paladin named Dougan. I have known Dougan since the Second war when we fought the Horde together.", EMOTE_ONESHOT_TALK);
            SayTo(creature, 9s, "During the Second war, Dougan, myself, and a dwarf of the Wildhammer clan known as Kardan were close companions. After the war, Dougan and his wife Adena settled down in Grand Hamlet.", EMOTE_ONESHOT_TALK);
            SayTo(creature, 15s, "Grand Hamlet later fell under a curse and became known as Darkshire, but I digress. One day, Dougan heard reports of villagers disappearing in the nearby cursed tower known as Karazhan. He summoned Kardan and I, and together we entered the tower to attempt a rescue.", EMOTE_ONESHOT_TALK);
            SayTo(creature, 23s, "It didn't go well, Karazhan was far more treacherous than we could have anticipated... Dougan didn't make it, and his wife subsequently lost the will to live. Kardan and I each adopted one of his infant twin daughters and raised them as our own.", EMOTE_ONESHOT_CRY);
            SayTo(creature, 30s, "I believe the girls have a destiny before them, perhaps you will play a part in it too. For now, take this as your reward with my blessing.", EMOTE_ONESHOT_TALK);
        }
        return false;
    }
};

// The guards of the cities answer to emotes, once every two minutes each.
class turtle_guard_emotes final : public PlayerScript
{
public:
    turtle_guard_emotes() : PlayerScript("turtle_guard_emotes", { PLAYERHOOK_ON_TEXT_EMOTE }) { }

    std::mutex lock;
    std::unordered_map<ObjectGuid, time_t> silent;

    void OnPlayerTextEmote(Player* player, uint32 textEmote, uint32 /*emoteNum*/, ObjectGuid guid) override
    {
        if (!guid.IsCreature())
            return;
        for (TurtleGuards::Reaction const& reaction : TurtleGuards::Reactions)
        {
            if (reaction.guard != guid.GetEntry() || reaction.team != player->GetTeamId()
                || std::find(reaction.emotes.begin(), reaction.emotes.end(), textEmote) == reaction.emotes.end())
                continue;
            Creature* guard = ObjectAccessor::GetCreature(*player, guid);
            if (!guard || !guard->IsAlive() || guard->IsInCombat() || player->HasStealthAura()
                || !guard->IsWithinDist3d(player, reaction.distance) || !guard->IsWithinLOSInMap(player))
                return;
            time_t const now = GameTime::GetGameTime().count();
            {
                std::lock_guard<std::mutex> guardLock(lock);
                time_t& until = silent[guid];
                if (until > now)
                    return;
                until = now + 2 * MINUTE;
            }
            TurtleGuards::Answer const& answer = reaction.answers[urand(0, reaction.answers.size() - 1)];
            if (answer.text)
                guard->Say(answer.text, reaction.language);
            if (answer.emote)
                guard->HandleEmoteCommand(answer.emote);
            return;
        }
    }
};

// ---------------------------------------------------------------------------
// Fighters
// ---------------------------------------------------------------------------
// Spirit of Palkeote: does not die, but leaves with its calf at 20% of its life.
struct SpiritOfPalkeoteAI final : public ScriptedAI
{
    explicit SpiritOfPalkeoteAI(Creature* c) : ScriptedAI(c) { }

    EventMap events;
    bool leaving = false;

    void Reset() override
    {
        events.Reset();
        if (leaving)
            return;
        me->RemoveUnitFlag(UNIT_FLAG_NOT_SELECTABLE | UNIT_FLAG_IMMUNE_TO_NPC);
        me->RestoreFaction();
    }

    void JustRespawned() override
    {
        leaving = false;
        ScriptedAI::JustRespawned();
    }

    void JustEngagedWith(Unit* /*who*/) override
    {
        events.ScheduleEvent(1, 4s, 8s);
        events.ScheduleEvent(2, 8s, 12s);
    }

    void Leave()
    {
        leaving = true;
        std::vector<Player*> fighters;
        for (ThreatReference const* ref : me->GetThreatMgr().GetUnsortedThreatList())
            if (Player* player = ref->GetVictim()->ToPlayer())
                fighters.push_back(player);
        for (Player* player : fighters)
            player->KilledMonsterCredit(NPC_SPIRIT_OF_PALKEOTE);
        me->CombatStop(true);
        me->GetThreatMgr().ClearAllThreat();
        me->SetFaction(FACTION_FRIENDLY);
        me->SetUnitFlag(UNIT_FLAG_NOT_SELECTABLE | UNIT_FLAG_IMMUNE_TO_NPC);
        Position const there = me->GetRandomNearPosition(60.0f);
        me->SummonCreature(NPC_KODO_CALFLING_SPIRIT, there, TEMPSUMMON_TIMED_DESPAWN, 10 * IN_MILLISECONDS);
        me->SetWalk(true);
        me->GetMotionMaster()->Clear();
        me->GetMotionMaster()->MovePoint(1, there);
        me->DespawnOrUnsummon(10s);
    }

    void DamageTaken(Unit* /*attacker*/, uint32& damage, DamageEffectType /*type*/, SpellSchoolMask /*school*/) override
    {
        if (leaving)
            damage = 0;
        else
            damage = std::min(damage, me->GetHealth() - 1);
    }

    void EnterEvadeMode(EvadeReason why) override
    {
        if (!leaving)
            ScriptedAI::EnterEvadeMode(why);
    }

    void UpdateAI(uint32 diff) override
    {
        if (leaving)
            return;
        if (me->IsInCombat() && me->HealthBelowPct(20))
        {
            Leave();
            return;
        }
        if (!UpdateVictim())
            return;
        events.Update(diff);
        while (uint32 event = events.ExecuteEvent())
        {
            DoCastVictim(event == 1 ? SPELL_CURSE_OF_WEAKNESS : SPELL_PALKEOTE_FEAR);
            if (event == 1)
                events.Repeat(4s, 8s);
            else
                events.Repeat(8s, 12s);
        }
        DoMeleeAttackIfReady();
    }
};

struct ZebrianTheMadAI final : public ScriptedAI
{
    explicit ZebrianTheMadAI(Creature* c) : ScriptedAI(c) { }

    void JustEngagedWith(Unit* /*who*/) override { Yell(me, "Don't touch my Zebra! I found it, ME! You will never get your hands on it."); }
    void KilledUnit(Unit* /*victim*/) override { Yell(me, "Loser!"); }
    void JustDied(Unit* /*killer*/) override { Say(me, "I knew this day would come..."); }

    void MoveInLineOfSight(Unit* who) override
    {
        Player* player = who->ToPlayer();
        if (player && player->IsAlive() && !player->IsGameMaster() && me->IsWithinDistInMap(player, 20.0f)
            && !player->HasItemCount(ITEM_HEAVY_LEATHER_BALL) && !player->HasAura(SPELL_PARTY_TIME))
        {
            player->AddAura(SPELL_PARTY_TIME, player);
            me->CastSpell(player, SPELL_THROW_LEATHER_BALL, true);
            me->HandleEmoteCommand(EMOTE_ONESHOT_LAUGH);
            ChatHandler(player->GetSession()).SendSysMessage("|cffff8040Zebrian the Mad throws you a smelly ball. And laughs at you.|r");
        }
        ScriptedAI::MoveInLineOfSight(who);
    }
};

struct WhirlingWhizzBotAI final : public ScriptedAI
{
    explicit WhirlingWhizzBotAI(Creature* c) : ScriptedAI(c) { }

    void JustEngagedWith(Unit* /*who*/) override
    {
        static constexpr char const* lines[] = { "We are friends. Do not run.", "Target unrecognized. Proceed with extermination.", "Target acquired. Termination activated.",
            "Threat detected, activating protocol 66.", "Exterminate hostile.", "Exterminate." };
        Say(me, lines[urand(0, std::size(lines) - 1)]);
    }

    void JustDied(Unit* /*killer*/) override
    {
        static constexpr char const* lines[] = { "Error 132: Memory cannot be read.", "Error 132: Fatal Exception.", "Error 134: Failed to open required archive...",
            "Error 132: Access Violation.", "Error... Shutting down.", "System processing. Error. Error. Error." };
        Say(me, lines[urand(0, std::size(lines) - 1)]);
    }
};

// ---------------------------------------------------------------------------
// The training camp of the Den (Durotar): the recruits only show the moves, nobody can be hurt.
// ---------------------------------------------------------------------------
struct DenRecruitAI final : public NullCreatureAI
{
    explicit DenRecruitAI(Creature* c) : NullCreatureAI(c)
    {
        me->SetUnitFlag(UNIT_FLAG_NOT_SELECTABLE);
        me->SetReactState(REACT_PASSIVE);
    }

    int32 strike = 1000;
    int32 cheer = urand(10000, 30000);

    void UpdateAI(uint32 diff) override
    {
        if ((strike -= diff) <= 0)
        {
            bool const archer = me->GetEntry() == NPC_DEN_ARCHER;
            strike = archer ? urand(1000, 5000) : 2000;
            Creature* target = me->FindNearestCreature(archer ? NPC_DEN_TARGET : me->GetEntry() == NPC_DEN_TRAINEE_A ? NPC_DEN_TRAINEE_B : NPC_DEN_TRAINEE_A, archer ? 20.0f : 5.0f);
            if (target)
            {
                me->SetFacingToObject(target);
                if (archer)
                    me->CastSpell(target, SPELL_SHOOT_BOW, true);
                else
                    me->HandleEmoteCommand(EMOTE_ONESHOT_ATTACK1H);
            }
        }
        if (me->GetEntry() != NPC_DEN_ARCHER && (cheer -= diff) <= 0)
        {
            cheer = urand(10000, 30000);
            if (roll_chance_i(51))
                me->HandleEmoteCommand(RAND(EMOTE_ONESHOT_CRY, EMOTE_ONESHOT_ROAR, EMOTE_ONESHOT_LAUGH));
        }
    }
};

struct DenTargetAI final : public NullCreatureAI
{
    explicit DenTargetAI(Creature* c) : NullCreatureAI(c) { }
    void DamageTaken(Unit* /*attacker*/, uint32& damage, DamageEffectType /*type*/, SpellSchoolMask /*school*/) override { damage = 0; }
};

struct DenCommanderAI final : public NullCreatureAI
{
    explicit DenCommanderAI(Creature* c) : NullCreatureAI(c) { me->SetUnitFlag(UNIT_FLAG_NOT_SELECTABLE); }

    uint32 step = 0;
    int32 wait = 1000;

    void MovementInform(uint32 type, uint32 id) override
    {
        static constexpr char const* lines[] = { "Brace for the attack! Watch your enemy's movement!", "My den mother hits harder than that!", "Harder! The Alliance won't be so forgiving!" };
        if (type != POINT_MOTION_TYPE || id >= std::size(lines))
            return;
        if (id == 2)
            me->SetFacingTo(5.59f);
        Say(me, lines[id]);
        step = (id + 1) % std::size(lines);
        wait = 10000;
    }

    void UpdateAI(uint32 diff) override
    {
        static Position const spots[] = { { -580.90f, -4305.14f, 38.91f }, { -576.38f, -4297.83f, 39.17f }, { -571.19f, -4288.76f, 39.18f } };
        if (wait <= 0 || (wait -= diff) > 0)
            return;
        me->SetWalk(true);
        me->GetMotionMaster()->MovePoint(step, spots[step]);
    }
};

struct DenArcherCommanderAI final : public NullCreatureAI
{
    explicit DenArcherCommanderAI(Creature* c) : NullCreatureAI(c) { me->SetUnitFlag(UNIT_FLAG_NOT_SELECTABLE); }

    bool second = false;
    int32 wait = 1000;

    void UpdateAI(uint32 diff) override
    {
        if ((wait -= diff) > 0)
            return;
        Say(me, second ? "The night elves are quick. Shoot ahead of their movements!" : "Lok-Narash! Arms steady! Shoot!");
        wait = second ? urand(25000, 60000) : urand(5000, 15000);
        second = !second;
    }
};

// ---------------------------------------------------------------------------
// Bright Campfire: whoever sits within five yards becomes rested.
// ---------------------------------------------------------------------------
class turtle_go_restful_campfire final : public GameObjectScript
{
public:
    turtle_go_restful_campfire() : GameObjectScript("turtle_go_restful_campfire") { }

    struct CampfireAI final : public GameObjectAI
    {
        explicit CampfireAI(GameObject* go) : GameObjectAI(go) { }

        int32 wait = 1000;

        void UpdateAI(uint32 diff) override
        {
            if ((wait -= diff) > 0)
                return;
            wait = 2500;
            me->GetMap()->DoForAllPlayers([this](Player* player)
            {
                if (player->IsAlive() && me->IsWithinDistInMap(player, 5.0f))
                    player->SetRestBonus(player->GetRestBonus() + player->GetUInt32Value(PLAYER_NEXT_LEVEL_XP) * 0.000125f);
            });
        }
    };

    GameObjectAI* GetAI(GameObject* go) const override { return new CampfireAI(go); }
};
} // namespace

void AddSC_turtle_world_scenes()
{
    new turtle_scene_objects();
    new turtle_scene_people();
    new turtle_guard_emotes();
    new turtle_go_restful_campfire();
    RegisterAI(NPC_SPIRIT_OF_PALKEOTE, [](Creature* c) -> CreatureAI* { return new SpiritOfPalkeoteAI(c); });
    RegisterAI(NPC_ZEBRIAN_THE_MAD, [](Creature* c) -> CreatureAI* { return new ZebrianTheMadAI(c); });
    RegisterAI(NPC_WHIRLING_WHIZZ_BOT, [](Creature* c) -> CreatureAI* { return new WhirlingWhizzBotAI(c); });
    for (uint32 recruit : { NPC_DEN_TRAINEE_A, NPC_DEN_TRAINEE_B, NPC_DEN_ARCHER })
        RegisterAI(recruit, [](Creature* c) -> CreatureAI* { return new DenRecruitAI(c); });
    RegisterAI(NPC_DEN_TARGET, [](Creature* c) -> CreatureAI* { return new DenTargetAI(c); });
    RegisterAI(NPC_DEN_COMMANDER, [](Creature* c) -> CreatureAI* { return new DenCommanderAI(c); });
    RegisterAI(NPC_DEN_ARCHER_COMMANDER, [](Creature* c) -> CreatureAI* { return new DenArcherCommanderAI(c); });
}
