import P_6_2.hankel_column_basis_selection.Field
import P_6_2.hankel_rank_five_tail_factorization.Packet

namespace TanukiP62.HankelColumnBasis
open Binary ThreeEvaluation BooleanField
noncomputable section
set_option maxHeartbeats 400000

abbrev Selectors := Fin 5 → Fin 13 → Bool

/-- The existing first XOR state, rather than a fresh quotient atom. -/
def quotientBit (states : HankelTail.ChainStates) (r : Fin 25) (s : Fin 13) : Bool :=
  (states r s).headD false

theorem quotient_forced (p : PairBits) (B : HankelTail.FactorBits)
    (Z : HankelTail.CoordinateBits) (products : HankelTail.ProductBits)
    (states : HankelTail.ChainStates) (hp : HankelTail.Packet p B Z products states) :
    ∀ r s, quotientBit states r s = Bool.xor (HankelTail.firstPair p r s) (HankelTail.basePair p r s) := by
  intro r s
  have h := hp.chains r s
  change Parity.Chain (HankelTail.firstPair p r s)
    (HankelTail.basePair p r s :: _) (states r s) at h
  cases hs : states r s with
  | nil => simp only [hs,Parity.Chain] at h
  | cons q qs =>
    rw [hs] at h
    change XorCNF (HankelTail.firstPair p r s) (HankelTail.basePair p r s) q = true ∧ _ at h
    simpa only [quotientBit,hs,List.headD_cons] using (xor_cnf_exact _ _ _).mp h.1

theorem quotient_value (u v : InputBits) (w : OutputBits) (p : PairBits)
    (terms : TermBits) (oldStates : SumStates) (hc : Circuit u v w p terms oldStates)
    (B : HankelTail.FactorBits) (Z : HankelTail.CoordinateBits)
    (products : HankelTail.ProductBits) (states : HankelTail.ChainStates)
    (hp : HankelTail.Packet p B Z products states) :
    ∀ r s, value (quotientBit states r s) =
      HankelTail.D (fun s i => value (u s i)) (fun s j => value (v s j)) r s := by
  intro r s
  rw [quotient_forced p B Z products states hp,xor_is_addition]
  simp only [HankelTail.D,HankelTail.difference,HankelTail.pairProduct,
    HankelTail.firstPair,HankelTail.basePair,HankelTail.pair_values u v w p terms oldStates hc]

theorem quotient_preserved (p : PairBits) (B B' : HankelTail.FactorBits)
    (Z Z' : HankelTail.CoordinateBits) (products products' : HankelTail.ProductBits)
    (states states' : HankelTail.ChainStates)
    (h : HankelTail.Packet p B Z products states) (h' : HankelTail.Packet p B' Z' products' states') :
    ∀ r s, quotientBit states' r s = quotientBit states r s := by
  intro r s
  rw [quotient_forced p B' Z' products' states' h',quotient_forced p B Z products states h]

structure SelectorPacket (B : HankelTail.FactorBits) (states : HankelTail.ChainStates)
    (sel : Selectors) : Prop where
  positive : ∀ d, ∃ s, sel d s = true
  pair_negative : ∀ d s t, s < t → Clause2 (!(sel d s)) (!(sel d t)) = true
  guards : ∀ r d s,
    Clause3 (!(sel d s)) (!(B r d)) (quotientBit states r s) = true ∧
    Clause3 (!(sel d s)) (B r d) (!(quotientBit states r s)) = true
  ordered : ∀ d : Fin 4, ∀ s t : Fin 13, t < s →
    Clause2 (!(sel d.castSucc s)) (!(sel d.succ t)) = true

theorem negative_pair_exact : ∀ a b : Bool,
    Clause2 (!a) (!b) = true ↔ ¬(a = true ∧ b = true) := by decide

theorem guarded_equality_exact : ∀ sel b q : Bool,
    (Clause3 (!sel) (!b) q = true ∧ Clause3 (!sel) b (!q) = true) ↔
    (sel = true → b = q) := by decide

/-- Exactly one selector per factor column, actual-column equality, and
nondecreasing adjacent indices are precisely the emitted clauses. -/
theorem selector_packet_exact (B : HankelTail.FactorBits) (states : HankelTail.ChainStates)
    (sel : Selectors) :
    SelectorPacket B states sel ↔ ∃ indices : Fin 5 → Fin 13,
      (∀ d s, sel d s = true ↔ s = indices d) ∧
      (∀ r d, B r d = quotientBit states r (indices d)) ∧
      (∀ d : Fin 4, indices d.castSucc ≤ indices d.succ) := by
  constructor
  · intro h
    let indices : Fin 5 → Fin 13 := fun d => Classical.choose (h.positive d)
    have hi : ∀ d, sel d (indices d) = true := fun d => Classical.choose_spec (h.positive d)
    have hu : ∀ d s, sel d s = true ↔ s = indices d := by
      intro d s
      constructor
      · intro hs
        rcases lt_trichotomy s (indices d) with hl | he | hg
        · exact False.elim ((negative_pair_exact _ _).mp (h.pair_negative d s (indices d) hl) ⟨hs,hi d⟩)
        · exact he
        · exact False.elim ((negative_pair_exact _ _).mp (h.pair_negative d (indices d) s hg) ⟨hi d,hs⟩)
      · rintro rfl
        exact hi d
    refine ⟨indices,hu,?_,?_⟩
    · intro r d
      exact (guarded_equality_exact _ _ _).mp (h.guards r d (indices d)) (hi d)
    · intro d
      by_contra hn
      exact (negative_pair_exact _ _).mp
        (h.ordered d (indices d.castSucc) (indices d.succ) (lt_of_not_ge hn)) ⟨hi d.castSucc,hi d.succ⟩
  · rintro ⟨indices,hi,hb,ho⟩
    refine ⟨?_,?_,?_,?_⟩
    · intro d
      exact ⟨indices d,(hi d (indices d)).mpr rfl⟩
    · intro d s t hst
      apply (negative_pair_exact _ _).mpr
      rintro ⟨hs,ht⟩
      have hes := (hi d s).mp hs
      have het := (hi d t).mp ht
      omega
    · intro r d s
      apply (guarded_equality_exact _ _ _).mpr
      intro hs
      rw [(hi d s).mp hs]
      exact hb r d
    · intro d s t hts
      apply (negative_pair_exact _ _).mpr
      rintro ⟨hs,ht⟩
      have hes := (hi d.castSucc s).mp hs
      have het := (hi d.succ t).mp ht
      have hh := ho d
      omega

theorem selector_extension (B : HankelTail.FactorBits) (states : HankelTail.ChainStates)
    (indices : Fin 5 → Fin 13)
    (hb : ∀ r d, B r d = quotientBit states r (indices d))
    (ho : ∀ i j : Fin 5, i.val < j.val → indices i ≤ indices j) :
    SelectorPacket B states (fun d s => decide (s = indices d)) := by
  apply (selector_packet_exact _ _ _).mpr
  refine ⟨indices,?_,hb,?_⟩
  · intro d s
    simp only [decide_eq_true_eq]
  · intro d
    exact ho d.castSucc d.succ (by simp)

/-- Every pre-Hankel variable is a fixed parameter. The factor auxiliaries
can be replaced, while each old first XOR state keeps its forced value. -/
theorem factor_reselection (u v : InputBits) (w : OutputBits) (p : PairBits)
    (terms : TermBits) (oldStates : SumStates) (ev : MiddleStates)
    (hc : Circuit u v w p terms oldStates) (hp : ThreeEvaluation.Packet u v w ev)
    (oldB : HankelTail.FactorBits) (oldZ : HankelTail.CoordinateBits)
    (oldProducts : HankelTail.ProductBits) (oldHankelStates : HankelTail.ChainStates)
    (hh : HankelTail.Packet p oldB oldZ oldProducts oldHankelStates) :
    ∃ B Z products states sel, HankelTail.Packet p B Z products states ∧
      SelectorPacket B states sel ∧
      (∀ r s, quotientBit states r s = quotientBit oldHankelStates r s) := by
  let uf : Fin 16 → VecIn := fun s i => value (u s i)
  let vf : Fin 16 → VecIn := fun s j => value (v s j)
  let wf : Fin 16 → VecOut := fun s k => value (w s k)
  have he := circuit_sound u v w p terms oldStates hc
  have hs := HankelTail.selected_inputs_of_packet u v w ev hp
  obtain ⟨indices,B,Z,hfac,hb,ho⟩ := sorted_actual_column_factorization (HankelTail.D uf vf)
    (HankelTail.rank_at_most_five uf vf wf he hs)
  obtain ⟨products,states,h⟩ := HankelTail.packet_extension_from_factorization u v w p terms oldStates hc B Z hfac
  refine ⟨_,_,products,states,(fun d s => decide (s = indices d)),h,?_,?_⟩
  · apply selector_extension _ _ indices _ ho
    intro r d
    apply value_injective
    rw [value_encode,quotient_value u v w p terms oldStates hc _ _ products states h]
    exact hb r d
  · exact quotient_preserved p oldB _ oldZ _ oldProducts products oldHankelStates states hh h

#print axioms quotient_forced
#print axioms quotient_value
#print axioms selector_packet_exact
#print axioms factor_reselection
end
end TanukiP62.HankelColumnBasis
