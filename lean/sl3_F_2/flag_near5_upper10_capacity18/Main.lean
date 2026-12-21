import sl3_F_2.flag_near5_upper10_capacity18.Semantics

namespace Sl3Rank.Sat.FlagNearFiveUpper10Capacity
open TC SharedCounters Sl3Rank.Sl3
set_option maxHeartbeats 1000000
set_option maxRecDepth 100000
attribute [local irreducible] Inv

/-- Every sorted ordinary decomposition satisfies the frozen thirteen-packet prefix
and all fresh FLAG point circuits and sixty-three positive upper-ten guards. -/
theorem encode_sat (hcap : (toCNF AffineCap12.encode).Unsat)
    (hlifts : ∀ k : Fin 2,(toCNF (TriangleFreeLifts.encode k)).Unsat) (hmin : 18≤tau.rank) (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18)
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
  obtain ⟨yi,ye⟩ := Plane13Capacity.append_spec E ch hE xi ((((be.trans pe).trans ne).trans fe).trans xe)
  obtain ⟨zi,ze⟩ := TwoEightsCapacity.append_spec E ch hE yi (((((be.trans pe).trans ne).trans fe).trans xe).trans ye)
  obtain ⟨vi,ve⟩ := FlagLive14Capacity.append_spec E ch hE zi ((((((be.trans pe).trans ne).trans fe).trans xe).trans ye).trans ze)
  obtain ⟨ri,re⟩ := RegularTightLiveCapacity.append_spec E ch hE vi (((((((be.trans pe).trans ne).trans fe).trans xe).trans ye).trans ze).trans ve)
  obtain ⟨qi,qe⟩ := RadicalLivePairsCapacity.append_spec E ch hE ri ((((((((be.trans pe).trans ne).trans fe).trans xe).trans ye).trans ze).trans ve).trans re)
  obtain ⟨li,le⟩ := Rank4LowDirectionCapacity.append_spec E ch hcap hlifts hmin hE qi (((((((((be.trans pe).trans ne).trans fe).trans xe).trans ye).trans ze).trans ve).trans re).trans qe)
  obtain ⟨mi,me⟩ := MinimalPairProductsCapacity.append_spec E ch hmin hE li ((((((((((be.trans pe).trans ne).trans fe).trans xe).trans ye).trans ze).trans ve).trans re).trans qe).trans le)
  obtain ⟨ui,ue⟩ := FlagNearFiveProfileCapacity.append_spec E ch hE mi (((((((((((be.trans pe).trans ne).trans fe).trans xe).trans ye).trans ze).trans ve).trans re).trans qe).trans le).trans me)
  obtain ⟨wi,we⟩ := FlagNearFiveUpper12Capacity.append_spec E ch hE ui ((((((((((((be.trans pe).trans ne).trans fe).trans xe).trans ye).trans ze).trans ve).trans re).trans qe).trans le).trans me).trans ue)
  have hi := (append_spec E ch hE wi (((((((((((((be.trans pe).trans ne).trans fe).trans xe).trans ye).trans ze).trans ve).trans re).trans qe).trans le).trans me).trans ue).trans we)).1
  exact ⟨_,sat_of_inv hi⟩

end Sl3Rank.Sat.FlagNearFiveUpper10Capacity
#print axioms Sl3Rank.Sat.FlagNearFiveUpper10Capacity.encode_sat
