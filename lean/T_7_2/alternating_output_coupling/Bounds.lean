import T_7_2.alternating_output_coupling.Gates

namespace TanukiT72.AlternatingOutputCoupling
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def Clauses (x : Aux) : Prop :=
  SubsetCardinality.allSubsetClauses x.odd 7 ∧
  (∀ s : Finset (Fin 15), s.card = 6 → x.someTrigger = false ∨ ∃ i ∈ s, x.odd i = true) ∧
  (∀ s : Finset (Fin 15), s.card = 5 →
    (∃ q : Fin 7, x.triggers q = false) ∨ ∃ i ∈ s, x.odd i = true)

theorem clauses_of_counts (x : Aux)
    (h9 : 9 ≤ (SubsetCardinality.trueSet x.odd).card)
    (h10 : x.someTrigger = true → 10 ≤ (SubsetCardinality.trueSet x.odd).card)
    (h11 : (∀ q : Fin 7, x.triggers q = true) → 11 ≤ (SubsetCardinality.trueSet x.odd).card) :
    Clauses x := by
  classical
  refine ⟨(SubsetCardinality.clauses_iff_true_card _ (show 9 ≤ 15 by decide)).mpr h9, ?_, ?_⟩
  · intro s hs
    cases ht : x.someTrigger
    · exact Or.inl rfl
    · exact Or.inr ((SubsetCardinality.clauses_iff_true_card _ (show 10 ≤ 15 by decide)).mpr
        (h10 ht) s hs)
  · intro s hs
    by_cases hn : ∃ q : Fin 7, x.triggers q = false
    · exact Or.inl hn
    · have ha : ∀ q : Fin 7, x.triggers q = true := by
        intro q
        cases hq : x.triggers q
        · exact False.elim (hn ⟨q,hq⟩)
        · rfl
      exact Or.inr ((SubsetCardinality.clauses_iff_true_card _ (show 11 ≤ 15 by decide)).mpr
        (h11 ha) s hs)

theorem clauses_iff_counts (x : Aux) : Clauses x ↔
    9 ≤ (SubsetCardinality.trueSet x.odd).card ∧
    (x.someTrigger = true → 10 ≤ (SubsetCardinality.trueSet x.odd).card) ∧
    ((∀ q : Fin 7, x.triggers q = true) → 11 ≤ (SubsetCardinality.trueSet x.odd).card) := by
  constructor
  · rintro ⟨h9,h10,h11⟩
    refine ⟨(SubsetCardinality.clauses_iff_true_card _ (show 9 ≤ 15 by decide)).mp h9, ?_, ?_⟩
    · intro ht
      apply (SubsetCardinality.clauses_iff_true_card _ (show 10 ≤ 15 by decide)).mp
      intro s hs
      rcases h10 s hs with hf | hc
      · rw [ht] at hf
        contradiction
      · exact hc
    · intro ht
      apply (SubsetCardinality.clauses_iff_true_card _ (show 11 ≤ 15 by decide)).mp
      intro s hs
      rcases h11 s hs with ⟨q,hf⟩ | hc
      · rw [ht q] at hf
        contradiction
      · exact hc
  · rintro ⟨h9,h10,h11⟩
    exact clauses_of_counts x h9 h10 h11

theorem trigger_words_exact (a b c : Fin 17 → Fin 128) (q : Fin 7) :
    expectedTrigger a b c q = true ↔ Trigger q
      (fun s : Fin 15 => Residual.projected (Masks.mask (a s.succ.succ)))
      (fun s : Fin 15 => Residual.projected (Masks.mask (b s.succ.succ)))
      (fun s : Fin 15 => Masks.mask (c s.succ.succ)) := by
  rw [expectedTrigger, ofFn_any_true]
  simp only [expectedActive, Bool.and_eq_true, equal_six_exact, query_word_exact,
    field_flag_exact, Trigger]

theorem normalized_clauses (a b c : Fin 17 → Fin 128)
    (he : coefficientExact (fun s => Masks.mask (a s))
      (fun s => Masks.mask (b s)) (fun s => Masks.mask (c s)))
    (hn : BilateralSocle.Normalized a b c) : Clauses (expectedAux a b c) := by
  have hb := odd_union_bounds _ _ _ (Residual.normalized_residual a b c he hn)
  apply clauses_of_counts
  · simpa only [expectedAux, odd_word_exact] using hb.1
  · intro hg
    have hgs : ∃ q : Fin 7, expectedTrigger a b c q = true := (ofFn_any_true _).mp hg
    obtain ⟨q,hq⟩ := hgs
    simpa only [expectedAux, odd_word_exact] using hb.2.1 ⟨q,(trigger_words_exact a b c q).mp hq⟩
  · intro hg
    have hall := fun q => (trigger_words_exact a b c q).mp (hg q)
    simpa only [expectedAux, odd_word_exact] using hb.2.2 hall

def CouplingPacket (a b c : Fin 17 → Fin 128) (x : Aux) : Prop := Gates a b c x ∧ Clauses x

theorem normalized_packet_extension (a b c : Fin 17 → Fin 128)
    (he : coefficientExact (fun s => Masks.mask (a s))
      (fun s => Masks.mask (b s)) (fun s => Masks.mask (c s)))
    (hn : BilateralSocle.Normalized a b c) : ∃ x : Aux, CouplingPacket a b c x :=
  ⟨expectedAux a b c, gates_extension a b c, normalized_clauses a b c he hn⟩

theorem preserves_existing_assignment (a b c : Fin 17 → Fin 128)
    (he : coefficientExact (fun s => Masks.mask (a s))
      (fun s => Masks.mask (b s)) (fun s => Masks.mask (c s)))
    (hn : BilateralSocle.Normalized a b c) (previous : Prop) (hp : previous) :
    ∃ x : Aux, previous ∧ CouplingPacket a b c x :=
  ⟨expectedAux a b c, hp, gates_extension a b c, normalized_clauses a b c he hn⟩

theorem auxiliary_count : 90 + 15 + 60 + 105 + 7 + 15 + 1 = 293 := by decide
theorem definition_clause_count : 90*4 + 15*7 + 60*4 + 105*3 + 7*16 + 15*4 + 8 = 1200 := by decide
theorem definition_literal_count : 90*12 + 15*19 + 60*12 + 105*7 + 7*46 + 15*10 + 22 = 3314 := by decide
theorem coupling_clause_count : 1200 + Nat.choose 15 7 + Nat.choose 15 6 + Nat.choose 15 5 = 15643 := by decide
theorem coupling_literal_count : 3314 + Nat.choose 15 7*7 + Nat.choose 15 6*7 + Nat.choose 15 5*12 = 119430 := by decide

#print axioms clauses_iff_counts
#print axioms trigger_words_exact
#print axioms normalized_clauses
#print axioms normalized_packet_extension
#print axioms preserves_existing_assignment
#print axioms auxiliary_count
#print axioms definition_clause_count
#print axioms definition_literal_count
#print axioms coupling_clause_count
#print axioms coupling_literal_count
end
end TanukiT72.AlternatingOutputCoupling
