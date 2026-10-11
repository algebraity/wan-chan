import C_6_2.encoding_semantics.Quotient

open scoped BigOperators

namespace TanukiC62.LinearForms

noncomputable section

/-- Every actual F2-linear input functional is a coefficient dot product. -/
theorem functional_as_dot (phi : Vec →ₗ[F2] F2) :
    ∃ u : Vec, ∀ a : Vec, phi a = linearEval u a := by
  refine ⟨fun i => phi (Pi.single i 1), ?_⟩
  intro a
  have ha : a = ∑ i : Fin 6, a i • (Pi.single i 1 : Vec) := by
    ext j
    simp [Finset.sum_apply, Pi.single_apply, ite_mul, mul_ite]
  conv_lhs => rw [ha]
  simp only [map_sum, map_smul, linearEval, smul_eq_mul]
  apply Finset.sum_congr rfl
  intro i _
  rw [mul_comm]

#print axioms functional_as_dot

end

end TanukiC62.LinearForms
