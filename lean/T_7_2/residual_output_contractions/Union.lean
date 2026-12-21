import T_7_2.normalized_residual_support.SmallOutputs
import T_7_2.rank_16_lower_bound.Averaging

open scoped BigOperators
namespace TanukiT72.ResidualOutputUnion
open ResidualSupportPacket
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def combinationMask : Fin 15 → Fin 127 :=
  ![64, 71, 8, 79, 16, 23, 88, 95, 32, 39, 104, 47, 112, 119, 56]
def oldFlag (word : Fin 128) (j : Fin 4) : Bool :=
  Bool.xor (word.val.testBit (smallOutputBit j).val) (word.val.testBit 6)
def wordUnion (word : Fin 128) : Bool :=
  oldFlag word 0 || oldFlag word 1 || oldFlag word 2 || oldFlag word 3

def combinationFlag (word : Fin 128) (j : Fin 15) : Bool :=
  ResidualEvaluation.parity (fun i : Fin 7 => word.val.testBit i.val)
    ((combinationMask j).val + 1)

theorem threshold_sum : (∑ j : Fin 15, threshold (.output (combinationMask j))) = 84 := by decide

theorem pointwise_count : ∀ word : Fin 128,
    (∑ j : Fin 15, if combinationFlag word j = true then 1 else 0) =
      8 * (if wordUnion word = true then 1 else 0) := by decide

theorem true_card_sum {n : Nat} (f : Fin n → Bool) :
    (SubsetCardinality.trueSet f).card = ∑ s : Fin n, if f s = true then 1 else 0 := by
  rw [← SubsetCardinality.true_card_subtype, InternalRank16.card_as_sum]

theorem combination_count_sum (c : Fin 17 → Fin 128) :
    (∑ j : Fin 15, (SubsetCardinality.trueSet
      (fun s : Fin 15 => combinationFlag (c s.succ.succ) j)).card) =
      8 * (SubsetCardinality.trueSet (fun s : Fin 15 => wordUnion (c s.succ.succ))).card := by
  simp_rw [true_card_sum]
  rw [Finset.sum_comm]
  simp_rw [pointwise_count]
  rw [Finset.mul_sum]

theorem union_support (a b c : Fin 17 → Fin 128)
    (he : coefficientExact (fun s => Masks.mask (a s))
      (fun s => Masks.mask (b s)) (fun s => Masks.mask (c s)))
    (hn : BilateralSocle.Normalized a b c) :
    11 ≤ (SubsetCardinality.trueSet (fun s : Fin 15 => wordUnion (c s.succ.succ))).card := by
  have hc (j : Fin 15) : threshold (.output (combinationMask j)) ≤
      (SubsetCardinality.trueSet
        (fun s : Fin 15 => combinationFlag (c s.succ.succ) j)).card :=
    all_counts a b c he hn (.output (combinationMask j))
  have hs := Finset.sum_le_sum (fun j (_ : j ∈ (Finset.univ : Finset (Fin 15))) => hc j)
  rw [threshold_sum, combination_count_sum] at hs
  omega

def flagUnion (out : Fin 4 → Fin 15 → Bool) (s : Fin 15) : Bool :=
  out 0 s || out 1 s || out 2 s || out 3 s

def UnionClauses (out : Fin 4 → Fin 15 → Bool) : Prop :=
  SubsetCardinality.allSubsetClauses (flagUnion out) 5

theorem existing_flags_exact (c : Fin 17 → Fin 128) (out : Fin 4 → Fin 15 → Bool)
    (h : SmallOutputClauses (fun j : Fin 4 => j) c out) :
    ∀ j s, out j s = oldFlag (c s.succ.succ) j := by
  intro j s
  exact (xor_cnf_exact _ _ _).mp (h.1 j s)

theorem union_clauses_of_normalized (a b c : Fin 17 → Fin 128)
    (he : coefficientExact (fun s => Masks.mask (a s))
      (fun s => Masks.mask (b s)) (fun s => Masks.mask (c s)))
    (hn : BilateralSocle.Normalized a b c) (out : Fin 4 → Fin 15 → Bool)
    (hout : SmallOutputClauses (fun j : Fin 4 => j) c out) : UnionClauses out := by
  have hf : flagUnion out = (fun s : Fin 15 => wordUnion (c s.succ.succ)) := by
    funext s
    simp only [flagUnion, wordUnion, existing_flags_exact c out hout]
  unfold UnionClauses
  rw [hf]
  exact (SubsetCardinality.clauses_iff_true_card _ (show 11 ≤ 15 by decide)).mpr
    (union_support a b c he hn)

theorem union_clause_count : Nat.choose 15 5 = 3003 := by decide
theorem union_literal_count : 3003 * 20 = 60060 := by decide

#print axioms threshold_sum
#print axioms pointwise_count
#print axioms union_support
#print axioms existing_flags_exact
#print axioms union_clauses_of_normalized
#print axioms union_clause_count
#print axioms union_literal_count
end
end TanukiT72.ResidualOutputUnion
