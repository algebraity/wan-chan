import T_7_2.encoding_semantics.Complete

open scoped BigOperators
namespace TanukiT72.LinearForms
noncomputable section
set_option maxHeartbeats 0

def dotFunctional (u : Vec) : Vec →ₗ[F2] F2 where
  toFun := linearEval u
  map_add' a b := by simp [linearEval, mul_add, Finset.sum_add_distrib]
  map_smul' c a := by
    change (∑ i : Fin 7, u i * (c * a i)) = c * (∑ i : Fin 7, u i * a i)
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    ac_rfl

def quotientFunctional (u : Vec) : QuotientType →ₗ[F2] F2 :=
  (dotFunctional u).comp coordinates.toLinearMap

theorem quotient_functional_as_dot (phi : QuotientType →ₗ[F2] F2) :
    ∃ u : Vec, ∀ a : QuotientType, phi a = linearEval u (coordinates a) := by
  obtain ⟨u, hu⟩ := functional_as_dot (phi.comp fromCoordinates.toLinearMap)
  refine ⟨u, ?_⟩
  intro a
  simpa only [LinearMap.comp_apply, LinearEquiv.coe_toLinearMap,
    fromCoordinates, LinearEquiv.symm_apply_apply] using hu (coordinates a)

def ActualFormulaExact {r : Nat}
    (alpha beta : Fin r → (QuotientType →ₗ[F2] F2)) (c : Fin r → QuotientType) : Prop :=
  ∀ a b : QuotientType, (∑ s : Fin r, (alpha s a * beta s b) • c s) = a * b

theorem actual_formula_coordinates {r : Nat}
    (alpha beta : Fin r → (QuotientType →ₗ[F2] F2)) (c : Fin r → QuotientType) :
    ∃ u v : Fin r → Vec,
      (∀ s a, alpha s a = linearEval (u s) (coordinates a)) ∧
      (∀ s a, beta s a = linearEval (v s) (coordinates a)) ∧
      (ActualFormulaExact alpha beta c ↔ coefficientExact u v (fun s => coordinates (c s))) := by
  choose u hu using fun s => quotient_functional_as_dot (alpha s)
  choose v hv using fun s => quotient_functional_as_dot (beta s)
  have hm (a b : QuotientType) :
      coordinates (∑ s : Fin r, (alpha s a * beta s b) • c s) =
        reconstructed u v (fun s => coordinates (c s)) (coordinates a) (coordinates b) := by
    ext k
    simp only [map_sum, map_smul, Finset.sum_apply, Pi.smul_apply, smul_eq_mul,
      reconstructed]
    simp_rw [hu, hv]
  refine ⟨u, v, hu, hv, ?_⟩
  constructor
  · intro h
    apply coefficient_complete
    intro a b
    have hh := congrArg coordinates (h (fromCoordinates a) (fromCoordinates b))
    rw [hm, quotient_multiplication] at hh
    simpa only [fromCoordinates, LinearEquiv.apply_symm_apply] using hh
  · intro h a b
    apply coordinates.injective
    rw [hm, coefficient_sound _ _ _ h, ← quotient_multiplication]
    simp only [fromCoordinates, LinearEquiv.symm_apply_apply]

theorem exists_actual_algorithm_iff {r : Nat} :
    (∃ alpha beta : Fin r → (QuotientType →ₗ[F2] F2), ∃ c : Fin r → QuotientType,
      ActualFormulaExact alpha beta c) ↔
      (∃ u v w : Fin r → Vec, coefficientExact u v w) := by
  constructor
  · rintro ⟨alpha, beta, c, h⟩
    obtain ⟨u, v, _, _, he⟩ := actual_formula_coordinates alpha beta c
    exact ⟨u, v, _, he.mp h⟩
  · rintro ⟨u, v, w, h⟩
    refine ⟨fun s => quotientFunctional (u s), fun s => quotientFunctional (v s),
      fun s => fromCoordinates (w s), ?_⟩
    intro a b
    apply coordinates.injective
    have hm : coordinates (∑ s : Fin r,
        (quotientFunctional (u s) a * quotientFunctional (v s) b) • fromCoordinates (w s)) =
        reconstructed u v w (coordinates a) (coordinates b) := by
      ext k
      simp only [map_sum, map_smul, Finset.sum_apply, Pi.smul_apply, smul_eq_mul,
        reconstructed, quotientFunctional, LinearMap.comp_apply, LinearEquiv.coe_toLinearMap,
        dotFunctional, LinearMap.coe_mk, fromCoordinates,
        LinearEquiv.apply_symm_apply]
      rfl
    rw [hm, coefficient_sound _ _ _ h, ← quotient_multiplication]
    simp only [fromCoordinates, LinearEquiv.symm_apply_apply]

theorem actual_ordinary_bound_iff_circuit :
    (∃ r : Nat, r ≤ 17 ∧
      ∃ alpha beta : Fin r → (QuotientType →ₗ[F2] F2), ∃ c : Fin r → QuotientType,
        ActualFormulaExact alpha beta c) ↔
      (∃ u v w pairs terms states, BooleanCircuit.Circuit u v w pairs terms states) := by
  rw [← BooleanCircuit.ordinary_bound_iff_circuit]
  simp only [exists_actual_algorithm_iff]

#print axioms quotient_functional_as_dot
#print axioms actual_formula_coordinates
#print axioms exists_actual_algorithm_iff
#print axioms actual_ordinary_bound_iff_circuit
end
end TanukiT72.LinearForms
