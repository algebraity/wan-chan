import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSoundness
import P_6_2.output_graph_branch_cover_verification.TypedRows

namespace TanukiP62.OutputCodeObstruction
open BooleanField DistinctOutputProfile ThirteenSyndrome OutputGraphSymmetry OutputGraphObstruction
open OutputGraphBranchCover
noncomputable section
set_option maxHeartbeats 0

def orderedGenerator (r : RawRepresentativeCode) : Coeff →ₗ[F2] Slots :=
  (generator r).comp (domainMap r)

theorem representative_structural_sound (r : RawRepresentativeCode) (inverse : RawDomainInverse)
    (h : representativeCheck r inverse=true) :
    Function.Injective (orderedGenerator r) ∧ (syndromeMap r).comp (orderedGenerator r)=0 ∧
      ∀ q : Fin 256,r.orderedWeights[q.val]! = PrefixRefinedCode.naturalWeight (orderedGenerator r (decodeWord q)) := by
  have hh : r.caseIndex<2431 ∧ r.familyIndex<14 ∧ r.singletonWord<2^32 ∧
      arrayCheck 13 32 r.syndromeColumns=true ∧ arrayCheck 8 8192 r.kernelGenerators=true ∧
      syndromeMinorCheck r=true ∧ generatorMinorCheck r=true ∧ zeroSyndromeCheck r=true ∧
      profileTransposeCheck r=true ∧ parityTransposeCheck r=true ∧ domainInverseCheck r inverse=true ∧
      orderedWeightsCheck r=true := by
    simpa only [representativeCheck,Bool.and_eq_true,decide_eq_true_eq,and_assoc] using h
  obtain ⟨_,_,_,_,_,_,hg,hz,_,_,hd,hw⟩ := hh
  refine ⟨(generator_minor_sound r hg).comp (domain_inverse_sound r inverse hd),?_,?_⟩
  · rw [orderedGenerator,← LinearMap.comp_assoc,zero_syndrome_sound r hz,LinearMap.zero_comp]
  · exact ordered_weights_sound r hw

/-- This join consumes only the actual case weight getter equality. Native
profile rows and original-point metadata do not serve as logical premises. -/
theorem no_true_representative_graph (r : RawRepresentativeCode) (inverse : RawDomainInverse)
    (h : representativeCheck r inverse=true) (c : BranchLookup)
    (hweights : ∀ q : Fin 256,c.weight q.val=r.orderedWeights[q.val]!)
    (hno : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights c) F) :
    ¬∃ F : Coeff →ₗ[F2] Packed,Necessary
      (fun q => PrefixRefinedCode.naturalWeight (orderedGenerator r (decodeWord q))) F := by
  have he : (fun q => PrefixRefinedCode.naturalWeight (orderedGenerator r (decodeWord q)))=caseWeights c := by
    funext q
    exact ((representative_structural_sound r inverse h).2.2 q).symm.trans (hweights q).symm
  rw [he]
  exact hno

#print axioms representative_structural_sound
#print axioms no_true_representative_graph
end
end TanukiP62.OutputCodeObstruction
