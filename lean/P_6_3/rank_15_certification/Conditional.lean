import P_6_3.sorted_factor_classification.Bridge
import P_6_3.support_classification_capacity.ClassificationSupport
import P_6_3.four_evaluation_product_normalization.Shape
import P_6_3.encoding_semantics.ZeroPadding
import P_6_3.rank_15_upper_bound.Witness

namespace TanukiP63.RankFifteenCertification
open Support SortedFactorClassification
noncomputable section
set_option maxHeartbeats 0

/-- The finite premises below must be closed before this becomes an
unconditional tensor lower bound. No global axiom supplies this proposition. -/
def NoFourteen : Prop :=
  ¬ ∃ (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut), coefficientExact u v w

/-- Complete actual ordinary existence-to-support-to-counting implication.
All concrete finite classification, kernel and pair premises stay explicit. -/
theorem no_fourteen_from_finite_support
    (hcodes : CodeLinks) (hindex : IndexInverse) (hlookup : LookupRecovery)
    (hcomplete : NormalizedLookup) (hclasses : ClassLinks)
    (hevaluation : EvaluationIndexRecovery) (hlower : LowerLinks)
    (hzero : ∀ i : Fin 364, ∀ a : Fin 5,
      linearEval (CompactSupportData.projective6 i) (CompactSupportData.kernels6 i a) = 0)
    (hkernel : ∀ (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut), coefficientExact u v w →
      ∀ i : Fin 364, (CompactSupportData.cover i).lower ≤ count u (CompactSupportData.kernels6 i))
    (hpair : ∀ (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut), coefficientExact u v w →
      ∀ i j : Fin 364, i ≠ j → SameColorSupportData.colors i = SameColorSupportData.colors j →
        SameColorSupportData.colors i < 4 → ∃ e : Fin 4 → VecIn,
          13 ≤ count u e ∧
            (∀ a, linearEval (SameColorSupportData.projective i) (e a) = 0) ∧
            (∀ a, linearEval (SameColorSupportData.projective j) (e a) = 0)) :
    NoFourteen := by
  rintro ⟨u,v,w,he⟩
  obtain ⟨u',v',w',he',hs⟩ := FourEvaluation.shape_exists u v w he
  have hr : ∀ s, ∃ i : Fin 364, u' s = row i := by
    intro s
    exact normalized_row_complete hcomplete (u' s) (hs.2.1 s).1 (hs.2.1 s).2.2.1
  have hcap := SupportClassCap.actual_classifier_capacities u' row classes classify
    (classifier_agrees hcodes hlookup) hr kernels
    (kernel_support_transfer hlower u' (hkernel u' v' w' he'))
    (kernel_annihilation_transfer hcodes hzero)
    (same_color_pair_transfer hcodes hindex hclasses u' (hpair u' v' w' he'))
    (evaluation_classes_unique hevaluation)
  exact FactorClassCapacity.no_fourteen_classification (fun s => classify (u' s)) hcap

/-- Zero-padding covers every ordinary length below15, including0.
Independent first/second rows and arbitrary output rows are retained. -/
theorem ordinary_coefficient_lower (hn : NoFourteen) {r : Nat}
    (u v : Fin r → VecIn) (w : Fin r → VecOut) (he : coefficientExact u v w) : 15 ≤ r := by
  by_contra hsmall
  have hr : r ≤ 14 := by omega
  obtain ⟨u',v',w',he'⟩ := ZeroPadding.extend_fourteen u v w he hr
  exact hn ⟨u',v',w',he'⟩

theorem ordinary_full_polynomial_lower (hn : NoFourteen) {r : Nat}
    (u v : Fin r → VecIn) (w : Fin r → VecOut)
    (he : ∀ a b : VecIn, outputPolynomial (reconstructed u v w a b) =
      inputPolynomial a * inputPolynomial b) : 15 ≤ r :=
  ordinary_coefficient_lower hn u v w ((genuine_polynomial_iff u v w).mp he)

/-- Conditional exact-rank specification: checked explicit upper15 and all
ordinary formula lengths≥15. Until hn is closed this is not an exact-rank claim. -/
theorem exact_ordinary_fifteen (hn : NoFourteen) :
    (∃ (u v : Fin 15 → VecIn) (w : Fin 15 → VecOut), coefficientExact u v w) ∧
    (∀ r : Nat, ∀ (u v : Fin r → VecIn) (w : Fin r → VecOut),
      coefficientExact u v w → 15 ≤ r) :=
  ⟨Upper15.ordinary_rank_at_most_fifteen,fun _ u v w he => ordinary_coefficient_lower hn u v w he⟩

theorem exact_full_polynomial_fifteen (hn : NoFourteen) :
    (∃ (u v : Fin 15 → VecIn) (w : Fin 15 → VecOut),
      ∀ a b : VecIn, outputPolynomial (reconstructed u v w a b) =
        inputPolynomial a * inputPolynomial b) ∧
    (∀ r : Nat, ∀ (u v : Fin r → VecIn) (w : Fin r → VecOut),
      (∀ a b : VecIn, outputPolynomial (reconstructed u v w a b) =
        inputPolynomial a * inputPolynomial b) → 15 ≤ r) :=
  ⟨⟨Upper15.alpha,Upper15.beta,Upper15.gamma,Upper15.genuine_products⟩,
    fun _ u v w he => ordinary_full_polynomial_lower hn u v w he⟩

#print axioms no_fourteen_from_finite_support
#print axioms ordinary_coefficient_lower
#print axioms ordinary_full_polynomial_lower
#print axioms exact_ordinary_fifteen
#print axioms exact_full_polynomial_fifteen
end
end TanukiP63.RankFifteenCertification
