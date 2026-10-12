import P_6_2.output_profile_witness_tensor_obstruction.Support

namespace TanukiP62.PrefixConditionalOutput
open ThreeEvaluation OutputQuotientSupport Binary BooleanField ProfileTensorObstruction
noncomputable section
set_option maxHeartbeats 0

abbrev PrefixStates := Fin 4 → Bool
def canonical (w : OutputBits) : PrefixStates :=
  ![Bool.xor (w 0 5) (w 0 6),Bool.xor (w 0 4) (w 0 7),
    Bool.xor (Bool.xor (w 0 4) (w 0 7)) (w 0 5),
    Bool.xor (Bool.xor (w 0 4) (w 0 7)) (w 0 6)]
def flags (st : PrefixStates) : Fin 3 → Bool := ![st 0,st 2,st 3]

def Gates (w : OutputBits) (st : PrefixStates) : Prop :=
  XorCNF (w 0 5) (w 0 6) (st 0)=true ∧
  XorCNF (w 0 4) (w 0 7) (st 1)=true ∧
  XorCNF (st 1) (w 0 5) (st 2)=true ∧
  XorCNF (st 1) (w 0 6) (st 3)=true

theorem gates_forced (w : OutputBits) (st : PrefixStates) (hg : Gates w st) : st=canonical w := by
  have h0 := (xor_cnf_exact _ _ _).mp hg.1
  have h1 := (xor_cnf_exact _ _ _).mp hg.2.1
  have h2 := (xor_cnf_exact _ _ _).mp hg.2.2.1
  have h3 := (xor_cnf_exact _ _ _).mp hg.2.2.2
  rw [h1] at h2 h3
  funext j
  fin_cases j
  · exact h0
  · exact h1
  · exact h2
  · exact h3

theorem gates_extension (w : OutputBits) : Gates w (canonical w) := by
  exact ⟨(xor_cnf_exact _ _ _).mpr rfl,(xor_cnf_exact _ _ _).mpr rfl,
    (xor_cnf_exact _ _ _).mpr rfl,(xor_cnf_exact _ _ _).mpr rfl⟩

theorem prefix_covectors :
    representative (label 0)=![0,0,0,0,0,1,1,0,0,0,0] ∧
    representative (label 1)=![0,0,0,0,1,1,0,1,0,0,0] ∧
    representative (label 2)=![0,0,0,0,1,0,1,1,0,0,0] := by
  unfold representative label bitNat
  decide +kernel

theorem canonical_values (w : OutputBits) (i : Fin 3) :
    value (flags (canonical w) i)=correction (label i) (fun s k => value (w s k)) 0 := by
  fin_cases i <;>
    simp [flags,canonical,correction,outputEvaluation,prefix_covectors.1,prefix_covectors.2.1,
      prefix_covectors.2.2,outputEval,slot,Fin.sum_univ_succ,xor_is_addition] <;> ring

theorem flags_value (w : OutputBits) (st : PrefixStates) (hg : Gates w st) (i : Fin 3) :
    value (flags st i)=correction (label i) (fun s k => value (w s k)) 0 := by
  rw [gates_forced w st hg]
  exact canonical_values w i

def CardinalClauses (w : OutputBits) (oldStates : OutputQuotientSupport.States) (st : PrefixStates) : Prop :=
  ∀ i : Fin 3, ∀ positions : Finset (Fin 13), positions.card=14-minorSize i →
    flags st i=true ∨ ∃ s ∈ positions, atom w oldStates s (label i)=true

structure Packet (w : OutputBits) (oldStates : OutputQuotientSupport.States) (st : PrefixStates) : Prop where
  gates : Gates w st
  cardinal : CardinalClauses w oldStates st

theorem cardinal_necessity (u v : InputBits) (w : OutputBits) (pairs : PairBits)
    (terms : TermBits) (oldStates : SumStates) (ev : MiddleStates)
    (hc : Circuit u v w pairs terms oldStates) (hp : ThreeEvaluation.Packet u v w ev)
    (states : OutputQuotientSupport.States) (hd : DAG w states)
    (st : PrefixStates) (hg : Gates w st) : CardinalClauses w states st := by
  intro i positions hpos
  by_cases hflag : flags st i=true
  · exact Or.inl hflag
  · right
    have hz : correction (label i) (AlternatingMiddleOutput.actualOutputs w) 0=0 := by
      change correction (label i) (fun s k => value (w s k)) 0=0
      rw [← flags_value w st hg i]
      cases hb : flags st i with
      | false => rfl
      | true => exact False.elim (hflag hb)
    have hr := conditional_tail_support i _ _ _ (circuit_sound u v w pairs terms oldStates hc)
      (AlternatingMiddleOutput.packet_evaluations u v w ev hp) hz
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
    have hk : minorSize i≤13 := by unfold minorSize;split_ifs <;> omega
    change minorSize i ≤ (activeTail (label i) (AlternatingMiddleOutput.actualOutputs w)).card at hr
    omega

/-- Only four fresh XOR states are assigned; every old primary and
quotient DAG state is retained as an explicit parameter. -/
theorem same_assignment_extension (u v : InputBits) (w : OutputBits) (pairs : PairBits)
    (terms : TermBits) (oldStates : SumStates) (ev : MiddleStates)
    (hc : Circuit u v w pairs terms oldStates) (hp : ThreeEvaluation.Packet u v w ev)
    (states : OutputQuotientSupport.States) (hd : DAG w states) : Packet w states (canonical w) := by
  exact ⟨gates_extension w,cardinal_necessity u v w pairs terms oldStates ev hc hp states hd _ (gates_extension w)⟩

theorem packet_counts : Nat.choose 13 9=715 ∧ Nat.choose 13 10=286 ∧
    4*4+715+2*286=1303 ∧ 4*4*3+715*10+2*286*11=13490 := by decide

#print axioms gates_forced
#print axioms gates_extension
#print axioms prefix_covectors
#print axioms canonical_values
#print axioms flags_value
#print axioms cardinal_necessity
#print axioms same_assignment_extension
#print axioms packet_counts
end
end TanukiP62.PrefixConditionalOutput
