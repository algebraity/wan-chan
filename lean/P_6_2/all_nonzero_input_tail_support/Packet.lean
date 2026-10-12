import P_6_2.all_nonzero_input_tail_support.DAG
import P_6_2.monomial_input_tail_support.Complete

namespace TanukiP62.AllInputTail
open InputContraction ThreeEvaluation Binary BooleanField
noncomputable section
set_option maxHeartbeats 0

def CardinalClauses (u : InputBits) (states : States) : Prop :=
  ∀ a : Fin 63, ∀ positions : Finset (Fin 13), positions.card = 8 + prefixCount a →
    ∃ s ∈ positions, atom u states s a = true

structure Packet (u v : InputBits) (firstStates secondStates : States) : Prop where
  first_dag : DAG u firstStates
  second_dag : DAG v secondStates
  first_cardinal : CardinalClauses u firstStates
  second_cardinal : CardinalClauses v secondStates

theorem cardinal_necessity (u v : InputBits) (w : OutputBits) (states : States)
    (he : coefficientExact (actualRows u) (actualRows v) (fun s k => value (w s k)))
    (hs : ∀ h : Fin 3, ∀ i : Fin 6, u (slot h) i = encode (selected h i))
    (hd : DAG u states) : CardinalClauses u states := by
  intro a positions hpos
  have hcard : positions.card = 8 + InputContraction.prefixActivity (point a) := by
    rw [prefix_count_exact]
    exact hpos
  obtain ⟨s,hmem,hactive⟩ := InputContraction.tail_clause _ _ _ he _ (point_nonzero a)
    (decoded_selected u hs) positions hcard
  refine ⟨s,hmem,?_⟩
  apply (MonomialTail.value_true_iff _).mp
  rw [dag_sound u states hd]
  exact hactive

/-- Only the disjoint new 57-by-13 states in each family are added. Every old
primary, product, sum, evaluation and comparator value is unchanged. -/
theorem same_assignment_extension (u v : InputBits) (w : OutputBits)
    (pairs : PairBits) (terms : TermBits) (states : SumStates) (ev : MiddleStates)
    (hc : Circuit u v w pairs terms states) (hp : ThreeEvaluation.Packet u v w ev) :
    Packet u v (actualStates u) (actualStates v) := by
  have he := circuit_sound _ _ _ _ _ _ hc
  have hu := dag_extension u
  have hv := dag_extension v
  refine ⟨hu,hv,?_,?_⟩
  · exact cardinal_necessity u v w (actualStates u) he hp.first_selected hu
  · exact cardinal_necessity v u w (actualStates v) (swap_exact _ _ _ he) hp.second_selected hv

#print axioms cardinal_necessity
#print axioms same_assignment_extension
end
end TanukiP62.AllInputTail
