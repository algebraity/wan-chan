import P_6_2.tail_prefix_product_avoidance.Complete

namespace TanukiP62.NonzeroHankelColumns
open Binary BooleanField
noncomputable section
set_option maxHeartbeats 0

def positiveClause (column : Fin 25 → Bool) : Bool := (List.ofFn column).any id

theorem positive_clause_exact (column : Fin 25 → Bool) :
    positiveClause column=true ↔ ∃ r, column r=true := by
  simp only [positiveClause,List.any_eq_true,List.mem_ofFn,id_eq]
  aesop

structure Packet (B : HankelTail.FactorBits) (states : HankelTail.ChainStates) : Prop where
  quotient : ∀ s : Fin 13, positiveClause (fun r => HankelColumnBasis.quotientBit states r s)=true
  factor : ∀ d : Fin 5, positiveClause (fun r => B r d)=true

/-- Focused exclusions and the old nonzero-input clauses force the
actual quotient columns to be nonzero on the unchanged assignment. -/
theorem actual_columns_nonzero (u v : InputBits) (w : OutputBits)
    (ev : ThreeEvaluation.MiddleStates) (hp : ThreeEvaluation.Packet u v w ev)
    (hd : TailPrefixAvoidance.DirectPacket u v) :
    ∀ s : Fin 13,
      (fun r => HankelTail.D (fun t i => value (u t i)) (fun t j => value (v t j)) r s)≠0 := by
  intro s hz
  have hu := (ThreeEvaluation.nonzero_clause_exact (u (InputContraction.tail s))).mp
    (hp.first_nonzero (InputContraction.tail s))
  have hv := (ThreeEvaluation.nonzero_clause_exact (v (InputContraction.tail s))).mp
    (hp.second_nonzero (InputContraction.tail s))
  obtain ⟨a,ha,hb⟩ := TailPrefixAvoidance.rank_one_classification _ _ hu hv hz
  exact (TailPrefixAvoidance.exclusion_exact _ _ a).mp (hd s a) ⟨ha,hb⟩

/-- No variable is replaced: q1 is the old forced quotient XOR state,
and the old selector guards transfer its nonzero column to each B column. -/
theorem same_assignment_necessity (u v : InputBits) (w : OutputBits) (p : PairBits)
    (terms : TermBits) (oldStates : SumStates) (ev : ThreeEvaluation.MiddleStates)
    (hc : Circuit u v w p terms oldStates) (hp : ThreeEvaluation.Packet u v w ev)
    (B : HankelTail.FactorBits) (Z : HankelTail.CoordinateBits)
    (products : HankelTail.ProductBits) (states : HankelTail.ChainStates)
    (hh : HankelTail.Packet p B Z products states)
    (selectors : HankelColumnBasis.Selectors)
    (hsel : HankelColumnBasis.SelectorPacket B states selectors)
    (hd : TailPrefixAvoidance.DirectPacket u v) : Packet B states := by
  have hn := actual_columns_nonzero u v w ev hp hd
  have hq : ∀ s : Fin 13, ∃ r, HankelColumnBasis.quotientBit states r s=true := by
    intro s
    by_contra hall
    push Not at hall
    apply hn s
    funext r
    rw [← HankelColumnBasis.quotient_value u v w p terms oldStates hc B Z products states hh]
    cases he : HankelColumnBasis.quotientBit states r s with
    | false => rfl
    | true => exact False.elim (hall r he)
  refine ⟨?_,?_⟩
  · intro s
    exact (positive_clause_exact _).mpr (hq s)
  · obtain ⟨indices,_,hB,_⟩ := (HankelColumnBasis.selector_packet_exact B states selectors).mp hsel
    intro d
    obtain ⟨r,hr⟩ := hq (indices d)
    apply (positive_clause_exact _).mpr
    exact ⟨r,(hB r d).trans hr⟩

theorem packet_counts : 13+5=18 ∧ (13+5)*25=450 := by decide

#print axioms positive_clause_exact
#print axioms actual_columns_nonzero
#print axioms same_assignment_necessity
#print axioms packet_counts
end
end TanukiP62.NonzeroHankelColumns
