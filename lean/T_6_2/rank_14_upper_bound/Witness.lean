import T_6_2.encoding_semantics.Quotient

namespace TanukiT62.Upper14
open TanukiT62
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option synthInstance.maxSize 100000

-- The fourteen independently verified ordinary triples from the authenticated
-- MIT author certificate. Input masks are independent; gamma is an actual
-- output vector in the basis (1,x,x^2,x^3,x^4,x^5), with no reversal.
def alphaMasks : List Nat := [1,1,1,2,3,4,5,6,7,12,14,20,26,38]
def betaMasks : List Nat := [22,35,52,20,21,15,13,9,10,7,6,3,2,1]
def gammaMasks : List Nat := [37,59,27,14,46,36,20,12,28,8,40,16,48,32]

def factor (masks : List Nat) (s : Fin 14) (i : Fin 6) : F2 :=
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

theorem ordinary_rank_at_most_fourteen :
    ∃ u v w : Fin 14 → Vec, coefficientExact u v w :=
  ⟨_, _, _, coefficients_exact⟩

#print axioms coefficients_exact
#print axioms all_products
#print axioms quotient_products
#print axioms ordinary_rank_at_most_fourteen
end
end TanukiT62.Upper14
