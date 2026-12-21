import sl3_F_2.minimal_factors17.Main
import sl3_F_2.tensor_cnf_tau.Main

namespace Sl3Rank.Sl3
open Sl3Rank.Sat Sl3Rank.Sat.TC
local notation "I8" => (1 : Matrix (Fin 8) (Fin 8) F2)
set_option maxHeartbeats 8000000
set_option maxRecDepth 100000

/-- Removing a zero simple term contradicts minimal length18. No distinctness is assumed. -/
theorem rawFam_ne_zero18 (hmin : 18 ≤ tau.rank)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval = tau)
    (m : Fin 3) (t : Fin 18) : rawFam D m t ≠ 0 := by
  have hnz := D.nonzero_of_le_rank (hD ▸ hmin) t
  fin_cases m
  · exact hnz.1
  · exact hnz.2.1
  · exact hnz.2.2

theorem rawFam_has_one18 (hmin : 18 ≤ tau.rank)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval = tau)
    (m : Fin 3) (t : Fin 18) : ∃ i : Fin 8, rawFam D m t i = 1 := by
  classical
  by_contra h
  push Not at h
  apply rawFam_ne_zero18 hmin D hD m t
  funext i
  exact (F2.eq_zero_or_eq_one (rawFam D m t i)).resolve_right (h i)

/-- Exactly54 positive clauses, in term-major, then mode-major order. Variables here
are zero-based; DIMACS adds1 to each variable. -/
def rawNonzeroClauses18 : List (List (Std.Sat.Literal ℕ)) :=
  (List.range 18).flatMap fun t =>
    (List.range 3).map fun m => (List.range 8).map fun i => (24*t+8*m+i,true)

def rawNonzeroCNF18 : Std.Sat.CNF ℕ := ⟨rawNonzeroClauses18.toArray⟩

theorem rawNonzeroClauses18_length : rawNonzeroClauses18.length = 54 := by decide +kernel

private theorem encode_ext_inputs {P : Shp}
    (D : Decomp (Fin P.k) (Fin P.n) (Fin P.n) P.nT) (hT : 0 < P.nT)
    (st : List (List ℕ)) (hsym : symOK P st = true) (hrad : radOK P st = true)
    (hD : D.eval = sT P st)
    (hsort : ∀ t, t + 1 < P.nT → keyNat (bitsD D t) ≤ keyNat (bitsD D (t + 1))) :
    Ext (stInputs P) (encode P st) := by
  obtain ⟨ab1, ab2, ab3⟩ := stage_ab D (choiceOf D st)
  obtain ⟨t1, t2⟩ := stage_tensor D (choiceOf D st) hT st hD _ _ ab3 ab2 ab1
  obtain ⟨l1, l2⟩ := stage_lex D (choiceOf D st) hsort _ (ab2.trans t2) t1
  obtain ⟨fl1, fl2, sF, hF1, hF2, hF3⟩ := stage_floors D st hD _ (ab2.trans (t2.trans l2)) l1
  exact (ab2.trans (t2.trans (l2.trans fl2))).trans
    (stage_radicals D st hD hsym hrad _ sF hF3 _
      (ab2.trans (t2.trans (l2.trans fl2))) hF1 fl1).2

theorem rawNonzeroCNF18_sat_of_bits (σ : ℕ → Bool)
    (h : ∀ (t : Fin 18) (m : Fin 3), ∃ i : Fin 8, σ (24*t+8*m+i) = true) :
    rawNonzeroCNF18.eval σ = true := by
  unfold rawNonzeroCNF18 Std.Sat.CNF.eval
  rw [Array.all_eq_true]
  intro j hj
  have hc : rawNonzeroClauses18.toArray[j] ∈ rawNonzeroClauses18 := by
    simpa using Array.getElem_mem_toList hj
  simp only [rawNonzeroClauses18, List.mem_flatMap, List.mem_map, List.mem_range] at hc
  obtain ⟨t,ht,m,hm,hc⟩ := hc
  obtain ⟨i,hi⟩ := h ⟨t,ht⟩ ⟨m,hm⟩
  have hs : Std.Sat.CNF.Clause.eval σ
      ((List.range 8).map fun i => (24*t+8*m+i,true)) = true := by
    unfold Std.Sat.CNF.Clause.eval
    rw [List.any_eq_true]
    refine ⟨(24*t+8*m+i,true), List.mem_map.2 ⟨i, List.mem_range.2 i.isLt, rfl⟩, ?_⟩
    simpa using hi
  exact (congrArg (Std.Sat.CNF.Clause.eval σ) hc).symm.trans hs

private theorem assign_factor_of_ext {P : Shp}
    (D : Decomp (Fin P.k) (Fin P.n) (Fin P.n) P.nT) (ch : ℕ → Bool)
    (s : St) (hext : Ext (stInputs P) s) {t m i : ℕ}
    (ht : t < P.nT) (hm : m < 3) (hi : i < P.dimOf m) :
    assign (envD D ch) s (P.w*t+P.offOf m+i) = fbD D t m i := by
  have hholds := (holds_fLit D ch ht hm hi).ext hext
  have hpos : (0 : ℤ) < TC.fLit P t m i := by unfold TC.fLit; omega
  have heq := eval_toLit (envD D ch) s (TC.fLit P t m i)
  rw [hholds.2, decide_eq_true hpos] at heq
  have habs : (TC.fLit P t m i).natAbs-1 = P.w*t+P.offOf m+i := by
    simp only [TC.fLit, Int.natAbs_natCast]
    omega
  rw [habs] at heq
  cases ha : assign (envD D ch) s (P.w*t+P.offOf m+i) <;> simpa [ha] using heq


private theorem encode_sat_nonzero_bits (P : Shp) (hT : 0 < P.nT)
    (st : List (List ℕ)) (hsym : symOK P st = true) (hrad : radOK P st = true)
    (D : Decomp (Fin P.k) (Fin P.n) (Fin P.n) P.nT) (hD : D.eval = sT P st)
    (hnz : ∀ (t : Fin P.nT) (m : Fin 3), ∃ i : Fin (P.dimOf m), fbD D t m i = true) :
    ∃ σ : ℕ → Bool, (toCNF (encode P st)).eval σ = true ∧
      ∀ (t : Fin P.nT) (m : Fin 3), ∃ i : Fin (P.dimOf m),
        σ (P.w*t+P.offOf m+i) = true := by
  let key : Fin P.nT → ℕ := fun t => keyNat (bitsD D t)
  let π := Tuple.sort key
  let D' := D.reindex π
  have hD' : D'.eval = sT P st := by rw [Decomp.eval_reindex, hD]
  have hmono := Tuple.monotone_sort key
  have hsort : ∀ t, t+1 < P.nT → keyNat (bitsD D' t) ≤ keyNat (bitsD D' (t+1)) := by
    intro t ht
    rw [bitsD_reindex D π (show t < P.nT by omega), bitsD_reindex D π ht]
    exact hmono (show (⟨t,by omega⟩ : Fin P.nT) ≤ ⟨t+1,ht⟩ from Fin.mk_le_mk.2 (by omega))
  have hinv := encode_inv D' hT st hsym hrad hD' hsort
  have hext := encode_ext_inputs D' hT st hsym hrad hD' hsort
  refine ⟨assign (envD D' (choiceOf D' st)) (encode P st), sat_of_inv hinv, ?_⟩
  intro t m
  obtain ⟨i,hi⟩ := hnz (π t) m
  refine ⟨i, ?_⟩
  have heq := assign_factor_of_ext D' (choiceOf D' st) (encode P st) hext t.isLt m.isLt i.isLt
  rw [fbD_reindex D π t.isLt, hi] at heq
  exact heq

/-- Every exact18 decomposition gives ONE model of the full sorted tensor formula
and all54 minimal-factor clauses. Term sorting permutes whole simple tensors. -/
theorem tau_cnf_sat_nonzero18 (hmin : 18 ≤ tau.rank)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval = tau) :
    ∃ σ : ℕ → Bool,
      (toCNF (encode (tauShape 18) tauTable)).eval σ = true ∧
      rawNonzeroCNF18.eval σ = true := by
  have hnz : ∀ (t : Fin 18) (m : Fin 3), ∃ i : Fin ((tauShape 18).dimOf m),
      fbD (P := tauShape 18) D t m i = true := by
    intro t m
    obtain ⟨i,hi⟩ := rawFam_has_one18 hmin D hD m t
    have hdim : (tauShape 18).dimOf m = 8 := by fin_cases m <;> rfl
    let j : Fin ((tauShape 18).dimOf m) := ⟨i, by rw [hdim];exact i.isLt⟩
    refine ⟨j, ?_⟩
    have hb : Sat.bF (TC.fbD (P := tauShape 18) D t m j) = 1 := by
      fin_cases m
      · exact (bF_fbD_a (P := tauShape 18) D t i).trans hi
      · exact (bF_fbD_b (P := tauShape 18) D t i).trans hi
      · exact (bF_fbD_c (P := tauShape 18) D t i).trans hi
    cases hbit : TC.fbD (P := tauShape 18) D t m j
    · rw [hbit] at hb
      exact False.elim (by simpa [Sat.bF] using hb)
    · rfl
  obtain ⟨σ,hs,hbits⟩ := encode_sat_nonzero_bits (tauShape 18) (by decide) tauTable
    (tauTable_sym 18) (tauTable_rad 18) D (hD.trans (tauTable_eq 18).symm) hnz
  refine ⟨σ,hs,rawNonzeroCNF18_sat_of_bits σ ?_⟩
  intro t m
  obtain ⟨i,hi⟩ := hbits t m
  have hdim : (tauShape 18).dimOf m = 8 := by fin_cases m <;> rfl
  have hoff : (tauShape 18).offOf m = 8*(m:ℕ) := by fin_cases m <;> rfl
  have hii : (i:ℕ) < 8 := by simpa only [hdim] using i.isLt
  refine ⟨⟨i,hii⟩, ?_⟩
  rw [hoff] at hi
  exact hi

/-- The original bracket coefficients map to trace coordinates by the invertible
third-factor map G. Thus the same strengthened formula represents ordinary rank. -/
theorem actual_cnf_sat_nonzero18 (hmin : 18 ≤ T.rank)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval = T) :
    ∃ σ : ℕ → Bool,
      (toCNF (encode (tauShape 18) tauTable)).eval σ = true ∧
      rawNonzeroCNF18.eval σ = true := by
  have hmin_tau : 18 ≤ tau.rank := by rw [rank_tau_eq]; exact hmin
  have htrace : (D.map I8 I8 G).eval = tau := decomp_tau D hD
  exact tau_cnf_sat_nonzero18 hmin_tau (D.map I8 I8 G) htrace

end Sl3Rank.Sl3
#print axioms Sl3Rank.Sl3.rawFam_ne_zero18
#print axioms Sl3Rank.Sl3.tau_cnf_sat_nonzero18
#print axioms Sl3Rank.Sl3.actual_cnf_sat_nonzero18
