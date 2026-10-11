import P_6_3.encoding_semantics.Polynomial

open scoped BigOperators
namespace TanukiP63.LinearForms
noncomputable section

theorem functional_as_dot (phi : VecIn →ₗ[F3] F3) :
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

theorem output_functional_as_dot (phi : VecOut →ₗ[F3] F3) :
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

/-- Every actualF3 scalar has a unique Fin3 representative, independently in
every coordinate. No output-vector enumeration or binary-value convention. -/
def scalarEquiv : Fin 3 ≃+* F3 := ZMod.finEquiv 3

theorem scalarEquiv_apply : ∀ d : Fin 3, scalarEquiv d=(d.val : F3) := by decide

theorem scalar_complete (x : F3) : ∃ d : Fin 3, (d.val : F3)=x := by
  refine ⟨scalarEquiv.symm x,?_⟩
  rw [← scalarEquiv_apply]
  exact scalarEquiv.apply_symm_apply x

theorem scalar_unique (a b : Fin 3) : (a.val : F3)=(b.val : F3) ↔ a=b := by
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
end TanukiP63.LinearForms
