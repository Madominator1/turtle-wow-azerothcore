/*
 * mod-turtle-content - people, objects and spells of the quests of the open world (994_*).
 *
 * Ported from tortoise-wow-main: src/scripts/miscellaneous/random_scripts_0, 1 and 3.cpp,
 * src/scripts/spells/spell_special.cpp and spell_shaman.cpp.
 */

#include "turtle_boss_common.h"
#include "AllCreatureScript.h"
#include "AllGameObjectScript.h"
#include "CellImpl.h"
#include "Chat.h"
#include "CombatManager.h"
#include "GameObject.h"
#include "GameTime.h"
#include "GridNotifiersImpl.h"
#include "GuardAI.h"
#include "ScriptedGossip.h"
#include "SpellScript.h"
#include "SpellScriptLoader.h"
#include "TemporarySummon.h"
#include "TransportMgr.h"
#include "WorldScript.h"
#include "WorldSession.h"
#include <unordered_map>

using namespace TurtleBoss;

namespace
{
enum WorldQuestIds : uint32
{
    NPC_SAGE_PALERUNNER         = 5390,
    NPC_KEEPER_REMULOS          = 11832,
    NPC_GIZZIX_GRIMEGURGLE      = 23570,
    NPC_CLACKORA                = 59963,
    NPC_HORDE_DEFENDER          = 60027,
    NPC_SPIRITWALK_CREDIT       = 60348,
    NPC_FATHER_LYCAN            = 62059,

    GO_ALTAR_OF_CLACKORA        = 2020105,
    GO_BEACON_OF_POWER          = 2020114,

    ITEM_ORB_OF_VORGENDOR       = 1041424,

    QUEST_SPIRITWALKING_III     = 40346,
    QUEST_ENGINEERING           = 40719,
    QUEST_WHITE_STAG            = 41342,
    QUEST_ANCIENT_EVIL          = 41345,
    QUEST_PRICOLICH_LYCAN       = 41386,

    TEXT_BEACON                 = 9030250,

    SPELL_SPIRIT_VISUAL         = 13236,
    SPELL_SPIRIT_BLESSING       = 666564,   // 5906
    SPELL_MOCKING_BLOW          = 21008,

    SPELL_ANCIENT_RITES_SLAM    = 666562,   // 58241
    SPELL_ANCIENT_RITES_DOWN    = 666563,   // 58244
    SPELL_ENLIGHTENED_STATE     = 666517,   // 51270
    SPELL_GLYPH_WHITE_STAG      = 666532,   // 36521
    SPELL_FLYING_GRYPHON        = 666557,   // 47036
    DISPLAY_WHITE_STAG          = 40652     // Turtle display 20611
};

// ---------------------------------------------------------------------------
// Mounts for hire (random_scripts_1.cpp, npc_mount_vendor / npc_flying_mount)
// ---------------------------------------------------------------------------
struct RentedMount
{
    uint32 npc;
    uint32 spell;
    uint32 text;
    char const* option;
};

constexpr uint32 RentPrice = 50;
constexpr char const* HireHorse = "Hire this horse for 50 copper.";
constexpr char const* HireWolf = "Hire this wolf for 50 copper.";
constexpr char const* HireRam = "Hire this ram for 50 copper.";
constexpr char const* HireKodo = "Hire this kodo for 50 copper.";

constexpr RentedMount RentedMounts[] =
{
    { 51560, 666546, 90365, HireHorse }, { 51561, 666545, 90365, HireHorse },
    { 51580, 666547, 90368, HireWolf  }, { 51581, 666548, 90368, HireWolf  },
    { 51588, 666549, 90369, HireHorse }, { 51589, 666550, 90369, HireHorse }, { 51587, 666551, 90369, HireHorse },
    { 4779,  666552, 90381, HireRam   }, { 4710,  666553, 90381, HireRam   },
    { 12354, 666554, 90382, HireKodo  }, { 12355, 666555, 90382, HireKodo  }
};

struct FlyingMount
{
    uint32 npc;
    uint32 display;
    uint32 text;
};

constexpr uint32 FlightSeconds = 45;
constexpr FlyingMount FlyingMounts[] =
{
    { 51685, 295,   1       },
    { 51569, 17697, 9090366 }, { 51686, 17697, 9090366 },   // Turtle display 18274
    { 61217, 1936,  9061217 }
};

void TakeOff(Player* player, uint32 display)
{
    ChatHandler handler(player->GetSession());
    if (player->IsMounted())
    {
        handler.SendNotification("You are mounted.");
        return;
    }
    if (Aura* aura = player->AddAura(SPELL_FLYING_GRYPHON, player))
    {
        aura->SetMaxDuration(FlightSeconds * IN_MILLISECONDS);
        aura->SetDuration(FlightSeconds * IN_MILLISECONDS);
        player->SetUInt32Value(UNIT_FIELD_MOUNTDISPLAYID, display);
        handler.SendNotification("You will be dismounted in {} seconds.", FlightSeconds);
    }
}

void SayLater(Creature* creature, Milliseconds when, char const* text, uint32 emote = 0)
{
    creature->m_Events.AddEventAtOffset([creature, text, emote]
    {
        Say(creature, text);
        if (emote)
            creature->HandleEmoteCommand(emote);
    }, when);
}

class turtle_world_people final : public AllCreatureScript
{
public:
    turtle_world_people() : AllCreatureScript("turtle_world_people") { }

    bool CanCreatureGossipHello(Player* player, Creature* creature) override
    {
        for (RentedMount const& mount : RentedMounts)
            if (mount.npc == creature->GetEntry())
            {
                ClearGossipMenuFor(player);
                if (!player->IsMounted())
                    AddGossipItemFor(player, GOSSIP_ICON_CHAT, mount.option, GOSSIP_SENDER_MAIN, GOSSIP_ACTION_INFO_DEF + 1);
                SendGossipMenuFor(player, mount.text, creature->GetGUID());
                return true;
            }
        for (FlyingMount const& mount : FlyingMounts)
            if (mount.npc == creature->GetEntry())
            {
                ClearGossipMenuFor(player);
                AddGossipItemFor(player, GOSSIP_ICON_CHAT, "Take me out of here.", GOSSIP_SENDER_MAIN, GOSSIP_ACTION_INFO_DEF + 1);
                SendGossipMenuFor(player, mount.text, creature->GetGUID());
                return true;
            }
        return false;
    }

    bool CanCreatureGossipSelect(Player* player, Creature* creature, uint32 /*sender*/, uint32 action) override
    {
        for (RentedMount const& mount : RentedMounts)
            if (mount.npc == creature->GetEntry())
            {
                CloseGossipMenuFor(player);
                if (action != GOSSIP_ACTION_INFO_DEF + 1 || player->IsMounted())
                    return true;
                if (!player->HasEnoughMoney(RentPrice))
                    ChatHandler(player->GetSession()).SendNotification("You don't have enough money!");
                else if (player->CastSpell(player, mount.spell, true) == SPELL_CAST_OK)
                    player->ModifyMoney(-int32(RentPrice));
                return true;
            }
        for (FlyingMount const& mount : FlyingMounts)
            if (mount.npc == creature->GetEntry())
            {
                CloseGossipMenuFor(player);
                if (action == GOSSIP_ACTION_INFO_DEF + 1)
                    TakeOff(player, mount.display);
                return true;
            }
        return false;
    }

    // 40346 - The Way of Spiritwalking III
    bool CanCreatureQuestAccept(Player* player, Creature* creature, Quest const* quest) override
    {
        if (quest->GetQuestId() != QUEST_SPIRITWALKING_III || creature->GetEntry() != NPC_SAGE_PALERUNNER)
            return false;
        creature->SetUnitFlag(UNIT_FLAG_NOT_SELECTABLE);
        creature->CastSpell(creature, SPELL_SPIRIT_VISUAL, false);
        SayLater(creature, 3s, "Spirits, it is I, Sage Palerunner, I call from the mortal plane to bring another into the fold. They have already braved the harsh wilds to gather the Spiritleaf required, they show true bravery in the face of adversity.");
        SayLater(creature, 13s, "I ask of you to allow your magic to flow through into their body, and be blessed by the Earthmother's gift. They will be the bearer of our culture, and our traditions, from now until the end of time.");
        creature->m_Events.AddEventAtOffset([creature]
        {
            creature->HandleEmoteCommand(EMOTE_ONESHOT_YES);
            creature->CastSpell(creature, SPELL_SPIRIT_BLESSING, false);
        }, 23s);
        creature->m_Events.AddEventAtOffset([creature, guid = player->GetGUID()]
        {
            Say(creature, "The ritual is complete, they will see you, to see if you are truly worthy.");
            creature->RemoveUnitFlag(UNIT_FLAG_NOT_SELECTABLE);
            if (Player* apprentice = ObjectAccessor::GetPlayer(*creature, guid))
                apprentice->KilledMonsterCredit(NPC_SPIRITWALK_CREDIT);
        }, 26s);
        return false;
    }

    bool CanCreatureQuestReward(Player* player, Creature* creature, Quest const* quest, uint32 /*choice*/) override
    {
        if (quest->GetQuestId() == QUEST_WHITE_STAG && creature->GetEntry() == NPC_KEEPER_REMULOS)
        {
            creature->Yell("Your deeds and commitment to this world's balance are exceptional. The dedication you show towards the guardians of nature sets an example any aspiring disciple of druidism should follow. "
                "The entirety of Moonglade and Hyjal will know of the crisis you averted this day. May your journeys be safe, " + player->GetName() + ".", LANG_UNIVERSAL);
            creature->HandleEmoteCommand(EMOTE_ONESHOT_TALK);
        }
        else if (quest->GetQuestId() == QUEST_ENGINEERING && creature->GetEntry() == NPC_GIZZIX_GRIMEGURGLE)
        {
            Say(creature, "Now then, let us see if this ash is truly dragon made...");
            creature->HandleEmoteCommand(EMOTE_ONESHOT_TALK);
            creature->m_Events.AddEventAtOffset([creature] { creature->TextEmote("Gizzik studies the ash carefully with the scope."); }, 4s);
            SayLater(creature, 7s, "Well, it would appear I am mistaken after all, this isn't dragonfire at all!", EMOTE_ONESHOT_TALK);
        }
        return false;
    }
};

// ---------------------------------------------------------------------------
// The altar of Cla'ckora and the Beacon of Power
// ---------------------------------------------------------------------------
class turtle_world_altars final : public AllGameObjectScript
{
public:
    turtle_world_altars() : AllGameObjectScript("turtle_world_altars") { }

    std::unordered_map<ObjectGuid, time_t> burning;

    bool CanBurn(Player* player, GameObject* go)
    {
        return player->GetQuestStatus(QUEST_PRICOLICH_LYCAN) == QUEST_STATUS_INCOMPLETE && player->HasItemCount(ITEM_ORB_OF_VORGENDOR)
            && burning[go->GetGUID()] <= GameTime::GetGameTime().count() && !go->FindNearestCreature(NPC_FATHER_LYCAN, 100.0f);
    }

    bool CanGameObjectGossipHello(Player* player, GameObject* go) override
    {
        if (go->GetEntry() != GO_BEACON_OF_POWER)
            return false;
        ClearGossipMenuFor(player);
        if (CanBurn(player, go))
            AddGossipItemFor(player, GOSSIP_ICON_CHAT, "Place the Orb of Vorgendor into the flame.", GOSSIP_SENDER_MAIN, GOSSIP_ACTION_INFO_DEF + 1);
        SendGossipMenuFor(player, TEXT_BEACON, go->GetGUID());
        return true;
    }

    bool CanGameObjectGossipSelect(Player* player, GameObject* go, uint32 /*sender*/, uint32 action) override
    {
        if (go->GetEntry() != GO_BEACON_OF_POWER)
            return false;
        CloseGossipMenuFor(player);
        if (action != GOSSIP_ACTION_INFO_DEF + 1 || !CanBurn(player, go))
            return true;
        burning[go->GetGUID()] = GameTime::GetGameTime().count() + 9;
        go->m_Events.AddEventAtOffset([go, guid = player->GetGUID()]
        {
            if (Player* bearer = ObjectAccessor::GetPlayer(*go, guid))
                ChatHandler(bearer->GetSession()).SendNotification("The Beacon of Power begins to react with the Orb of Vorgendor. A foul energy can be felt.");
        }, 3s);
        go->m_Events.AddEventAtOffset([go]
        {
            if (Creature* lycan = go->SummonCreature(NPC_FATHER_LYCAN, go->GetPositionX() + 2.0f, go->GetPositionY() + 2.0f, go->GetPositionZ() + 1.0f, 0.0f,
                TEMPSUMMON_TIMED_DESPAWN_OUT_OF_COMBAT, 3 * MINUTE * IN_MILLISECONDS))
                if (Player* nearest = lycan->SelectNearestPlayer(50.0f))
                    lycan->AI()->AttackStart(nearest);
        }, 8s);
        return true;
    }

    bool CanGameObjectQuestReward(Player* player, GameObject* go, Quest const* quest, uint32 /*choice*/) override
    {
        if (go->GetEntry() == GO_ALTAR_OF_CLACKORA && quest->GetQuestId() == QUEST_ANCIENT_EVIL && !go->FindNearestCreature(NPC_CLACKORA, 50.0f))
            go->SummonCreature(NPC_CLACKORA, player->GetPositionX() + 2.0f, player->GetPositionY() + 2.0f, player->GetPositionZ() + 1.0f, 0.0f,
                TEMPSUMMON_TIMED_DESPAWN_OUT_OF_COMBAT, 10 * MINUTE * IN_MILLISECONDS);
        return false;
    }
};

// ---------------------------------------------------------------------------
// Training dummies: never strike back, never move, forget whoever stopped ten seconds ago
// ---------------------------------------------------------------------------
struct TrainingDummyAI final : public ScriptedAI
{
    explicit TrainingDummyAI(Creature* c) : ScriptedAI(c)
    {
        me->SetReactState(REACT_PASSIVE);
        me->SetControlled(true, UNIT_STATE_ROOT);
    }

    std::unordered_map<ObjectGuid, uint32> attackers;

    void AttackStart(Unit* /*who*/) override { }
    void MoveInLineOfSight(Unit* /*who*/) override { }
    void JustEnteredCombat(Unit* who) override { attackers[who->GetGUID()] = 10000; }

    void DamageTaken(Unit* attacker, uint32& damage, DamageEffectType /*type*/, SpellSchoolMask /*school*/) override
    {
        damage = std::min(damage, me->GetHealth() - 1);
        if (!attacker)
            return;
        attackers[attacker->GetGUID()] = 10000;
        if (Unit* owner = attacker->GetCharmerOrOwner())
            attackers[owner->GetGUID()] = 10000;
    }

    void UpdateAI(uint32 diff) override
    {
        if (attackers.empty())
            return;
        for (auto itr = attackers.begin(); itr != attackers.end();)
        {
            if (itr->second > diff)
            {
                itr->second -= diff;
                ++itr;
                continue;
            }
            auto const& fights = me->GetCombatManager().GetPvECombatRefs();
            if (auto fight = fights.find(itr->first); fight != fights.end())
                fight->second->EndCombat();
            itr = attackers.erase(itr);
        }
        if (!me->IsInCombat())
        {
            attackers.clear();
            me->SetFullHealth();
        }
    }
};

// Horde Defender (Horde banner item): a guard that leaves players alone and lasts 65 seconds.
struct HordeDefenderAI final : public GuardAI
{
    explicit HordeDefenderAI(Creature* c) : GuardAI(c) { }

    uint32 life = 65000;
    uint32 mockingBlow = 0;

    bool CanAIAttack(Unit const* target) const override { return !target->IsPlayer() && GuardAI::CanAIAttack(target); }

    void MoveInLineOfSight(Unit* who) override
    {
        if (!who->IsPlayer())
            GuardAI::MoveInLineOfSight(who);
    }

    void UpdateAI(uint32 diff) override
    {
        if (life <= diff)
        {
            me->KillSelf();
            return;
        }
        life -= diff;
        if (mockingBlow > diff)
            mockingBlow -= diff;
        else
            mockingBlow = 0;
        if (!UpdateVictim())
            return;
        if (!mockingBlow && me->IsWithinMeleeRange(me->GetVictim())
            && me->CastSpell(me->GetVictim(), SPELL_MOCKING_BLOW, TRIGGERED_IGNORE_POWER_AND_REAGENT_COST) == SPELL_CAST_OK)
            mockingBlow = 30000;
        DoMeleeAttackIfReady();
    }
};

// ---------------------------------------------------------------------------
// Spells
// ---------------------------------------------------------------------------
// 45500 - Totemic Slam: 10% of the attack power, 15% and a knock down with the Totem of Ancient Rites.
class spell_turtle_totemic_slam final : public SpellScript
{
    PrepareSpellScript(spell_turtle_totemic_slam);
    void Damage(SpellEffIndex /*effIndex*/)
    {
        Unit* caster = GetCaster();
        bool const rites = caster->HasAura(SPELL_ANCIENT_RITES_SLAM);
        SetHitDamage(int32(caster->GetTotalAttackPowerValue(BASE_ATTACK) * (rites ? 0.15f : 0.10f)));
        if (rites && GetHitUnit())
            caster->CastSpell(GetHitUnit(), SPELL_ANCIENT_RITES_DOWN, true);
    }
    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_turtle_totemic_slam::Damage, EFFECT_0, SPELL_EFFECT_SCHOOL_DAMAGE);
    }
};

// 51233 - Crustaceous Claws: 500 more for every other target.
class spell_turtle_crustaceous_claws final : public SpellScript
{
    PrepareSpellScript(spell_turtle_crustaceous_claws);
    void Sweep()
    {
        std::size_t const targets = GetSpell()->GetUniqueTargetInfo()->size();
        if (GetHitDamage() > 0 && targets > 1)
            SetHitDamage(GetHitDamage() + int32(targets - 1) * 500);
    }
    void Register() override
    {
        OnHit += SpellHitFn(spell_turtle_crustaceous_claws::Sweep);
    }
};

// 51271 - Wisdom of the Mak'aru: ten stacks become the Enlightened State.
class spell_turtle_wisdom_of_the_makaru final : public AuraScript
{
    PrepareAuraScript(spell_turtle_wisdom_of_the_makaru);
    void Stacked(AuraEffect const* /*effect*/, AuraEffectHandleModes /*mode*/)
    {
        if (GetStackAmount() < 10)
            return;
        Unit* target = GetTarget();
        target->CastSpell(target, SPELL_ENLIGHTENED_STATE, true);
        target->m_Events.AddEventAtOffset([target, id = GetId()] { target->RemoveAurasDueToSpell(id); }, 1ms);
    }
    void Register() override
    {
        AfterEffectApply += AuraEffectApplyFn(spell_turtle_wisdom_of_the_makaru::Stacked, EFFECT_0, SPELL_AURA_DUMMY, AURA_EFFECT_HANDLE_REAL_OR_REAPPLY_MASK);
    }
};

// 51276 - Freezing Cold: 10% of the harmful spells, 4% of the other attacks.
class spell_turtle_freezing_cold final : public AuraScript
{
    PrepareAuraScript(spell_turtle_freezing_cold);
    bool Roll(ProcEventInfo& event)
    {
        return roll_chance_i(event.GetTypeMask() & PROC_FLAG_DONE_SPELL_MAGIC_DMG_CLASS_NEG ? 10 : 4);
    }
    void Register() override
    {
        DoCheckProc += AuraCheckProcFn(spell_turtle_freezing_cold::Roll);
    }
};

// 45420, 45421, 45422 - Vampirism: part of the damage comes back as life.
class spell_turtle_vampirism final : public AuraScript
{
    PrepareAuraScript(spell_turtle_vampirism);
    void Drink(AuraEffect const* effect, ProcEventInfo& event)
    {
        PreventDefaultAction();
        DamageInfo const* damage = event.GetDamageInfo();
        Unit* owner = GetTarget();
        if (!damage || damage->GetDamage() <= 1 || !owner->IsAlive())
            return;
        owner->ModifyHealth(std::max(1, CalculatePct(int32(damage->GetDamage()), effect->GetAmount())));
    }
    void Register() override
    {
        OnEffectProc += AuraEffectProcFn(spell_turtle_vampirism::Drink, EFFECT_0, SPELL_AURA_DUMMY);
    }
};

// 36520 - Glyph of the White Stag: the Travel Form (783) looks like Malorne's kin.
class spell_turtle_glyph_of_the_white_stag final : public AuraScript
{
    PrepareAuraScript(spell_turtle_glyph_of_the_white_stag);
    void Applied(AuraEffect const* /*effect*/, AuraEffectHandleModes /*mode*/)
    {
        if (GetTarget()->HasAura(SPELL_GLYPH_WHITE_STAG))
            GetTarget()->SetDisplayId(DISPLAY_WHITE_STAG);
    }
    void Register() override
    {
        AfterEffectApply += AuraEffectApplyFn(spell_turtle_glyph_of_the_white_stag::Applied, EFFECT_0, SPELL_AURA_MOD_SHAPESHIFT, AURA_EFFECT_HANDLE_REAL);
    }
};
// The zeppelins to Kargath (3009504) and to Northrend (186238) share the east dock of the Orgrimmar tower.
// Their rounds last the same time, so that they never meet there.
class turtle_shared_dock final : public WorldScript
{
public:
    turtle_shared_dock() : WorldScript("turtle_shared_dock", { WORLDHOOK_ON_STARTUP }) { }

    void OnStartup() override
    {
        TransportTemplate const* kargath = sTransportMgr->GetTransportTemplate(3009504);
        TransportTemplate const* northrend = sTransportMgr->GetTransportTemplate(186238);
        if (!kargath || !northrend)
            return;
        if (kargath->pathTime == northrend->pathTime)
            LOG_INFO("module", ">> mod-turtle-content: the zeppelins to Kargath and Northrend take turns ({} ms a round)", kargath->pathTime);
        else
            LOG_WARN("module", ">> mod-turtle-content: the zeppelins to Kargath ({} ms) and Northrend ({} ms) will drift apart", kargath->pathTime, northrend->pathTime);
    }
};
} // namespace

void AddSC_turtle_world_quests()
{
    new turtle_world_people();
    new turtle_world_altars();
    new turtle_shared_dock();
    for (uint32 dummy : { 50514, 50515, 50516, 50517 })
        RegisterAI(dummy, [](Creature* c) -> CreatureAI* { return new TrainingDummyAI(c); });
    RegisterAI(NPC_HORDE_DEFENDER, [](Creature* c) -> CreatureAI* { return new HordeDefenderAI(c); });
    RegisterSpellScript(spell_turtle_totemic_slam);
    RegisterSpellScript(spell_turtle_crustaceous_claws);
    RegisterSpellScript(spell_turtle_wisdom_of_the_makaru);
    RegisterSpellScript(spell_turtle_freezing_cold);
    RegisterSpellScript(spell_turtle_vampirism);
    RegisterSpellScript(spell_turtle_glyph_of_the_white_stag);
}