import P_6_2.complete_prefix_conditional_output_support.Scope

open scoped BigOperators
namespace TanukiP62.CompletePrefixConditional
open ThreeEvaluation OutputQuotientSupport Binary BooleanField
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

abbrev PrefixStates := AllPrefixConditionalOutput.PrefixStates
def expected (i : Fin 2040) (a : Fin 3) : Bool :=
  if bitNat (record i).prefixEvaluationWord a.val=0 then false else true

theorem expected_value (i : Fin 2040) (a : Fin 3) : value (expected i a)=coefficients i a := by
  have hn : bitNat (record i).prefixEvaluationWord a.val=0 ∨ bitNat (record i).prefixEvaluationWord a.val=1 := by
    unfold bitNat
    have h := Nat.mod_lt ((record i).prefixEvaluationWord/2^a.val) (by decide : 0<2)
    omega
  rcases hn with h0|h1
  · simp [expected,coefficients,AllPrefixConditionalOutput.prefixCoefficients,h0,value]
  · simp [expected,coefficients,AllPrefixConditionalOutput.prefixCoefficients,h1,value]

def guardLiteral (w : OutputBits) (ps : PrefixStates) (i : Fin 2040) (a : Fin 3) : Bool :=
  if expected i a then !AllPrefixConditionalOutput.prefixAtom w ps a (label i)
  else AllPrefixConditionalOutput.prefixAtom w ps a (label i)

theorem false_guard_condition (w : OutputBits) (ps : PrefixStates)
    (hd : AllPrefixConditionalOutput.PrefixDAG w ps) (i : Fin 2040)
    (hg : ¬ ∃ a : Fin 3,guardLiteral w ps i a=true) :
    correction (label i) (AlternatingMiddleOutput.actualOutputs w)=coefficients i := by
  funext a
  have hv := AllPrefixConditionalOutput.prefix_atom_value w ps hd a (label i)
  change value (AllPrefixConditionalOutput.prefixAtom w ps a (label i))=
    correction (label i) (AlternatingMiddleOutput.actualOutputs w) a at hv
  rw [← hv,← expected_value]
  have hb : AllPrefixConditionalOutput.prefixAtom w ps a (label i)=expected i a := by
    cases hp : AllPrefixConditionalOutput.prefixAtom w ps a (label i) <;>
      cases he : expected i a
    · rfl
    · exact False.elim (hg ⟨a,by simp [guardLiteral,hp,he]⟩)
    · exact False.elim (hg ⟨a,by simp [guardLiteral,hp,he]⟩)
    · rfl
  rw [hb]

def CardinalClauses (w : OutputBits) (qs : OutputQuotientSupport.States) (ps : PrefixStates) : Prop :=
  ∀ i : Fin 2040,∀ positions : Finset (Fin 13),positions.card=14-(record i).lower →
    (∃ a : Fin 3,guardLiteral w ps i a=true) ∨ ∃ s ∈ positions,atom w qs s (label i)=true

structure Packet (w : OutputBits) (qs : OutputQuotientSupport.States) (ps : PrefixStates) : Prop where
  prefix_gates : AllPrefixConditionalOutput.PrefixDAG w ps
  cardinal : CardinalClauses w qs ps

theorem cardinal_necessity (u v : InputBits) (w : OutputBits) (pairs : PairBits)
    (terms : TermBits) (oldStates : SumStates) (ev : MiddleStates)
    (hc : Circuit u v w pairs terms oldStates) (hp : ThreeEvaluation.Packet u v w ev)
    (qs : OutputQuotientSupport.States) (hd : DAG w qs)
    (ps : PrefixStates) (hps : AllPrefixConditionalOutput.PrefixDAG w ps) : CardinalClauses w qs ps := by
  intro i positions hpos
  by_cases hguard : ∃ a : Fin 3,guardLiteral w ps i a=true
  · exact Or.inl hguard
  · right
    have hv := false_guard_condition w ps hps i hguard
    have ht := all_certificates i
    have hr := conditional_tail_support i ht.1 ht.2.1 _ _ _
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
      rw [← dag_sound w qs hd s (label i)]
      cases hb : atom w qs s (label i) with
      | false => rfl
      | true => exact False.elim (hn s hmem hb)
    have hb := Finset.card_le_card (Finset.subset_univ
      ((activeTail (label i) (AlternatingMiddleOutput.actualOutputs w)) ∪ positions))
    rw [Finset.card_union_of_disjoint hdis,Finset.card_univ,Fintype.card_fin,hpos] at hb
    obtain ⟨hq,hw,hqpos,hqmax,hge,hle⟩ := ht.2.2
    change (record i).lower≤(activeTail (label i) (AlternatingMiddleOutput.actualOutputs w)).card at hr
    omega

/-- Previously allocated prefix DAG states can be reused without changing
one old Boolean value. The full scopes add zero variables in that case. -/
theorem same_assignment_necessity (u v : InputBits) (w : OutputBits) (pairs : PairBits)
    (terms : TermBits) (oldStates : SumStates) (ev : MiddleStates)
    (hc : Circuit u v w pairs terms oldStates) (hp : ThreeEvaluation.Packet u v w ev)
    (qs : OutputQuotientSupport.States) (hd : DAG w qs)
    (ps : PrefixStates) (hps : AllPrefixConditionalOutput.PrefixDAG w ps) : Packet w qs ps :=
  ⟨hps,cardinal_necessity u v w pairs terms oldStates ev hc hp qs hd ps hps⟩

theorem same_assignment_extension (u v : InputBits) (w : OutputBits) (pairs : PairBits)
    (terms : TermBits) (oldStates : SumStates) (ev : MiddleStates)
    (hc : Circuit u v w pairs terms oldStates) (hp : ThreeEvaluation.Packet u v w ev)
    (qs : OutputQuotientSupport.States) (hd : DAG w qs) :
    Packet w qs (AllPrefixConditionalOutput.canonical w) :=
  same_assignment_necessity u v w pairs terms oldStates ev hc hp qs hd _
    (AllPrefixConditionalOutput.prefix_dag_extension w)

/-- Traverse the literal array once instead of repeatedly indexing its
kernel list representation while computing a 2040-term sum. -/
theorem record_list : List.ofFn record=minorArray.toList := by
  apply List.ext_getElem
  · simp only [List.length_ofFn,Array.length_toList,minorArray_size]
  · intro i hi hj
    simp only [List.getElem_ofFn]
    rfl

theorem record_sum (f : RawAdjustedMinor → Nat) :
    (∑ i : Fin 2040,f (record i))=(minorArray.toList.map f).sum := by
  rw [← List.sum_ofFn]
  change (List.ofFn (f ∘ record)).sum=_
  rw [← List.map_ofFn,record_list]

theorem packet_counts :
    (∑ i : Fin 2040,Nat.choose 13 (14-(record i).lower))=1925703 ∧
    (∑ i : Fin 2040,Nat.choose 13 (14-(record i).lower)*(17-(record i).lower))=21853143 ∧
    741*4+1925703=1928667 ∧ 741*4*3+21853143=21862035 := by
  rw [record_sum (fun r => Nat.choose 13 (14-r.lower)),
    record_sum (fun r => Nat.choose 13 (14-r.lower)*(17-r.lower))]
  decide +kernel

#print axioms expected_value
#print axioms false_guard_condition
#print axioms cardinal_necessity
#print axioms same_assignment_necessity
#print axioms same_assignment_extension
#print axioms packet_counts
end
end TanukiP62.CompletePrefixConditional
