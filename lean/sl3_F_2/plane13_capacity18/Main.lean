import sl3_F_2.plane13_capacity18.Semantics

namespace Sl3Rank.Sat.Plane13Capacity
open TC SharedCounters Sl3Rank.Sl3
set_option maxHeartbeats 800000
set_option maxRecDepth 100000
attribute [local irreducible] Inv

/-- One sorted ordinary eighteen-term trace decomposition satisfies all
previously admitted clauses and all fresh plane13/point8 circuits and units. -/
theorem encode_sat (hmin : 18≤tau.rank) (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18)
    (hD : D.eval=tau) : ∃ σ : ℕ → Bool,(toCNF encode).eval σ=true := by
  let key : Fin 18 → ℕ := fun t => keyNat (TC.bitsD (P := shape18) D t)
  let π := Tuple.sort key
  let E := D.reindex π
  have hE : E.eval=tau := by rw [Decomp.eval_reindex,hD]
  have hmono := Tuple.monotone_sort key
  have hsort : ∀ t,t+1<18 → keyNat (TC.bitsD (P := shape18) E t)≤
      keyNat (TC.bitsD (P := shape18) E (t+1)) := by
    intro t ht
    rw [TC.bitsD_reindex (P := shape18) D π (show t<18 by omega),TC.bitsD_reindex (P := shape18) D π ht]
    exact hmono (show (⟨t,by omega⟩ : Fin 18)≤⟨t+1,ht⟩ from Fin.mk_le_mk.2 (by omega))
  let ch := TC.choiceOf (P := shape18) E tauTable
  obtain ⟨bi,be⟩ := Plane65.base_inv_ext E hE hsort
  obtain ⟨pi,pe⟩ := Plane65.packet_spec E ch hE bi be
  obtain ⟨ni,ne⟩ := appendRawNonzero_spec E ch hE hmin pi (be.trans pe)
  obtain ⟨fi,fe,ft⟩ := appendPencils_spec E ch pencils18
    (fun p hp => List.all_eq_true.1 pencils18_ready p hp) hE ni ((be.trans pe).trans ne)
  obtain ⟨xi,xe⟩ := FreshCapacity.appendFresh_spec E ch hE fi (((be.trans pe).trans ne).trans fe)
  have hi := (append_spec E ch hE xi ((((be.trans pe).trans ne).trans fe).trans xe)).1
  exact ⟨_,sat_of_inv hi⟩

end Sl3Rank.Sat.Plane13Capacity
#print axioms Sl3Rank.Sat.Plane13Capacity.encode_sat
