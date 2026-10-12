import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAddressChecks

namespace TanukiP62.OutputCodeObstruction
open OutputGraphObstruction RawSyndromeCover
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def representativeBlockCheck (start : Nat) (frame : Nat → RawChoiceFrame)
    (count : Nat → Nat) (target : Nat → Nat → Nat)
    (a : Array RawRepresentativeCode) (inverse : Array RawDomainInverse) : Bool :=
  (a.toList.zip inverse.toList).zipIdx.all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 && representativeAddressCheck (start+t.2)
      (frame t.1.1.familyIndex) (count t.1.1.familyIndex) (target t.1.1.familyIndex) t.1.1)

/-- Exact bounded lengths make every indexed representative and inverse
occur together in the saved zipped payload; no truncated record is accepted. -/
theorem representative_block_fields (start : Nat) (frame : Nat → RawChoiceFrame)
    (count : Nat → Nat) (target : Nat → Nat → Nat)
    (a : Array RawRepresentativeCode) (inverse : Array RawDomainInverse)
    (h : representativeBlockCheck start frame count target a inverse=true)
    (i : Nat) (hi : i<a.size) (hii : i < inverse.size) :
    representativePayloadCheck a[i]! inverse[i]! =true ∧
    representativeAddressCheck (start+i) (frame a[i]!.familyIndex) (count a[i]!.familyIndex)
      (target a[i]!.familyIndex) a[i]! =true := by
  have hm : ((a[i]!,inverse[i]!),i) ∈ (a.toList.zip inverse.toList).zipIdx := by
    apply List.mk_mem_zipIdx_iff_getElem?.mpr
    apply List.getElem?_eq_some_iff.mpr
    refine ⟨by simp only [List.length_zip,Array.length_toList];omega,?_⟩
    simp only [List.getElem_zip,Array.getElem_toList,getElem!_pos a i hi,getElem!_pos inverse i hii]
  simpa only [Bool.and_eq_true] using (List.all_eq_true.mp h _ hm)

#print axioms representative_block_fields
end TanukiP62.OutputCodeObstruction
