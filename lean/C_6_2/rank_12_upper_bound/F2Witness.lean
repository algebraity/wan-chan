import C_6_2.encoding_semantics.Quotient

open scoped BigOperators

namespace TanukiC62.Rank12F2

noncomputable section

set_option maxHeartbeats 0
set_option maxRecDepth 100000

def alphaMasks : List Nat := [63, 42, 21, 45, 54, 27, 10, 40, 34, 39, 30, 57]
def betaMasks : List Nat := [63, 42, 21, 45, 54, 27, 10, 40, 34, 39, 30, 57]
def gammaMasks : List Nat := [42, 63, 63, 39, 57, 30, 54, 45, 27, 54, 45, 27]

def factor (masks : List Nat) (s : Fin 12) (i : Fin 6) : F2 :=
  if (masks[s.val]?.getD 0).testBit i.val then 1 else 0

/-- All 216 actual ZMod 2 tensor equations, checked by the Lean kernel. -/
theorem coefficients_exact :
    coefficientExact (factor alphaMasks) (factor betaMasks) (factor gammaMasks) := by
  unfold coefficientExact
  decide

/-- These twelve scalar products multiply every coefficient-vector input. -/
theorem all_products (a b : Vec) :
    reconstructed (factor alphaMasks) (factor betaMasks) (factor gammaMasks) a b =
      convolution a b :=
  coefficient_sound _ _ _ coefficients_exact a b

/-- They multiply the genuine polynomial quotient, in its monomial basis. -/
theorem quotient_products (a b : Vec) :
    reconstructed (factor alphaMasks) (factor betaMasks) (factor gammaMasks) a b =
      coordinates (fromCoordinates a * fromCoordinates b) :=
  (all_products a b).trans (quotient_multiplication a b).symm

#print axioms coefficients_exact
#print axioms quotient_products

end

end TanukiC62.Rank12F2
