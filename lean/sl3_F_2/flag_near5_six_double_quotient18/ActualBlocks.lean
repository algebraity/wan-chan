import sl3_F_2.flag_near5_tight_four_obstruction18.Partition
import sl3_F_2.flag_slack_lines18.Main

namespace Sl3Rank.Sl3.FlagSix
open Matrix Finset Bits PC FlagFour MinimalLive
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

theorem remaining_card (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=6) (hc : D.wt3 (vec 8 1)=5) :
    (remainingSlots D (vec 8 1)).card=7 := by
  classical
  rw [remainingSlots,card_sdiff_of_subset (subset_univ _),
    card_union_of_disjoint (active_blocks_disjoint D hD 1 (by decide +kernel) ha hc)]
  change 18-(D.wt1 (vec 8 1)+D.wt2 (vec 8 1))=7
  omega

noncomputable def remainingEquiv (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=6) (hc : D.wt3 (vec 8 1)=5) :
    Fin 7 ≃ remainingSlots D (vec 8 1) :=
  (Fintype.equivFinOfCardEq (show Fintype.card (remainingSlots D (vec 8 1))=7 from
    by rw [Fintype.card_coe];exact remaining_card D hD ha hb hc)).symm

theorem off_I_zero (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5)
    (t : Fin 18) (ht : t∉activeSlots D.a (vec 8 1)) :
    D.a t ⬝ᵥ vec 8 1=0 ∧ D.c t ⬝ᵥ vec 8 1=0 := by
  have hs := shared_five_block D hD 1 (by decide +kernel) ha hc
  have htc : t∉activeSlots D.c (vec 8 1) := by rw [hs.2.1,← hs.1];exact ht
  have hh (f : Fin 18 → Fin 8 → F2) (hn : t∉activeSlots f (vec 8 1)) : f t ⬝ᵥ vec 8 1=0 := by
    rcases F2.eq_zero_or_eq_one (f t ⬝ᵥ vec 8 1) with h | h
    · exact h
    · exact False.elim (hn (mem_filter.2 ⟨mem_univ _,h⟩))
  exact ⟨hh D.a ht,hh D.c htc⟩

theorem K_zero_x (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5)
    (t : Fin 18) (ht : t∈activeSlots D.b (vec 8 1)) :
    D.a t ⬝ᵥ vec 8 1=0 ∧ D.c t ⬝ᵥ vec 8 1=0 := by
  apply off_I_zero D hD ha hc t
  intro hI
  exact Finset.disjoint_left.1 (active_blocks_disjoint D hD 1 (by decide +kernel) ha hc) hI ht

theorem remaining_B_nonzero (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5)
    (t : Fin 18) (ht : t∈remainingSlots D (vec 8 1)) :
    D.a t ⬝ᵥ vec 8 1=0 ∧ D.b t ⬝ᵥ vec 8 1=0 ∧ D.c t ⬝ᵥ vec 8 1=0 ∧ quotientRows*ᵥ D.b t≠0 := by
  classical
  have hnt := (mem_sdiff.1 ht).2
  have hnI : t∉activeSlots D.a (vec 8 1) := fun h => hnt (mem_union_left _ h)
  have hnK : t∉activeSlots D.b (vec 8 1) := fun h => hnt (mem_union_right _ h)
  have hac0 := off_I_zero D hD ha hc t hnI
  have hb0 : D.b t ⬝ᵥ vec 8 1=0 := by
    rcases F2.eq_zero_or_eq_one (D.b t ⬝ᵥ vec 8 1) with h | h
    · exact h
    · exact False.elim (hnK (mem_filter.2 ⟨mem_univ _,h⟩))
  refine ⟨hac0.1,hb0,hac0.2,?_⟩
  intro hz
  have hvan := vanish_radical_of_quotient_zero (D.b t) hb0 hz
  have hs := shared_five_block D hD 1 (by decide +kernel) ha hc
  apply hnI
  rw [hs.1]
  exact mem_filter.2 ⟨mem_univ _,hvan⟩

def canonicalFlag : FlagRec := ⟨1,[1,2,32,64]⟩
theorem canonicalFlag_mem : canonicalFlag∈flagRecords := by decide +kernel

def dropLine (u : Fin 4 → F2) : Fin 3 → F2 := fun i => u (Fin.ofNat 4 (i.val+1))

theorem drop_rows (v : Fin 8 → F2) : dropLine (FlagSlack.rows canonicalFlag*ᵥ v)=quotientRows*ᵥ v := by
  funext i
  fin_cases i <;> rfl

theorem drop_nonzero (u : Fin 4 → F2) (hu : u≠0) (h0 : u 0=0) : dropLine u≠0 := by
  intro h
  apply hu
  funext i
  fin_cases i
  · exact h0
  · exact congrFun h 0
  · exact congrFun h 1
  · exact congrFun h 2

end Sl3Rank.Sl3.FlagSix
#print axioms Sl3Rank.Sl3.FlagSix.remaining_B_nonzero
