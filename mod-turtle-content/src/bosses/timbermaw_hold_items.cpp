/*
 * mod-turtle-content - what the items of Timbermaw Hold do beyond plain spell data.
 * The numbers come from the spell data of the Turtle client; see timbermaw_hold.h.
 */

#include "timbermaw_hold.h"
#include "ItemTemplate.h"
#include "MotionMaster.h"
#include "PlayerScript.h"
#include "Spell.h"
#include "SpellScript.h"
#include "SpellScriptLoader.h"
#include <algorithm>

using namespace TurtleBoss;
using namespace TimbermawHold;

namespace
{
constexpr uint32 NPC_BLOODTHIRSTY_FROG = 9995306;
constexpr uint32 NPC_FERAL_SPIRIT      = 29264;
constexpr uint32 SPELL_DEATH_GRIP      = 49575;
constexpr uint32 SPELL_STUN_2_SECONDS  = 20170;
constexpr uint32 DISPLAY_TAINTED_URSOL = 41111;
constexpr int32  KNOWLEDGE_LIMIT       = 3000;

// Plain damage of a spell whose amount only the script knows.
void Hurt(Unit* caster, Unit* target, SpellInfo const* spell, uint32 amount)
{
    if (!target->IsAlive() || !amount)
        return;
    SpellNonMeleeDamage log(caster, target, spell, spell->GetSchoolMask());
    log.damage = amount;
    if (caster != target)
        Unit::DealDamageMods(target, log.damage, &log.absorb);
    caster->SendSpellNonMeleeDamageLog(&log);
    caster->DealSpellDamage(&log, false);
}

// 58103 - Echo of the First Called, 58105 - Corrupted Essence: part of one's own health.
class spell_turtle_own_health_damage final : public SpellScript
{
    PrepareSpellScript(spell_turtle_own_health_damage);
    void Pay(SpellEffIndex /*effIndex*/)
    {
        Unit* caster = GetCaster();
        Hurt(caster, caster, GetSpellInfo(), caster->CountPctFromMaxHealth(GetEffectValue()));
    }
    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_turtle_own_health_damage::Pay, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// 58106 - Corrosion: 4% of the physical damage again as Nature damage.
class spell_turtle_corrosion final : public AuraScript
{
    PrepareAuraScript(spell_turtle_corrosion);
    void Proc(AuraEffect const* effect, ProcEventInfo& event)
    {
        PreventDefaultAction();
        DamageInfo* damage = event.GetDamageInfo();
        if (!damage || !event.GetProcTarget() || !(damage->GetSchoolMask() & SPELL_SCHOOL_MASK_NORMAL))
            return;
        if (int32 const extra = CalculatePct(int32(damage->GetDamage()), effect->GetAmount()))
            GetTarget()->CastCustomSpell(SPELL_CORROSION_58107, SPELLVALUE_BASE_POINT0, extra, event.GetProcTarget(), true);
    }
    void Register() override
    {
        OnEffectProc += AuraEffectProcFn(spell_turtle_corrosion::Proc, EFFECT_2, SPELL_AURA_DUMMY);
    }
};

// 58120 - Whisper of the Emerald Dream: heals over time heal at once for part of a tick, and last one tick less.
class spell_turtle_whisper_of_the_emerald_dream final : public AuraScript
{
    PrepareAuraScript(spell_turtle_whisper_of_the_emerald_dream);
    void Proc(AuraEffect const* effect, ProcEventInfo& event)
    {
        PreventDefaultAction();
        Unit* owner = GetTarget();
        Unit* target = event.GetProcTarget();
        SpellInfo const* spell = event.GetSpellInfo();
        if (!target || !spell || !spell->HasAura(SPELL_AURA_PERIODIC_HEAL))
            return;
        Aura* aura = target->GetAura(spell->Id, owner->GetGUID());
        if (!aura)
            return;
        for (uint8 i = 0; i < MAX_SPELL_EFFECTS; ++i)
        {
            AuraEffect* heal = aura->GetEffect(i);
            if (!heal || heal->GetAuraType() != SPELL_AURA_PERIODIC_HEAL || heal->GetAmount() <= 0)
                continue;
            uint32 const tick = owner->SpellHealingBonusDone(target, spell, heal->GetAmount(), DOT, i, 0.0f, aura->GetStackAmount());
            owner->CastCustomSpell(SPELL_WHISPER_OF_THE_EMERALD_DREAM_58121, SPELLVALUE_BASE_POINT0, CalculatePct(int32(tick), effect->GetAmount()), target, true);
            int32 const shorter = aura->GetDuration() - heal->GetAmplitude();
            if (shorter > 0)
            {
                aura->SetMaxDuration(shorter);
                aura->SetDuration(shorter);
            }
            return;
        }
    }
    void Register() override
    {
        OnEffectProc += AuraEffectProcFn(spell_turtle_whisper_of_the_emerald_dream::Proc, EFFECT_0, SPELL_AURA_DUMMY);
    }
};

// 58124 - Endless Bond: tethers two, or strengthens one alone.
class spell_turtle_endless_bond final : public SpellScript
{
    PrepareSpellScript(spell_turtle_endless_bond);
    void Bind(SpellEffIndex /*effIndex*/)
    {
        Unit* caster = GetCaster();
        Unit* target = GetHitUnit();
        if (!target || target == caster)
        {
            caster->CastSpell(caster, SPELL_ENDLESS_BOND_58125, true);
            return;
        }
        caster->CastSpell(target, SPELL_ENDLESS_BOND_58126, true);
        target->CastSpell(caster, SPELL_ENDLESS_BOND_58126, true);
    }
    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_turtle_endless_bond::Bind, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// 58131 - Broken Will: pulls the target; who cannot be pulled stays where he is.
class spell_turtle_broken_will final : public SpellScript
{
    PrepareSpellScript(spell_turtle_broken_will);
    void Pull(SpellEffIndex /*effIndex*/)
    {
        Unit* caster = GetCaster();
        Unit* target = GetHitUnit();
        if (!target)
            return;
        Creature const* creature = target->ToCreature();
        SpellInfo const* grip = sSpellMgr->GetSpellInfo(SPELL_DEATH_GRIP);
        if ((creature && (creature->isWorldBoss() || creature->IsDungeonBoss())) || (grip && target->IsImmunedToSpell(grip)))
        {
            caster->CastSpell(target, SPELL_BROKEN_WILL_58133, true);
            return;
        }
        Position pos = target->GetPosition();
        caster->GetNearPoint(target, pos.m_positionX, pos.m_positionY, pos.m_positionZ, target->GetObjectSize(), 1.0f, caster->GetAngle(target));
        target->GetMotionMaster()->MoveJump(pos, 28.0f, 8.0f);
        caster->CastSpell(target, SPELL_BROKEN_WILL_58132, true);
    }
    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_turtle_broken_will::Pull, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// 58134 - Gluttony's Avarice: steals life worth part of the wearer's health.
class spell_turtle_gluttonys_avarice final : public SpellScript
{
    PrepareSpellScript(spell_turtle_gluttonys_avarice);
    void Feast(SpellEffIndex /*effIndex*/)
    {
        Unit* caster = GetCaster();
        Unit* target = GetHitUnit();
        if (!target || target == caster)
            return;
        uint32 const life = caster->CountPctFromMaxHealth(GetEffectValue());
        Hurt(caster, target, GetSpellInfo(), life);
        HealInfo heal(caster, caster, life, GetSpellInfo(), GetSpellInfo()->GetSchoolMask());
        caster->HealBySpell(heal);
    }
    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_turtle_gluttonys_avarice::Feast, EFFECT_1, SPELL_EFFECT_DUMMY);
    }
};

// 58135 - Pysan's Wrath: burns undead and demons harder and stuns them.
class spell_turtle_pysans_wrath final : public SpellScript
{
    PrepareSpellScript(spell_turtle_pysans_wrath);
    void Smite(SpellEffIndex /*effIndex*/)
    {
        Unit* target = GetHitUnit();
        if (!target || !(target->GetCreatureTypeMask() & CREATURE_TYPEMASK_DEMON_OR_UNDEAD))
            return;
        Hurt(GetCaster(), target, GetSpellInfo(), GetEffectValue());
        GetCaster()->CastSpell(target, SPELL_STUN_2_SECONDS, true);
    }
    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_turtle_pysans_wrath::Smite, EFFECT_1, SPELL_EFFECT_DUMMY);
    }
};

// 58137 - Wild Thrash: a quarter of all the damage comes back.
class spell_turtle_wild_thrash final : public SpellScript
{
    PrepareSpellScript(spell_turtle_wild_thrash);
    int32 dealt = 0;
    void Count() { dealt += std::max(0, GetHitDamage()); }
    void Return()
    {
        Unit* caster = GetCaster();
        int32 const back = CalculatePct(dealt, GetSpellInfo()->Effects[EFFECT_1].CalcValue(caster));
        if (back > 0)
            caster->CastCustomSpell(SPELL_RECKLESS_THRASH_58138, SPELLVALUE_BASE_POINT0, back, caster, true);
    }
    void Register() override
    {
        AfterHit += SpellHitFn(spell_turtle_wild_thrash::Count);
        AfterCast += SpellCastFn(spell_turtle_wild_thrash::Return);
    }
};

// 58185 - Trifang Shredders: Frost, Fire or Acid.
class spell_turtle_trifang_shredders final : public AuraScript
{
    PrepareAuraScript(spell_turtle_trifang_shredders);
    void Proc(AuraEffect const*, ProcEventInfo& event)
    {
        PreventDefaultAction();
        if (event.GetProcTarget())
            GetTarget()->CastSpell(event.GetProcTarget(), RAND(SPELL_ACID_BLAST_58186, SPELL_FROST_BLAST_58187, SPELL_FLAME_BLAST_58188), true);
    }
    void Register() override
    {
        OnEffectProc += AuraEffectProcFn(spell_turtle_trifang_shredders::Proc, EFFECT_0, SPELL_AURA_DUMMY);
    }
};

// 58167 - Cervid Rejuvenation: part of base mana and base health.
class spell_turtle_cervid_rejuvenation final : public AuraScript
{
    PrepareAuraScript(spell_turtle_cervid_rejuvenation);
    void Proc(AuraEffect const* effect, ProcEventInfo& /*event*/)
    {
        PreventDefaultAction();
        Unit* owner = GetTarget();
        int32 health = CalculatePct(int32(owner->GetCreateHealth()), effect->GetAmount());
        int32 mana = CalculatePct(int32(owner->GetCreateMana()), effect->GetAmount());
        owner->CastCustomSpell(owner, SPELL_CERVID_REJUVENATION_58168, &health, &mana, nullptr, true);
    }
    void Register() override
    {
        OnEffectProc += AuraEffectProcFn(spell_turtle_cervid_rejuvenation::Proc, EFFECT_0, SPELL_AURA_DUMMY);
    }
};

// 58159 - Brooding Rage: ten of them make one roar.
class spell_turtle_brooding_rage final : public AuraScript
{
    PrepareAuraScript(spell_turtle_brooding_rage);
    void Applied(AuraEffect const*, AuraEffectHandleModes)
    {
        if (GetStackAmount() < GetSpellInfo()->StackAmount)
            return;
        GetTarget()->CastSpell(GetTarget(), SPELL_ENRAGED_ROAR_58160, true);
        Remove();
    }
    void Register() override
    {
        AfterEffectApply += AuraEffectApplyFn(spell_turtle_brooding_rage::Applied, EFFECT_0, SPELL_AURA_DUMMY, AURA_EFFECT_HANDLE_REAL_OR_REAPPLY_MASK);
    }
};

// 58226 - Nordrassil's Reprieve: whenever a spell is resisted, fully or in part.
class spell_turtle_nordrassils_reprieve final : public AuraScript
{
    PrepareAuraScript(spell_turtle_nordrassils_reprieve);
    bool Check(ProcEventInfo& event)
    {
        DamageInfo* damage = event.GetDamageInfo();
        return (event.GetHitMask() & (PROC_HIT_MISS | PROC_HIT_FULL_RESIST)) || (damage && damage->GetResist());
    }
    void Register() override
    {
        DoCheckProc += AuraCheckProcFn(spell_turtle_nordrassils_reprieve::Check);
    }
};

// 58230 - Mental Overload: critical heals cost more.
class spell_turtle_mental_overload final : public SpellScript
{
    PrepareSpellScript(spell_turtle_mental_overload);
    void Pay(SpellEffIndex /*effIndex*/)
    {
        Unit* caster = GetCaster();
        caster->ModifyPower(POWER_MANA, -CalculatePct(int32(caster->GetMaxPower(POWER_MANA)), GetEffectValue()));
    }
    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_turtle_mental_overload::Pay, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// 58231 - Whispers of Aln: gathers part of the physical damage and lets it go at the end.
class spell_turtle_whispers_of_aln final : public AuraScript
{
    PrepareAuraScript(spell_turtle_whispers_of_aln);
    int32 stored = 0;
    void Proc(AuraEffect const* effect, ProcEventInfo& event)
    {
        PreventDefaultAction();
        DamageInfo* damage = event.GetDamageInfo();
        if (!damage || !(damage->GetSchoolMask() & SPELL_SCHOOL_MASK_NORMAL))
            return;
        stored += CalculatePct(int32(damage->GetDamage()), effect->GetAmount());
        if (stored >= KNOWLEDGE_LIMIT)
        {
            stored = KNOWLEDGE_LIMIT;
            Remove(AURA_REMOVE_BY_EXPIRE);
        }
    }
    void Removed(AuraEffect const*, AuraEffectHandleModes)
    {
        Unit* owner = GetTarget();
        if (stored > 0 && owner->IsAlive() && GetTargetApplication()->GetRemoveMode() == AURA_REMOVE_BY_EXPIRE)
            owner->CastCustomSpell(SPELL_CACOPHONY_OF_KNOWLEDGE_58232, SPELLVALUE_BASE_POINT0, stored, owner, true);
    }
    void Register() override
    {
        OnEffectProc += AuraEffectProcFn(spell_turtle_whispers_of_aln::Proc, EFFECT_0, SPELL_AURA_DUMMY);
        AfterEffectRemove += AuraEffectRemoveFn(spell_turtle_whispers_of_aln::Removed, EFFECT_0, SPELL_AURA_DUMMY, AURA_EFFECT_HANDLE_REAL);
    }
};

// 58232 - Cacophony of Knowledge: divided evenly among all targets.
class spell_turtle_cacophony_of_knowledge final : public SpellScript
{
    PrepareSpellScript(spell_turtle_cacophony_of_knowledge);
    int32 targets = 1;
    void CountTargets(std::list<WorldObject*>& list) { targets = std::max<int32>(1, int32(list.size())); }
    void Share() { SetHitDamage(GetHitDamage() / targets); }
    void Register() override
    {
        OnObjectAreaTargetSelect += SpellObjectAreaTargetSelectFn(spell_turtle_cacophony_of_knowledge::CountTargets, EFFECT_0, TARGET_UNIT_SRC_AREA_ENEMY);
        OnHit += SpellHitFn(spell_turtle_cacophony_of_knowledge::Share);
    }
};

Unit* SelectedEnemy(Unit* owner, float range)
{
    Player* player = owner ? owner->ToPlayer() : nullptr;
    Unit* target = player ? player->GetSelectedUnit() : nullptr;
    return target && target->IsAlive() && player->IsValidAttackTarget(target) && player->IsWithinDistInMap(target, range) ? target : nullptr;
}

// 58246 - Ancient Rites: the Feral Spirits lunge at the selected target as soon as they are there.
class spell_turtle_ancient_rites_lunge final : public SpellScript
{
    PrepareSpellScript(spell_turtle_ancient_rites_lunge);
    void Send(SpellEffIndex /*effIndex*/)
    {
        Unit* caster = GetCaster();
        caster->m_Events.AddEventAtOffset([caster]()
        {
            Unit* target = SelectedEnemy(caster, 30.0f);
            if (!target)
                return;
            std::vector<Unit*> wolves;
            for (Unit* unit : caster->m_Controlled)
                if (unit->GetEntry() == NPC_FERAL_SPIRIT && unit->IsAlive())
                    wolves.push_back(unit);
            for (Unit* wolf : wolves)
            {
                wolf->CastSpell(target, SPELL_ANCIENT_RITES_LUNGE, true);
                if (Creature* creature = wolf->ToCreature())
                    if (creature->AI())
                        creature->AI()->AttackStart(target);
            }
        }, 200ms);
    }
    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_turtle_ancient_rites_lunge::Send, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// 51533 - Feral Spirit hits nobody, so an aura that waits for a hit would never see it.
class spell_turtle_ancient_rites_feral_spirit final : public SpellScript
{
    PrepareSpellScript(spell_turtle_ancient_rites_feral_spirit);
    void Lunge()
    {
        if (GetCaster()->HasAura(SPELL_ANCIENT_RITES_FERAL_SPIRIT_58242))
            GetCaster()->CastSpell(GetCaster(), SPELL_ANCIENT_RITES_58246, true);
    }
    void Register() override
    {
        AfterCast += SpellCastFn(spell_turtle_ancient_rites_feral_spirit::Lunge);
    }
};

// 58245 - Ancient Rites: the frogs of a Hex go for its target.
struct BloodthirstyFrogAI final : TurtleAddAI
{
    explicit BloodthirstyFrogAI(Creature* c) : TurtleAddAI(c) { }

    bool sent = false;

    void EnterEvadeMode(EvadeReason /*why*/) override { }
    void UpdateAI(uint32 diff) override
    {
        if (!sent)
        {
            sent = true;
            if (Unit* target = SelectedEnemy(me->GetOwner(), 40.0f))
                AttackStart(target);
        }
        TurtleAddAI::UpdateAI(diff);
    }
};

// 58180 - Glyph of the Tainted Wild God: the bear looks like Ursol.
class spell_turtle_glyph_of_the_tainted_wild_god final : public AuraScript
{
    PrepareAuraScript(spell_turtle_glyph_of_the_tainted_wild_god);
    void Applied(AuraEffect const*, AuraEffectHandleModes)
    {
        if (GetTarget()->HasAura(SPELL_GLYPH_OF_THE_TAINTED_WILD_GOD_58180))
            GetTarget()->SetDisplayId(DISPLAY_TAINTED_URSOL, 0.5f);   // the client table draws it at boss size (2.0)
    }
    void Register() override
    {
        AfterEffectApply += AuraEffectApplyFn(spell_turtle_glyph_of_the_tainted_wild_god::Applied, EFFECT_0, SPELL_AURA_MOD_SHAPESHIFT, AURA_EFFECT_HANDLE_REAL);
    }
};

// 52801, 52802 - Luck: "chance on hit" of weapons happens a little more often.
class turtle_item_luck final : public PlayerScript
{
public:
    turtle_item_luck() : PlayerScript("turtle_item_luck", { PLAYERHOOK_CAN_CAST_ITEM_COMBAT_SPELL }) { }

    bool OnPlayerCanCastItemCombatSpell(Player* player, Unit* target, WeaponAttackType attType, uint32 procVictim, uint32 /*procEx*/, Item* item, ItemTemplate const* proto) override
    {
        if (!target || !proto || !(procVictim & PROC_FLAG_TAKEN_DAMAGE))
            return true;
        int32 luck = 0;
        for (uint32 spell : { SPELL_INCREASE_LUCK_5_52801, SPELL_INCREASE_LUCK_10_52802 })
            if (AuraEffect const* effect = player->GetAuraEffect(spell, EFFECT_0))
                luck += effect->GetAmount();
        if (luck <= 0)
            return true;
        for (_Spell const& data : proto->Spells)
        {
            if (!data.SpellId || data.SpellTrigger != ITEM_SPELLTRIGGER_CHANCE_ON_HIT)
                continue;
            SpellInfo const* spell = sSpellMgr->GetSpellInfo(data.SpellId);
            if (!spell)
                continue;
            float chance = float(spell->ProcChance);
            if (data.SpellPPMRate)
                chance = player->GetPPMProcChance(player->GetAttackTime(attType), data.SpellPPMRate, spell);
            else if (chance > 100.0f)
                chance = player->GetWeaponProcChance();
            if (roll_chance_f(chance * luck / 100.0f))
                player->CastSpell(target, spell->Id, TriggerCastFlags(TRIGGERED_FULL_MASK & ~TRIGGERED_IGNORE_SPELL_AND_CATEGORY_CD), item);
        }
        return true;
    }
};
} // namespace

void AddSC_turtle_timbermaw_hold_items()
{
    RegisterAI(NPC_BLOODTHIRSTY_FROG, [](Creature* c) -> CreatureAI* { return new BloodthirstyFrogAI(c); });
    RegisterSpellScript(spell_turtle_own_health_damage);
    RegisterSpellScript(spell_turtle_corrosion);
    RegisterSpellScript(spell_turtle_whisper_of_the_emerald_dream);
    RegisterSpellScript(spell_turtle_endless_bond);
    RegisterSpellScript(spell_turtle_broken_will);
    RegisterSpellScript(spell_turtle_gluttonys_avarice);
    RegisterSpellScript(spell_turtle_pysans_wrath);
    RegisterSpellScript(spell_turtle_wild_thrash);
    RegisterSpellScript(spell_turtle_trifang_shredders);
    RegisterSpellScript(spell_turtle_cervid_rejuvenation);
    RegisterSpellScript(spell_turtle_brooding_rage);
    RegisterSpellScript(spell_turtle_nordrassils_reprieve);
    RegisterSpellScript(spell_turtle_mental_overload);
    RegisterSpellScript(spell_turtle_whispers_of_aln);
    RegisterSpellScript(spell_turtle_cacophony_of_knowledge);
    RegisterSpellScript(spell_turtle_ancient_rites_feral_spirit);
    RegisterSpellScript(spell_turtle_ancient_rites_lunge);
    RegisterSpellScript(spell_turtle_glyph_of_the_tainted_wild_god);
    new turtle_item_luck();
}
