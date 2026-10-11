import P_6_3.adjacent_tail_distinctness.Packet
import P_6_3.sorted_factor_classification.Bridge
import P_6_3.support_classification_capacity.ClassificationSupport

namespace TanukiP63.FactorClassCapacity.Joint
open Ternary Support FactorClassCapacity
noncomputable section
set_option maxHeartbeats 0

/-- These are capacities of actual first field rows in every normalized
nonzero exact full formula. Concrete finite support obligations are not hidden
in the Boolean extension and must separately establish this premise. -/
def NecessaryCapacities (classify : VecIn → Fin 8) : Prop :=
  ∀ (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut), coefficientExact u v w →
    (∀ s, ProjectiveNormalization.normalized (u s)) → (∀ s, u s ≠ 0) →
    ∀ c, (fiber (fun s => classify (u s)) c).card ≤ capacity c

theorem necessary_capacities_of_support
    (digits : Fin 364 → Fin 6 → Fin 3) (classes : Fin 364 → Fin 8)
    (classify : VecIn → Fin 8)
    (hclasses : ∀ i, classify (digitsRow (digits i)) = classes i)
    (hcomplete : ∀ h : VecIn, ProjectiveNormalization.normalized h → h ≠ 0 →
      ∃ i, h = digitsRow (digits i))
    (kernels : Fin 364 → Fin 5 → VecIn)
    (hkernel : ∀ (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut), coefficientExact u v w →
      ∀ i, (if (classes i).val < 4 then 13 else 12) ≤ count u (kernels i))
    (hzero : ∀ i a, linearEval (digitsRow (digits i)) (kernels i a) = 0)
    (hpairs : ∀ (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut), coefficientExact u v w →
      ∀ i j, i ≠ j → classes i = classes j → (classes i).val < 4 →
        ∃ e : Fin 4 → VecIn, 13 ≤ count u e ∧
          (∀ a, linearEval (digitsRow (digits i)) (e a) = 0) ∧
          (∀ a, linearEval (digitsRow (digits j)) (e a) = 0))
    (heval : ∀ i j, classes i = classes j → 4 ≤ (classes i).val → i = j) :
    NecessaryCapacities classify := by
  intro u v w he hn hz
  exact SupportClassCap.actual_classifier_capacities u (fun i => digitsRow (digits i))
    classes classify hclasses (fun s => hcomplete (u s) (hn s) (hz s))
    kernels (hkernel u v w he) hzero (hpairs u v w he) heval

/-- Every actual finite table link, original hyperplane bound and original
same-color pair witness is explicit. This theorem checks no numerical leaf. -/
theorem capacities_from_original_support
    (hc : SortedFactorClassification.CodeLinks)
    (hi : SortedFactorClassification.IndexInverse)
    (hl : SortedFactorClassification.LookupRecovery)
    (hn : SortedFactorClassification.NormalizedLookup)
    (hcolors : SortedFactorClassification.ClassLinks)
    (he : SortedFactorClassification.EvaluationIndexRecovery)
    (hlo : SortedFactorClassification.LowerLinks)
    (hkernel : ∀ (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut), coefficientExact u v w →
      ∀ i : Fin 364, (CompactSupportData.cover i).lower ≤ count u (CompactSupportData.kernels6 i))
    (hzero : ∀ i : Fin 364, ∀ a : Fin 5,
      linearEval (CompactSupportData.projective6 i) (CompactSupportData.kernels6 i a) = 0)
    (hpairs : ∀ (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut), coefficientExact u v w →
      ∀ i j : Fin 364, i ≠ j → SameColorSupportData.colors i = SameColorSupportData.colors j →
        SameColorSupportData.colors i < 4 → ∃ e : Fin 4 → VecIn,
          13 ≤ count u e ∧
          (∀ a, linearEval (SameColorSupportData.projective i) (e a) = 0) ∧
          (∀ a, linearEval (SameColorSupportData.projective j) (e a) = 0)) :
    NecessaryCapacities SortedFactorClassification.classify := by
  refine necessary_capacities_of_support SortedFactorClassification.digits
    SortedFactorClassification.classes SortedFactorClassification.classify
    ?_ ?_ SortedFactorClassification.kernels ?_ ?_ ?_ ?_
  · intro i
    rw [SortedFactorClassification.row_matches_digits]
    exact SortedFactorClassification.classifier_agrees hc hl i
  · intro h hh hz
    obtain ⟨i,hr⟩ := SortedFactorClassification.normalized_row_complete hn h hh hz
    exact ⟨i,hr.trans (SortedFactorClassification.row_matches_digits i).symm⟩
  · intro u v w hex
    exact SortedFactorClassification.kernel_support_transfer hlo u (hkernel u v w hex)
  · intro i a
    rw [SortedFactorClassification.row_matches_digits]
    exact SortedFactorClassification.kernel_annihilation_transfer hc hzero i a
  · intro u v w hex i j hij hcij hcolor
    obtain ⟨e,hb,hs,ht⟩ := SortedFactorClassification.same_color_pair_transfer
      hc hi hcolors u (hpairs u v w hex) i j hij hcij hcolor
    exact ⟨e,hb,by simpa only [SortedFactorClassification.row_matches_digits] using hs,
      by simpa only [SortedFactorClassification.row_matches_digits] using ht⟩
  · exact SortedFactorClassification.evaluation_classes_unique he

/-- This is exactly the emitted eight-label packet with its actual digit
table and class order. Labels are the only new Boolean variables. -/
def LabelPacket (u : InputTrits) (labels : Labels)
    (digits : Fin 364 → Fin 6 → Fin 3) (classes : Fin 364 → Fin 8) : Prop :=
  ExactlyOne labels ∧ MatchCNF u labels digits classes ∧ CapacityCNF labels

/-- Full six-packet old model. No old auxiliary is reconstructed in the
extension: all arguments here also occur unchanged in the augmented model. -/
def OldSix (pointSubsets : Fin 6 → Finset (Finset (Fin 14)))
    (endpointSubsets : Finset (Finset (Fin 14)))
    (digits : Fin 364 → Fin 6 → Fin 3)
    (u v : InputTrits) (w : OutputTrits) (pairs : PairTrits)
    (terms : TermTrits) (states : SumStates)
    (ev od : FourEvaluation.MiddleStates) (lex : Lex.ComparisonStates) : Prop :=
  Circuit u v w pairs terms states ∧ ProjectiveNormalization.Packet u v ∧
    FourEvaluation.Packet u v w ev od ∧ Lex.Packet u lex ∧
    PointCardinality.Packet u v pointSubsets ∧ EndpointTailSupport.Packet u v endpointSubsets ∧
    AdjacentTailDistinctness.Packet u digits

/-- Assign exactly the112 fresh labels by the actual classified field rows.
Every old primary, product, sum, evaluation and comparison value is retained. -/
theorem same_assignment_label_extension
    (classify : VecIn → Fin 8) (hcap : NecessaryCapacities classify)
    (digits : Fin 364 → Fin 6 → Fin 3) (classes : Fin 364 → Fin 8)
    (hclasses : ∀ i, classify (digitsRow (digits i)) = classes i)
    (pointSubsets : Fin 6 → Finset (Finset (Fin 14)))
    (endpointSubsets : Finset (Finset (Fin 14)))
    (u v : InputTrits) (w : OutputTrits) (pairs : PairTrits)
    (terms : TermTrits) (states : SumStates)
    (ev od : FourEvaluation.MiddleStates) (lex : Lex.ComparisonStates)
    (hold : OldSix pointSubsets endpointSubsets digits u v w pairs terms states ev od lex) :
    LabelPacket u (extendLabels (fun s => classify (fun i => read (u s i)))) digits classes := by
  obtain ⟨hc,hp,hf,hl,hm,he,ha⟩ := hold
  have hnormalized := ((ProjectiveNormalization.packet_exact u v
    hc.primary.1 hc.primary.2.1).mp hp).1
  have hnonzero : ∀ s, (fun i => read (u s i)) ≠ 0 := by
    intro s
    exact (FourEvaluation.nonzero_clause_exact _ (hc.primary.1 s)).mp (hf.first_nonzero s)
  have hcapacities := hcap _ _ _ (circuit_sound _ _ _ _ _ _ hc) hnormalized hnonzero
  exact ⟨extend_exactly_one _,extend_match_cnf u hc.primary.1 classify digits classes hclasses,
    extend_capacity_cnf _ hcapacities⟩

theorem joint_six_exists_iff
    (classify : VecIn → Fin 8) (hcap : NecessaryCapacities classify)
    (digits : Fin 364 → Fin 6 → Fin 3) (classes : Fin 364 → Fin 8)
    (hclasses : ∀ i, classify (digitsRow (digits i)) = classes i)
    (pointSubsets : Fin 6 → Finset (Finset (Fin 14)))
    (endpointSubsets : Finset (Finset (Fin 14))) :
    (∃ ue ve we pairs terms states ev od lex labels,
      OldSix pointSubsets endpointSubsets digits ue ve we pairs terms states ev od lex ∧
        LabelPacket ue labels digits classes) ↔
    (∃ ue ve we pairs terms states ev od lex,
      OldSix pointSubsets endpointSubsets digits ue ve we pairs terms states ev od lex) := by
  constructor
  · rintro ⟨ue,ve,we,pairs,terms,states,ev,od,lex,labels,hold,hl⟩
    exact ⟨ue,ve,we,pairs,terms,states,ev,od,lex,hold⟩
  · rintro ⟨ue,ve,we,pairs,terms,states,ev,od,lex,hold⟩
    exact ⟨ue,ve,we,pairs,terms,states,ev,od,lex,
      extendLabels (fun s => classify (fun i => read (ue s i))),hold,
      same_assignment_label_extension classify hcap digits classes hclasses
        pointSubsets endpointSubsets ue ve we pairs terms states ev od lex hold⟩

/-- Genuine arbitrary ordinary polynomial length<=14 equivalence. The
adjacent and class necessities, as well as all subset scopes, stay explicit. -/
theorem ordinary_polynomial_bound_iff_joint
    (hadj : AdjacentTailDistinctness.Necessary)
    (classify : VecIn → Fin 8) (hcap : NecessaryCapacities classify)
    (digits : Fin 364 → Fin 6 → Fin 3) (classes : Fin 364 → Fin 8)
    (hclasses : ∀ i, classify (digitsRow (digits i)) = classes i)
    (pointSubsets : Fin 6 → Finset (Finset (Fin 14)))
    (hpoint : ∀ i positions, positions ∈ pointSubsets i → positions.card = 9)
    (endpointSubsets : Finset (Finset (Fin 14)))
    (hendpoint : ∀ positions, positions ∈ endpointSubsets → positions.card = 4) :
    (∃ r : Nat, r ≤ 14 ∧ ∃ u v : Fin r → VecIn, ∃ w : Fin r → VecOut,
      ∀ a b, outputPolynomial (reconstructed u v w a b) = inputPolynomial a * inputPolynomial b) ↔
    (∃ ue ve we pairs terms states ev od lex labels,
      OldSix pointSubsets endpointSubsets digits ue ve we pairs terms states ev od lex ∧
        LabelPacket ue labels digits classes) :=
  (AdjacentTailDistinctness.ordinary_polynomial_bound_iff_joint hadj digits pointSubsets
    hpoint endpointSubsets hendpoint).trans
      (joint_six_exists_iff classify hcap digits classes hclasses pointSubsets endpointSubsets).symm

#print axioms necessary_capacities_of_support
#print axioms capacities_from_original_support
#print axioms same_assignment_label_extension
#print axioms joint_six_exists_iff
#print axioms ordinary_polynomial_bound_iff_joint
end
end TanukiP63.FactorClassCapacity.Joint
