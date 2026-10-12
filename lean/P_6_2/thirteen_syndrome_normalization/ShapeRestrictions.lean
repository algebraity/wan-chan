import P_6_2.thirteen_syndrome_normalization.HeavyCardinality

namespace TanukiP62.ThirteenSyndrome
open DistinctOutputProfile PrefixRefinedCode
noncomputable section
set_option maxHeartbeats 0

private theorem paired_slots_injective (a b : Fin 2 ↪ Fin 13) (c : Fin 13)
    (hab : ∀ i j,a i≠b j) (hac : ∀ i,a i≠c) (hbc : ∀ i,b i≠c) :
    Function.Injective (![a 0,a 1,b 0,b 1,c] : Fin 5 → Fin 13) := by
  have ha : a 0≠a 1 := a.injective.ne (by decide)
  have hb : b 0≠b 1 := b.injective.ne (by decide)
  intro i j he
  fin_cases i <;> fin_cases j <;> simp_all [hab,hac,hbc]

private theorem triple_slots_injective (a : Fin 3 ↪ Fin 13) (b c : Fin 13)
    (hab : ∀ i,a i≠b) (hac : ∀ i,a i≠c) (hbc : b≠c) :
    Function.Injective (![a 0,a 1,a 2,b,c] : Fin 5 → Fin 13) := by
  have ha01 : a 0≠a 1 := a.injective.ne (by decide)
  have ha02 : a 0≠a 2 := a.injective.ne (by decide)
  have ha12 : a 1≠a 2 := a.injective.ne (by decide)
  intro i j he
  fin_cases i <;> fin_cases j <;> simp_all [hab,hac]

/-- The sum of two distinct heavy syndrome classes is absent from the
actual occupied set; in particular the heavy set contains no three-point line. -/
theorem heavy_sum_absent (m : Model) (p q : Syndrome)
    (hp : p ∈ heavy m) (hq : q ∈ heavy m) (hne : p≠q) : p+q ∉ occupied m := by
  intro hr
  let a := heavyPair m ⟨p,hp⟩
  let b := heavyPair m ⟨q,hq⟩
  obtain ⟨c,hc⟩ := (mem_occupied m (p+q)).mp hr
  have ha (i : Fin 2) : column m (a i)=p := heavyPair_columns m ⟨p,hp⟩ i
  have hb (i : Fin 2) : column m (b i)=q := heavyPair_columns m ⟨q,hq⟩ i
  have hp0 := occupied_nonzero m p ((mem_heavy m p).mp hp).1
  have hq0 := occupied_nonzero m q ((mem_heavy m q).mp hq).1
  have hpr : p≠p+q := by
    intro he;apply hq0
    exact add_left_cancel (show p+q=p+0 by simpa using he.symm)
  have hqr : q≠p+q := by
    intro he;apply hp0
    exact add_right_cancel (show p+q=0+q by simpa using he.symm)
  have hab (i j : Fin 2) : a i≠b j := by
    intro he;apply hne
    exact (ha i).symm.trans ((congrArg (column m) he).trans (hb j))
  have hac (i : Fin 2) : a i≠c := by
    intro he;apply hpr
    exact (ha i).symm.trans ((congrArg (column m) he).trans hc)
  have hbc (i : Fin 2) : b i≠c := by
    intro he;apply hqr
    exact (hb i).symm.trans ((congrArg (column m) he).trans hc)
  let s : Fin 5 → Fin 13 := ![a 0,a 1,b 0,b 1,c]
  apply heavy_sum_unoccupied m s (paired_slots_injective a b c hab hac hbc)
  · exact (ha 0).trans (ha 1).symm
  · exact (hb 0).trans (hb 1).symm
  · exact hc.trans (congrArg₂ (·+·) (ha 0).symm (hb 0).symm)

theorem heavy_sumfree (m : Model) (p q : Syndrome)
    (hp : p ∈ heavy m) (hq : q ∈ heavy m) (hne : p≠q) : p+q ∉ heavy m := by
  intro hr
  exact heavy_sum_absent m p q hp hq hne ((mem_heavy m (p+q)).mp hr).1

/-- For a marked triple class p, no other occupied q can have p+q occupied. -/
theorem triple_sum_absent (m : Model) (p q : Syndrome)
    (hp : (positions m p).card=3) (hq : q ∈ occupied m) (hne : p≠q) :
    p+q ∉ occupied m := by
  intro hr
  obtain ⟨a,ha⟩ := positions_embedding m p 3 hp.ge
  obtain ⟨b,hb⟩ := (mem_occupied m q).mp hq
  obtain ⟨c,hc⟩ := (mem_occupied m (p+q)).mp hr
  have hp0 := occupied_nonzero m p ((mem_heavy m p).mp (triple_point_heavy m p hp)).1
  have hq0 := occupied_nonzero m q hq
  have hpr : p≠p+q := by
    intro he;apply hq0
    exact add_left_cancel (show p+q=p+0 by simpa using he.symm)
  have hqr : q≠p+q := by
    intro he;apply hp0
    exact add_right_cancel (show p+q=0+q by simpa using he.symm)
  have hab (i : Fin 3) : a i≠b := by
    intro he;apply hne
    exact (ha i).symm.trans ((congrArg (column m) he).trans hb)
  have hac (i : Fin 3) : a i≠c := by
    intro he;apply hpr
    exact (ha i).symm.trans ((congrArg (column m) he).trans hc)
  have hbc : b≠c := by
    intro he;apply hqr
    exact hb.symm.trans ((congrArg (column m) he).trans hc)
  let s : Fin 5 → Fin 13 := ![a 0,a 1,a 2,b,c]
  apply triple_sum_unoccupied m s (triple_slots_injective a b c hab hac hbc)
  · exact (ha 0).trans (ha 1).symm
  · exact (ha 0).trans (ha 2).symm
  · exact hc.trans (congrArg₂ (·+·) (ha 0).symm hb.symm)

#print axioms heavy_sum_absent
#print axioms heavy_sumfree
#print axioms triple_sum_absent
end
end TanukiP62.ThirteenSyndrome
