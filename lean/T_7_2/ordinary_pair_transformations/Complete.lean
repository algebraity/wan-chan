import T_7_2.ordinary_pair_transformations.Ranks
import T_7_2.ordinary_pair_transformations.MaskArithmetic
import Mathlib.Logic.Relation

namespace TanukiT72.PairTransformations
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

inductive ConstructionStep : List Term → List Term → Prop
  | perm {ts us : List Term} (h : ts.Perm us) : ConstructionStep ts us
  | replace (front old new back : List Term) (h : Equivalent old new) :
      ConstructionStep (front ++ old ++ back) (front ++ new ++ back)

def ConstructionChain := Relation.ReflTransGen ConstructionStep

theorem step_preserves {ts us : List Term} (h : ConstructionStep ts us) : Equivalent ts us := by
  cases h with
  | perm hp => exact permutation_preserves hp
  | replace front old new back he => exact replacement_preserves front old new back he

theorem finite_sequence_preserves {ts us : List Term} (h : ConstructionChain ts us) :
    Equivalent ts us := by
  induction h with
  | refl => exact equivalent_refl _
  | tail _ hm ih => exact equivalent_trans ih (step_preserves hm)

theorem construction_preserves_coefficients {ts us : List Term}
    (ht : Exact ts) (hc : ConstructionChain ts us) :
    coefficientExact (firstFamily us) (secondFamily us) (outputFamily us) :=
  (exact_iff_coefficients us).mp (exact_of_equivalent ht (finite_sequence_preserves hc))

theorem construction_preserves_genuine_quotient {ts us : List Term}
    (ht : Exact ts) (hc : ConstructionChain ts us) :
    ∀ a b : Vec, reconstructed (firstFamily us) (secondFamily us) (outputFamily us) a b =
      coordinates (fromCoordinates a * fromCoordinates b) :=
  (exact_iff_genuine_quotient us).mp (exact_of_equivalent ht (finite_sequence_preserves hc))

theorem zero_fixed_group (slot : Slot) (ps : List (Vec × Vec)) :
    Equivalent (fixedGroup slot 0 ps) [] := by
  intro i j k
  fin_cases slot
  · change coefficientSum (fixedGroup 0 (0 : Vec) ps) i j k = coefficientSum [] i j k
    rw [fixed_first_coefficient]
    simp [coefficientSum]
  · change coefficientSum (fixedGroup 1 (0 : Vec) ps) i j k = coefficientSum [] i j k
    rw [fixed_second_coefficient]
    simp [coefficientSum]
  · change coefficientSum (fixedGroup 2 (0 : Vec) ps) i j k = coefficientSum [] i j k
    rw [fixed_output_coefficient]
    simp [coefficientSum]

#print axioms finite_sequence_preserves
#print axioms construction_preserves_coefficients
#print axioms construction_preserves_genuine_quotient
#print axioms zero_fixed_group
#print axioms complete_two_term_replacements
#print axioms fixed_group_compression
end
end TanukiT72.PairTransformations
