import sl3_F_2.flag_near5_tight_four_obstruction18.Blocks

namespace Sl3Rank.Sl3.FlagFour
open Matrix Finset Bits PC
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

noncomputable def remainingSlots (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (x : Fin 8 → F2) : Finset (Fin 18) :=
  univ\(activeSlots D.a x∪activeSlots D.b x)

theorem active_blocks_disjoint (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (ha : D.wt1 (vec 8 x)=5) (hc : D.wt3 (vec 8 x)=5) :
    Disjoint (activeSlots D.a (vec 8 x)) (activeSlots D.b (vec 8 x)) := by
  classical
  rw [disjoint_left]
  intro t hta htb
  have hz := shared_five_block D hD x hx ha hc
  rw [hz.1] at hta
  have hzero := (mem_filter.1 hta).2 (vec 8 x) (self_mem_radical tau_isSymm tau_alt _)
  exact zero_ne_one (hzero.symm.trans (mem_filter.1 htb).2)

/-- The two active blocks leave exactly nine slots. -/
theorem remaining_card (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (ha : D.wt1 (vec 8 x)=5)
    (hb : D.wt2 (vec 8 x)=4) (hc : D.wt3 (vec 8 x)=5) :
    (remainingSlots D (vec 8 x)).card=9 := by
  classical
  rw [remainingSlots,card_sdiff_of_subset (subset_univ _),card_union_of_disjoint (active_blocks_disjoint D hD x hx ha hc)]
  change 18-(D.wt1 (vec 8 x)+D.wt2 (vec 8 x))=9
  omega

/-- Every remaining slot is inactive at x in every mode and is nonzero on
its radical in every mode. -/
theorem remaining_facts (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (ha : D.wt1 (vec 8 x)=5)
    (hb : D.wt2 (vec 8 x)=4) (hc : D.wt3 (vec 8 x)=5)
    (t : Fin 18) (ht : t∈remainingSlots D (vec 8 x)) :
    D.a t ⬝ᵥ vec 8 x=0 ∧ D.b t ⬝ᵥ vec 8 x=0 ∧ D.c t ⬝ᵥ vec 8 x=0 ∧
    (¬∀ w∈radical tau (vec 8 x),D.a t ⬝ᵥ w=0) ∧
    (¬∀ w∈radical tau (vec 8 x),D.b t ⬝ᵥ w=0) ∧
    (¬∀ w∈radical tau (vec 8 x),D.c t ⬝ᵥ w=0) := by
  classical
  have hnot := (mem_sdiff.1 ht).2
  have hna : t∉activeSlots D.a (vec 8 x) := fun hh => hnot (mem_union_left _ hh)
  have hnb : t∉activeSlots D.b (vec 8 x) := fun hh => hnot (mem_union_right _ hh)
  have hf := shared_five_block D hD x hx ha hc
  have hnc : t∉activeSlots D.c (vec 8 x) := by
    rw [hf.2.1,← hf.1]
    exact hna
  have hb0 := tight_four_block D hD x hx hb
  have hzA : ¬∀ w∈radical tau (vec 8 x),D.a t ⬝ᵥ w=0 := by
    intro hz
    exact hnb (by rw [← hb0.1];exact mem_filter.2 ⟨mem_univ _,hz⟩)
  have hzB : ¬∀ w∈radical tau (vec 8 x),D.b t ⬝ᵥ w=0 := by
    intro hz
    exact hna (by rw [hf.1];exact mem_filter.2 ⟨mem_univ _,hz⟩)
  have hzC : ¬∀ w∈radical tau (vec 8 x),D.c t ⬝ᵥ w=0 := by
    intro hz
    exact hnb (by rw [← hb0.2.1];exact mem_filter.2 ⟨mem_univ _,hz⟩)
  have zero (f : Fin 18 → Fin 8 → F2) (hn : t∉activeSlots f (vec 8 x)) : f t ⬝ᵥ vec 8 x=0 := by
    rcases F2.eq_zero_or_eq_one (f t ⬝ᵥ vec 8 x) with h0 | h1
    · exact h0
    · exact False.elim (hn (mem_filter.2 ⟨mem_univ _,h1⟩))
  exact ⟨zero D.a hna,zero D.b hnb,zero D.c hnc,hzA,hzB,hzC⟩

end Sl3Rank.Sl3.FlagFour
#print axioms Sl3Rank.Sl3.FlagFour.remaining_card
#print axioms Sl3Rank.Sl3.FlagFour.remaining_facts
