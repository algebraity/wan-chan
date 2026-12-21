import T_7_2.residual_output_contractions.Union

open scoped BigOperators
namespace TanukiT72.ResidualInputUnion
open ResidualSupportPacket
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def queryTwo (j : Fin 3) : Fin 63 := ⟨j.val, by omega⟩
def queryThree (j : Fin 7) : Fin 63 := ⟨j.val, by omega⟩
def wordTwo (word : Fin 128) : Bool := word.val.testBit 0 || word.val.testBit 1
def wordThree (word : Fin 128) : Bool :=
  word.val.testBit 0 || word.val.testBit 1 || word.val.testBit 2
def inputFlag (word : Fin 128) (q : Fin 63) : Bool :=
  ResidualEvaluation.parity (fun i : Fin 6 => word.val.testBit i.val) (q.val + 1)

theorem two_threshold_sum : (∑ j : Fin 3, threshold (.first (queryTwo j))) = 18 := by decide
theorem three_threshold_sum : (∑ j : Fin 7, threshold (.first (queryThree j))) = 41 := by decide

theorem pointwise_two : ∀ word : Fin 128,
    (∑ j : Fin 3, if inputFlag word (queryTwo j) = true then 1 else 0) =
      2 * (if wordTwo word = true then 1 else 0) := by decide
theorem pointwise_three : ∀ word : Fin 128,
    (∑ j : Fin 7, if inputFlag word (queryThree j) = true then 1 else 0) =
      4 * (if wordThree word = true then 1 else 0) := by decide

theorem input_count_sum {n : Nat} (queries : Fin n → Fin 63)
    (union : Fin 128 → Bool) (factor : Nat)
    (hp : ∀ word : Fin 128,
      (∑ j : Fin n, if inputFlag word (queries j) = true then 1 else 0) =
        factor * (if union word = true then 1 else 0))
    (words : Fin 17 → Fin 128) :
    (∑ j : Fin n, (SubsetCardinality.trueSet
      (fun s : Fin 15 => inputFlag (words s.succ.succ) (queries j))).card) =
      factor * (SubsetCardinality.trueSet (fun s : Fin 15 => union (words s.succ.succ))).card := by
  simp_rw [ResidualOutputUnion.true_card_sum]
  rw [Finset.sum_comm]
  simp_rw [hp]
  rw [Finset.mul_sum]

theorem union_counts_of_support (words : Fin 17 → Fin 128)
    (hc : ∀ q : Fin 63, threshold (.first q) ≤
      (SubsetCardinality.trueSet (fun s : Fin 15 => inputFlag (words s.succ.succ) q)).card) :
    9 ≤ (SubsetCardinality.trueSet (fun s : Fin 15 => wordTwo (words s.succ.succ))).card ∧
    11 ≤ (SubsetCardinality.trueSet (fun s : Fin 15 => wordThree (words s.succ.succ))).card := by
  have h2 := Finset.sum_le_sum
    (fun j (_ : j ∈ (Finset.univ : Finset (Fin 3))) => hc (queryTwo j))
  have h3 := Finset.sum_le_sum
    (fun j (_ : j ∈ (Finset.univ : Finset (Fin 7))) => hc (queryThree j))
  rw [two_threshold_sum, input_count_sum queryTwo wordTwo 2 pointwise_two] at h2
  rw [three_threshold_sum, input_count_sum queryThree wordThree 4 pointwise_three] at h3
  constructor <;> omega

theorem normalized_input_union_counts (a b c : Fin 17 → Fin 128)
    (he : coefficientExact (fun s => Masks.mask (a s))
      (fun s => Masks.mask (b s)) (fun s => Masks.mask (c s)))
    (hn : BilateralSocle.Normalized a b c) :
    (9 ≤ (SubsetCardinality.trueSet (fun s : Fin 15 => wordTwo (a s.succ.succ))).card ∧
     11 ≤ (SubsetCardinality.trueSet (fun s : Fin 15 => wordThree (a s.succ.succ))).card) ∧
    (9 ≤ (SubsetCardinality.trueSet (fun s : Fin 15 => wordTwo (b s.succ.succ))).card ∧
     11 ≤ (SubsetCardinality.trueSet (fun s : Fin 15 => wordThree (b s.succ.succ))).card) := by
  constructor
  · apply union_counts_of_support a
    intro q
    exact all_counts a b c he hn (.first q)
  · apply union_counts_of_support b
    intro q
    exact all_counts a b c he hn (.second q)

def FamilyClauses (words : Fin 17 → Fin 128) : Prop :=
  SubsetCardinality.allSubsetClauses (fun s : Fin 15 => wordTwo (words s.succ.succ)) 7 ∧
  SubsetCardinality.allSubsetClauses (fun s : Fin 15 => wordThree (words s.succ.succ)) 5
def InputUnionClauses (a b : Fin 17 → Fin 128) : Prop := FamilyClauses a ∧ FamilyClauses b

theorem input_union_clauses_of_normalized (a b c : Fin 17 → Fin 128)
    (he : coefficientExact (fun s => Masks.mask (a s))
      (fun s => Masks.mask (b s)) (fun s => Masks.mask (c s)))
    (hn : BilateralSocle.Normalized a b c) : InputUnionClauses a b := by
  obtain ⟨ha,hb⟩ := normalized_input_union_counts a b c he hn
  constructor
  · exact ⟨(SubsetCardinality.clauses_iff_true_card _ (show 9 ≤ 15 by decide)).mpr ha.1,
      (SubsetCardinality.clauses_iff_true_card _ (show 11 ≤ 15 by decide)).mpr ha.2⟩
  · exact ⟨(SubsetCardinality.clauses_iff_true_card _ (show 9 ≤ 15 by decide)).mpr hb.1,
      (SubsetCardinality.clauses_iff_true_card _ (show 11 ≤ 15 by decide)).mpr hb.2⟩

theorem input_union_clause_count : 2 * (Nat.choose 15 7 + Nat.choose 15 5) = 18876 := by decide
theorem input_union_literal_count : 2 * (Nat.choose 15 7 * 14 + Nat.choose 15 5 * 15) = 270270 := by decide

#print axioms two_threshold_sum
#print axioms three_threshold_sum
#print axioms pointwise_two
#print axioms pointwise_three
#print axioms normalized_input_union_counts
#print axioms input_union_clauses_of_normalized
#print axioms input_union_clause_count
#print axioms input_union_literal_count
end
end TanukiT72.ResidualInputUnion
