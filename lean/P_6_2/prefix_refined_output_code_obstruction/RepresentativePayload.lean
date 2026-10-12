import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSoundness
import Mathlib.Data.List.Enum

namespace TanukiP62.OutputCodeObstruction
open OutputGraphObstruction
set_option maxHeartbeats 0

def orderedWeightsPayloadCheck (r : RawRepresentativeCode) : Bool :=
  arrayCheck 256 256 r.originalPoints && arrayCheck 256 14 r.orderedWeights &&
    ((r.originalPoints.toList.zip r.orderedWeights.toList).zipIdx).all (fun t =>
      (t.1.1 == BinaryMaps.rawAction 8 r.domainBasis t.2) &&
      (t.1.2 == wordWeight 13 (BinaryMaps.rawAction 8 r.kernelGenerators t.1.1)))

theorem weight_payload_sound (r : RawRepresentativeCode)
    (h : orderedWeightsPayloadCheck r=true) : orderedWeightsCheck r=true := by
  have hh : arrayCheck 256 256 r.originalPoints=true ∧ arrayCheck 256 14 r.orderedWeights=true ∧
      ∀ t ∈ (r.originalPoints.toList.zip r.orderedWeights.toList).zipIdx,
        ((t.1.1 == BinaryMaps.rawAction 8 r.domainBasis t.2) &&
        (t.1.2 == wordWeight 13 (BinaryMaps.rawAction 8 r.kernelGenerators t.1.1)))=true := by
    simpa only [orderedWeightsPayloadCheck,Bool.and_eq_true,List.all_eq_true,and_assoc] using h
  have hs := (array_check_sound _ _ _ hh.1).1
  have hw := (array_check_sound _ _ _ hh.2.1).1
  have facts (q : Fin 256) :
      r.originalPoints[q.val]! = BinaryMaps.rawAction 8 r.domainBasis q.val ∧
      r.orderedWeights[q.val]! = wordWeight 13
        (BinaryMaps.rawAction 8 r.kernelGenerators (BinaryMaps.rawAction 8 r.domainBasis q.val)) := by
    let xs := r.originalPoints.toList.zip r.orderedWeights.toList
    have hq : q.val<xs.length := by simp only [xs,List.length_zip,Array.length_toList,hs,hw,Nat.min_self];exact q.isLt
    have hqi : q.val<r.originalPoints.size := by rw [hs];exact q.isLt
    have hqw : q.val<r.orderedWeights.size := by rw [hw];exact q.isLt
    have hp : xs[q.val]'hq=(r.originalPoints[q.val]!,r.orderedWeights[q.val]!) := by
      simp only [xs,List.getElem_zip,Array.getElem_toList,getElem!_pos r.originalPoints q.val hqi,
        getElem!_pos r.orderedWeights q.val hqw]
    have hm : (xs[q.val]'hq,q.val) ∈ xs.zipIdx := by
      rw [List.mk_mem_zipIdx_iff_getElem?]
      exact List.getElem?_eq_getElem hq
    have ht := hh.2.2 _ hm
    rw [hp] at ht
    simp only [Bool.and_eq_true,beq_iff_eq] at ht
    exact ⟨ht.1,by simpa only [ht.1] using ht.2⟩
  simp only [orderedWeightsCheck,Bool.and_eq_true]
  refine ⟨⟨hh.1,hh.2.1⟩,?_⟩
  apply List.all_eq_true.mpr
  intro b hb
  obtain ⟨q,rfl⟩ := List.mem_ofFn.mp hb
  simp only [id,Bool.and_eq_true,beq_iff_eq]
  exact facts q

/-- Only the ordered-weight loop is replaced; every original structural
condition is retained before the semantic representative theorem is used. -/
def representativePayloadCheck (r : RawRepresentativeCode) (inverse : RawDomainInverse) : Bool :=
  decide (r.caseIndex<2431) && decide (r.familyIndex<14) && decide (r.singletonWord<2^32) &&
    arrayCheck 13 32 r.syndromeColumns && arrayCheck 8 8192 r.kernelGenerators &&
    syndromeMinorCheck r && generatorMinorCheck r && zeroSyndromeCheck r &&
    profileTransposeCheck r && parityTransposeCheck r && domainInverseCheck r inverse && orderedWeightsPayloadCheck r

theorem representative_payload_sound (r : RawRepresentativeCode) (inverse : RawDomainInverse)
    (h : representativePayloadCheck r inverse=true) : representativeCheck r inverse=true := by
  simp only [representativePayloadCheck,Bool.and_eq_true] at h
  simp only [representativeCheck,Bool.and_eq_true]
  exact ⟨h.1,weight_payload_sound r h.2⟩

#print axioms weight_payload_sound
#print axioms representative_payload_sound
end TanukiP62.OutputCodeObstruction
