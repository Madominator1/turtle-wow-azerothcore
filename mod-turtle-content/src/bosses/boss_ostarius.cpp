/*
 * mod-turtle-content - Ostarius, the Gate Keeper of Uldum (Tanaris), raid quests
 * 40107 Gate Keeper and 40115 Guardian of the Gate.
 *
 * Ported from tortoise-wow-main src/scripts/events/boss_ostarius.cpp / .h.
 * Differences forced by the core:
 *  - the portals and the devices are driven by the boss instead of their own scripts;
 *  - spell 26229 (Summon Player) is another spell in 3.3.5: the boss moves the player himself;
 *  - the seven days between two summonings are the respawn time of the pedestal bunny,
 *    so they also survive a restart.
 */

#include "turtle_boss_common.h"
#include "AllCreatureScript.h"
#include "AllGameObjectScript.h"
#include "CellImpl.h"
#include "Chat.h"
#include "GameObject.h"
#include "GridNotifiersImpl.h"
#include "Group.h"
#include "ScriptedGossip.h"
#include "TemporarySummon.h"
#include "WorldSession.h"

using namespace TurtleBoss;

namespace
{
enum OstariusIds : uint32
{
    NPC_STONE_WATCHER       = 7918,
    NPC_OSTARIUS            = 80935,
    NPC_GATE_CONSTRUCT      = 80938,
    NPC_DEFENSE_SENTRY      = 80939,
    NPC_PEDESTAL_BUNNY      = 80969,
    NPC_PEDESTAL            = 80970,

    GO_PEDESTAL             = 142343,
    GO_DEFENSE_PORTAL       = 3000270,
    GO_DEBILITATING_DEVICE  = 3000271,

    ITEM_FIRST_PLATE        = 60102,
    ITEM_SECOND_PLATE       = 60103,

    QUEST_SEEING_A          = 2946,
    QUEST_SEEING_H          = 2966,
    QUEST_GATES_OF_ULDUM    = 40106,
    QUEST_GATE_KEEPER       = 40107,
    QUEST_ULDUM_AWAITS      = 40114,
    QUEST_GUARDIAN          = 40115,

    TEXT_PEDESTAL           = 9090630,

    SPELL_SCAN_OF_OSTARIUS  = 666533,   // 57000
    SPELL_SANDSTORM         = 666535,   // 57002
    SPELL_PIERCING_COLD     = 666536,   // 57003
    SPELL_TARGET_CHANNEL    = 666537,   // 57004
    SPELL_MORTALITY_SCAN    = 666538,   // 57005
    SPELL_CONFLAG           = 16805,
    SPELL_STOMP             = 27993,
    SPELL_EARTHQUAKE        = 19798,
    SPELL_SONIC_BURST       = 23918,
    SPELL_CHAIN_LIGHTNING   = 28293,
    SPELL_TELEPORT_VISUAL   = 26638,
    SPELL_PEDESTAL_SCAN     = 25425,
    SPELL_BLIZZARD          = 21367,
    SPELL_RAIN_OF_FIRE      = 24669,
    SPELL_FROST_BREATH      = 22479,

    SOUND_PLAYER_DEATH      = 80284
};

constexpr uint32 FactionNeutral = 7;
constexpr uint32 FactionHostile = 14;
constexpr std::size_t MaxPortals = 20;
constexpr std::size_t MaxConstructs = 50;
constexpr std::size_t MaxDevices = 30;
constexpr Seconds SummonCooldown = Seconds(7 * DAY);
constexpr uint32 RaidSize = 20;

Position const PedestalPos = { -9619.19f, -2815.02f, 10.8949f, 2.23f };
Position const OstariusPos = { -9637.72f, -2787.4f, 7.838f, 0.0f };
Position const SentryPos[4] =
{
    { -9613.08f,   -2828.02f,  10.7f, 1.145f },
    { -9617.7f,    -2743.983f, 14.8f, 5.265f },
    { -9572.8427f, -2840.13f,  10.0f, 1.41f },
    { -9581.63f,   -2728.22f,  12.5f, 4.91f }
};

Position RandomFloor()
{
    constexpr float step = 4.191733f;
    return { -9606.21484f + step * float(urand(0, 10)), -2806.25635f + step * float(urand(0, 10)), 7.838724f, 0.0f };
}

void Announce(Creature* c, char const* text, uint32 sound, bool yell = true)
{
    if (sound)
        c->PlayDirectSound(sound);
    if (yell)
        c->Yell(text, LANG_UNIVERSAL);
    else
        c->Say(text, LANG_UNIVERSAL);
}

std::vector<Player*> PlayersNear(WorldObject const* source, float range)
{
    std::list<Player*> found;
    Acore::AnyPlayerInObjectRangeCheck check(source, range);
    Acore::PlayerListSearcher<Acore::AnyPlayerInObjectRangeCheck> searcher(source, found, check);
    Cell::VisitObjects(source, searcher, range);
    std::vector<Player*> players;
    for (Player* player : found)
        if (player->IsAlive() && !player->IsGameMaster())
            players.push_back(player);
    return players;
}

Player* RandomPlayerNear(WorldObject const* source, float range, float notCloser = 0.0f)
{
    std::vector<Player*> players = PlayersNear(source, range);
    if (notCloser > 0.0f)
        std::erase_if(players, [&](Player* p) { return p->GetDistance2d(source) < notCloser; });
    return players.empty() ? nullptr : players[urand(0, players.size() - 1)];
}

void TogglePedestal(WorldObject const* source)
{
    if (GameObject* pedestal = source->FindNearestGameObject(GO_PEDESTAL, 100.0f))
    {
        if (pedestal->GetGoState() == GO_STATE_READY)
            pedestal->SetGoState(GO_STATE_ACTIVE);
        else
            pedestal->SetGoState(GO_STATE_READY);
    }
}

// ---------------------------------------------------------------------------
struct OstariusAI final : public TurtleBossAI
{
    explicit OstariusAI(Creature* c) : TurtleBossAI(c) { Prepare(); }

    EventMap intro;
    uint8 phase = 0;
    bool frost = false;
    bool enraged = false;
    bool melee = false;
    bool leaving = false;
    uint32 portalsToSpawn = 2;
    uint32 devicesToSpawn = 2;
    float lastHealth = 100.0f;
    uint32 sonicBurst = 10000;
    uint32 chainLightning = 15000;
    uint32 spawnPortals = 0;
    uint32 spawnDevices = 0;
    uint32 activatePortals = 10000;
    uint32 bringTarget = 3000;
    uint32 deviceTick = 500;
    std::vector<ObjectGuid> constructs, portals, devices;

    void Prepare()
    {
        me->SetFaction(FactionNeutral);
        me->SetUnitFlag(UNIT_FLAG_NON_ATTACKABLE);
        me->SetReactState(REACT_PASSIVE);
        me->SetControlled(true, UNIT_STATE_ROOT);
    }

    void Begin()
    {
        DoCastSelf(SPELL_TELEPORT_VISUAL, true);
        EngagePlayers();
        intro.ScheduleEvent(1, 2s);
    }

    void EngagePlayers()
    {
        for (Player* player : PlayersNear(me, 100.0f))
            me->EngageWithTarget(player);
    }

    void AttackStart(Unit* who) override
    {
        if (phase == 4 && melee)
            ScriptedAI::AttackStart(who);
        else if (phase && who)
            me->Attack(who, false);
    }

    void RemoveObjects(std::vector<ObjectGuid>& list)
    {
        for (ObjectGuid const& guid : list)
            if (GameObject* go = me->GetMap()->GetGameObject(guid))
                RemoveSummonedObject(go);
        list.clear();
    }

    void DespawnSummons()
    {
        summons.DespawnAll();
        constructs.clear();
        RemoveObjects(portals);
        RemoveObjects(devices);
    }

    void SummonedCreatureDespawn(Creature* summon) override
    {
        std::erase(constructs, summon->GetGUID());
        TurtleBossAI::SummonedCreatureDespawn(summon);
    }

    void SummonedCreatureDies(Creature* summon, Unit*) override { std::erase(constructs, summon->GetGUID()); }

    void Leave()
    {
        if (leaving)
            return;
        leaving = true;
        Announce(me, "Hostile units are retreating. Deactivating defensive system.", 0);
        DespawnSummons();
        me->RemoveAllAuras();
        me->CombatStop(true);
        phase = 0;
        intro.Reset();
        me->SetUnitFlag(UNIT_FLAG_NON_ATTACKABLE);
        me->DespawnOrUnsummon(30s);
    }

    void EnterEvadeMode(EvadeReason /*why*/) override { Leave(); }

    void KilledUnit(Unit* victim) override
    {
        if (!victim->IsPlayer() || urand(0, 1))
            return;
        static constexpr char const* lines[] = { "So fragile.", "You have failed!", "None shall pass!", "It had to be done." };
        Announce(me, lines[urand(0, 3)], SOUND_PLAYER_DEATH);
    }

    void JustDied(Unit* /*killer*/) override
    {
        DespawnSummons();
        Announce(me, "You will bring your own, undoing... it has already begun...", 30290);
        if (Creature* bunny = me->FindNearestCreature(NPC_PEDESTAL_BUNNY, 300.0f))
            bunny->DespawnOrUnsummon(0ms, SummonCooldown);
    }

    void Intro(uint32 step)
    {
        switch (step)
        {
            case 1:
                Announce(me, "Welcome, honored guests, to the research facility.", 30285);
                intro.ScheduleEvent(2, 6s);
                break;
            case 2:
                Announce(me, "Please wait for the initial scanning...", 30286);
                intro.ScheduleEvent(3, 4s);
                break;
            case 3:
                if (Player* player = RandomPlayerNear(me, 100.0f))
                    me->CastSpell(player, SPELL_SCAN_OF_OSTARIUS, true);
                intro.ScheduleEvent(4, 6s);
                break;
            case 4:
                Announce(me, "WARNING! Curse of the flesh detected!", 30291);
                me->SetFaction(FactionHostile);
                intro.ScheduleEvent(5, 4s);
                break;
            case 5:
                DoCastSelf(SPELL_TARGET_CHANNEL, true);
                Announce(me, "Initiating manual gate override... Gate locked successfully.", 30287);
                intro.ScheduleEvent(6, 5s);
                break;
            case 6:
                TogglePedestal(me);
                me->InterruptNonMeleeSpells(false, SPELL_TARGET_CHANNEL);
                intro.ScheduleEvent(7, 2s);
                break;
            case 7:
                Announce(me, "Activating defensive system for threat elimination.", 30288);
                intro.ScheduleEvent(8, 6s);
                break;
            case 8:
                phase = 1;
                DoCastSelf(SPELL_SANDSTORM, true);
                me->RemoveUnitFlag(UNIT_FLAG_NON_ATTACKABLE);
                me->SetReactState(REACT_AGGRESSIVE);
                Announce(me, "Guardians, awaken and smite these intruders!", 30278);
                EngagePlayers();
                SpawnPortals();
                activatePortals = 2500;
                break;
            case 9:                                 // phase 4: the boss himself
                me->SetControlled(false, UNIT_STATE_ROOT);
                me->SetAttackTime(BASE_ATTACK, 2000);
                me->resetAttackTimer(BASE_ATTACK);
                melee = true;
                if (Unit* victim = me->GetVictim())
                {
                    me->AttackStop();
                    AttackStart(victim);
                }
                break;
            default:
                break;
        }
    }

    void SpawnObjects(uint32 entry, uint32 count, std::vector<ObjectGuid>& list, std::size_t limit)
    {
        for (uint32 i = 0; i < count && list.size() < limit; ++i)
        {
            Position const pos = RandomFloor();
            if (GameObject* go = me->SummonGameObject(entry, pos.GetPositionX(), pos.GetPositionY(), pos.GetPositionZ(), 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 5 * MINUTE))
                list.push_back(go->GetGUID());
        }
    }

    void SpawnPortals() { SpawnObjects(GO_DEFENSE_PORTAL, portalsToSpawn, portals, MaxPortals); }
    void SpawnDevices() { SpawnObjects(GO_DEBILITATING_DEVICE, devicesToSpawn, devices, MaxDevices); }

    void SummonSentries()
    {
        for (Position const& pos : SentryPos)
            me->SummonCreature(NPC_DEFENSE_SENTRY, pos, TEMPSUMMON_MANUAL_DESPAWN);
    }

    void ActivatePortals()
    {
        for (ObjectGuid const& guid : portals)
        {
            if (constructs.size() >= MaxConstructs)
                return;
            GameObject* portal = me->GetMap()->GetGameObject(guid);
            if (!portal || !portal->isSpawned())
                continue;
            Creature* construct = me->SummonCreature(NPC_GATE_CONSTRUCT, portal->GetPosition(), TEMPSUMMON_TIMED_DESPAWN_OUT_OF_COMBAT, 10 * IN_MILLISECONDS);
            if (!construct)
                return;
            constructs.push_back(construct->GetGUID());
            if (Player* enemy = RandomPlayerNear(construct, 100.0f))
                construct->AI()->AttackStart(enemy);
        }
    }

    void TickDevices()
    {
        std::vector<Player*> players;
        for (auto itr = devices.begin(); itr != devices.end();)
        {
            GameObject* device = me->GetMap()->GetGameObject(*itr);
            if (!device)
            {
                itr = devices.erase(itr);
                continue;
            }
            ++itr;
            if (device->GetGoState() != GO_STATE_READY)
                continue;
            device->SendCustomAnim(0);
            for (Player* player : PlayersNear(device, 10.0f))
                if (!player->HasStealthAura())
                    me->AddAura(SPELL_PIERCING_COLD, player);
        }
    }

    // Clicked by a player: a portal closes, a device goes out and disappears.
    void ObjectUsed(GameObject* go)
    {
        std::erase(portals, go->GetGUID());
        std::erase(devices, go->GetGUID());
    }

    void UpdateAI(uint32 diff) override
    {
        intro.Update(diff);
        while (uint32 step = intro.ExecuteEvent())
            Intro(step);
        if (!phase || leaving)
            return;

        if (deviceTick <= diff)
        {
            TickDevices();
            deviceTick = 2000;
        }
        else
            deviceTick -= diff;

        if (!UpdateVictim())
            return;
        if (me->GetPositionX() > me->GetHomePosition().GetPositionX() + 150.0f || PlayersNear(me, 120.0f).empty())
        {
            Leave();
            return;
        }

        if (bringTarget <= diff)
        {
            Unit* victim = me->GetVictim();
            if (victim->IsPlayer() && !me->IsWithinMeleeRange(victim))
            {
                float x, y, z;
                me->GetContactPoint(victim, x, y, z);
                victim->NearTeleportTo(x, y, z, victim->GetAngle(me));
            }
            bringTarget = 3000;
        }
        else
            bringTarget -= diff;

        if (phase == 1 && HealthBelowPct(70))
        {
            phase = 2;
            Announce(me, "Fire will burn your corruption!", 30277);
            SummonSentries();
        }
        if (phase == 2 && HealthBelowPct(50))
        {
            phase = 3;
            frost = true;
            Announce(me, "Elusive... Then face the might of the frost!", 30276);
            SpawnDevices();
        }
        if (phase == 3 && HealthBelowPct(30))
        {
            phase = 4;
            Announce(me, "Still you persist, servants of the old ones? Very well.", 30283);
            DespawnSummons();
            me->RemoveAurasDueToSpell(SPELL_SANDSTORM);
            intro.ScheduleEvent(9, 5s);
        }

        if (phase < 4)
        {
            if (activatePortals < diff)
            {
                ActivatePortals();
                activatePortals = phase > 1 ? 10000 : 12000;
            }
            else
                activatePortals -= diff;
            if (phase == 1)
            {
                if (spawnPortals < diff)
                {
                    SpawnPortals();
                    ++portalsToSpawn;
                    spawnPortals = 40000;
                }
                else
                    spawnPortals -= diff;
            }
            if (phase == 3)
            {
                if (spawnDevices < diff)
                {
                    SpawnDevices();
                    devicesToSpawn += 2;
                    spawnDevices = 20000;
                }
                else
                    spawnDevices -= diff;
            }
            return;
        }

        if (lastHealth - me->GetHealthPct() >= 10.0f)
            if (TryCast(me->GetVictim(), SPELL_STOMP))
            {
                TryCast(me, SPELL_EARTHQUAKE, true);
                lastHealth = me->GetHealthPct();
            }

        if (sonicBurst < diff)
        {
            if (TryCast(me, SPELL_SONIC_BURST))
                sonicBurst = urand(25000, 53000);
        }
        else
            sonicBurst -= diff;

        if (chainLightning < diff)
        {
            if (Player* target = RandomPlayerNear(me, 30.0f, 15.0f))
                TryCast(target, SPELL_CHAIN_LIGHTNING, true);
            chainLightning = 15000;
        }
        else
            chainLightning -= diff;

        if (!enraged && HealthBelowPct(15))
        {
            enraged = true;
            me->TextEmote("Ostarius reactivates all defenses out of desperation!", nullptr, true);
            Announce(me, "NO! I will not fail again!", 30289);
            SummonSentries();
            SpawnDevices();
        }

        if (melee)
            DoMeleeAttackIfReady();
    }
};

OstariusAI* FindOstarius(WorldObject const* source)
{
    Creature* boss = source->FindNearestCreature(NPC_OSTARIUS, 500.0f);
    return boss ? dynamic_cast<OstariusAI*>(boss->AI()) : nullptr;
}

// ---------------------------------------------------------------------------
struct GateConstructAI final : public TurtleBossAI
{
    explicit GateConstructAI(Creature* c) : TurtleBossAI(c) { }

    bool scanning = false;
    uint32 scanEnd = 11000;
    uint32 nextScan = 0;

    void EnterEvadeMode(EvadeReason /*why*/) override
    {
        me->CastStop();
        me->DespawnOrUnsummon();
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;
        if (scanning)
        {
            if (scanEnd < diff)
            {
                me->GetVictim()->RemoveAurasDueToSpell(SPELL_MORTALITY_SCAN);
                TryCast(me->GetVictim(), SPELL_CONFLAG, true);
                scanEnd = 11000;
                scanning = false;
                nextScan = 5000;
            }
            else
                scanEnd -= diff;
        }
        else if (nextScan < diff)
        {
            if (TryCast(me->GetVictim(), SPELL_MORTALITY_SCAN))
                scanning = true;
        }
        else
            nextScan -= diff;
        if (!me->HasUnitState(UNIT_STATE_CASTING))
            DoMeleeAttackIfReady();
    }
};

struct DefenseSentryAI final : public TurtleBossAI
{
    explicit DefenseSentryAI(Creature* c) : TurtleBossAI(c)
    {
        me->SetUnitFlag(UNIT_FLAG_NOT_SELECTABLE | UNIT_FLAG_NON_ATTACKABLE);
        me->SetReactState(REACT_PASSIVE);
        me->SetControlled(true, UNIT_STATE_ROOT);
        area = urand(0, 8000);
    }

    uint32 area = 0;
    uint32 breath = 0;

    void InitializeAI() override
    {
        TurtleBossAI::InitializeAI();
        DoCastSelf(SPELL_TELEPORT_VISUAL, true);
        me->SetReactState(REACT_PASSIVE);
    }
    void AttackStart(Unit* /*who*/) override { }
    void EnterEvadeMode(EvadeReason /*why*/) override { }

    void UpdateAI(uint32 diff) override
    {
        if (area < diff)
        {
            Player* target = RandomPlayerNear(me, 200.0f);
            OstariusAI* boss = FindOstarius(me);
            if (target && boss)
            {
                TryCast(target, boss->frost ? SPELL_BLIZZARD : SPELL_RAIN_OF_FIRE, true);
                if (boss->frost)
                    breath = urand(2500, 3500);
            }
            area = urand(15500, 25000);
        }
        else
            area -= diff;
        if (breath)
        {
            if (breath <= diff)
            {
                TryCast(me, SPELL_FROST_BREATH, true);
                breath = 0;
            }
            else
                breath -= diff;
        }
    }
};

// The voice of the pedestal, then the Gate Keeper appears.
struct UldumPedestalAI final : public TurtleBossAI
{
    explicit UldumPedestalAI(Creature* c) : TurtleBossAI(c) { steps.ScheduleEvent(1, 2s); }

    EventMap steps;

    void UpdateAI(uint32 diff) override
    {
        steps.Update(diff);
        switch (steps.ExecuteEvent())
        {
            case 1:
                Announce(me, "Initiating unlock sequence...", 30279, false);
                steps.ScheduleEvent(2, 4s);
                break;
            case 2:
                Announce(me, "Plates present, scanning for item validation...", 30280, false);
                DoCastSelf(SPELL_PEDESTAL_SCAN, true);
                steps.ScheduleEvent(3, 6s);
                break;
            case 3:
                Announce(me, "Plates authentication complete. Unlocking the gates...", 30281, false);
                steps.ScheduleEvent(4, 7s);
                break;
            case 4:
                Announce(me, "Activating Gate Keeper to greet the guests...", 30282, false);
                steps.ScheduleEvent(5, 4s);
                break;
            case 5:
                if (PlayersNear(me, 100.0f).empty())
                    TogglePedestal(me);
                else if (Creature* boss = me->SummonCreature(NPC_OSTARIUS, OstariusPos, TEMPSUMMON_DEAD_DESPAWN))
                    if (OstariusAI* ai = dynamic_cast<OstariusAI*>(boss->AI()))
                        ai->Begin();
                me->DespawnOrUnsummon();
                break;
            default:
                break;
        }
    }
};

// ---------------------------------------------------------------------------
bool GivePlates(Player* player)
{
    bool all = true;
    for (uint32 plate : { ITEM_FIRST_PLATE, ITEM_SECOND_PLATE })
        if (!player->HasItemCount(plate, 1) && !player->AddItem(plate, 1))
            all = false;
    return all;
}

void RefuseQuest(Player* player, uint32 questId)
{
    for (uint8 slot = 0; slot < MAX_QUEST_LOG_SIZE; ++slot)
        if (player->GetQuestSlotQuestId(slot) == questId)
            player->SetQuestSlot(slot, 0);
    player->AbandonQuest(questId);
    player->RemoveActiveQuest(questId);
}

bool Ready(Player* player, uint32 quest)
{
    return player->GetQuestStatus(quest) == QUEST_STATUS_COMPLETE;
}

class turtle_uldum_objects final : public AllGameObjectScript
{
public:
    turtle_uldum_objects() : AllGameObjectScript("turtle_uldum_objects") { }

    static bool Rested(GameObject* go)
    {
        return go->FindNearestCreature(NPC_PEDESTAL_BUNNY, 10.0f) && !go->FindNearestCreature(NPC_OSTARIUS, 150.0f)
            && !go->FindNearestCreature(NPC_PEDESTAL, 150.0f);
    }

    bool CanGameObjectGossipHello(Player* player, GameObject* go) override
    {
        switch (go->GetEntry())
        {
            case GO_DEFENSE_PORTAL:
                if (OstariusAI* boss = FindOstarius(go))
                    boss->ObjectUsed(go);
                RemoveSummonedObject(go);
                return true;
            case GO_DEBILITATING_DEVICE:
                if (go->GetGoState() != GO_STATE_READY || !player->IsWithinDistInMap(go, 5.0f))
                    return true;
                go->SetGoState(GO_STATE_ACTIVE);
                if (OstariusAI* boss = FindOstarius(go))
                    boss->ObjectUsed(go);
                RemoveSummonedObject(go, 3s);
                return true;
            case GO_PEDESTAL:
                break;
            default:
                return false;
        }

        ClearGossipMenuFor(player);
        if (Ready(player, QUEST_SEEING_A) || Ready(player, QUEST_SEEING_H))
        {
            player->PrepareQuestMenu(go->GetGUID());
            SendGossipMenuFor(player, TEXT_PEDESTAL, go->GetGUID());
            return true;
        }
        if ((player->GetQuestRewardStatus(QUEST_SEEING_A) || player->GetQuestRewardStatus(QUEST_SEEING_H))
            && !go->FindNearestCreature(NPC_STONE_WATCHER, 10.0f) && !go->FindNearestCreature(NPC_PEDESTAL, 10.0f))
            AddGossipItemFor(player, GOSSIP_ICON_CHAT, "Summon Stone Watcher", GOSSIP_SENDER_MAIN, GOSSIP_ACTION_INFO_DEF + 2);

        Group const* group = player->GetGroup();
        if ((Ready(player, QUEST_GATES_OF_ULDUM) || Ready(player, QUEST_ULDUM_AWAITS)
            || player->GetQuestRewardStatus(QUEST_GATES_OF_ULDUM) || player->GetQuestRewardStatus(QUEST_ULDUM_AWAITS))
            && group && group->GetMembersCount() >= RaidSize)
        {
            if (Rested(go))
                player->PrepareQuestMenu(go->GetGUID());
            else
                AddGossipItemFor(player, GOSSIP_ICON_INTERACT_1, "<Pedestal is regaining energy...>", GOSSIP_SENDER_MAIN, GOSSIP_ACTION_INFO_DEF + 1);
        }
        SendGossipMenuFor(player, TEXT_PEDESTAL, go->GetGUID());
        return true;
    }

    bool CanGameObjectGossipSelect(Player* player, GameObject* go, uint32 /*sender*/, uint32 action) override
    {
        if (go->GetEntry() != GO_PEDESTAL)
            return false;
        if (action == GOSSIP_ACTION_INFO_DEF + 1)
            ChatHandler(player->GetSession()).SendNotification("Ostarius is on cooldown and cannot be summoned yet.");
        else if (action == GOSSIP_ACTION_INFO_DEF + 2 && !go->FindNearestCreature(NPC_STONE_WATCHER, 10.0f))
            go->SummonCreature(NPC_STONE_WATCHER, PedestalPos.GetPositionX(), PedestalPos.GetPositionY(), PedestalPos.GetPositionZ(), 0.0f, TEMPSUMMON_TIMED_DESPAWN, 60 * IN_MILLISECONDS);
        CloseGossipMenuFor(player);
        return true;
    }

    bool CanGameObjectQuestAccept(Player* player, GameObject* go, Quest const* quest) override
    {
        if (quest->GetQuestId() != QUEST_GATE_KEEPER && quest->GetQuestId() != QUEST_GUARDIAN)
            return false;
        bool const plates = GivePlates(player);
        if (!plates || !Rested(go))
        {
            RefuseQuest(player, quest->GetQuestId());
            ChatHandler(player->GetSession()).SendNotification(plates ? "Ostarius is on cooldown and cannot be summoned yet." : "Your bags are full!");
            return true;
        }
        if (go->SummonCreature(NPC_PEDESTAL, PedestalPos, TEMPSUMMON_TIMED_DESPAWN, 120 * IN_MILLISECONDS))
        {
            if (Creature* watcher = go->FindNearestCreature(NPC_STONE_WATCHER, 10.0f))
                watcher->DespawnOrUnsummon();
            TogglePedestal(go);
        }
        return true;
    }
};

// 40106 and 40114: whoever has lost the plates gets them again.
class turtle_uldum_messengers final : public AllCreatureScript
{
public:
    turtle_uldum_messengers() : AllCreatureScript("turtle_uldum_messengers") { }

    bool CanCreatureQuestAccept(Player* player, Creature* /*creature*/, Quest const* quest) override
    {
        if (quest->GetQuestId() != QUEST_GATES_OF_ULDUM && quest->GetQuestId() != QUEST_ULDUM_AWAITS)
            return false;
        if (!GivePlates(player))
        {
            RefuseQuest(player, quest->GetQuestId());
            ChatHandler(player->GetSession()).SendNotification("Your bags are full!");
        }
        return false;
    }
};
} // namespace

void AddSC_turtle_ostarius()
{
    RegisterAI(NPC_OSTARIUS, [](Creature* c) -> CreatureAI* { return new OstariusAI(c); });
    RegisterAI(NPC_GATE_CONSTRUCT, [](Creature* c) -> CreatureAI* { return new GateConstructAI(c); });
    RegisterAI(NPC_DEFENSE_SENTRY, [](Creature* c) -> CreatureAI* { return new DefenseSentryAI(c); });
    RegisterAI(NPC_PEDESTAL, [](Creature* c) -> CreatureAI* { return new UldumPedestalAI(c); });
    new turtle_uldum_objects();
    new turtle_uldum_messengers();
}