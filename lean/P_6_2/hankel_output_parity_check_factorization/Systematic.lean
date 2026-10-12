import P_6_2.hankel_output_parity_check_factorization.Quotient

namespace TanukiP62.HankelOutputParity
noncomputable section
set_option maxHeartbeats 0

/-- A full-rank five-row matrix has a basis consisting of five actual
columns at distinct, strictly increasing tail indices. -/
theorem sorted_column_basis (H : Matrix (Fin 5) (Fin 13) F2) (hr : H.rank=5) :
    ∃ indices : Fin 5 → Fin 13, StrictMono indices ∧
      ∃ b : Module.Basis (Fin 5) F2 (Fin 5 → F2), ∀ d, b d=H.col (indices d) := by
  classical
  obtain ⟨κ,a,ha,hsp,hli⟩ := exists_linearIndependent' F2 H.col
  haveI : Finite κ := Finite.of_injective a ha
  letI : Fintype κ := Fintype.ofFinite κ
  let b := Module.Basis.span hli
  have hc : Fintype.card κ=5 := by
    have he : Fintype.card κ=H.rank := by
      rw [Matrix.rank_eq_finrank_span_cols,← hsp]
      exact (Module.finrank_eq_card_basis b).symm
    exact he.trans hr
  let e : Fin 5 ≃ κ := (finCongr hc.symm).trans (Fintype.equivFin κ).symm
  have ht : Submodule.span F2 (Set.range (H.col ∘ a))=⊤ := by
    apply Submodule.eq_of_le_of_finrank_eq le_top
    rw [Module.finrank_eq_card_basis b,hc]
    simp
  let b0 := (b.reindex e.symm).map (LinearEquiv.ofTop _ ht)
  let i0 : Fin 5 → Fin 13 := fun d => a (e d)
  have hi : Function.Injective i0 := ha.comp e.injective
  have hb : ∀ d, b0 d=H.col (i0 d) := by
    intro d
    simp only [b0,Module.Basis.map_apply,LinearEquiv.ofTop_apply,Module.Basis.reindex_apply,
      b,Module.Basis.coe_span_apply,i0,Function.comp_apply,Equiv.symm_symm]
  obtain ⟨p,hp⟩ := HankelColumnBasis.sorting_permutation i0
  let indices := i0 ∘ p
  have hindices : StrictMono indices := by
    intro i j hij
    have hle : indices i ≤ indices j := hp i j hij
    have hne : indices i≠indices j := fun h => (ne_of_lt hij) (p.injective (hi h))
    exact lt_of_le_of_ne hle hne
  refine ⟨indices,hindices,b0.reindex p.symm,?_⟩
  intro d
  simpa only [Module.Basis.reindex_apply,Equiv.symm_symm,indices,Function.comp_apply] using hb (p d)

/-- Normalize a full-rank parity check by its actual sorted column basis.
This reselects factors while keeping D and X fixed, even when D has smaller rank. -/
theorem systematic_factorization
    (D : Matrix (Fin 25) (Fin 13) F2) (X : Matrix (Fin 13) (Fin 8) F2)
    (hX : X.rank=8) (hDX : D*X=0) :
    ∃ indices : Fin 5 → Fin 13, ∃ B : Matrix (Fin 25) (Fin 5) F2,
      ∃ Z : Matrix (Fin 5) (Fin 13) F2,
      StrictMono indices ∧ D=B*Z ∧ Z.rank=5 ∧ Z.mulVecLin.ker=X.mulVecLin.range ∧ Z*X=0 ∧
      (∀ r d, B r d=D r (indices d)) ∧
      (∀ j d, Z j (indices d)=if j=d then 1 else 0) := by
  classical
  obtain ⟨A,H,hfac,hH,hker,hHX⟩ := output_syndrome_factorization D X hX hDX
  obtain ⟨indices,hi,b,hb⟩ := sorted_column_basis H hH
  let z := b.equivFun.toLinearMap.comp H.mulVecLin
  let a := A.mulVecLin.comp b.equivFun.symm.toLinearMap
  let B := LinearMap.toMatrix' a
  let Z := LinearMap.toMatrix' z
  have hB : B.mulVecLin=a := Matrix.toLin'_toMatrix' a
  have hZ : Z.mulVecLin=z := Matrix.toLin'_toMatrix' z
  have hkerZ : Z.mulVecLin.ker=X.mulVecLin.range := by
    rw [hZ,LinearMap.ker_comp_of_ker_eq_bot _ b.equivFun.ker,hker]
  have hproduct : D=B*Z := by
    apply Matrix.toLin'.injective
    change D.mulVecLin=(B*Z).mulVecLin
    rw [Matrix.mulVecLin_mul,hB,hZ,hfac,Matrix.mulVecLin_mul]
    apply LinearMap.ext
    intro t
    apply funext
    intro r
    change A.mulVecLin (H.mulVecLin t) r=
      A.mulVecLin (b.equivFun.symm (b.equivFun (H.mulVecLin t))) r
    rw [b.equivFun.symm_apply_apply]
  have hunit : ∀ j d, Z j (indices d)=if j=d then 1 else 0 := by
    intro j d
    change b.equivFun (H.mulVecLin (Pi.single (indices d) 1)) j=if j=d then 1 else 0
    have he : H.mulVecLin (Pi.single (indices d) 1)=H.col (indices d) :=
      Matrix.mulVec_single_one H (indices d)
    rw [he,← hb d,b.equivFun_self]
    simp only [eq_comm]
  refine ⟨indices,B,Z,hi,hproduct,?_,hkerZ,?_,?_,hunit⟩
  · have hl := Matrix.rank_submatrix_le Z id indices
    have hminor : Z.submatrix id indices=(1 : Matrix (Fin 5) (Fin 5) F2) := by
      ext j d
      exact hunit j d
    rw [hminor,Matrix.rank_one,Fintype.card_fin] at hl
    have hu := Matrix.rank_le_height Z
    omega
  · apply Matrix.toLin'.injective
    change (Z*X).mulVecLin=(0 : Matrix _ _ F2).mulVecLin
    rw [Matrix.mulVecLin_mul,Matrix.mulVecLin_zero]
    apply LinearMap.range_le_ker_iff.mp
    rw [hkerZ]
  · intro r d
    have hm := congrFun (congrFun hproduct r) (indices d)
    rw [Matrix.mul_apply] at hm
    simpa only [hunit,mul_ite,mul_one,mul_zero,Finset.sum_ite_eq',Finset.mem_univ,ite_true] using hm.symm

#print axioms sorted_column_basis
#print axioms systematic_factorization
end
end TanukiP62.HankelOutputParity
