import sl3_F_2.pencil_capacity18.CNF

namespace Sl3Rank.Sat.SharedCounters
open TC Sl3Rank.Sl3
set_option maxHeartbeats 800000
set_option maxRecDepth 100000
attribute [local irreducible] Inv

def appendRawNonzero (s : St) : St :=
  forS (fun t s => forS (fun m s => addClause (TC.factorLits shape18 t m) s)
    (List.range 3) s) (List.range 18) s

theorem appendRawNonzero_spec
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (ch : ℕ → Bool)
    (hD : D.eval = tau) (hmin : 18 ≤ tau.rank) {s : St}
    (hs : Inv (TC.envD (P := shape18) D ch) s) (h0 : Ext (TC.stInputs shape18) s) :
    Inv (TC.envD (P := shape18) D ch) (appendRawNonzero s) ∧ Ext s (appendRawNonzero s) := by
  unfold appendRawNonzero
  apply forS_spec _ s _ (fun t ht s' he hinv => ?_) s (Ext.refl _) hs
  apply forS_spec _ s' _ (fun m hm s'' he' hinv' => ?_) s' (Ext.refl _) hinv
  have ht' := List.mem_range.1 ht
  have hm' := List.mem_range.1 hm
  have hfac := TC.holds_factor (P := shape18) D ch ((h0.trans he).trans he') ht' hm'
  obtain ⟨i,hi⟩ := rawFam_has_one18 hmin D hD ⟨m,hm'⟩ ⟨t,ht'⟩
  have hdim : shape18.dimOf m = 8 := by cases m <;> rfl
  have hbit : TC.fbD (P := shape18) D t m i = true := by
    have hb : bF (TC.fbD (P := shape18) D t m i) = 1 := by
      have hh : m = 0 ∨ m = 1 ∨ m = 2 := by omega
      rcases hh with rfl | rfl | rfl
      · exact (TC.bF_fbD_a (P := shape18) D ⟨t,ht'⟩ i).trans hi
      · exact (TC.bF_fbD_b (P := shape18) D ⟨t,ht'⟩ i).trans hi
      · exact (TC.bF_fbD_c (P := shape18) D ⟨t,ht'⟩ i).trans hi
    cases hh : TC.fbD (P := shape18) D t m i
    · rw [hh] at hb
      exact False.elim (by simpa [bF] using hb)
    · rfl
  apply step_clause hinv' hfac
  rw [List.any_eq_true]
  refine ⟨true, List.mem_map.2 ⟨i,List.mem_range.2 (by simpa [hdim] using i.isLt),hbit⟩,rfl⟩

def allPencilEncode : St :=
  (appendPencils pencils18 (appendRawNonzero Plane65.encode)).2

/-- The actual sorted18-term trace decomposition gives one model of the base,
all24 already approved plane cuts, all54 minimality clauses, all10795 plane
pencil inequalities, and every shared counter gate. -/
theorem allPencilEncode_sat
    (hmin : 18 ≤ tau.rank) (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18)
    (hD : D.eval = tau) : ∃ σ : ℕ → Bool, (toCNF allPencilEncode).eval σ = true := by
  let key : Fin 18 → ℕ := fun t => keyNat (TC.bitsD (P := shape18) D t)
  let π := Tuple.sort key
  let E := D.reindex π
  have hE : E.eval = tau := by rw [Decomp.eval_reindex,hD]
  have hmono := Tuple.monotone_sort key
  have hsort : ∀ t, t+1 < 18 → keyNat (TC.bitsD (P := shape18) E t) ≤
      keyNat (TC.bitsD (P := shape18) E (t+1)) := by
    intro t ht
    rw [TC.bitsD_reindex (P := shape18) D π (show t < 18 by omega),TC.bitsD_reindex (P := shape18) D π ht]
    exact hmono (show (⟨t,by omega⟩ : Fin 18) ≤ ⟨t+1,ht⟩ from Fin.mk_le_mk.2 (by omega))
  let ch := TC.choiceOf (P := shape18) E tauTable
  obtain ⟨bi,be⟩ := Plane65.base_inv_ext E hE hsort
  obtain ⟨pi,pe⟩ := Plane65.packet_spec E ch hE bi be
  obtain ⟨ni,ne⟩ := appendRawNonzero_spec E ch hE hmin pi (be.trans pe)
  obtain ⟨fi,fe,ft⟩ := appendPencils_spec E ch pencils18
    (fun p hp => List.all_eq_true.1 pencils18_ready p hp) hE ni ((be.trans pe).trans ne)
  exact ⟨_,sat_of_inv fi⟩

end Sl3Rank.Sat.SharedCounters
#print axioms Sl3Rank.Sat.SharedCounters.appendRawNonzero_spec
#print axioms Sl3Rank.Sat.SharedCounters.allPencilEncode_sat
