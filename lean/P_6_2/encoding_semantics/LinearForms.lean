import P_6_2.encoding_semantics.Polynomial

open scoped BigOperators
namespace TanukiP62.LinearForms
noncomputable section

theorem functional_as_dot (phi : VecIn →ₗ[F2] F2) :
    ∃ u : VecIn, ∀ a : VecIn, phi a=linearEval u a := by
  refine ⟨fun i => phi (Pi.single i 1),?_⟩
  intro a
  have ha : a=∑ i : Fin 6,a i • (Pi.single i 1 : VecIn) := by
    ext j
    simp [Finset.sum_apply,Pi.single_apply,mul_ite]
  conv_lhs => rw [ha]
  simp only [map_sum,map_smul,linearEval,smul_eq_mul]
  apply Finset.sum_congr rfl
  intro i _
  rw [mul_comm]

theorem output_functional_as_dot (phi : VecOut →ₗ[F2] F2) :
    ∃ h : VecOut, ∀ c : VecOut, phi c=outputEval h c := by
  refine ⟨fun k => phi (Pi.single k 1),?_⟩
  intro c
  have hc : c=∑ k : Fin 11,c k • (Pi.single k 1 : VecOut) := by
    ext j
    simp [Finset.sum_apply,Pi.single_apply,mul_ite]
  conv_lhs => rw [hc]
  simp only [map_sum,map_smul,outputEval,smul_eq_mul]
  apply Finset.sum_congr rfl
  intro k _
  rw [mul_comm]

/-- Every actualF2 scalar has a unique Fin3 representative, independently in
every coordinate. No output-vector enumeration or binary-value convention. -/
def scalarEquiv : Fin 2 ≃+* F2 := ZMod.finEquiv 2

theorem scalarEquiv_apply : ∀ d : Fin 2, scalarEquiv d=(d.val : F2) := by decide

theorem scalar_complete (x : F2) : ∃ d : Fin 2, (d.val : F2)=x := by
  refine ⟨scalarEquiv.symm x,?_⟩
  rw [← scalarEquiv_apply]
  exact scalarEquiv.apply_symm_apply x

theorem scalar_unique (a b : Fin 2) : (a.val : F2)=(b.val : F2) ↔ a=b := by
  constructor
  · intro h
    apply scalarEquiv.injective
    simpa only [scalarEquiv_apply] using h
  · intro h
    rw [h]

#print axioms functional_as_dot
#print axioms output_functional_as_dot
#print axioms scalar_complete
#print axioms scalar_unique
end
end TanukiP62.LinearForms
