import T_6_2.all_nonzero_contraction_weights.Weights
import T_6_2.all_nonzero_contraction_packet.Evaluation
import T_6_2.all_nonzero_contraction_packet.SelectedXor
import T_6_2.monomial_slot_weights.Clauses

namespace TanukiT62.AllContractionPacket
open UnitFirstForm AllContractionWeights AllContractionEvaluation
noncomputable section
set_option maxHeartbeats 0

def slotWord (a b c : Fin 13 → Fin 64) : Fin 3 → Fin 13 → Fin 64 := ![a,b,c]

def threshold (slot : Fin 3) (m : Fin 63) : Nat :=
  if slot = 2 then (highest m).val+1 else width m

def inputs (a b c : Fin 13 → Fin 64) (slot : Fin 3) (m : Fin 63) (s : Fin 13) : List Bool :=
  selectedBits (wordBits (slotWord a b c slot s)) (inputMask m)

def flags (a b c : Fin 13 → Fin 64) (slot : Fin 3) (m : Fin 63) : Fin 13 → Bool :=
  fun s => parity (wordBits (slotWord a b c slot s)) (inputMask m)

theorem threshold_bounds : ∀ (slot : Fin 3) (m : Fin 63),
    1 ≤ threshold slot m ∧ threshold slot m ≤ 13 := by decide

theorem inputs_nonempty (a b c : Fin 13 → Fin 64) (slot : Fin 3) (m : Fin 63) (s : Fin 13) :
    inputs a b c slot m s ≠ [] :=
  selected_bits_nonempty _ _ (inputMask_nonzero m)

theorem true_card (words : Fin 13 → Fin 64) (m : Fin 63) :
    (SubsetCardinality.trueSet (fun s => parity (wordBits (words s)) (inputMask m))).card =
      Fintype.card {s : Fin 13 // linearEval (mask (words s)) (mask (inputMask m)) = 1} := by
  rw [Fintype.card_subtype]
  congr 1
  ext s
  simp only [SubsetCardinality.trueSet,Finset.mem_filter,Finset.mem_univ,true_and]
  exact parity_exact (words s) (inputMask m)

theorem all_counts (a b c : Fin 13 → Fin 64)
    (he : coefficientExact (fun s => mask (a s)) (fun s => mask (b s)) (fun s => mask (c s)))
    (slot : Fin 3) (m : Fin 63) :
    threshold slot m ≤ (SubsetCardinality.trueSet (flags a b c slot m)).card := by
  fin_cases slot
  · change width m ≤ (SubsetCardinality.trueSet (fun s => parity (wordBits (a s)) (inputMask m))).card
    rw [true_card]
    exact first_weights _ _ _ he m
  · change width m ≤ (SubsetCardinality.trueSet (fun s => parity (wordBits (b s)) (inputMask m))).card
    rw [true_card]
    exact second_weights _ _ _ he m
  · change (highest m).val+1 ≤ (SubsetCardinality.trueSet (fun s => parity (wordBits (c s)) (inputMask m))).card
    rw [true_card]
    exact output_weights _ _ _ he m

theorem all_clauses (a b c : Fin 13 → Fin 64)
    (he : coefficientExact (fun s => mask (a s)) (fun s => mask (b s)) (fun s => mask (c s)))
    (slot : Fin 3) (m : Fin 63) :
    SubsetCardinality.allSubsetClauses (flags a b c slot m) (14-threshold slot m) := by
  have hc := MonomialClauses.clauses_of_true_count (flags a b c slot m)
    (threshold slot m) (threshold_bounds slot m).2 (all_counts a b c he slot m)
  have hn : 13-threshold slot m+1 = 14-threshold slot m := by
    have hb := (threshold_bounds slot m).2
    omega
  simpa only [hn] using hc

/-- Fresh exact prefix-state extension for every slot, nonzero mask and labeled
summand. Each nonempty selection of k primary bits receives exactly k-1 states. -/
theorem packet_extension (a b c : Fin 13 → Fin 64)
    (he : coefficientExact (fun s => mask (a s)) (fun s => mask (b s)) (fun s => mask (c s))) :
    ∃ (out : Fin 3 → Fin 63 → Fin 13 → Bool)
      (aux : Fin 3 → Fin 63 → Fin 13 → List Bool),
      (∀ slot m s, SelectedXor.SelectedChain (inputs a b c slot m s) (aux slot m s) (out slot m s)) ∧
      (∀ slot m s, (aux slot m s).length+1 = (inputs a b c slot m s).length) ∧
      (∀ slot m, SubsetCardinality.allSubsetClauses (out slot m) (14-threshold slot m)) := by
  have hx : ∀ slot m s, ∃ as : List Bool,
      SelectedXor.SelectedChain (inputs a b c slot m s) as (flags a b c slot m s) ∧
        as.length+1 = (inputs a b c slot m s).length := by
    intro slot m s
    exact SelectedXor.selected_extension _ (inputs_nonempty a b c slot m s)
  choose aux haux using hx
  exact ⟨flags a b c,aux,(fun slot m s => (haux slot m s).1),
    (fun slot m s => (haux slot m s).2),all_clauses a b c he⟩

/-- Any satisfying selected-bit gate assignment has the actual field evaluations
as its final flags. Thus all positive subset clauses hold for any exact formula. -/
theorem packet_sound (a b c : Fin 13 → Fin 64)
    (he : coefficientExact (fun s => mask (a s)) (fun s => mask (b s)) (fun s => mask (c s)))
    (out : Fin 3 → Fin 63 → Fin 13 → Bool)
    (aux : Fin 3 → Fin 63 → Fin 13 → List Bool)
    (hg : ∀ slot m s, SelectedXor.SelectedChain (inputs a b c slot m s) (aux slot m s) (out slot m s)) :
    (∀ slot m s, out slot m s = true ↔
      linearEval (mask (slotWord a b c slot s)) (mask (inputMask m)) = 1) ∧
    (∀ slot m, SubsetCardinality.allSubsetClauses (out slot m) (14-threshold slot m)) := by
  have hout : out = flags a b c := by
    funext slot m s
    exact SelectedXor.selected_sound _ _ _ (hg slot m s)
  rw [hout]
  refine ⟨?_,all_clauses a b c he⟩
  intro slot m s
  exact parity_exact _ _

#print axioms true_card
#print axioms all_counts
#print axioms all_clauses
#print axioms packet_extension
#print axioms packet_sound
end
end TanukiT62.AllContractionPacket
