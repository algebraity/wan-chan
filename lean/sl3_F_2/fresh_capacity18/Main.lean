import sl3_F_2.fresh_capacity18.Planes
import sl3_F_2.pencil_capacity18.Main

namespace Sl3Rank.Sat.FreshCapacity
open TC SharedCounters Sl3Rank.Sl3
set_option maxHeartbeats 800000
set_option maxRecDepth 100000
attribute [local irreducible] Inv

def appendFresh (s : St) : St :=
  let c := allDirs s
  let p := appendPoints c.1 c.2
  appendPlanes c.1 p

def encode : St := appendFresh allPencilEncode

theorem appendFresh_spec (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (ch : ℕ → Bool)
    (hD : D.eval=tau) {s : St} (hs : Inv (TC.envD (P := shape18) D ch) s)
    (h0 : Ext (TC.stInputs shape18) s) :
    Inv (TC.envD (P := shape18) D ch) (appendFresh s) ∧ Ext s (appendFresh s) := by
  obtain ⟨c1,c2,c3⟩ := allDirs_spec D ch hs h0
  obtain ⟨p1,p2⟩ := appendPoints_spec D ch hD c1 c3
  obtain ⟨l1,l2⟩ := appendPlanes_spec D ch hD p1 (c3.ext D ch p2)
  exact ⟨l1,c2.trans (p2.trans l2)⟩

/-- One sorted model simultaneously satisfies the entire admitted prefix and
the765 point pairs, all fresh gates, and24 individual plane-live11 units. -/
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
  have hi := (appendFresh_spec E ch hE fi (((be.trans pe).trans ne).trans fe)).1
  exact ⟨_,sat_of_inv hi⟩

end Sl3Rank.Sat.FreshCapacity
#print axioms Sl3Rank.Sat.FreshCapacity.encode_sat
