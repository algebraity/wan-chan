import T_7_2.rank_tight_inverse_pairing_support.Gates

open scoped BigOperators
namespace TanukiT72.InversePairingSupport
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def first (a : Fin 17 → Fin 128) (s : Fin 15) : Residual.SmallVec :=
  Residual.projected (Masks.mask (a (tail s)))
def second (b : Fin 17 → Fin 128) (s : Fin 15) : Residual.SmallVec :=
  Residual.projected (Masks.mask (b (tail s)))
def outputs (c : Fin 17 → Fin 128) (s : Fin 15) : Vec := Masks.mask (c (tail s))
theorem actual_pair_values (a b c : Fin 17 → Fin 128)
    (pairs : BooleanCircuit.Pairs) (terms : BooleanCircuit.Terms) (states : BooleanCircuit.States)
    (hc : BooleanCircuit.Circuit (fun s i => (a s).val.testBit i.val)
      (fun s j => (b s).val.testBit j.val) (fun s k => (c s).val.testBit k.val) pairs terms states)
    (s : Fin 15) (i j : Fin 7) :
    BooleanField.value (pairs (tail s) i j)=Masks.mask (a (tail s)) i*Masks.mask (b (tail s)) j := by
  have hp := (and_cnf_exact _ _ _).mp (hc.pair_gates (tail s) i j)
  rw [hp,BooleanField.and_is_multiplication]
  rfl
theorem actual_feature_meanings (a b c : Fin 17 → Fin 128)
    (pairs : BooleanCircuit.Pairs) (terms : BooleanCircuit.Terms) (states : BooleanCircuit.States)
    (hc : BooleanCircuit.Circuit (fun s i => (a s).val.testBit i.val)
      (fun s j => (b s).val.testBit j.val) (fun s k => (c s).val.testBit k.val) pairs terms states)
    (old : AlternatingOutputCoupling.Aux) (x : Aux) (hg : Gates pairs c old x) (s : Fin 15) :
    BooleanField.value (feature5Bit pairs x s)=p5 (first a s) (second b s) ∧
    BooleanField.value (feature7Bit pairs x s)=p7 (first a s) (second b s) ∧
    BooleanField.value (feature9Bit pairs x s)=p9 (first a s) (second b s) := by
  have hf := actual_feature_field_values pairs c old x hg s
  unfold products5 products7 products9 at hf
  simp_rw [actual_pair_values a b c pairs terms states hc] at hf
  simpa [p5,p7,p9,first,second,Residual.projected,OddOutputRankTen.reverse,
    Fin.sum_univ_succ,add_assoc] using hf
theorem pairing_bit_field (a b c : Fin 17 → Fin 128)
    (pairs : BooleanCircuit.Pairs) (terms : BooleanCircuit.Terms) (states : BooleanCircuit.States)
    (hc : BooleanCircuit.Circuit (fun s i => (a s).val.testBit i.val)
      (fun s j => (b s).val.testBit j.val) (fun s k => (c s).val.testBit k.val) pairs terms states)
    (old : AlternatingOutputCoupling.Aux) (x : Aux) (hg : Gates pairs c old x) (q : Fin 4) (s : Fin 15) :
    BooleanField.value (pairingBit pairs x q s)=pairing q (first a s) (second b s) := by
  obtain ⟨h5,h7,h9⟩ := actual_feature_meanings a b c pairs terms states hc old x hg s
  obtain ⟨p0,p1,p2,p3⟩ := actual_pairing_features (first a s) (second b s)
  have h34 := (xor_cnf_exact _ _ _).mp (hg.pairing34 s)
  have h42 := (xor_cnf_exact _ _ _).mp (hg.pairing42 s)
  have h40 := (xor_cnf_exact _ _ _).mp (hg.pairing40 s)
  fin_cases q
  · exact h5.trans p0.symm
  · change BooleanField.value (x.pairingFlags 0 s)=_
    rw [h34,BooleanField.xor_is_addition,h5,h9]
    exact p1.symm
  · change BooleanField.value (x.pairingFlags 2 s)=_
    rw [h40,h42,BooleanField.xor_is_addition,BooleanField.xor_is_addition,h5,h7,h9]
    exact p2.symm
  · change BooleanField.value (x.pairingFlags 1 s)=_
    rw [h42,BooleanField.xor_is_addition,h5,h7]
    exact p3.symm
theorem output_bit_exact (a b c : Fin 17 → Fin 128) (old : AlternatingOutputCoupling.Aux)
    (ho : AlternatingOutputCoupling.Gates a b c old) (q : Fin 4) (s : Fin 15) :
    outputBit c old q s=true ↔
      TanukiT72.linearEval (AlternatingOutputCoupling.queryVector (queryIndex q)) (outputs c s)=1 := by
  rw [outputBit,AlternatingOutputCoupling.gates_query_exact a b c old ho,
    AlternatingOutputCoupling.query_word_exact,AlternatingOutputCoupling.field_flag_exact]
  rfl
theorem trigger_bit_exact (a b c : Fin 17 → Fin 128)
    (pairs : BooleanCircuit.Pairs) (terms : BooleanCircuit.Terms) (states : BooleanCircuit.States)
    (hc : BooleanCircuit.Circuit (fun s i => (a s).val.testBit i.val)
      (fun s j => (b s).val.testBit j.val) (fun s k => (c s).val.testBit k.val) pairs terms states)
    (old : AlternatingOutputCoupling.Aux) (ho : AlternatingOutputCoupling.Gates a b c old)
    (x : Aux) (hg : Gates pairs c old x) (q : Fin 4) :
    x.triggers q=true ↔ Trigger q (first a) (second b) (outputs c) := by
  have ht := (AlternatingOutputCoupling.list_or_cnf_exact _ _).mp (hg.existence_triggers q)
  rw [ht,AlternatingOutputCoupling.ofFn_any_true]
  constructor
  · rintro ⟨s,hs⟩
    have ha := (and_cnf_exact _ _ _).mp (hg.active_zero_pairing q s)
    rw [ha] at hs
    have haTrue : outputBit c old q s=true ∧ (!(pairingBit pairs x q s))=true := by
      simpa only [Bool.and_eq_true] using hs
    obtain ⟨hout,hpair⟩ := haTrue
    have hfalse : pairingBit pairs x q s=false := by
      cases hb : pairingBit pairs x q s <;> simp_all
    refine ⟨s,(output_bit_exact a b c old ho q s).mp hout,?_⟩
    rw [← pairing_bit_field a b c pairs terms states hc old x hg q s,hfalse]
    rfl
  · rintro ⟨s,hout,hpair⟩
    have hfalse : pairingBit pairs x q s=false := by
      apply BooleanField.value_injective
      rw [pairing_bit_field a b c pairs terms states hc old x hg q s,hpair]
      rfl
    refine ⟨s,?_⟩
    rw [(and_cnf_exact _ _ _).mp (hg.active_zero_pairing q s)]
    simp [hfalse,(output_bit_exact a b c old ho q s).mpr hout]
theorem active_card_output_bit (a b c : Fin 17 → Fin 128) (old : AlternatingOutputCoupling.Aux)
    (ho : AlternatingOutputCoupling.Gates a b c old) (q : Fin 4) :
    Fintype.card (AlternatingOutputCoupling.Active (queryIndex q) (outputs c))=
      (SubsetCardinality.trueSet (outputBit c old q)).card := by
  classical
  let e : AlternatingOutputCoupling.Active (queryIndex q) (outputs c) ≃
      {s : Fin 15 // outputBit c old q s=true} :=
    { toFun := fun s => ⟨s.val,(output_bit_exact a b c old ho q s.val).mpr s.property⟩
      invFun := fun s => ⟨s.val,(output_bit_exact a b c old ho q s.val).mp s.property⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  exact (Fintype.card_congr e).trans (SubsetCardinality.true_card_subtype _)
theorem normalized_support_counts (a b c : Fin 17 → Fin 128)
    (pairs : BooleanCircuit.Pairs) (terms : BooleanCircuit.Terms) (states : BooleanCircuit.States)
    (hc : BooleanCircuit.Circuit (fun s i => (a s).val.testBit i.val)
      (fun s j => (b s).val.testBit j.val) (fun s k => (c s).val.testBit k.val) pairs terms states)
    (he : coefficientExact (fun s => Masks.mask (a s)) (fun s => Masks.mask (b s))
      (fun s => Masks.mask (c s))) (hn : BilateralSocle.Normalized a b c)
    (old : AlternatingOutputCoupling.Aux) (ho : AlternatingOutputCoupling.Gates a b c old)
    (x : Aux) (hg : Gates pairs c old x) (q : Fin 4) :
    6 ≤ (SubsetCardinality.trueSet (outputBit c old q)).card ∧
    (x.triggers q=true → 7 ≤ (SubsetCardinality.trueSet (outputBit c old q)).card) := by
  have hr : Residual.coefficientExact (first a) (second b) (outputs c) :=
    Residual.normalized_residual a b c he hn
  have hs := inverse_pairing_support q (first a) (second b) (outputs c) hr
  rw [active_card_output_bit a b c old ho q] at hs
  refine ⟨by omega,?_⟩
  intro ht
  have hg' := (trigger_bit_exact a b c pairs terms states hc old ho x hg q).mp ht
  rwa [if_pos hg'] at hs

#print axioms actual_pair_values
#print axioms actual_feature_meanings
#print axioms pairing_bit_field
#print axioms trigger_bit_exact
#print axioms normalized_support_counts
end
end TanukiT72.InversePairingSupport
