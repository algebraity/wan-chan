import P_6_2.final_code_cover_composition.Complete
import P_6_2.encoding_semantics.ZeroPadding
import P_6_2.rank_17_upper_bound.Witness

namespace TanukiP62.RankSeventeenCertification
noncomputable section
set_option maxHeartbeats 0

/-- This premise remains explicit until the complete concrete finite
certificate is assembled. No axiom asserts its existence. -/
theorem no_sixteen (a : FinalCodeCover.Certificate) :
    ¬∃ (u v : Fin 16 → VecIn) (w : Fin 16 → VecOut), coefficientExact u v w := by
  rintro ⟨u,v,w,he⟩
  exact FinalCodeCover.no_ordinary_bound a
    ⟨16,le_rfl,u,v,w,(genuine_polynomial_iff u v w).mpr he⟩

/-- Zero-padding covers every arbitrary ordinary length below seventeen. -/
theorem ordinary_coefficient_lower (a : FinalCodeCover.Certificate) {r : Nat}
    (u v : Fin r → VecIn) (w : Fin r → VecOut) (he : coefficientExact u v w) : 17≤r := by
  by_contra hsmall
  have hr : r≤16 := by omega
  obtain ⟨u',v',w',he'⟩ := ZeroPadding.extend_sixteen u v w he hr
  exact no_sixteen a ⟨u',v',w',he'⟩

theorem ordinary_full_polynomial_lower (a : FinalCodeCover.Certificate) {r : Nat}
    (u v : Fin r → VecIn) (w : Fin r → VecOut)
    (he : ∀ x y : VecIn, outputPolynomial (reconstructed u v w x y)=
      inputPolynomial x * inputPolynomial y) : 17≤r :=
  ordinary_coefficient_lower a u v w ((genuine_polynomial_iff u v w).mp he)

theorem exact_ordinary_seventeen (a : FinalCodeCover.Certificate) :
    (∃ (u v : Fin 17 → VecIn) (w : Fin 17 → VecOut), coefficientExact u v w) ∧
    (∀ r : Nat, ∀ (u v : Fin r → VecIn) (w : Fin r → VecOut),
      coefficientExact u v w → 17≤r) :=
  ⟨Upper17.ordinary_rank_at_most_seventeen,
    fun _ u v w he => ordinary_coefficient_lower a u v w he⟩

theorem exact_full_polynomial_seventeen (a : FinalCodeCover.Certificate) :
    (∃ (u v : Fin 17 → VecIn) (w : Fin 17 → VecOut),
      ∀ x y : VecIn, outputPolynomial (reconstructed u v w x y)=
        inputPolynomial x * inputPolynomial y) ∧
    (∀ r : Nat, ∀ (u v : Fin r → VecIn) (w : Fin r → VecOut),
      (∀ x y : VecIn, outputPolynomial (reconstructed u v w x y)=
        inputPolynomial x * inputPolynomial y) → 17≤r) :=
  ⟨⟨Upper17.alpha,Upper17.beta,Upper17.gamma,Upper17.genuine_products⟩,
    fun _ u v w he => ordinary_full_polynomial_lower a u v w he⟩

#print axioms no_sixteen
#print axioms ordinary_coefficient_lower
#print axioms ordinary_full_polynomial_lower
#print axioms exact_ordinary_seventeen
#print axioms exact_full_polynomial_seventeen
end
end TanukiP62.RankSeventeenCertification
