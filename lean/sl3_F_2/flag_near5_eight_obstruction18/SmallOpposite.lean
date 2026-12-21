import sl3_F_2.flag_near5_eight_obstruction18.PairCounts

namespace Sl3Rank.Sl3.FlagEight
open Matrix Finset Bits PC FlagFour AltThree AltThree.PlaneGeometry
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

theorem paired_flip (v : V8) (q : ℕ) :
    v ⬝ᵥ pairedVector q true=v ⬝ᵥ pairedVector q false+v ⬝ᵥ vec 8 1 := by simp [paired_dot]

/-- If the active first-opposite restrictions lie in a plane, one of its
paired physical point weights is bounded by the number of remaining slots. -/
theorem small_opposite_pair (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5) (a : Fin 7)
    (hK : ∀ t∈activeSlots D.b (vec 8 1),quotientRows*ᵥ D.a t∈planeSpace a) :
    ∃ bit : Bool,D.wt1 (pairedVector (a.val+1) bit)≤13-D.wt2 (vec 8 1) := by
  classical
  have hIne : (activeSlots D.a (vec 8 1)).Nonempty := card_pos.1 (by change 0<D.wt1 (vec 8 1);omega)
  obtain ⟨s,hs⟩ := hIne
  let c := D.a s ⬝ᵥ pairedVector (a.val+1) false
  have hcommon (t) (ht : t∈activeSlots D.a (vec 8 1)) : D.a t ⬝ᵥ pairedVector (a.val+1) false=c :=
    (frame_common_both D hD ha hc _ (pairedVector_mem _ _) s t hs ht).1.symm
  have hex : ∃ bit : Bool,∀ t∈activeSlots D.a (vec 8 1),D.a t ⬝ᵥ pairedVector (a.val+1) bit=0 := by
    rcases F2.eq_zero_or_eq_one c with hz | ho
    · exact ⟨false,fun t ht => (hcommon t ht).trans hz⟩
    · refine ⟨true,?_⟩
      intro t ht
      rw [paired_flip,hcommon t ht,ho,(mem_filter.1 ht).2]
      decide +kernel
  obtain ⟨bit,hIzero⟩ := hex
  have hKzero (t) (ht : t∈activeSlots D.b (vec 8 1)) : D.a t ⬝ᵥ pairedVector (a.val+1) bit=0 := by
    have hd := (plane_mem a _).1 (hK t ht)
    have hx := (FlagSix.K_zero_x D hD ha hc t ht).1
    rw [paired_dot,dotProduct_comm (quotientRows*ᵥ D.a t) (vec 3 (a.val+1)),hd,hx]
    cases bit <;> simp
  have hsub : (univ.filter fun t => D.a t ⬝ᵥ pairedVector (a.val+1) bit=1)⊆remainingSlots D (vec 8 1) := by
    intro t ht
    have hone := (mem_filter.1 ht).2
    apply mem_sdiff.2
    refine ⟨mem_univ _,?_⟩
    intro hnot
    rcases mem_union.1 hnot with hI | hK
    · rw [hIzero t hI] at hone
      exact zero_ne_one hone
    · rw [hKzero t hK] at hone
      exact zero_ne_one hone
  have hh := card_le_card hsub
  change D.wt1 (pairedVector (a.val+1) bit)≤(remainingSlots D (vec 8 1)).card at hh
  rw [FlagLine.remaining_card D hD ha hc] at hh
  exact ⟨bit,hh⟩

end Sl3Rank.Sl3.FlagEight
#print axioms Sl3Rank.Sl3.FlagEight.small_opposite_pair
