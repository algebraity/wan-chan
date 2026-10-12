import P_6_2.output_profile_code_bridge.Embedding

namespace TanukiP62.OutputProfileCode
noncomputable section
set_option maxHeartbeats 0

theorem exists_syndrome_matrix (x : OutputProfile.Rows) (st : OutputProfile.States)
    (hp : OutputProfile.Packet x st) :
    ∃ H : Matrix (Fin (Fintype.card (RowType x)-8)) (RowType x) F2,
      H.rank=Fintype.card (RowType x)-8 ∧ H.mulVecLin.ker=code x ∧ H*compressed x=0 ∧
      ∀ r : RowType x, multiplicity x r.val=1 → H.col r≠0 := by
  classical
  obtain ⟨σ,hs,hk⟩ := exists_syndrome x st hp
  let H := LinearMap.toMatrix' σ
  have hl : H.mulVecLin=σ := Matrix.toLin'_toMatrix' σ
  refine ⟨H,?_,?_,?_,?_⟩
  · rw [Matrix.rank,hl,LinearMap.range_eq_top.mpr hs]
    simp
  · rw [hl]
    exact hk
  · apply Matrix.toLin'.injective
    change (H*compressed x).mulVecLin=(0 : Matrix _ _ F2).mulVecLin
    rw [Matrix.mulVecLin_mul,Matrix.mulVecLin_zero,hl]
    apply LinearMap.range_le_ker_iff.mp
    rw [hk]
    exact le_rfl
  · intro r hr hz
    apply singleton_syndrome_nonzero x st hp σ hk r hr
    ext j
    change σ (Pi.single r 1) j=0
    exact congrFun hz j

/-- An invertible change of quotient coordinates preserves the exact
kernel and surjectivity, including zero and repeated syndrome columns. -/
theorem syndrome_basis_change (x : OutputProfile.Rows)
    (σ : CodeSpace x →ₗ[F2] SyndromeSpace x) (e : SyndromeSpace x ≃ₗ[F2] SyndromeSpace x)
    (hs : Function.Surjective σ) (hk : σ.ker=code x) :
    Function.Surjective (e.toLinearMap.comp σ) ∧ (e.toLinearMap.comp σ).ker=code x := by
  constructor
  · exact e.surjective.comp hs
  · rw [LinearMap.ker_comp_of_ker_eq_bot _ e.ker,hk]

#print axioms exists_syndrome_matrix
#print axioms syndrome_basis_change
end
end TanukiP62.OutputProfileCode
