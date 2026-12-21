import T_7_2.normalized_residual_support.Packet

namespace TanukiT72.ResidualSupportPacket
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def inputMonomial : Fin 6 → Fin 63 := ![0, 1, 3, 7, 15, 31]
def outputMonomial : Fin 7 → Fin 127 := ![0, 1, 3, 7, 15, 31, 63]
def inputMonomialLower : Fin 6 → Nat := ![6, 6, 5, 4, 3, 2]
def outputMonomialLower : Fin 7 → Nat := ![1, 2, 3, 4, 5, 6, 5]
def smallOutput : Fin 4 → Fin 127 := ![64, 71, 79, 95]
def smallOutputBit : Fin 4 → Fin 7 := ![0, 3, 4, 5]

theorem input_monomial_threshold : ∀ i : Fin 6,
    threshold (.first (inputMonomial i)) = inputMonomialLower i ∧
      threshold (.second (inputMonomial i)) = inputMonomialLower i := by decide +kernel
theorem output_monomial_threshold : ∀ i : Fin 7,
    threshold (.output (outputMonomial i)) = outputMonomialLower i := by decide +kernel
theorem small_output_threshold : ∀ j : Fin 4,
    threshold (.output (smallOutput j)) = 6 := by decide +kernel

theorem input_monomial_selection : ∀ (i : Fin 6) (w : Fin 128),
    ResidualEvaluation.selectedBits (fun j : Fin 6 => w.val.testBit j.val)
      ((inputMonomial i).val + 1) = [w.val.testBit i.val] := by decide +kernel
theorem output_monomial_selection : ∀ (i : Fin 7) (w : Fin 128),
    ResidualEvaluation.selectedBits (fun j : Fin 7 => w.val.testBit j.val)
      ((outputMonomial i).val + 1) = [w.val.testBit i.val] := by decide +kernel
theorem small_output_selection : ∀ (j : Fin 4) (w : Fin 128),
    ResidualEvaluation.selectedBits (fun i : Fin 7 => w.val.testBit i.val)
      ((smallOutput j).val + 1) = [w.val.testBit (smallOutputBit j).val, w.val.testBit 6] := by
  decide +kernel

def firstMonomialQueries (i : Fin 6) : Query := .first (inputMonomial i)
def secondMonomialQueries (i : Fin 6) : Query := .second (inputMonomial i)
def outputMonomialQueries (i : Fin 7) : Query := .output (outputMonomial i)
def smallOutputQueries (i : Fin 4) : Query := .output (smallOutput i)

theorem first_monomial_clauses (a b c : Fin 17 → Fin 128)
    (h : TanukiT72.coefficientExact (fun s => Masks.mask (a s))
      (fun s => Masks.mask (b s)) (fun s => Masks.mask (c s)))
    (hn : BilateralSocle.Normalized a b c) (i : Fin 6) :
    SubsetCardinality.allSubsetClauses (fun s : Fin 15 => (a s.succ.succ).val.testBit i.val)
      (15 - inputMonomialLower i + 1) := by
  have hc := all_clauses a b c h hn (.first (inputMonomial i))
  have hf : flags a b c (.first (inputMonomial i)) =
      fun s : Fin 15 => (a s.succ.succ).val.testBit i.val := by
    funext s
    change (ResidualEvaluation.selectedBits (fun j : Fin 6 =>
      (a s.succ.succ).val.testBit j.val) ((inputMonomial i).val + 1)).foldl Bool.xor false = _
    rw [input_monomial_selection]
    simp
  rw [hf] at hc
  simpa only [(input_monomial_threshold i).1] using hc

theorem second_monomial_clauses (a b c : Fin 17 → Fin 128)
    (h : TanukiT72.coefficientExact (fun s => Masks.mask (a s))
      (fun s => Masks.mask (b s)) (fun s => Masks.mask (c s)))
    (hn : BilateralSocle.Normalized a b c) (i : Fin 6) :
    SubsetCardinality.allSubsetClauses (fun s : Fin 15 => (b s.succ.succ).val.testBit i.val)
      (15 - inputMonomialLower i + 1) := by
  have hc := all_clauses a b c h hn (.second (inputMonomial i))
  have hf : flags a b c (.second (inputMonomial i)) =
      fun s : Fin 15 => (b s.succ.succ).val.testBit i.val := by
    funext s
    change (ResidualEvaluation.selectedBits (fun j : Fin 6 =>
      (b s.succ.succ).val.testBit j.val) ((inputMonomial i).val + 1)).foldl Bool.xor false = _
    rw [input_monomial_selection]
    simp
  rw [hf] at hc
  simpa only [(input_monomial_threshold i).2] using hc

theorem output_monomial_clauses (a b c : Fin 17 → Fin 128)
    (h : TanukiT72.coefficientExact (fun s => Masks.mask (a s))
      (fun s => Masks.mask (b s)) (fun s => Masks.mask (c s)))
    (hn : BilateralSocle.Normalized a b c) (i : Fin 7) :
    SubsetCardinality.allSubsetClauses (fun s : Fin 15 => (c s.succ.succ).val.testBit i.val)
      (15 - outputMonomialLower i + 1) := by
  have hc := all_clauses a b c h hn (.output (outputMonomial i))
  have hf : flags a b c (.output (outputMonomial i)) =
      fun s : Fin 15 => (c s.succ.succ).val.testBit i.val := by
    funext s
    change (ResidualEvaluation.selectedBits (fun j : Fin 7 =>
      (c s.succ.succ).val.testBit j.val) ((outputMonomial i).val + 1)).foldl Bool.xor false = _
    rw [output_monomial_selection]
    simp
  rw [hf] at hc
  simpa only [output_monomial_threshold i] using hc

theorem small_output_gate (a b c : Fin 17 → Fin 128)
    (out : Fin 4 → Fin 15 → Bool) (aux : Fin 4 → Fin 15 → List Bool)
    (h : Packet smallOutputQueries a b c out aux) :
    (∀ j s, TanukiT72.XorCNF ((c s.succ.succ).val.testBit (smallOutputBit j).val)
      ((c s.succ.succ).val.testBit 6) (out j s) = true) ∧
    (∀ j, SubsetCardinality.allSubsetClauses (out j) 10) := by
  constructor
  · intro j s
    apply (TanukiT72.xor_cnf_exact _ _ _).mpr
    have hx := SelectedXor.selected_sound _ _ _ (h.1 j s)
    simpa only [inputs, smallOutputQueries, small_output_selection, List.foldl_cons,
      Bool.false_xor, List.foldl_nil] using hx
  · intro j
    simpa only [smallOutputQueries, small_output_threshold] using h.2 j

#print axioms input_monomial_threshold
#print axioms output_monomial_threshold
#print axioms small_output_threshold
#print axioms input_monomial_selection
#print axioms output_monomial_selection
#print axioms small_output_selection
#print axioms first_monomial_clauses
#print axioms second_monomial_clauses
#print axioms output_monomial_clauses
#print axioms small_output_gate
end
end TanukiT72.ResidualSupportPacket
