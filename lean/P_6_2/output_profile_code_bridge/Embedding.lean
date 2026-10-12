import P_6_2.output_profile_code_bridge.Syndrome

namespace TanukiP62.OutputProfileCode
open DistinctOutputProfile
noncomputable section
set_option maxHeartbeats 0

/-- Actual matrix products and ranks establish the full kernel equality,
rather than just the containment supplied by H G = 0. -/
theorem generator_range_eq_kernel {m d : Nat}
    (G : Matrix (Fin m) (Fin 8) F2) (H : Matrix (Fin d) (Fin m) F2)
    (hzero : H*G=0) (hG : G.rank=8) (hH : H.rank=d) (hsize : m=d+8) :
    G.mulVecLin.range=H.mulVecLin.ker := by
  have hle : G.mulVecLin.range ≤ H.mulVecLin.ker := by
    apply LinearMap.range_le_ker_iff.mpr
    rw [← Matrix.mulVecLin_mul,hzero]
    simp
  apply Submodule.eq_of_le_of_finrank_eq hle
  have hn := H.mulVecLin.finrank_range_add_finrank_ker
  change H.rank+Module.finrank F2 H.mulVecLin.ker=Module.finrank F2 (Fin m → F2) at hn
  simp only [Module.finrank_fintype_fun_eq_card,Fintype.card_fin] at hn
  change G.rank=Module.finrank F2 H.mulVecLin.ker
  omega

/-- Any full-rank generator of the same actual compressed code differs
from the profile generator by an invertible map of the original labels. -/
theorem exists_label_embedding (x : OutputProfile.Rows) (st : OutputProfile.States)
    (hp : OutputProfile.Packet x st) (g : Coeff →ₗ[F2] CodeSpace x)
    (hg : Function.Injective g) (hr : g.range=code x) :
    ∃ A : Coeff ≃ₗ[F2] Coeff, ∀ q, (compressed x).mulVecLin (A q)=g q := by
  let f := (compressed x).mulVecLin
  let ef := LinearEquiv.ofInjective f (compressed_injective x st hp)
  let eg := LinearEquiv.ofInjective g hg
  let transport := LinearEquiv.ofEq g.range f.range hr
  let A := eg.trans (transport.trans ef.symm)
  refine ⟨A,?_⟩
  intro q
  change f (ef.symm (transport (eg q)))=g q
  rw [LinearEquiv.ofInjective_symm_apply]
  rfl

theorem embedding_weight_identity (x : OutputProfile.Rows) (st : OutputProfile.States)
    (hp : OutputProfile.Packet x st) (g : Coeff →ₗ[F2] CodeSpace x)
    (hg : Function.Injective g) (hr : g.range=code x) :
    ∃ A : Coeff ≃ₗ[F2] Coeff, ∀ q,
      codeWeight x (g q)=fullWeight x (A q) := by
  obtain ⟨A,hA⟩ := exists_label_embedding x st hp g hg hr
  refine ⟨A,?_⟩
  intro q
  rw [← hA q,code_weight_evaluation,compression_weight]

/-- The saved lower number is attached to the actual image label A q.
This is the direction required by an embedding-rejection certificate. -/
theorem representative_inequalities (x : OutputProfile.Rows) (st : OutputProfile.States)
    (hp : OutputProfile.Packet x st) (g : Coeff →ₗ[F2] CodeSpace x)
    (hg : Function.Injective g) (hr : g.range=code x) :
    ∃ A : Coeff ≃ₗ[F2] Coeff, ∀ q (a : Fin 255),
      decodeWord (positiveWord a)=A q → savedLower a ≤ codeWeight x (g q) := by
  obtain ⟨A,hA⟩ := exists_label_embedding x st hp g hg hr
  refine ⟨A,?_⟩
  intro q a ha
  rw [← hA q,code_weight_evaluation,← ha]
  exact weighted_lower x st hp a

#print axioms generator_range_eq_kernel
#print axioms exists_label_embedding
#print axioms embedding_weight_identity
#print axioms representative_inequalities
end
end TanukiP62.OutputProfileCode
