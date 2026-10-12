import P_6_2.output_profile_code_bridge.Complete
import P_6_2.nonzero_hankel_factor_columns.Complete

namespace TanukiP62.HankelOutputParity
noncomputable section
set_option maxHeartbeats 0

/-- The actual rank-eight output image has a five-dimensional quotient.
Any actual D that kills it factors through a full-rank exact parity check. -/
theorem output_syndrome_factorization
    (D : Matrix (Fin 25) (Fin 13) F2) (X : Matrix (Fin 13) (Fin 8) F2)
    (hX : X.rank=8) (hDX : D*X=0) :
    ∃ B : Matrix (Fin 25) (Fin 5) F2, ∃ H : Matrix (Fin 5) (Fin 13) F2,
      D=B*H ∧ H.rank=5 ∧ H.mulVecLin.ker=X.mulVecLin.range ∧ H*X=0 := by
  classical
  let U := X.mulVecLin.range
  have hdim : Module.finrank F2 ((Fin 13 → F2) ⧸ U)=5 := by
    rw [Submodule.finrank_quotient]
    change Module.finrank F2 (Fin 13 → F2)-X.rank=5
    rw [hX]
    simp
  let e := (Module.finBasisOfFinrankEq F2 ((Fin 13 → F2) ⧸ U) hdim).equivFun
  let σ := e.toLinearMap.comp U.mkQ
  have hs : Function.Surjective σ := e.surjective.comp U.mkQ_surjective
  have hk : σ.ker=U := by rw [LinearMap.ker_comp_of_ker_eq_bot _ e.ker,Submodule.ker_mkQ]
  have hle : U ≤ D.mulVecLin.ker := by
    apply LinearMap.range_le_ker_iff.mpr
    rw [← Matrix.mulVecLin_mul,hDX,Matrix.mulVecLin_zero]
  let a := (U.liftQ D.mulVecLin hle).comp e.symm.toLinearMap
  let B := LinearMap.toMatrix' a
  let H := LinearMap.toMatrix' σ
  have hb : B.mulVecLin=a := Matrix.toLin'_toMatrix' a
  have hh : H.mulVecLin=σ := Matrix.toLin'_toMatrix' σ
  refine ⟨B,H,?_,?_,?_,?_⟩
  · apply Matrix.toLin'.injective
    change D.mulVecLin=(B*H).mulVecLin
    rw [Matrix.mulVecLin_mul,hb,hh]
    apply LinearMap.ext
    intro t
    apply funext
    intro r
    change D.mulVecLin t r=(U.liftQ D.mulVecLin hle) (e.symm (e (U.mkQ t))) r
    rw [e.symm_apply_apply]
    rfl
  · rw [Matrix.rank,hh,LinearMap.range_eq_top.mpr hs]
    simp
  · rw [hh]
    exact hk
  · apply Matrix.toLin'.injective
    change (H*X).mulVecLin=(0 : Matrix _ _ F2).mulVecLin
    rw [Matrix.mulVecLin_mul,hh,Matrix.mulVecLin_zero]
    apply LinearMap.range_le_ker_iff.mp
    rw [hk]

#print axioms output_syndrome_factorization
end
end TanukiP62.HankelOutputParity
