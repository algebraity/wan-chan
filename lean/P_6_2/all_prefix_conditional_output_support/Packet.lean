import P_6_2.all_prefix_conditional_output_support.DAG
import P_6_2.all_prefix_conditional_output_support.Finite

open scoped BigOperators
namespace TanukiP62.AllPrefixConditionalOutput
open ThreeEvaluation OutputQuotientSupport Binary BooleanField
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def guard (w : OutputBits) (ps : PrefixStates) (i : Fin 342) : Bool :=
  if (record i).prefixEvaluation=0 then prefixAtom w ps (prefixSlot i) (label i)
  else !prefixAtom w ps (prefixSlot i) (label i)

theorem false_guard_condition (w : OutputBits) (ps : PrefixStates) (hd : PrefixDAG w ps)
    (i : Fin 342) (hg : guard w ps i≠true) :
    correction (label i) (AlternatingMiddleOutput.actualOutputs w) (prefixSlot i)=required i := by
  have hv := prefix_atom_value w ps hd (prefixSlot i) (label i)
  change value (prefixAtom w ps (prefixSlot i) (label i))=
    correction (label i) (AlternatingMiddleOutput.actualOutputs w) (prefixSlot i) at hv
  have hs := (all_certificates i).2.2.2.2.1
  have h01 : (record i).prefixEvaluation=0 ∨ (record i).prefixEvaluation=1 := by omega
  rcases h01 with h0|h1
  · rw [← hv]
    cases hb : prefixAtom w ps (prefixSlot i) (label i) <;>
      simp [guard,required,h0,hb,value] at *
  · rw [← hv]
    cases hb : prefixAtom w ps (prefixSlot i) (label i) <;>
      simp [guard,required,h1,hb,value] at *

def CardinalClauses (w : OutputBits) (oldStates : OutputQuotientSupport.States) (ps : PrefixStates) : Prop :=
  ∀ i : Fin 342, ∀ positions : Finset (Fin 13), positions.card=14-(record i).lower →
    guard w ps i=true ∨ ∃ s ∈ positions, atom w oldStates s (label i)=true

structure Packet (w : OutputBits) (oldStates : OutputQuotientSupport.States) (ps : PrefixStates) : Prop where
  prefix_gates : PrefixDAG w ps
  cardinal : CardinalClauses w oldStates ps

theorem cardinal_necessity (u v : InputBits) (w : OutputBits) (pairs : PairBits)
    (terms : TermBits) (oldStates : SumStates) (ev : MiddleStates)
    (hc : Circuit u v w pairs terms oldStates) (hp : ThreeEvaluation.Packet u v w ev)
    (states : OutputQuotientSupport.States) (hd : DAG w states)
    (ps : PrefixStates) (hps : PrefixDAG w ps) : CardinalClauses w states ps := by
  intro i positions hpos
  by_cases hflag : guard w ps i=true
  · exact Or.inl hflag
  · right
    have hv := false_guard_condition w ps hps i hflag
    have ht := all_certificates i
    have hr := conditional_tail_support i ht.1 ht.2.1 ht.2.2.1 _ _ _
      (circuit_sound u v w pairs terms oldStates hc)
      (AlternatingMiddleOutput.packet_evaluations u v w ev hp) hv
    by_contra hn
    push Not at hn
    have hdis : Disjoint (activeTail (label i) (AlternatingMiddleOutput.actualOutputs w)) positions := by
      apply Finset.disjoint_left.mpr
      intro s hs hmem
      have hactive : outputEvaluation (label i) (AlternatingMiddleOutput.actualOutputs w (InputContraction.tail s))≠0 := by
        simpa [activeTail] using hs
      apply hactive
      rw [← dag_sound w states hd s (label i)]
      cases hb : atom w states s (label i) with
      | false => rfl
      | true => exact False.elim (hn s hmem hb)
    have hb := Finset.card_le_card (Finset.subset_univ
      ((activeTail (label i) (AlternatingMiddleOutput.actualOutputs w)) ∪ positions))
    rw [Finset.card_union_of_disjoint hdis,Finset.card_univ,Fintype.card_fin,hpos] at hb
    have hk := ht.2.2.2.2.2.2.2.2.1
    change (record i).lower ≤ (activeTail (label i) (AlternatingMiddleOutput.actualOutputs w)).card at hr
    omega

/-- Exactly 741 fresh prefix DAG states are assigned. All older primaries,
tail DAG states, factors, selectors, and the four short-packet states are parameters. -/
theorem same_assignment_extension (u v : InputBits) (w : OutputBits) (pairs : PairBits)
    (terms : TermBits) (oldStates : SumStates) (ev : MiddleStates)
    (hc : Circuit u v w pairs terms oldStates) (hp : ThreeEvaluation.Packet u v w ev)
    (states : OutputQuotientSupport.States) (hd : DAG w states) : Packet w states (canonical w) := by
  exact ⟨prefix_dag_extension w,
    cardinal_necessity u v w pairs terms oldStates ev hc hp states hd _ (prefix_dag_extension w)⟩

theorem packet_counts :
    (∑ i : Fin 342,Nat.choose 13 (14-(record i).lower))=244413 ∧
    (∑ i : Fin 342,Nat.choose 13 (14-(record i).lower)*(15-(record i).lower))=2388555 ∧
    3*247=741 ∧ 741*4+244413=247377 ∧ 741*4*3+2388555=2397447 := by
  decide +kernel

#print axioms false_guard_condition
#print axioms cardinal_necessity
#print axioms same_assignment_extension
#print axioms packet_counts
end
end TanukiP62.AllPrefixConditionalOutput
