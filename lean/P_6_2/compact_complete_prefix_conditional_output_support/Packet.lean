import P_6_2.compact_complete_prefix_conditional_output_support.Finite

open scoped BigOperators
namespace TanukiP62.CompactPrefixConditional
open ThreeEvaluation OutputQuotientSupport Binary BooleanField
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

abbrev PrefixStates := AllPrefixConditionalOutput.PrefixStates
def expected (r : RawScope) (a : Fin 3) : Bool := if bitNat r.prefixWord a.val=0 then false else true

theorem expected_value (r : RawScope) (a : Fin 3) : value (expected r a)=values r a := by
  have hn : bitNat r.prefixWord a.val=0 ∨ bitNat r.prefixWord a.val=1 := by
    unfold bitNat
    have h := Nat.mod_lt (r.prefixWord/2^a.val) (by decide : 0<2)
    omega
  rcases hn with h0|h1
  · simp [expected,values,AllPrefixConditionalOutput.prefixCoefficients,h0,value]
  · simp [expected,values,AllPrefixConditionalOutput.prefixCoefficients,h1,value]

def guardLiteral (w : OutputBits) (ps : PrefixStates) (r : RawScope) (a : Fin 3) : Bool :=
  if specified r a then
    if expected r a then !AllPrefixConditionalOutput.prefixAtom w ps a (label r)
    else AllPrefixConditionalOutput.prefixAtom w ps a (label r)
  else false

theorem false_guard_condition (w : OutputBits) (ps : PrefixStates)
    (hd : AllPrefixConditionalOutput.PrefixDAG w ps) (r : RawScope)
    (hg : ¬ ∃ a : Fin 3,guardLiteral w ps r a=true) :
    Matches r (correction (label r) (AlternatingMiddleOutput.actualOutputs w)) := by
  intro a ha
  have hv := AllPrefixConditionalOutput.prefix_atom_value w ps hd a (label r)
  change value (AllPrefixConditionalOutput.prefixAtom w ps a (label r))=
    correction (label r) (AlternatingMiddleOutput.actualOutputs w) a at hv
  rw [← hv,← expected_value]
  have hb : AllPrefixConditionalOutput.prefixAtom w ps a (label r)=expected r a := by
    cases hp : AllPrefixConditionalOutput.prefixAtom w ps a (label r) <;> cases he : expected r a
    · rfl
    · exact False.elim (hg ⟨a,by simp [guardLiteral,ha,hp,he]⟩)
    · exact False.elim (hg ⟨a,by simp [guardLiteral,ha,hp,he]⟩)
    · rfl
  rw [hb]

def CardinalClauses (w : OutputBits) (qs : OutputQuotientSupport.States) (ps : PrefixStates) : Prop :=
  ∀ i : Fin 635,∀ positions : Finset (Fin 13),positions.card=14-(newScope i).lower →
    (∃ a : Fin 3,guardLiteral w ps (newScope i) a=true) ∨ ∃ s ∈ positions,atom w qs s (label (newScope i))=true

structure Packet (w : OutputBits) (qs : OutputQuotientSupport.States) (ps : PrefixStates) : Prop where
  prefix_gates : AllPrefixConditionalOutput.PrefixDAG w ps
  cardinal : CardinalClauses w qs ps

theorem cardinal_necessity (u v : InputBits) (w : OutputBits) (pairs : PairBits)
    (terms : TermBits) (oldStates : SumStates) (ev : MiddleStates)
    (hc : Circuit u v w pairs terms oldStates) (hp : ThreeEvaluation.Packet u v w ev)
    (qs : OutputQuotientSupport.States) (hd : DAG w qs)
    (ps : PrefixStates) (hps : AllPrefixConditionalOutput.PrefixDAG w ps) : CardinalClauses w qs ps := by
  intro i positions hpos
  by_cases hguard : ∃ a : Fin 3,guardLiteral w ps (newScope i) a=true
  · exact Or.inl hguard
  · right
    have hv := false_guard_condition w ps hps (newScope i) hguard
    have ht := all_new_certificates i
    have hr := conditional_tail_support (newScope i) ht.1 _ _ _
      (circuit_sound u v w pairs terms oldStates hc)
      (AlternatingMiddleOutput.packet_evaluations u v w ev hp) hv
    by_contra hn
    push Not at hn
    have hdis : Disjoint (activeTail (label (newScope i)) (AlternatingMiddleOutput.actualOutputs w)) positions := by
      apply Finset.disjoint_left.mpr
      intro s hs hmem
      have hactive : outputEvaluation (label (newScope i)) (AlternatingMiddleOutput.actualOutputs w (InputContraction.tail s))≠0 := by
        simpa [activeTail] using hs
      apply hactive
      rw [← dag_sound w qs hd s (label (newScope i))]
      cases hb : atom w qs s (label (newScope i)) with
      | false => rfl
      | true => exact False.elim (hn s hmem hb)
    have hb := Finset.card_le_card (Finset.subset_univ
      ((activeTail (label (newScope i)) (AlternatingMiddleOutput.actualOutputs w)) ∪ positions))
    rw [Finset.card_union_of_disjoint hdis,Finset.card_univ,Fintype.card_fin,hpos] at hb
    obtain ⟨hqpos,hqmax,hge,hle,_⟩ := ht.2.1
    change (newScope i).lower≤(activeTail (label (newScope i)) (AlternatingMiddleOutput.actualOutputs w)).card at hr
    omega

/-- No Boolean value or variable is changed. The existing three prefix
DAGs and every tail DAG state are explicit parameters. -/
theorem same_assignment_necessity (u v : InputBits) (w : OutputBits) (pairs : PairBits)
    (terms : TermBits) (oldStates : SumStates) (ev : MiddleStates)
    (hc : Circuit u v w pairs terms oldStates) (hp : ThreeEvaluation.Packet u v w ev)
    (qs : OutputQuotientSupport.States) (hd : DAG w qs)
    (ps : PrefixStates) (hps : AllPrefixConditionalOutput.PrefixDAG w ps) : Packet w qs ps :=
  ⟨hps,cardinal_necessity u v w pairs terms oldStates ev hc hp qs hd ps hps⟩

theorem new_scope_list : List.ofFn newScope=newScopeArray.toList := by
  apply List.ext_getElem
  · simp only [List.length_ofFn,Array.length_toList,newScopeArray_size]
  · intro i hi hj
    simp only [List.getElem_ofFn]
    rfl

theorem new_scope_sum (f : RawScope → Nat) :
    (∑ i : Fin 635,f (newScope i))=(newScopeArray.toList.map f).sum := by
  rw [← List.sum_ofFn]
  change (List.ofFn (f ∘ newScope)).sum=_
  rw [← List.map_ofFn,new_scope_list]

theorem packet_counts :
    (∑ i : Fin 635,Nat.choose 13 (14-(newScope i).lower))=776061 ∧
    (∑ i : Fin 635,Nat.choose 13 (14-(newScope i).lower)*(14-(newScope i).lower+arity (newScope i)))=7970820 := by
  rw [new_scope_sum (fun r => Nat.choose 13 (14-r.lower)),
    new_scope_sum (fun r => Nat.choose 13 (14-r.lower)*(14-r.lower+arity r))]
  decide +kernel

#print axioms expected_value
#print axioms false_guard_condition
#print axioms cardinal_necessity
#print axioms same_assignment_necessity
#print axioms packet_counts
end
end TanukiP62.CompactPrefixConditional
