import sl3_F_2.semisimple_minimal12_tight4_remainder_ranks18.PositiveFrameCodeData

namespace Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames
open Matrix Finset Bits
set_option maxHeartbeats 10000000

theorem every_binary_square_frame_has_code (A : Matrix (Fin 4) (Fin 4) F2) :
    ∃ code : Fin 65536, frameMatrix code.val=A := by
  let equiv : Fin 4 × Fin 4 ≃ Fin 16 := finProdFinEquiv
  let f : Fin 16 → F2 := fun j => A (equiv.symm j).2 (equiv.symm j).1
  obtain ⟨code,hcode,hv⟩ := exists_vec 16 f
  refine ⟨⟨code,hcode⟩,?_⟩
  funext i t
  have hh : vec 16 code (equiv (t,i))=A i t := by
    rw [hv]
    simp only [f, Equiv.symm_apply_apply]
  change vec 16 code (equiv (t,i))=A i t
  exact hh

#print axioms every_binary_square_frame_has_code

theorem positive_control_of_nonsingular_code (code kernel partner w : ℕ)
    (hdet : (frameMatrix code).det≠0)
    (hcontrol : FrameCodeControl code kernel partner w) :
    PositiveFrameControl code partner w := by
  by_cases hk : kernel=0
  · unfold FrameCodeControl at hcontrol
    rw [if_pos hk] at hcontrol
    exact hcontrol
  · have hb : kernel<16 ∧ vec 4 kernel≠0 ∧ frameMatrix code *ᵥ vec 4 kernel=0 := by
      unfold FrameCodeControl at hcontrol
      rw [if_neg hk] at hcontrol
      exact hcontrol
    have hz : vec 4 kernel=0 := by
      calc
        _ = (frameMatrix code)⁻¹ *ᵥ (frameMatrix code *ᵥ vec 4 kernel) := by
          rw [Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.2 hdet),
            Matrix.one_mulVec]
        _ = 0 := by rw [hb.2.2, Matrix.mulVec_zero]
    exact (hb.2.1 hz).elim

#print axioms positive_control_of_nonsingular_code

theorem full_original_pair_normalizes_of_checked_code
    (A C : Fin 4 → Fin 8 → F2) (code kernel partner w : ℕ)
    (hA : ∀ t u, u∈radical tau (vec 8 64) → A t ⬝ᵥ u=0)
    (hC : ∀ t u, u∈radical tau (vec 8 64) → C t ⬝ᵥ u=0)
    (hcode : (fun i t => A t (activeFrameZIndex i))=frameMatrix code)
    (hdet : (frameMatrix code).det≠0)
    (hpair : frameMatrix code * (fun i t => C t (activeFrameZIndex i))ᵀ=activeFrameSlice)
    (hcontrol : FrameCodeControl code kernel partner w) :
    NormalizesPair A C w := by
  obtain ⟨_hw,_hwb,_hpartner,hpaired,hnormal⟩ :=
    positive_control_of_nonsingular_code code kernel partner w hdet hcontrol
  have ha : A=fullFrame code := by
    funext t
    apply canonical_full_annihilator_vector_determined (A t) (fullFrame code t)
      (hA t) (frame_lift_annihilates_entire_actual_radical _)
    intro i
    exact (congrFun (congrFun hcode i) t).trans (frame_lift_projection (fun j => frameMatrix code j t) i).symm
  have hc : C=fullFrame partner := by
    apply actual_full_annihilating_paired_frame_unique (frameMatrix code) C (fullFrame partner)
      hdet hC (fun t => frame_lift_annihilates_entire_actual_radical _) hpair
    have hp : (fun i t => fullFrame partner t (activeFrameZIndex i))=frameMatrix partner := by
      funext i t
      exact frame_lift_projection (fun j => frameMatrix partner j t) i
    rw [hp]
    exact hpaired
  rw [ha,hc]
  exact hnormal

#print axioms full_original_pair_normalizes_of_checked_code

/-- Only the universal positive-code cover remains explicit. The original
slot equivalence and both full paired column families are otherwise derived. -/
theorem actual_canonical_tight4_frame_cover_of_positive_code_cover {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (hw : D.wt2 (vec 8 64)=4)
    (hcover : ∀ code : Fin 65536, ∃ kernel partner w,
      FrameCodeControl code.val kernel partner w) :
    ∃ e : Fin 4 ≃ tightActive D, ∃ w : ℕ,
      NormalizesPair (fun t => D.a (e t)) (fun t => D.c (e t)) w := by
  obtain ⟨e,hpair,ha,_hc,hann⟩ := actual_canonical_tight4_same_original_paired_frame D hD hw
  obtain ⟨code,hcode⟩ := every_binary_square_frame_has_code
    (fun i t => D.a (e t) (activeFrameZIndex i))
  obtain ⟨kernel,partner,w,hcontrol⟩ := hcover code
  have hdetcode : (frameMatrix code.val).det≠0 := by
    rw [hcode]
    exact ha
  have hpaircode : frameMatrix code.val *
      (fun i t => D.c (e t) (activeFrameZIndex i))ᵀ=activeFrameSlice := by
    rw [hcode]
    exact hpair
  exact ⟨e,w,full_original_pair_normalizes_of_checked_code
    (fun t => D.a (e t)) (fun t => D.c (e t)) code.val kernel partner w
    (fun t u hu => (hann t u hu).1) (fun t u hu => (hann t u hu).2)
    hcode.symm hdetcode hpaircode hcontrol⟩

#print axioms actual_canonical_tight4_frame_cover_of_positive_code_cover

end Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames
