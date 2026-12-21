import T_7_2.encoding_semantics.ActualForms

namespace TanukiT72.Upper18
open TanukiT72
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option synthInstance.maxSize 100000

-- The eighteen independently verified ordinary triples from the authenticated
-- MIT author certificate. Input masks are independent; gamma is an actual
-- output vector in the basis (1,x,x^2,x^3,x^4,x^5,x^6), with no reversal.
def alphaMasks : List Nat := [1, 2, 2, 3, 3, 4, 5, 8, 11, 12, 14, 26, 27, 35, 62, 72, 73, 85]
def betaMasks : List Nat := [1, 56, 58, 3, 39, 5, 4, 8, 11, 12, 14, 31, 30, 3, 2, 82, 75, 24]
def gammaMasks : List Nat := [83, 62, 94, 74, 32, 4, 116, 120, 88, 8, 104, 16, 80, 32, 96, 64, 64, 64]

def factor (masks : List Nat) (s : Fin 18) (i : Fin 7) : F2 :=
  if (masks[s.val]?.getD 0).testBit i.val then 1 else 0

theorem coefficients_exact :
    coefficientExact (factor alphaMasks) (factor betaMasks) (factor gammaMasks) := by
  unfold coefficientExact
  decide +kernel

theorem all_products (a b : Vec) :
    reconstructed (factor alphaMasks) (factor betaMasks) (factor gammaMasks) a b =
      truncatedProduct a b :=
  coefficient_sound _ _ _ coefficients_exact a b

theorem quotient_products (a b : Vec) :
    reconstructed (factor alphaMasks) (factor betaMasks) (factor gammaMasks) a b =
      coordinates (fromCoordinates a * fromCoordinates b) :=
  (all_products a b).trans (quotient_multiplication a b).symm

theorem ordinary_rank_at_most_eighteen :
    ∃ u v w : Fin 18 → Vec, coefficientExact u v w :=
  ⟨_, _, _, coefficients_exact⟩

theorem actual_ordinary_rank_at_most_eighteen :
    ∃ alpha beta : Fin 18 → (QuotientType →ₗ[F2] F2), ∃ c : Fin 18 → QuotientType,
      LinearForms.ActualFormulaExact alpha beta c :=
  LinearForms.exists_actual_algorithm_iff.mpr ordinary_rank_at_most_eighteen

#print axioms actual_ordinary_rank_at_most_eighteen
#print axioms coefficients_exact
#print axioms all_products
#print axioms quotient_products
#print axioms ordinary_rank_at_most_eighteen
end
end TanukiT72.Upper18
