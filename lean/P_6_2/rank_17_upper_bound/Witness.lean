import P_6_2.encoding_semantics.Polynomial

namespace TanukiP62.Upper17
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option synthInstance.maxSize 100000

def alpha : Fin 17 → VecIn :=
  ![![1, 0, 0, 0, 0, 0], ![0, 1, 0, 0, 0, 0], ![1, 1, 0, 0, 0, 0], ![0, 1, 1, 0, 0, 0], ![1, 1, 1, 0, 0, 0], ![0, 0, 1, 1, 0, 0], ![0, 0, 0, 0, 1, 0], ![0, 1, 0, 0, 1, 0], ![0, 0, 0, 1, 1, 0], ![1, 1, 0, 1, 1, 0], ![0, 0, 0, 0, 0, 1], ![1, 0, 1, 0, 0, 1], ![1, 0, 0, 1, 0, 1], ![0, 0, 0, 0, 1, 1], ![0, 1, 1, 0, 1, 1], ![0, 0, 0, 1, 1, 1], ![1, 1, 1, 1, 1, 1]]

def beta : Fin 17 → VecIn :=
  ![![1, 0, 0, 0, 0, 0], ![0, 1, 0, 0, 0, 0], ![1, 1, 0, 0, 0, 0], ![0, 1, 1, 0, 0, 0], ![1, 1, 1, 0, 0, 0], ![0, 0, 1, 1, 0, 0], ![0, 0, 0, 0, 1, 0], ![0, 1, 0, 0, 1, 0], ![0, 0, 0, 1, 1, 0], ![1, 1, 0, 1, 1, 0], ![0, 0, 0, 0, 0, 1], ![1, 0, 1, 0, 0, 1], ![1, 0, 0, 1, 0, 1], ![0, 0, 0, 0, 1, 1], ![0, 1, 1, 0, 1, 1], ![0, 0, 0, 1, 1, 1], ![1, 1, 1, 1, 1, 1]]

def gamma : Fin 17 → VecOut :=
  ![![1, 1, 0, 1, 1, 0, 1, 1, 0, 0, 0], ![0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0], ![0, 1, 1, 1, 0, 1, 0, 0, 0, 0, 0], ![0, 0, 1, 0, 1, 1, 1, 0, 0, 0, 0], ![0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 0], ![0, 0, 0, 1, 1, 0, 1, 1, 0, 0, 0], ![0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0], ![0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0], ![0, 0, 0, 0, 1, 1, 1, 0, 1, 0, 0], ![0, 0, 0, 1, 0, 1, 1, 1, 0, 0, 0], ![0, 0, 0, 1, 1, 0, 1, 1, 0, 1, 1], ![0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0], ![0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 1, 0, 1, 1, 1, 0], ![0, 0, 0, 1, 1, 1, 0, 1, 0, 0, 0], ![0, 0, 0, 0, 0, 1, 1, 1, 1, 0, 0], ![0, 0, 0, 1, 1, 1, 1, 1, 0, 0, 0]]

theorem coefficients_exact : coefficientExact alpha beta gamma := by
  unfold coefficientExact
  decide +kernel

theorem all_products (a b : VecIn) :
    reconstructed alpha beta gamma a b = fullProduct a b :=
  coefficient_sound alpha beta gamma coefficients_exact a b

theorem genuine_products (a b : VecIn) :
    outputPolynomial (reconstructed alpha beta gamma a b) =
      inputPolynomial a * inputPolynomial b :=
  (genuine_polynomial_iff alpha beta gamma).mpr coefficients_exact a b

theorem ordinary_rank_at_most_seventeen :
    ∃ (u v : Fin 17 → VecIn) (w : Fin 17 → VecOut), coefficientExact u v w :=
  ⟨alpha, beta, gamma, coefficients_exact⟩

#print axioms coefficients_exact
#print axioms all_products
#print axioms genuine_products
#print axioms ordinary_rank_at_most_seventeen
end
end TanukiP62.Upper17
