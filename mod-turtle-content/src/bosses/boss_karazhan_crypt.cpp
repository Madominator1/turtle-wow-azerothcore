/*
 * mod-turtle-content - Karazhan Crypt (map 800), the five-player dungeon of Turtle WoW 1.18.1:
 * the gate outside, the runes that call Alarus, the doors, the remains that rise, the bats.
 * The spells of its creatures are SmartAI rows (993_e), Alarus excepted.
 *
 * What happens and when follows the research of Thorsten42
 * (https://github.com/Thorsten42/vmangos, branch tortoise-1181, GPL-2.0), written
 * again for AzerothCore.
 */

#include "AllGameObjectScript.h"
#include "Chat.h"
#include "GameObject.h"
#include "GameObjectAI.h"
#include "GameObjectScript.h"
#include "InstanceMapScript.h"
#include "InstanceScript.h"
#include "SpellScript.h"
#include "SpellScriptLoader.h"
#include "TemporarySummon.h"
#include "UnitScript.h"
#include "tower_of_karazhan.h"
#include <array>

using namespace TurtleBoss;

namespace
{
constexpr uint32 MapKarazhanCrypt = 800;
constexpr uint32 RuneCount = 6;

enum CryptEncounter : uint32
{
    TYPE_MARROWSPIKE = 0,
    TYPE_HIVAXXIS,
    TYPE_CORPSEMUNCHER,
    TYPE_GORT,
    TYPE_ENKHRAZ,
    TYPE_ANDREON,
    TYPE_ALARUS,
    MAX_CRYPT_ENCOUNTER
};

enum CryptIds : uint32
{
    NPC_ENKHRAZ             = 91916,
    NPC_CORPSEMUNCHER       = 91917,
    NPC_ANDREON             = 91919,
    NPC_MARROWSPIKE         = 91920,
    NPC_FEARFEASTER         = 91922,
    NPC_SKELETAL_REMAINS    = 91924,
    NPC_ALARUS              = 91928,
    NPC_HIVAXXIS            = 91929,
    NPC_CRYPT_WATCHER       = 91931,
    NPC_GORT                = 92935,
    NPC_THE_LOST            = 59993,

    GO_GATE                 = 177203,       // outside, in Deadwind Pass
    GO_TOMB_UNREPENTANT     = 177312,
    GO_PAUPERS_WALK         = 2006634,
    GO_RUNE_FIRST           = 9995342,      // 177302, 177305 - 177309 on Turtle, in this order

    ITEM_CRYPT_KEY          = 1051356,
    MUSIC_REMAINS_RISE      = 335,
    MUSIC_BATS              = 1171,
    MUSIC_DOOR              = 6762,

    SPELL_SHADOW_MEND       = 666405,       // 45554
    SPELL_SHADOW_MEND_PAIN  = 666406,       // 45571
    SPELL_SOUL_ROT          = 666409,       // 51128
    SPELL_SOUL_BOLT         = 666410,       // 51127
    SPELL_BONE_ARMOR        = 16431,
    SPELL_PLAGUE_RAT        = 17738,
    SPELL_ALARUS_BOLT       = 666415        // 15232
};

constexpr int32 ACTION_RISE = 1;
constexpr uint32 HalfAnHour = 30 * MINUTE * IN_MILLISECONDS;

constexpr std::array<uint32, MAX_CRYPT_ENCOUNTER> CryptBosses = { NPC_MARROWSPIKE, NPC_HIVAXXIS, NPC_CORPSEMUNCHER, NPC_GORT,
    NPC_ENKHRAZ, NPC_ANDREON, NPC_ALARUS };

// ---------------------------------------------------------------------------
// The dungeon
// ---------------------------------------------------------------------------
struct KarazhanCryptInstance final : InstanceScript
{
    explicit KarazhanCryptInstance(Map* map) : InstanceScript(map)
    {
        SetHeaders("KC");
        SetBossNumber(MAX_CRYPT_ENCOUNTER);
        SetPersistentDataCount(RuneCount);
    }

    ObjectGuid tomb;
    ObjectGuid paupersWalk;
    ObjectGuid watcher;
    ObjectGuid alarus;
    uint32 watch = 1000;

    void OnGameObjectCreate(GameObject* go) override
    {
        uint32 const entry = go->GetEntry();
        if (entry == GO_TOMB_UNREPENTANT)
        {
            tomb = go->GetGUID();
            if (GetBossState(TYPE_MARROWSPIKE) == DONE)
                go->SetGoState(GO_STATE_ACTIVE);
        }
        else if (entry == GO_PAUPERS_WALK)
        {
            paupersWalk = go->GetGUID();
            if (GetBossState(TYPE_ALARUS) == DONE)
                go->SetGoState(GO_STATE_ACTIVE);
        }
        else if (entry >= GO_RUNE_FIRST && entry < GO_RUNE_FIRST + RuneCount && GetPersistentData(entry - GO_RUNE_FIRST))
            go->SetGoState(GO_STATE_ACTIVE);
        InstanceScript::OnGameObjectCreate(go);
    }

    void OnCreatureCreate(Creature* creature) override
    {
        if (creature->GetEntry() == NPC_CRYPT_WATCHER)
            watcher = creature->GetGUID();
        InstanceScript::OnCreatureCreate(creature);
    }

    void OpenDoor(ObjectGuid guid)
    {
        if (GameObject* door = instance->GetGameObject(guid))
            door->SetGoState(GO_STATE_ACTIVE);
    }

    void OnUnitDeath(Unit* unit) override
    {
        Creature* boss = unit ? unit->ToCreature() : nullptr;
        if (!boss)
            return;
        for (uint32 type = 0; type < CryptBosses.size(); ++type)
            if (boss->GetEntry() == CryptBosses[type])
                SetBossState(type, DONE);

        switch (boss->GetEntry())
        {
            case NPC_MARROWSPIKE:
                OpenDoor(tomb);
                boss->TextEmote("A loud creaking echoes across the crypt...");
                boss->PlayDirectMusic(MUSIC_DOOR);
                break;
            case NPC_ALARUS:
                OpenDoor(paupersWalk);
                Say(boss, "Another... corpse... to the pile.");
                boss->PlayDirectMusic(MUSIC_DOOR);
                break;
            case NPC_GORT:
                Say(boss, "His grips holds me no longer... Find the runes and set us free...");
                boss->PlayDirectMusic(MUSIC_DOOR);
                break;
            default:
                break;
        }
    }

    bool IsRuneActive(uint32 rune) const { return GetPersistentData(rune) != 0; }

    void ActivateRune(GameObject* go)
    {
        uint32 const rune = go->GetEntry() - GO_RUNE_FIRST;
        StorePersistentData(rune, 1);
        go->SetGoState(GO_STATE_ACTIVE);

        Creature* voice = instance->GetCreature(watcher);
        if (!voice)
            return;
        switch (rune)
        {
            case 0:
                Yell(voice, "Those runes hold the remains of heroes of many good deeds, much better than you adventurer types will ever be.");
                break;
            case 2:
                Yell(voice, "Do my words fall on deaf ears? Or are you just doing this out of spite?");
                break;
            case 4:
                Yell(voice, "Is this why you've come here, to defile sacred graves in search of precious baubles?");
                break;
            default:
                break;
        }
    }

    // All six runes call Alarus, once.
    void Update(uint32 diff) override
    {
        InstanceScript::Update(diff);
        if (watch > diff)
        {
            watch -= diff;
            return;
        }
        watch = 1000;
        if (GetBossState(TYPE_ALARUS) == DONE || instance->GetCreature(alarus))
            return;
        for (uint32 rune = 0; rune < RuneCount; ++rune)
            if (!IsRuneActive(rune))
                return;
        Creature* voice = instance->GetCreature(watcher);
        if (!voice)
            return;
        if (Creature* boss = voice->SummonCreature(NPC_ALARUS, voice->GetPosition(), TEMPSUMMON_CORPSE_TIMED_DESPAWN, HOUR * IN_MILLISECONDS))
        {
            alarus = boss->GetGUID();
            Yell(boss, "It seems words alone aren't enough to deter you. Find me, and meet your untimely end!");
        }
    }
};

class turtle_instance_karazhan_crypt final : public InstanceMapScript
{
public:
    turtle_instance_karazhan_crypt() : InstanceMapScript("turtle_instance_karazhan_crypt", MapKarazhanCrypt) { }
    InstanceScript* GetInstanceScript(InstanceMap* map) const override { return new KarazhanCryptInstance(map); }
};

class turtle_go_necrotic_rune final : public GameObjectScript
{
public:
    turtle_go_necrotic_rune() : GameObjectScript("turtle_go_necrotic_rune") { }

    bool OnGossipHello(Player* player, GameObject* go) override
    {
        KarazhanCryptInstance* crypt = dynamic_cast<KarazhanCryptInstance*>(go->GetInstanceScript());
        if (!crypt || crypt->IsRuneActive(go->GetEntry() - GO_RUNE_FIRST))
            return true;
        if (player->IsInCombat())
        {
            ChatHandler(player->GetSession()).SendNotification("You are in combat.");
            return true;
        }
        player->HandleEmoteCommand(EMOTE_ONESHOT_KNEEL);
        crypt->ActivateRune(go);
        return true;
    }
};

// The gate in Deadwind Pass opens only for those who carry the key.
class turtle_crypt_gate final : public AllGameObjectScript
{
public:
    turtle_crypt_gate() : AllGameObjectScript("turtle_crypt_gate") { }

    bool CanGameObjectGossipHello(Player* player, GameObject* go) override
    {
        if (go->GetEntry() != GO_GATE || go->GetMapId() != 0)
            return false;
        if (player->HasItemCount(ITEM_CRYPT_KEY, 1))
        {
            go->UseDoorOrButton(10 * IN_MILLISECONDS);
            player->HandleEmoteCommand(EMOTE_ONESHOT_KNEEL);
        }
        else
            ChatHandler(player->GetSession()).SendNotification("Requires Karazhan Crypt Key.");
        return true;
    }
};

// ---------------------------------------------------------------------------
// What waits for somebody to come near
// ---------------------------------------------------------------------------
struct CryptTriggerAI : public GameObjectAI
{
    explicit CryptTriggerAI(GameObject* go) : GameObjectAI(go) { }

    uint32 check = 1000;
    uint32 active = 0;                      // how long the event still lasts

    // Everybody near hears the music; true when somebody is there.
    bool PlayersArrived(float range, uint32 music)
    {
        bool found = false;
        for (auto const& ref : me->GetMap()->GetPlayers())
            if (Player* player = ref.GetSource())
                if (player->IsAlive() && !player->IsGameMaster() && me->IsWithinDistInMap(player, range))
                {
                    found = true;
                    me->PlayDirectMusic(music, player);
                }
        return found;
    }

    bool CheckTime(uint32 diff)
    {
        active -= std::min(active, diff);
        if (check > diff)
        {
            check -= diff;
            return false;
        }
        check = 1000;
        return true;
    }
};

struct RemainsTriggerAI final : CryptTriggerAI
{
    using CryptTriggerAI::CryptTriggerAI;

    void UpdateAI(uint32 diff) override
    {
        if (!CheckTime(diff))
            return;
        if (!active)
        {
            if (!PlayersArrived(15.0f, MUSIC_REMAINS_RISE))
                return;
            active = HalfAnHour;
        }
        std::list<Creature*> remains;
        me->GetCreatureListWithEntryInGrid(remains, NPC_SKELETAL_REMAINS, 30.0f);
        for (Creature* creature : remains)
            if (creature->IsAlive() && creature->AI())
                creature->AI()->DoAction(ACTION_RISE);
    }
};

struct TombBatsTriggerAI final : CryptTriggerAI
{
    using CryptTriggerAI::CryptTriggerAI;
    uint32 bat = 0;

    void UpdateAI(uint32 diff) override
    {
        if (bat)
        {
            if (bat > diff)
                bat -= diff;
            else
            {
                bat = 0;
                if (!me->FindNearestCreature(NPC_FEARFEASTER, 60.0f))
                    me->SummonCreature(NPC_FEARFEASTER, -11063.4f, -1795.69f, 56.65f, 3.1f, TEMPSUMMON_TIMED_OR_CORPSE_DESPAWN, 150 * IN_MILLISECONDS);
            }
        }
        if (!CheckTime(diff) || active || !PlayersArrived(20.0f, MUSIC_BATS))
            return;
        active = HalfAnHour;
        bat = 7 * IN_MILLISECONDS;
    }
};

template<class T> class CryptTriggerScript final : public GameObjectScript
{
public:
    explicit CryptTriggerScript(char const* name) : GameObjectScript(name) { }
    GameObjectAI* GetAI(GameObject* go) const override { return new T(go); }
};

// Bones on the ground until somebody comes near. The two in front of the gate never rise.
struct SkeletalRemainsAI final : ScriptedAI
{
    explicit SkeletalRemainsAI(Creature* creature) : ScriptedAI(creature) { }

    bool risen = false;

    void Lie()
    {
        risen = false;
        me->SetReactState(REACT_PASSIVE);
        me->SetUnitFlag(UNIT_FLAG_NOT_SELECTABLE);
        me->SetDynamicFlag(UNIT_DYNFLAG_DEAD);
        me->SetStandState(UNIT_STAND_STATE_DEAD);
    }

    void Reset() override
    {
        if (!risen)
            Lie();
    }

    void JustRespawned() override { Lie(); }

    void DoAction(int32 action) override
    {
        if (action != ACTION_RISE || risen)
            return;
        risen = true;
        me->RemoveDynamicFlag(UNIT_DYNFLAG_DEAD);
        me->RemoveUnitFlag(UNIT_FLAG_NOT_SELECTABLE);
        me->SetStandState(UNIT_STAND_STATE_STAND);
        me->SetReactState(REACT_AGGRESSIVE);
        // somebody who already stands there is noticed too
        for (auto const& ref : me->GetMap()->GetPlayers())
            if (Player* player = ref.GetSource())
                if (player->IsAlive() && !player->IsGameMaster() && me->CanStartAttack(player))
                {
                    AttackStart(player);
                    break;
                }
    }

    void UpdateAI(uint32 /*diff*/) override
    {
        if (risen && UpdateVictim())
            DoMeleeAttackIfReady();
    }
};

CreatureAI* CreateSkeletalRemains(Creature* creature)
{
    return creature->GetMapId() == MapKarazhanCrypt || creature->GetMapId() == 0 ? new SkeletalRemainsAI(creature) : nullptr;
}

// ---------------------------------------------------------------------------
// Alarus. His bolts follow each other so closely that SmartAI never found the moment
// for his two other spells; Turtle casts the first ready spell of the list.
// ---------------------------------------------------------------------------
struct AlarusAI final : TurtleTower::HallsAI
{
    explicit AlarusAI(Creature* creature) : HallsAI(creature) { }

    uint32 boneArmor = 6000;
    uint32 plagueRat = 16000;
    uint32 shadowBolt = 1000;
    bool standing = false;

    void Reset() override
    {
        boneArmor = 6000;
        plagueRat = 16000;
        shadowBolt = 1000;
        Stand(false);
    }

    // He keeps his distance as long as he can cast.
    void Stand(bool stand)
    {
        standing = stand;
        me->SetCombatMovement(!stand);
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;
        Unit* victim = me->GetVictim();
        bool const inReach = me->IsWithinCombatRange(victim, 35.0f) && me->IsWithinLOSInMap(victim) && me->GetPowerPct(POWER_MANA) > 1.0f;
        if (inReach != standing)
        {
            Stand(inReach);
            if (inReach)
            {
                me->GetMotionMaster()->Clear();
                me->StopMoving();
            }
            else
                me->GetMotionMaster()->MoveChase(victim);
        }

        bool const casting = me->IsNonMeleeSpellCast(false);
        bool const armor = Ready(boneArmor, diff), curse = Ready(plagueRat, diff), bolt = Ready(shadowBolt, diff);
        if (!casting)
        {
            Unit* second = curse ? SelectTarget(SelectTargetMethod::MaxThreat, 1) : nullptr;
            if (armor && TryCast(me, SPELL_BONE_ARMOR))
                boneArmor = 12000;
            else if (second && TryCast(second, SPELL_PLAGUE_RAT))
                plagueRat = urand(28000, 30000);
            else if (bolt && TryCast(victim, SPELL_ALARUS_BOLT))
                shadowBolt = 3600;                  // 3 s, seen by Turtle's 1.2 s clock
        }
        if (!standing)
            DoMeleeAttackIfReady();
    }
};

CreatureAI* CreateAlarus(Creature* creature) { return creature->GetMapId() == MapKarazhanCrypt ? new AlarusAI(creature) : nullptr; }

// ---------------------------------------------------------------------------
// The Lost: the ghost of the set Possessions of the Lost
// ---------------------------------------------------------------------------
struct TheLostAI final : TurtleTower::HallsAI
{
    explicit TheLostAI(Creature* creature) : HallsAI(creature) { }

    uint32 soulRot = 0;
    uint32 soulBolt = 2000;

    void JustEngagedWith(Unit* /*who*/) override { }

    void UpdateAI(uint32 diff) override
    {
        Unit* owner = me->GetCharmerOrOwner();
        if (!me->GetVictim() && owner)
        {
            Unit* target = owner->GetVictim();
            if (!target)
                if (ObjectGuid guid = owner->GetTarget())
                    if (Unit* chosen = ObjectAccessor::GetUnit(*me, guid))
                        if (chosen->IsInCombatWith(owner))
                            target = chosen;
            if (!target)
                target = owner->getAttackerForHelper();
            if (target && me->IsValidAttackTarget(target))
                AttackStart(target);
        }
        if (!UpdateVictim())
            return;
        CastWhenReady(soulRot, diff, me->GetVictim(), SPELL_SOUL_ROT, 8000);
        CastWhenReady(soulBolt, diff, me->GetVictim(), SPELL_SOUL_BOLT, 2000);
        DoMeleeAttackIfReady();
    }
};

CreatureAI* CreateTheLost(Creature* creature) { return creature->IsSummon() ? new TheLostAI(creature) : nullptr; }

// ---------------------------------------------------------------------------
// Shadow Mend, the priest spell of Alarus' codex
// ---------------------------------------------------------------------------
class spell_turtle_shadow_mend final : public SpellScript
{
    PrepareSpellScript(spell_turtle_shadow_mend);

    // a fifth of the shadow power comes on top
    void AddShadowPower()
    {
        if (Unit* caster = GetCaster())
            SetHitHeal(GetHitHeal() + CalculatePct(caster->SpellBaseDamageBonusDone(SPELL_SCHOOL_MASK_SHADOW), 20));
    }

    void Register() override
    {
        OnHit += SpellHitFn(spell_turtle_shadow_mend::AddShadowPower);
    }
};

// Half of the healing, critical or not, is taken from the priest, who does not die of it.
class turtle_shadow_mend_pain final : public UnitScript
{
public:
    turtle_shadow_mend_pain() : UnitScript("turtle_shadow_mend_pain", true, { UNITHOOK_MODIFY_HEAL_RECEIVED }) { }

    // the core passes the healer first, then the healed
    void ModifyHealReceived(Unit* healer, Unit* /*target*/, uint32& heal, SpellInfo const* spellInfo) override
    {
        if (!healer || !spellInfo || spellInfo->Id != SPELL_SHADOW_MEND || healer->GetHealth() <= 1)
            return;
        uint32 const damage = std::min(heal / 2, healer->GetHealth() - 1);
        SpellInfo const* pain = sSpellMgr->GetSpellInfo(SPELL_SHADOW_MEND_PAIN);
        if (!damage || !pain)
            return;
        healer->SendSpellNonMeleeDamageLog(healer, pain, damage, SPELL_SCHOOL_MASK_SHADOW, 0, 0, false, 0);
        healer->ModifyHealth(-int32(damage));
    }
};
}

void AddSC_turtle_karazhan_crypt()
{
    new turtle_instance_karazhan_crypt();
    new turtle_go_necrotic_rune();
    new turtle_crypt_gate();
    new CryptTriggerScript<RemainsTriggerAI>("turtle_go_crypt_remains");
    new CryptTriggerScript<TombBatsTriggerAI>("turtle_go_crypt_tomb_bats");
    new turtle_shadow_mend_pain();
    RegisterSpellScript(spell_turtle_shadow_mend);

    RegisterAI(NPC_SKELETAL_REMAINS, &CreateSkeletalRemains);
    RegisterAI(NPC_THE_LOST, &CreateTheLost);
    RegisterAI(NPC_ALARUS, &CreateAlarus);
}