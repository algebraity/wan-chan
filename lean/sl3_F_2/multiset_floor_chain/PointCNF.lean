import Sl3Rank.Sat.TensorCNFSound

namespace Sl3Rank.Sat.Point

open TC Bits Matrix

/-- One family of points, represented in the first mode of an auxiliary empty tensor shape. -/
abbrev shape (n r : ℕ) : Shp := ⟨n, 0, r⟩

def stNonzero (n r : ℕ) (s : St) : St :=
  forS (fun t s => addClause (TC.factorLits (shape n r) t 0) s) (List.range r) s

/-- The evaluation gates are built even when the floor is zero, exactly as in Python. -/
def countConstraint (n r : ℕ) (c : ℕ × ℕ) (s : St) : St :=
  let e := mapS (fun t s => evaluation (TC.factorLits (shape n r) t 0) c.1 s) (List.range r) s
  if r < c.2 then addClause [] e.2
  else if 0 < c.2 then
    let a := atLeast e.1 c.2 e.2
    addClause [a.1] a.2
  else e.2

def encode (n r : ℕ) (cs : List (ℕ × ℕ)) : St :=
  let s0 := TC.stInputs (shape n r)
  let s1 := stNonzero n r s0
  let s2 := TC.stLex (shape n r) s1
  forS (countConstraint n r) cs s2

variable {n r : ℕ} (D : Decomp (Fin n) (Fin 0) (Fin 0) r)
local notation "ENV" => TC.envD (P := shape n r) D (fun _ => false)

theorem stage_nonzero (hnz : ∀ t, D.a t ≠ 0) (s : St)
    (h0 : Ext (TC.stInputs (shape n r)) s) (hs : Inv ENV s) :
    Inv ENV (stNonzero n r s) ∧ Ext s (stNonzero n r s) := by
  unfold stNonzero
  refine forS_spec _ s _ (fun t ht s' hs' hinv => ?_) s (Ext.refl _) hs
  rw [List.mem_range] at ht
  have hf := TC.holds_factor (P := shape n r) D (fun _ => false) (h0.trans hs') ht (m := 0) (by decide)
  apply step_clause hinv hf
  rw [List.any_eq_true]
  obtain ⟨i, hi⟩ : ∃ i : Fin n, D.a ⟨t, ht⟩ i ≠ 0 := by
    by_contra h
    push Not at h
    exact hnz ⟨t, ht⟩ (funext h)
  have hi1 : D.a ⟨t, ht⟩ i = 1 := (F2.ne_zero_iff _).1 hi
  have hb : TC.fbD (P := shape n r) D t 0 i = true := by simp [TC.fbD, ht, i.2, hi1]
  refine ⟨true, ?_, rfl⟩
  exact List.mem_map.2 ⟨i, List.mem_range.2 i.2, hb⟩

theorem stage_count (c : ℕ × ℕ) (hc0 : 0 < c.1) (hc : c.1 < 2 ^ n)
    (hf : c.2 ≤ D.wt1 (vec n c.1)) (s : St)
    (h0 : Ext (TC.stInputs (shape n r)) s) (hs : Inv ENV s) :
    Inv ENV (countConstraint n r c s) ∧ Ext s (countConstraint n r c s) := by
  have hw : D.wt1 (vec n c.1) ≤ r := by
    unfold Decomp.wt1
    exact (Finset.card_le_card (Finset.filter_subset _ _)).trans (by simp)
  have hle : c.2 ≤ r := hf.trans hw
  obtain ⟨e1, e2, e3⟩ := mapS_spec (env := ENV)
    (fun t s => evaluation (TC.factorLits (shape n r) t 0) c.1 s) s (List.range r)
    (fun t z s => Holds ENV s z (TC.dotv (P := shape n r) D t 0 c.1))
    (fun _ _ _ _ h e => h.ext e)
    (fun t ht s' hs' hinv => by
      rw [List.mem_range] at ht
      exact TC.evaluation_spec (P := shape n r) D (fun _ => false) hinv (h0.trans hs') ht (by decide) hc0 hc)
    s (Ext.refl _) hs
  have hlits := forall2_holds_map e3
  unfold countConstraint
  rw [if_neg (by omega : ¬r < c.2)]
  split_ifs with hpos
  · obtain ⟨a1, a2, a3⟩ := atLeast_spec e1 hlits c.2
    have hfloor : c.2 ≤ cntT ((List.range r).map fun t => TC.dotv (P := shape n r) D t 0 c.1) := by
      rw [TC.cnt_dotv0 (P := shape n r) D c.1]; exact hf
    obtain ⟨c1, c2⟩ := step_clause a1 (c := [(atLeast _ _ _).1]) (bs := [true])
      (.cons (a3.of_eq (decide_eq_true hfloor)) .nil) rfl
    exact ⟨c1, e2.trans (a2.trans c2)⟩
  · exact ⟨e1, e2⟩

theorem encode_inv (hnz : ∀ t, D.a t ≠ 0) (cs : List (ℕ × ℕ))
    (hmasks : ∀ c ∈ cs, 0 < c.1 ∧ c.1 < 2 ^ n)
    (hfloors : ∀ c ∈ cs, c.2 ≤ D.wt1 (vec n c.1))
    (hsort : ∀ t, t + 1 < r → keyNat (TC.bitsD (P := shape n r) D t) ≤ keyNat (TC.bitsD (P := shape n r) D (t + 1))) :
    Inv ENV (encode n r cs) := by
  obtain ⟨s1, e1⟩ := stage_nonzero D hnz (TC.stInputs (shape n r)) (Ext.refl _)
    (TC.inv_inputs (shape n r) ENV)
  obtain ⟨s2, e2⟩ := TC.stage_lex (P := shape n r) D (fun _ => false) hsort _ e1 s1
  unfold encode
  exact (forS_spec _ _ _ (fun c hc s hs hinv =>
    stage_count D c (hmasks c hc).1 (hmasks c hc).2 (hfloors c hc) s
      ((e1.trans e2).trans hs) hinv) _ (Ext.refl _) s2).1

theorem wt1_reindex (σ : Equiv.Perm (Fin r)) (x : Fin n → F2) :
    (D.reindex σ).wt1 x = D.wt1 x := by
  unfold Decomp.wt1
  rw [Finset.card_filter, Finset.card_filter]
  change (∑ t, if D.a (σ t) ⬝ᵥ x = 1 then (1 : ℕ) else 0) =
    ∑ t, if D.a t ⬝ᵥ x = 1 then (1 : ℕ) else 0
  exact Equiv.sum_comp σ (fun t => if D.a t ⬝ᵥ x = 1 then (1 : ℕ) else 0)

/-- Every multiset of nonzero points satisfying the listed count floors gives a CNF model. -/
theorem encode_sat (hnz : ∀ t, D.a t ≠ 0) (cs : List (ℕ × ℕ))
    (hmasks : ∀ c ∈ cs, 0 < c.1 ∧ c.1 < 2 ^ n)
    (hfloors : ∀ c ∈ cs, c.2 ≤ D.wt1 (vec n c.1)) :
    ∃ σ : ℕ → Bool, (toCNF (encode n r cs)).eval σ = true := by
  let key : Fin r → ℕ := fun t => keyNat (TC.bitsD (P := shape n r) D t)
  let π := Tuple.sort key
  let E := D.reindex π
  have hmono := Tuple.monotone_sort key
  have hsort : ∀ t, t + 1 < r → keyNat (TC.bitsD (P := shape n r) E t) ≤ keyNat (TC.bitsD (P := shape n r) E (t + 1)) := by
    intro t ht
    rw [TC.bitsD_reindex (P := shape n r) D π (show t < r by omega), TC.bitsD_reindex (P := shape n r) D π ht]
    exact hmono (show (⟨t, by omega⟩ : Fin r) ≤ ⟨t + 1, ht⟩ from Fin.mk_le_mk.2 (by omega))
  have hE : Inv (TC.envD (P := shape n r) E (fun _ => false)) (encode n r cs) :=
    encode_inv E (fun t => hnz (π t)) cs hmasks (fun c hc => by
      rw [wt1_reindex]; exact hfloors c hc) hsort
  exact ⟨_, sat_of_inv hE⟩

end Sl3Rank.Sat.Point

#print axioms Sl3Rank.Sat.Point.encode_sat
