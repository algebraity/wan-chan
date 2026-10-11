import P_6_3.d_family_activity_alignment.DFamilyAlignment
import P_6_3.compact_support_averaging_lower_bound.CanonicalKernel3Activity

namespace TanukiP63.Support.DScope
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def commonD : Fin 13 → Fin 2 → Fin 3 → F3 :=
  SameColorSupportData.fieldCube 13 2 3 7542320445675980234044384206710163585

/-- Structural field-valued equality of every original embedding, before any
coordinate evaluation. No numerical word assertion is assumed. -/
theorem original_embedding_array_constant :
    SameColorSupportData.threeArray.map (fun z => z.embeddings) =
      Array.replicate 13800 commonD := by
  apply Array.toList_inj.1
  simp only [Array.toList_map, Array.toList_replicate]
  rfl

theorem original_embedding_constant (i : Fin 13800) :
    (SameColorSupportData.threes i).embeddings=commonD := by
  have hi : i.val<SameColorSupportData.threeArray.size := by
    change i.val<13800
    exact i.isLt
  have ho := congrArg (fun a : Array (Fin 13 → Fin 2 → Fin 3 → F3) => a[i.val]?)
    original_embedding_array_constant
  simp only [Array.getElem?_map,Array.getElem?_eq_getElem hi,Option.map_some,
    Array.getElem?_replicate,if_pos i.isLt,Option.some.injEq] at ho
  exact ho

theorem commonD_exact : commonD=CompactSupportData.kernels3 := by
  unfold commonD SameColorSupportData.fieldCube SameColorSupportData.fieldDigit
    CompactSupportData.kernels3 CompactSupportData.kernel3Codes
    CompactSupportData.fieldMatrix CompactSupportData.fieldDigit
  decide +kernel

theorem all_original_d_canonical (i : Fin 13800) :
    (SameColorSupportData.threes i).embeddings=CompactSupportData.kernels3 :=
  (original_embedding_constant i).trans commonD_exact

theorem all_original_d_activity (i : Fin 13800) :
    ActivityCap (SameColorSupportData.threes i).embeddings 12 := by
  rw [all_original_d_canonical]
  exact CompactAssembly.canonical_kernel3_activity

theorem unique_forward_identity : ∀ p : Fin 1,DFamilyAlignment.uniqueForward p=id := by
  decide +kernel

theorem unique_inverse_identity : ∀ p : Fin 1,DFamilyAlignment.uniqueInverse p=id := by
  decide +kernel

theorem original_permutation_identity (i : Fin 13800) :
    DFamilyAlignment.permutation i=id :=
  unique_forward_identity (DFamilyAlignment.familyPermutationIndex i)

theorem original_inverse_identity (i : Fin 13800) :
    DFamilyAlignment.inversePermutation i=id :=
  unique_inverse_identity (DFamilyAlignment.familyPermutationIndex i)

theorem original_inverse_laws (i : Fin 13800) (t : Fin 13) :
    DFamilyAlignment.inversePermutation i (DFamilyAlignment.permutation i t)=t ∧
    DFamilyAlignment.permutation i (DFamilyAlignment.inversePermutation i t)=t := by
  rw [original_permutation_identity,original_inverse_identity]
  exact ⟨rfl,rfl⟩

#print axioms original_embedding_array_constant
#print axioms commonD_exact
#print axioms all_original_d_canonical
#print axioms all_original_d_activity
#print axioms original_inverse_laws
end
end TanukiP63.Support.DScope
