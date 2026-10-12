import P_6_2.nonzero_input_contraction_weights.Tail
import P_6_2.tail_sorting.Complete

namespace TanukiP62.MonomialTail
open Binary BooleanField ThreeEvaluation
noncomputable section
set_option maxHeartbeats 0

def subsetSize (i : Fin 6) : Nat := if i = 0 ∨ i = 5 then 10 else 9

def Packet (u v : InputBits) : Prop :=
  ∀ i : Fin 6, ∀ positions : Finset (Fin 13), positions.card = subsetSize i →
    (∃ s ∈ positions, u (InputContraction.tail s) i = true) ∧
    (∃ s ∈ positions, v (InputContraction.tail s) i = true)

theorem monomial_nonzero (i : Fin 6) : (Pi.single i 1 : VecIn) ≠ 0 := by
  intro hz
  have hh := congrFun hz i
  simp at hh

theorem monomial_prefix_activity : ∀ i : Fin 6,
    8 + InputContraction.prefixActivity (Pi.single i 1) = subsetSize i := by
  unfold InputContraction.prefixActivity selected linearEval subsetSize
  decide +kernel

theorem value_true_iff (b : Bool) : value b ≠ 0 ↔ b = true := by
  cases b <;> simp [value]

theorem same_assignment_necessity (u v : InputBits) (w : OutputBits)
    (pairs : PairBits) (terms : TermBits) (states : SumStates) (ev : MiddleStates)
    (hc : Circuit u v w pairs terms states) (hp : ThreeEvaluation.Packet u v w ev) : Packet u v := by
  intro i positions hpos
  have he := circuit_sound _ _ _ _ _ _ hc
  have hu := InputContraction.decoded_selected u hp.first_selected
  have hv := InputContraction.decoded_selected v hp.second_selected
  have hz := monomial_nonzero i
  have hcard : positions.card = 8 + InputContraction.prefixActivity (Pi.single i 1) :=
    hpos.trans (monomial_prefix_activity i).symm
  constructor
  · obtain ⟨s,hs,ha⟩ := InputContraction.tail_clause _ _ _ he _ hz hu positions hcard
    refine ⟨s,hs,?_⟩
    apply (value_true_iff _).mp
    simpa only [Support.eval_single] using ha
  · obtain ⟨s,hs,ha⟩ := InputContraction.tail_clause _ _ _
      (InputContraction.swap_exact _ _ _ he) _ hz hv positions hcard
    refine ⟨s,hs,?_⟩
    apply (value_true_iff _).mp
    simpa only [Support.eval_single] using ha

#print axioms monomial_prefix_activity
#print axioms same_assignment_necessity
end
end TanukiP62.MonomialTail
