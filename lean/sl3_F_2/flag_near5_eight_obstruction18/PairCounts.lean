import sl3_F_2.flag_near5_eight_obstruction18.RemainingPlane
import sl3_F_2.flag_near5_tight_four_obstruction18.PairedGeometry

namespace Sl3Rank.Sl3.FlagEight
open Matrix Finset Bits PC FlagFour AltThree AltThree.PlaneGeometry Finite.Leaves
set_option maxHeartbeats 3400000
set_option maxRecDepth 100000

def indicator (v : F2) : ℕ := if v=1 then 1 else 0

theorem complement_count : ∀ v : F2,indicator v+indicator (v+1)=1 := by decide +kernel

theorem paired_floor_low : ∀ q : Fin 7,∀ bit : Bool,4≤rankFloor (q.val+1) bit := by decide +kernel

theorem paired_floor_sum : ∀ q : Fin 7,rankFloor (q.val+1) false+rankFloor (q.val+1) true≤8 →
    q.val+1=1 ∨ q.val+1=2 := by decide +kernel

theorem paired_flags : ∀ q : Fin 7,(q.val+1=1 ∨ q.val+1=2) → ∀ bit : Bool,
    pairedCode (q.val+1) bit∈flagsL := by decide +kernel

theorem middle_zero_off_active (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5) (a : Fin 7)
    (hR : Submodule.span F2 (Set.range (FlagLine.bR D hD ha hc))=planeSpace a)
    (t : Fin 18) (ht : t∉activeSlots D.b (vec 8 1)) (bit : Bool) :
    D.b t ⬝ᵥ pairedVector (a.val+1) bit=0 := by
  classical
  by_cases hI : t∈activeSlots D.a (vec 8 1)
  · have hs := shared_five_block D hD 1 (by decide +kernel) ha hc
    have hz : t∈zeroSlots D.b (radical tau (vec 8 1)) := by rwa [← hs.1]
    exact (mem_filter.1 hz).2 _ (pairedVector_mem _ _)
  · have htR : t∈remainingSlots D (vec 8 1) := mem_sdiff.2 ⟨mem_univ _,by simpa only [mem_union,not_or] using And.intro hI ht⟩
    obtain ⟨u,hu⟩ := (FlagLine.remainingEquiv D hD ha hc).surjective ⟨t,htR⟩
    have huv : (FlagLine.remainingEquiv D hD ha hc u : Fin 18)=t := congrArg Subtype.val hu
    have huP : FlagLine.bR D hD ha hc u∈planeSpace a := by
      rw [← hR]
      exact Submodule.subset_span ⟨u,rfl⟩
    have hd := (plane_mem a _).1 huP
    have heq : FlagLine.bR D hD ha hc u=quotientRows*ᵥ D.b t := by simp only [FlagLine.bR,huv]
    rw [heq] at hd
    have hx := (FlagSix.remaining_B_nonzero D hD ha hc t htR).2.1
    rw [paired_dot,dotProduct_comm (quotientRows*ᵥ D.b t) (vec 3 (a.val+1)),hd,hx]
    cases bit <;> simp

theorem middle_pair_sum (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=8) (hc : D.wt3 (vec 8 1)=5) (a : Fin 7)
    (hR : Submodule.span F2 (Set.range (FlagLine.bR D hD ha hc))=planeSpace a) :
    D.wt2 (pairedVector (a.val+1) false)+D.wt2 (pairedVector (a.val+1) true)=8 := by
  classical
  have hw (bit : Bool) : D.wt2 (pairedVector (a.val+1) bit)=
      ∑ t : Fin 18,indicator (D.b t ⬝ᵥ pairedVector (a.val+1) bit) := by
    simp only [Decomp.wt2,card_eq_sum_ones,sum_filter,indicator]
  rw [hw,hw,← Finset.sum_add_distrib]
  have he (t : Fin 18) : indicator (D.b t ⬝ᵥ pairedVector (a.val+1) false)+
      indicator (D.b t ⬝ᵥ pairedVector (a.val+1) true)=(if t∈activeSlots D.b (vec 8 1) then 1 else 0) := by
    by_cases ht : t∈activeSlots D.b (vec 8 1)
    · have hx := (mem_filter.1 ht).2
      have hy0 : D.b t ⬝ᵥ pairedVector (a.val+1) false=(quotientRows*ᵥ D.b t) ⬝ᵥ vec 3 (a.val+1) := by simp [paired_dot]
      have hy1 : D.b t ⬝ᵥ pairedVector (a.val+1) true=(quotientRows*ᵥ D.b t) ⬝ᵥ vec 3 (a.val+1)+1 := by simp [paired_dot,hx]
      rw [if_pos ht,hy0,hy1]
      exact complement_count _
    · rw [if_neg ht,middle_zero_off_active D hD ha hc a hR t ht false,
        middle_zero_off_active D hD ha hc a hR t ht true]
      decide +kernel
  simp_rw [he]
  have hcard : (∑ t : Fin 18,if t∈activeSlots D.b (vec 8 1) then 1 else 0)=
      (activeSlots D.b (vec 8 1)).card := by simp
  rw [hcard]
  exact hb

/-- The remaining-plane condition makes both physical paired middle slices
FLAG-tight of weight four. -/
theorem middle_pair_tight (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=8) (hc : D.wt3 (vec 8 1)=5) (a : Fin 7)
    (hR : Submodule.span F2 (Set.range (FlagLine.bR D hD ha hc))=planeSpace a) :
    ∀ bit : Bool,pairedCode (a.val+1) bit∈flagsL ∧ D.wt2 (pairedVector (a.val+1) bit)=4 := by
  have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have hf0 := paired_floor D.swap12 h12 (a.val+1) (by omega) (by omega) false
  have hf1 := paired_floor D.swap12 h12 (a.val+1) (by omega) (by omega) true
  change rankFloor (a.val+1) false≤D.wt2 (pairedVector (a.val+1) false) at hf0
  change rankFloor (a.val+1) true≤D.wt2 (pairedVector (a.val+1) true) at hf1
  have hsum := middle_pair_sum D hD ha hb hc a hR
  have hp := paired_floor_sum a (by omega)
  have hlow0 := paired_floor_low a false
  have hlow1 := paired_floor_low a true
  intro bit
  refine ⟨paired_flags a hp bit,?_⟩
  cases bit <;> omega

end Sl3Rank.Sl3.FlagEight
#print axioms Sl3Rank.Sl3.FlagEight.middle_pair_tight
