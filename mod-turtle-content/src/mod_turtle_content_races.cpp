/*
 * mod-turtle-content - playable Turtle WoW races (goblin = race 9, high elf = race 22).
 *
 * Everything here only ADDS: the ten 3.3.5 races and their classes (death knights included)
 * are never touched. Options in mod_turtle_content.conf:
 *   TurtleContent.Races.Enable       0 = goblins / high elves cannot be created (players AND playerbots)
 *   TurtleContent.Races.DeathKnight  0 = no goblin / high elf death knights (other races unchanged)
 *   TurtleContent.Races.TurtleRacials 1 = Turtle WoW racial abilities (spells 6xxxxx, SQL 951 + patch-z Spell.dbc)
 * The server's own rules still apply on top (Expansion, CharacterCreating.Disabled.*,
 * mod-individual-progression's death knight unlock, ...).
 */

#include "Config.h"
#include "Log.h"
#include "Player.h"
#include "SpellMgr.h"
#include "SpellAuraEffects.h"
#include "SpellScript.h"
#include "SpellScriptLoader.h"
#include "ScriptMgr.h"
#include "SharedDefines.h"
#include "World.h"
#include <algorithm>
#include <vector>

namespace
{
    constexpr uint8 TURTLE_RACE_GOBLIN   = 9;
    constexpr uint8 TURTLE_RACE_HIGH_ELF = 22;
    constexpr uint32 TURTLE_RACES_MASK   = (1u << (TURTLE_RACE_GOBLIN - 1)) | (1u << (TURTLE_RACE_HIGH_ELF - 1));

    bool IsTurtleRace(uint8 race) { return race == TURTLE_RACE_GOBLIN || race == TURTLE_RACE_HIGH_ELF; }
    bool RacesEnabled()           { return sConfigMgr->GetOption<bool>("TurtleContent.Races.Enable", true); }
    bool DeathKnightsEnabled()    { return sConfigMgr->GetOption<bool>("TurtleContent.Races.DeathKnight", true); }
    bool TurtleRacialsEnabled()   { return sConfigMgr->GetOption<bool>("TurtleContent.Races.TurtleRacials", true); }

    // Turtle WoW racials, 600000 + Turtle spell id (tortoise-wow playercreateinfo_spell)
    constexpr uint32 SPELL_PROSPECTING             = 646016; // goblin, passive: mining + jewelcrafting +10
    constexpr uint32 SPELL_AGGRESSIVE_NEGOTIATIONS = 646017; // goblin, passive: daggers / maces / 2h maces +3
    constexpr uint32 SPELL_EXIT_STRATEGY           = 646018; // goblin, active: +40% speed 5 s, pacified, then Winded
    constexpr uint32 SPELL_ENCHANTING_SPEC         = 646022; // high elf, passive: enchanting +15
    constexpr uint32 SPELL_SWIFTNESS_OF_RANGERS    = 652523; // high elf, passive: agility +2%
    constexpr uint32 SPELL_BOW_SPECIALIZATION      = 626290; // high elf, passive: bows +3
    constexpr uint32 SPELL_MEDITATION_MANA         = 646021; // high elf, active (mana users)
    constexpr uint32 SPELL_MEDITATION_RAGE         = 652524; // high elf warrior
    constexpr uint32 SPELL_MEDITATION_ENERGY       = 652525; // high elf rogue
    const std::vector<uint32> ALL_TURTLE_RACIALS = { SPELL_PROSPECTING, SPELL_AGGRESSIVE_NEGOTIATIONS, SPELL_EXIT_STRATEGY,
        SPELL_ENCHANTING_SPEC, SPELL_SWIFTNESS_OF_RANGERS, SPELL_BOW_SPECIALIZATION, SPELL_MEDITATION_MANA,
        SPELL_MEDITATION_RAGE, SPELL_MEDITATION_ENERGY };

    std::vector<uint32> TurtleRacialsFor(uint8 race, uint8 charClass)
    {
        if (race == TURTLE_RACE_GOBLIN)
            return { SPELL_PROSPECTING, SPELL_AGGRESSIVE_NEGOTIATIONS, SPELL_EXIT_STRATEGY };
        if (race != TURTLE_RACE_HIGH_ELF)
            return {};
        std::vector<uint32> spells = { SPELL_ENCHANTING_SPEC, SPELL_SWIFTNESS_OF_RANGERS, SPELL_BOW_SPECIALIZATION };
        if (charClass == CLASS_WARRIOR)
            spells.push_back(SPELL_MEDITATION_RAGE);
        else if (charClass == CLASS_ROGUE)
            spells.push_back(SPELL_MEDITATION_ENERGY);
        else if (charClass != CLASS_DEATH_KNIGHT)          // Turtle has no death knights; runic power has no meditation
            spells.push_back(SPELL_MEDITATION_MANA);
        return spells;
    }
}

// Races disabled -> add them to CharacterCreating.Disabled.RaceMask, which the core (character
// creation) and mod-playerbots (random bot factory) both honour. Never removes bits the admin set.
class mod_turtle_content_races_world : public WorldScript
{
public:
    mod_turtle_content_races_world() : WorldScript("mod_turtle_content_races_world", { WORLDHOOK_ON_AFTER_CONFIG_LOAD }) { }

    void OnAfterConfigLoad(bool /*reload*/) override
    {
        if (RacesEnabled())
            return;

        uint32 mask = sWorld->getIntConfig(CONFIG_CHARACTER_CREATING_DISABLED_RACEMASK);
        sWorld->setIntConfig(CONFIG_CHARACTER_CREATING_DISABLED_RACEMASK, mask | TURTLE_RACES_MASK);
        LOG_INFO("module", ">> mod-turtle-content: goblin and high elf creation disabled (TurtleContent.Races.Enable = 0)");
    }
};

class mod_turtle_content_races_account : public AccountScript
{
public:
    mod_turtle_content_races_account() : AccountScript("mod_turtle_content_races_account", { ACCOUNTHOOK_CAN_ACCOUNT_CREATE_CHARACTER }) { }

    bool CanAccountCreateCharacter(uint32 /*accountId*/, uint8 race, uint8 charClass) override
    {
        if (!IsTurtleRace(race))
            return true;                                   // 3.3.5 races: never our business

        if (!RacesEnabled())
            return false;

        if (charClass == CLASS_DEATH_KNIGHT && !DeathKnightsEnabled())
            return false;

        return true;
    }
};

// TurtleRacials on: goblins / high elves know the Turtle racials (learnt at login, also for existing characters).
// TurtleRacials off: they are removed again. Only races 9 and 22 are ever touched.
class mod_turtle_content_races_player : public PlayerScript
{
public:
    mod_turtle_content_races_player() : PlayerScript("mod_turtle_content_races_player", { PLAYERHOOK_ON_LOGIN }) { }

    void OnPlayerLogin(Player* player) override
    {
        if (!player || !IsTurtleRace(player->getRace()))
            return;

        std::vector<uint32> wanted = TurtleRacialsEnabled() ? TurtleRacialsFor(player->getRace(), player->getClass()) : std::vector<uint32>();
        for (uint32 spellId : ALL_TURTLE_RACIALS)
        {
            bool want = std::find(wanted.begin(), wanted.end(), spellId) != wanted.end();
            if (want && !player->HasSpell(spellId) && sSpellMgr->GetSpellInfo(spellId))
                player->learnSpell(spellId);
            else if (!want && player->HasSpell(spellId))
                player->removeSpell(spellId, SPEC_MASK_ALL, false);
        }
    }
};

// Turtle hunter taming quests (41177-41179, 60160-60162, SQL 956).
// The rod spells are 3.3.5 copies of the stock Taming Rod spell 19548. The core only knows the stock
// rods (hard-coded list in AuraEffect::HandleAuraDummy), so this script does the same for the Turtle
// rods: when the taming channel ends normally, cast the final spell (rod id + 1), which completes the quest.
class spell_turtle_quest_tame : public AuraScript
{
    PrepareAuraScript(spell_turtle_quest_tame);

    bool Validate(SpellInfo const* spellInfo) override
    {
        return ValidateSpellInfo({ spellInfo->Id + 1 });
    }

    void HandleRemove(AuraEffect const* aurEff, AuraEffectHandleModes /*mode*/)
    {
        Unit* caster = GetCaster();
        Unit* target = GetTarget();
        if (!caster || !target || !caster->IsAlive() || !target->IsAlive())
            return;
        // like Turtle (spell_turtle_taming_quest_credit): only when the channel ran to the end
        AuraApplication const* app = GetTargetApplication();
        if (!app || app->GetRemoveMode() != AURA_REMOVE_BY_EXPIRE)
            return;
        caster->CastSpell(target, GetId() + 1, true, nullptr, aurEff);
    }

    void Register() override
    {
        AfterEffectRemove += AuraEffectRemoveFn(spell_turtle_quest_tame::HandleRemove, EFFECT_1, SPELL_AURA_DUMMY, AURA_EFFECT_HANDLE_REAL);
    }
};

void AddSC_mod_turtle_content_races()
{
    RegisterSpellScript(spell_turtle_quest_tame);
    new mod_turtle_content_races_world();
    new mod_turtle_content_races_account();
    new mod_turtle_content_races_player();
}
