import sl3_F_2.flag_six_common_lines_capacity18.RawLink

namespace Sl3Rank.Sat.FlagSixCommonLinesCapacity
open TC SharedCounters Sl3Rank.Sl3
set_option maxHeartbeats 2000000
set_option maxRecDepth 100000
attribute [local irreducible] Inv

theorem prefix_spec (hcap : (toCNF AffineCap12.encode).Unsat)
    (hlifts : ∀ k : Fin 2,(toCNF (TriangleFreeLifts.encode k)).Unsat) (hmin : 18≤tau.rank)
    (E : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hE : E.eval=tau)
    (hsort : ∀ t,t+1<18 → keyNat (TC.bitsD (P := shape18) E t)≤keyNat (TC.bitsD (P := shape18) E (t+1))) :
    Inv (TC.envD (P := shape18) E (TC.choiceOf (P := shape18) E tauTable)) FlagNearFiveUpper10Capacity.encode ∧
    Ext (TC.stInputs shape18) FlagNearFiveUpper10Capacity.encode := by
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
  obtain ⟨hi,he⟩ := FlagNearFiveUpper10Capacity.append_spec E ch hE wi (((((((((((((be.trans pe).trans ne).trans fe).trans xe).trans ye).trans ze).trans ve).trans re).trans qe).trans le).trans me).trans ue).trans we)
  exact ⟨hi,((((((((((((((be.trans pe).trans ne).trans fe).trans xe).trans ye).trans ze).trans ve).trans re).trans qe).trans le).trans me).trans ue).trans we).trans he)⟩

end Sl3Rank.Sat.FlagSixCommonLinesCapacity
#print axioms Sl3Rank.Sat.FlagSixCommonLinesCapacity.prefix_spec
