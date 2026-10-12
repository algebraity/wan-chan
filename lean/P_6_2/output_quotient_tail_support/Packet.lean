import P_6_2.output_quotient_tail_support.FiniteComplete
import P_6_2.output_quotient_tail_support.Metadata
import P_6_2.output_quotient_tail_support.DAG

namespace TanukiP62.OutputQuotientSupport
open ThreeEvaluation Binary BooleanField AlternatingMiddleOutput
noncomputable section
set_option maxHeartbeats 0

def CardinalClauses (w : OutputBits) (states : States) : Prop :=
  ∀ a : Fin 255, ∀ positions : Finset (Fin 13), positions.card = 14-(bound a).lower →
    ∃ s ∈ positions, atom w states s a = true

structure Packet (w : OutputBits) (states : States) : Prop where
  evaluation_gates : DAG w states
  cardinal_clauses : CardinalClauses w states

theorem cardinal_necessity (u v : InputBits) (w : OutputBits)
    (pairs : PairBits) (terms : TermBits) (oldStates : SumStates) (ev : MiddleStates)
    (hc : Circuit u v w pairs terms oldStates) (hp : ThreeEvaluation.Packet u v w ev)
    (states : States) (hd : DAG w states) : CardinalClauses w states := by
  intro a positions hpos
  by_contra hn
  push Not at hn
  have hr := all_tail_support a _ _ _ (circuit_sound _ _ _ _ _ _ hc)
    (AlternatingMiddleOutput.packet_evaluations _ _ _ _ hp)
  change (bound a).lower ≤ (activeTail a (actualOutputs w)).card at hr
  have hd' : Disjoint (activeTail a (actualOutputs w)) positions := by
    apply Finset.disjoint_left.mpr
    intro s hs hmem
    have hactive : outputEvaluation a (actualOutputs w (InputContraction.tail s)) ≠ 0 := by
      simpa [activeTail] using hs
    apply hactive
    rw [← dag_sound w states hd s a]
    cases hb : atom w states s a with
    | false => simp [value]
    | true => exact False.elim (hn s hmem hb)
  have hb := Finset.card_le_card (Finset.subset_univ ((activeTail a (actualOutputs w)) ∪ positions))
  rw [Finset.card_union_of_disjoint hd',Finset.card_univ,Fintype.card_fin,hpos] at hb
  have hl := (actual_record_scope a).2.2.2.2
  omega

/-- Exactly the disjoint 247-by-13 new evaluation states are added. Every old
primary and auxiliary, including prior output flags, retains its value. -/
theorem same_assignment_extension (u v : InputBits) (w : OutputBits)
    (pairs : PairBits) (terms : TermBits) (oldStates : SumStates) (ev : MiddleStates)
    (hc : Circuit u v w pairs terms oldStates) (hp : ThreeEvaluation.Packet u v w ev) :
    Packet w (actualStates w) := by
  have hd := dag_extension w
  exact ⟨hd,cardinal_necessity u v w pairs terms oldStates ev hc hp _ hd⟩

#print axioms cardinal_necessity
#print axioms same_assignment_extension
end
end TanukiP62.OutputQuotientSupport
