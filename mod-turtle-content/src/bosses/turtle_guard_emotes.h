/*
 * mod-turtle-content - what the city guards answer to the emotes of the players.
 * Ported from tortoise-wow-main: src/scripts/custom/random_scripts_1.cpp, npc_guard_emote.
 */

#ifndef MOD_TURTLE_CONTENT_GUARD_EMOTES_H
#define MOD_TURTLE_CONTENT_GUARD_EMOTES_H

#include "Language.h"
#include "SharedDefines.h"
#include <vector>

namespace TurtleGuards
{
struct Answer { char const* text; uint32 emote; };
struct Reaction { uint32 guard; TeamId team; std::vector<uint32> emotes; float distance; Language language; std::vector<Answer> answers; };

inline std::vector<Reaction> const Reactions =
{
    { 68, TEAM_ALLIANCE, { TEXT_EMOTE_HAIL, TEXT_EMOTE_HELLO, TEXT_EMOTE_WAVE, TEXT_EMOTE_GREET }, 20.0f, LANG_COMMON,
        {
            { "Welcome to Stormwind, Traveler! Stay safe!", EMOTE_ONESHOT_WAVE },
            { "Greetings!", EMOTE_ONESHOT_WAVE },
            { "Greetings, enjoy your stay in Stormwind!", EMOTE_ONESHOT_WAVE },
            { "I'm here whenever you need help.", EMOTE_ONESHOT_SALUTE },
            { "May the light protect you!", EMOTE_ONESHOT_SALUTE },
        } },
    { 68, TEAM_ALLIANCE, { TEXT_EMOTE_SALUTE }, 10.0f, LANG_COMMON,
        {
            { "For the Alliance!", EMOTE_ONESHOT_SALUTE },
            { "May the light protect you!", EMOTE_ONESHOT_SALUTE },
            { "In the name of the King.", EMOTE_ONESHOT_SALUTE },
            { "Stay safe, Traveler.", EMOTE_ONESHOT_SALUTE },
            { nullptr, EMOTE_ONESHOT_SALUTE },
        } },
    { 68, TEAM_ALLIANCE, { TEXT_EMOTE_BYE }, 20.0f, LANG_COMMON,
        {
            { "Save travels, Friend!", EMOTE_ONESHOT_WAVE },
            { "I hope you enjoyed your stay in Stormwind.", EMOTE_ONESHOT_WAVE },
            { "Make sure to stock up on rations before you leave Stormwind.", EMOTE_ONESHOT_WAVE },
            { "Until next time.", EMOTE_ONESHOT_WAVE },
            { "May the light protect you on your journey!", EMOTE_ONESHOT_WAVE },
        } },
    { 68, TEAM_ALLIANCE, { TEXT_EMOTE_JOKE }, 5.0f, LANG_COMMON,
        {
            { "I havn't heard this one in a while!", EMOTE_ONESHOT_LAUGH },
            { "That's a good one!", EMOTE_ONESHOT_LAUGH },
            { nullptr, EMOTE_ONESHOT_LAUGH },
            { "A duck walked into an Apothecary and said 'Give me some ChapStick... and put it on my bill!'", EMOTE_ONESHOT_TALK },
            { "So, an orc walks into a bar with a parrot on his shoulder. The bartender says 'Hey, where'd you get that?' The parrot says 'Durotar. They've got them all over the place!'", EMOTE_ONESHOT_TALK },
            { "You have to try harder to make me laugh.", EMOTE_ONESHOT_POINT },
        } },
    { 68, TEAM_ALLIANCE, { TEXT_EMOTE_FLEX }, 10.0f, LANG_COMMON,
        {
            { "HA! You seem strong! Look at this.", EMOTE_ONESHOT_FLEX },
            { "Keep training and you'll be as strong as me some day. Haha!", EMOTE_ONESHOT_FLEX },
            { "By the light, what strength!", EMOTE_ONESHOT_APPLAUD },
            { "Good to see strong Travelers like you around Stormwind.", EMOTE_ONESHOT_BOW },
        } },
    { 68, TEAM_ALLIANCE, { TEXT_EMOTE_TAUNT }, 10.0f, LANG_COMMON,
        {
            { "Show some respect to the guards of Stormwind!", EMOTE_ONESHOT_RUDE },
            { "This does not work on me.", EMOTE_ONESHOT_LAUGH },
            { "You make a fool of yourself.", EMOTE_ONESHOT_LAUGH },
        } },
    { 68, TEAM_ALLIANCE, { TEXT_EMOTE_TICKLE }, 5.0f, LANG_COMMON,
        {
            { "Hey, back off!", EMOTE_ONESHOT_ATTACK1H },
            { "Hahaha! STOP! I'm working here!", EMOTE_ONESHOT_LAUGH },
            { "What... i am in full armor. Did you really expect that works?", EMOTE_ONESHOT_TALK },
        } },
    { 4262, TEAM_ALLIANCE, { TEXT_EMOTE_HAIL, TEXT_EMOTE_HELLO, TEXT_EMOTE_WAVE, TEXT_EMOTE_GREET }, 20.0f, LANG_COMMON,
        {
            { "Can i assist you?", EMOTE_ONESHOT_WAVE },
            { "Welcome, Traveler. You must have countless battles. Please, stay as long as you wish and calm your body and mind under Mother Natures protection.", EMOTE_ONESHOT_WAVE },
            { "Ishnu-alah.", EMOTE_ONESHOT_WAVE },
            { "What brings you here?", EMOTE_ONESHOT_WAVE },
            { "Elune be with you.", EMOTE_ONESHOT_BOW },
            { "Ishnu-dal-dieb.", EMOTE_ONESHOT_BOW },
        } },
    { 4262, TEAM_ALLIANCE, { TEXT_EMOTE_SALUTE }, 10.0f, LANG_COMMON,
        {
            { "For the high priestess.", EMOTE_ONESHOT_SALUTE },
            { "May Elune guide you.", EMOTE_ONESHOT_SALUTE },
            { "For the Alliance.", EMOTE_ONESHOT_SALUTE },
            { "We will protect you during your rest here!", EMOTE_ONESHOT_SALUTE },
        } },
    { 4262, TEAM_ALLIANCE, { TEXT_EMOTE_BYE }, 20.0f, LANG_COMMON,
        {
            { "May Elune protect you on your journey, Traveler!", EMOTE_ONESHOT_WAVE },
            { "Good bye, come back when ever you need a rest.", EMOTE_ONESHOT_WAVE },
            { "Till next we meet!", EMOTE_ONESHOT_WAVE },
            { "You're already leaving? Stay safe.", EMOTE_ONESHOT_WAVE },
        } },
    { 4262, TEAM_ALLIANCE, { TEXT_EMOTE_JOKE }, 5.0f, LANG_COMMON,
        {
            { "Haha! That's a good one!", EMOTE_ONESHOT_LAUGH },
            { "Ha! Here is one for you. We are all Nightelves. But.. i'm more of a morning Elf.", EMOTE_ONESHOT_LAUGH },
            { "Oh sorry, what was that? I was sunken in thoughts", EMOTE_ONESHOT_LAUGH },
            { "By Elune, i have to remember that one!", EMOTE_ONESHOT_LAUGH },
            { "Is this the point where i should... laugh?", EMOTE_ONESHOT_TALK },
        } },
    { 4262, TEAM_ALLIANCE, { TEXT_EMOTE_FLEX }, 10.0f, LANG_COMMON,
        {
            { "Wow! Mother Nature has truely blessed you!", EMOTE_ONESHOT_APPLAUD },
            { "I am glad that someone as strong as you stays in here for a while.", EMOTE_ONESHOT_APPLAUD },
            { "You are not the only strong here.", EMOTE_ONESHOT_FLEX },
            { "Remember, with great strength comes great strength! No wait... With great strong... Ah, forget it! You look good!", EMOTE_ONESHOT_BOW },
        } },
    { 4262, TEAM_ALLIANCE, { TEXT_EMOTE_TAUNT }, 10.0f, LANG_COMMON,
        {
            { "You'd better be carefull who you taunt.", EMOTE_ONESHOT_RUDE },
            { "Your try is just a waste of our fresh air.", EMOTE_ONESHOT_RUDE },
            { "You dare to pest the air around is with that foul mouth?!", EMOTE_ONESHOT_RUDE },
            { "You should visit a priestess and cleansen your mind.", EMOTE_ONESHOT_TALK },
        } },
    { 4262, TEAM_ALLIANCE, { TEXT_EMOTE_TICKLE }, 5.0f, LANG_COMMON,
        {
            { "Stop it!", EMOTE_ONESHOT_LAUGH },
            { "I need to focus and look for potential threats, don't distract me. Hahaha!", EMOTE_ONESHOT_LAUGH },
            { "HEY! Only looking, no touching!", EMOTE_ONESHOT_ATTACK_UNARMED },
        } },
    { 5595, TEAM_ALLIANCE, { TEXT_EMOTE_HAIL, TEXT_EMOTE_HELLO, TEXT_EMOTE_WAVE, TEXT_EMOTE_GREET }, 20.0f, LANG_COMMON,
        {
            { "I do hope the mountain is warm enough for ye.", EMOTE_ONESHOT_WAVE },
            { "Stop by at the inn for some relaxation.", EMOTE_ONESHOT_WAVE },
            { "The mountain, home of the dwarves, is open to all of the Alliance.", EMOTE_ONESHOT_WAVE },
            { "Welcome to Ironforge, Traveler. Don't miss out a good beer in one of our Taverns.", EMOTE_ONESHOT_WAVE },
            { "Ha! It's good to see ye again. Pull up a chair by the hearth.", EMOTE_ONESHOT_WAVE },
            { "Greetings, Pal. Come talk to me when you get lost!", EMOTE_ONESHOT_WAVE },
        } },
    { 5595, TEAM_ALLIANCE, { TEXT_EMOTE_SALUTE }, 10.0f, LANG_COMMON,
        {
            { "For the Bronzebeards!", EMOTE_ONESHOT_SALUTE },
            { "For King Magni!", EMOTE_ONESHOT_SALUTE },
            { "At your service.", EMOTE_ONESHOT_SALUTE },
            { "We keep you protected. Be welcome in our City.", EMOTE_ONESHOT_SALUTE },
        } },
    { 5595, TEAM_ALLIANCE, { TEXT_EMOTE_BYE }, 20.0f, LANG_COMMON,
        {
            { "Come back if you crave for some beer in a warm inn, will ya?", EMOTE_ONESHOT_WAVE },
            { "Well met, Travevller. Stay safe and kill some creatures out there!", EMOTE_ONESHOT_WAVE },
            { "Don't forget, the mountain welcomes everyone of the Alliance!", EMOTE_ONESHOT_WAVE },
            { "Be blessed with fortune, friend!", EMOTE_ONESHOT_WAVE },
        } },
    { 5595, TEAM_ALLIANCE, { TEXT_EMOTE_JOKE }, 5.0f, LANG_COMMON,
        {
            { "That's one for the inn. Bahahaha!", EMOTE_ONESHOT_LAUGH },
            { "By King Magnis beard! BAHahaha. Where'd you got that one from?!", EMOTE_ONESHOT_LAUGH },
            { "Hahaha! I don't drink anymore... 'course, I don't drink any less either! BAHAHAhahaha!", EMOTE_ONESHOT_LAUGH },
            { "Hm... Maybe i need more beer to laugh about that.", EMOTE_ONESHOT_TALK },
        } },
    { 5595, TEAM_ALLIANCE, { TEXT_EMOTE_FLEX }, 10.0f, LANG_COMMON,
        {
            { "What glorious muscles!", EMOTE_ONESHOT_APPLAUD },
            { "Ironforge will be surely safe with you stoping by.", EMOTE_ONESHOT_APPLAUD },
            { "You try to impress a dwarf with muscles? Look, i am 50% muscles and 50% beer! BAHAHA!", EMOTE_ONESHOT_FLEX },
            { "You are as slender as a straw of wheat!", EMOTE_ONESHOT_LAUGH },
        } },
    { 5595, TEAM_ALLIANCE, { TEXT_EMOTE_TAUNT }, 10.0f, LANG_COMMON,
        {
            { "By the stinking fart of a Troll, you're lucky i am on duty right now!", EMOTE_ONESHOT_ROAR },
            { "You should back off before i lose... My... TEMPER!", EMOTE_ONESHOT_ROAR },
            { "You shouldn't put your bare hand in a forge, you might burn yourself.", EMOTE_ONESHOT_RUDE },
            { "My arms might be small but so is your brain!", EMOTE_ONESHOT_RUDE },
            { "I hope i misheared that.", EMOTE_ONESHOT_TALK },
        } },
    { 5595, TEAM_ALLIANCE, { TEXT_EMOTE_TICKLE }, 5.0f, LANG_COMMON,
        {
            { "Bahaha! Stop it Pal!", EMOTE_ONESHOT_LAUGH },
            { "G-ggg... Bahahaha!", EMOTE_ONESHOT_LAUGH },
            { "Oi, Mate. You... can't... just... tickle the guards around here! HAHA!", EMOTE_ONESHOT_LAUGH },
            { "You... know i wear an armor with tickle-resistance + 10, right?", EMOTE_ONESHOT_TALK },
            { "lol", EMOTE_ONESHOT_ATTACK_UNARMED },
        } },
    { 3296, TEAM_ALLIANCE, { TEXT_EMOTE_LAUGH }, 40.0f, LANG_ORCISH,
        {
            { "lol", EMOTE_ONESHOT_LAUGH },
        } },
    { 3296, TEAM_HORDE, { TEXT_EMOTE_POKE }, 5.0f, LANG_ORCISH,
        {
            { "Poke poke poke - is that all you do?", EMOTE_ONESHOT_ROAR },
        } },
    { 3296, TEAM_HORDE, { TEXT_EMOTE_HAIL, TEXT_EMOTE_HELLO, TEXT_EMOTE_WAVE, TEXT_EMOTE_GREET }, 20.0f, LANG_ORCISH,
        {
            { "Throm'ka!", EMOTE_ONESHOT_SALUTE },
            { "Lok'tar!", EMOTE_ONESHOT_SALUTE },
            { "Lok'tar ogar!", EMOTE_ONESHOT_SALUTE },
            { "Welcome, Traveler.", EMOTE_ONESHOT_WAVE },
            { "Don't stay to long, the path of war never ends!", EMOTE_ONESHOT_WAVE },
            { "Stay out of trouble.", EMOTE_ONESHOT_WAVE },
        } },
    { 3296, TEAM_HORDE, { TEXT_EMOTE_SALUTE }, 10.0f, LANG_ORCISH,
        {
            { "Strength and honor!", EMOTE_ONESHOT_SALUTE },
            { "Victory and honor!", EMOTE_ONESHOT_SALUTE },
            { "My life for the Horde!", EMOTE_ONESHOT_SALUTE },
            { "For the Warchief.", EMOTE_ONESHOT_SALUTE },
            { "Blood and thunder!", EMOTE_ONESHOT_SALUTE },
            { nullptr, EMOTE_ONESHOT_SALUTE },
        } },
    { 3296, TEAM_HORDE, { TEXT_EMOTE_BYE }, 20.0f, LANG_ORCISH,
        {
            { "Don't die out there!", EMOTE_ONESHOT_WAVE },
            { "Next time you come back, me want to see scars on you!", EMOTE_ONESHOT_WAVE },
            { "Always be on your guard.", EMOTE_ONESHOT_WAVE },
            { "Bring honor to the Horde!", EMOTE_ONESHOT_SALUTE },
        } },
    { 3296, TEAM_HORDE, { TEXT_EMOTE_JOKE }, 5.0f, LANG_ORCISH,
        {
            { "Go away and slay some enemys! Don't waste your breath.", EMOTE_ONESHOT_NO },
            { "Tell your jokes someone else, i'm busy!", EMOTE_ONESHOT_NO },
            { "BAHAHA!", EMOTE_ONESHOT_LAUGH },
            { "I got no time for that! I will CRUSH and DESTROY and... uh... oooh... shiny...", EMOTE_ONESHOT_POINT },
        } },
    { 3296, TEAM_HORDE, { TEXT_EMOTE_FLEX }, 10.0f, LANG_ORCISH,
        {
            { "You must have fought many battles!", EMOTE_ONESHOT_APPLAUD },
            { "There should be more of your kind.", EMOTE_ONESHOT_APPLAUD },
            { "Think you strong? Me show you what strong! HAHAHA!", EMOTE_ONESHOT_FLEX },
            { "A true fighter! Good to have you on our side!", EMOTE_ONESHOT_SALUTE },
            { "Ha! A Draenei has more muscles than you! Bahahahaaa", EMOTE_ONESHOT_LAUGH },
        } },
    { 3296, TEAM_HORDE, { TEXT_EMOTE_TAUNT }, 10.0f, LANG_ORCISH,
        {
            { "Trust me... you no wanna start this.", EMOTE_ONESHOT_RUDE },
            { "Your weapon should break in combat!", EMOTE_ONESHOT_RUDE },
            { "If i wouldn't be on duty i would snap your neck like a branch!", EMOTE_ONESHOT_RUDE },
            { "A gnome like you should not try to fight.", EMOTE_ONESHOT_LAUGH },
        } },
    { 3296, TEAM_HORDE, { TEXT_EMOTE_TICKLE }, 5.0f, LANG_ORCISH,
        {
            { "Why don't you lead an army instead of touching me!?", EMOTE_ONESHOT_RUDE },
            { "You no touch me!", EMOTE_ONESHOT_ATTACK_UNARMED },
            { "Are you done?", EMOTE_ONESHOT_TALK },
        } },
    { 3084, TEAM_HORDE, { TEXT_EMOTE_HAIL, TEXT_EMOTE_HELLO, TEXT_EMOTE_WAVE, TEXT_EMOTE_GREET }, 20.0f, LANG_ORCISH,
        {
            { "Peace, friend.", EMOTE_ONESHOT_WAVE },
            { "The winds guide you.", EMOTE_ONESHOT_WAVE },
            { "How may I aid you?", EMOTE_ONESHOT_WAVE },
            { "Welcome to Thunderbluff, stay away from the cliffs!", EMOTE_ONESHOT_WAVE },
            { "The wind announced your arrival.", EMOTE_ONESHOT_WAVE },
            { "Earth Mother protects you.", EMOTE_ONESHOT_WAVE },
        } },
    { 3084, TEAM_HORDE, { TEXT_EMOTE_SALUTE }, 10.0f, LANG_ORCISH,
        {
            { "Ish-ne-alo Por-ah", EMOTE_ONESHOT_SALUTE },
            { "May you find peace in the winds.", EMOTE_ONESHOT_SALUTE },
            { "Relax a bit. We make sure to keep you safe. Well... if you stay away from the cliff.", EMOTE_ONESHOT_SALUTE },
            { "Earth Mother shall keep you safe and cozzy here.", EMOTE_ONESHOT_SALUTE },
            { "Strong as a rock and free as the wind. We protect you, Traveler.", EMOTE_ONESHOT_SALUTE },
        } },
    { 3084, TEAM_HORDE, { TEXT_EMOTE_BYE }, 20.0f, LANG_ORCISH,
        {
            { "Walk with the Earth Mother.", EMOTE_ONESHOT_WAVE },
            { "Winds be at your back.", EMOTE_ONESHOT_WAVE },
            { "May the eternal sun shine upon thee.", EMOTE_ONESHOT_WAVE },
            { "May the eternal sun shine upon thee.", EMOTE_ONESHOT_WAVE },
            { "Farewell!", EMOTE_ONESHOT_WAVE },
            { "Well met, Traveler", EMOTE_ONESHOT_WAVE },
            { "Stay victorious, Friend", EMOTE_ONESHOT_WAVE },
        } },
    { 3084, TEAM_HORDE, { TEXT_EMOTE_JOKE }, 5.0f, LANG_ORCISH,
        {
            { "Hohohoho. You should tell that one the others!", EMOTE_ONESHOT_LAUGH },
            { "I shouldn't laugh at this but... hm... hmhm.... Hoahahaha!", EMOTE_ONESHOT_LAUGH },
            { nullptr, EMOTE_ONESHOT_LAUGH },
            { "Oh... that was a joke. Haha... ha... it wasn't that good.", EMOTE_ONESHOT_TALK },
        } },
    { 3084, TEAM_HORDE, { TEXT_EMOTE_FLEX }, 10.0f, LANG_ORCISH,
        {
            { "And you took the lift up here? You could CLIMB up here without sweating!", EMOTE_ONESHOT_APPLAUD },
            { "By the Earth Mother, i feel sorry for who ever stands against you in battle!", EMOTE_ONESHOT_APPLAUD },
            { "You call that strong? I show you what strength looks like!", EMOTE_ONESHOT_FLEX },
            { "Stop that, you make the other jealous.", EMOTE_ONESHOT_LAUGH },
        } },
    { 3084, TEAM_HORDE, { TEXT_EMOTE_TAUNT }, 10.0f, LANG_ORCISH,
        {
            { "You know... a fall here is very deep.", EMOTE_ONESHOT_RUDE },
            { "The wind will remember your conceit!", EMOTE_ONESHOT_RUDE },
            { "Thunderbluff is a home for everyone. Don't make me do something else.", EMOTE_ONESHOT_RUDE },
            { "Moo'. Are you happy now?!", EMOTE_ONESHOT_RUDE },
            { "Ha, you make a fool of yourself.", EMOTE_ONESHOT_LAUGH },
        } },
    { 3084, TEAM_HORDE, { TEXT_EMOTE_TICKLE }, 5.0f, LANG_ORCISH,
        {
            { "Hohohoho!", EMOTE_ONESHOT_LAUGH },
            { "Your fingers are as fast as the wind. Hahaha!", EMOTE_ONESHOT_LAUGH },
            { nullptr, EMOTE_ONESHOT_LAUGH },
            { "That doesn't work on me...", EMOTE_ONESHOT_NO },
        } },
};
} // namespace TurtleGuards

#endif
