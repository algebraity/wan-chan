import T_6_2.monomial_slot_weights.Weights
import T_6_2.unit_first_form_normalization.Unit
import T_6_2.local_factor_restriction.SubsetCardinality

namespace TanukiT62.MonomialClauses
open UnitFirstForm
noncomputable section
set_option maxHeartbeats 0

theorem mask_bit_exact : ∀ (m : Fin 64) (i : Fin 6),
    mask m i = 1 ↔ m.val.testBit i.val = true := by decide

def bits (a : Fin 13 → Fin 64) (i : Fin 6) : Fin 13 → Bool :=
  fun s => (a s).val.testBit i.val

theorem true_card (a : Fin 13 → Fin 64) (i : Fin 6) :
    (SubsetCardinality.trueSet (bits a i)).card =
      Fintype.card {s : Fin 13 // mask (a s) i = 1} := by
  rw [Fintype.card_subtype]
  congr 1
  ext s
  simp only [SubsetCardinality.trueSet, Finset.mem_filter, Finset.mem_univ, true_and]
  exact (mask_bit_exact (a s) i).symm

theorem clauses_of_true_count (b : Fin 13 → Bool) (k : Nat)
    (hk : k ≤ 13) (h : k ≤ (SubsetCardinality.trueSet b).card) :
    SubsetCardinality.allSubsetClauses b (13-k+1) := by
  rw [SubsetCardinality.clauses_iff_false_card]
  have hp := SubsetCardinality.true_false_partition b
  omega

theorem first_clauses (a b c : Fin 13 → Fin 64)
    (h : coefficientExact (fun s => mask (a s)) (fun s => mask (b s)) (fun s => mask (c s)))
    (i : Fin 6) : SubsetCardinality.allSubsetClauses (bits a i) (13-(6-i.val)+1) := by
  apply clauses_of_true_count
  · omega
  · rw [true_card]
    exact MonomialWeights.first_slot_weights _ _ _ h i

theorem second_clauses (a b c : Fin 13 → Fin 64)
    (h : coefficientExact (fun s => mask (a s)) (fun s => mask (b s)) (fun s => mask (c s)))
    (i : Fin 6) : SubsetCardinality.allSubsetClauses (bits b i) (13-(6-i.val)+1) := by
  apply clauses_of_true_count
  · omega
  · rw [true_card]
    exact MonomialWeights.second_slot_weights _ _ _ h i

theorem output_clauses (a b c : Fin 13 → Fin 64)
    (h : coefficientExact (fun s => mask (a s)) (fun s => mask (b s)) (fun s => mask (c s)))
    (k : Fin 6) : SubsetCardinality.allSubsetClauses (bits c k) (13-(k.val+1)+1) := by
  apply clauses_of_true_count
  · have hk := k.isLt
    omega
  · rw [true_card]
    exact MonomialWeights.output_slot_weights _ _ _ h k

#print axioms mask_bit_exact
#print axioms clauses_of_true_count
#print axioms first_clauses
#print axioms second_clauses
#print axioms output_clauses
end
end TanukiT62.MonomialClauses
