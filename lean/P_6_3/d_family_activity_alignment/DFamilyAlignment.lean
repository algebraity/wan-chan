import P_6_3.compact_support_averaging_lower_bound.CompactSupportData
import P_6_3.same_color_support_rank_15.SameColorSupportData

namespace TanukiP63.DFamilyAlignment
noncomputable section

/-- One deduplicated literal permutation, scoped to all original three-space indices. -/
def forwardCodes : Fin 1 → Nat := ![300771807240918]
def inverseCodes : Fin 1 → Nat := ![300771807240918]
def familyPermutationIndex (_ : Fin 13800) : Fin 1 := 0
def uniqueForward (p : Fin 1) (t : Fin 13) : Fin 13 :=
  ⟨(forwardCodes p / 13^t.val)%13, Nat.mod_lt _ (by decide)⟩
def uniqueInverse (p : Fin 1) (t : Fin 13) : Fin 13 :=
  ⟨(inverseCodes p / 13^t.val)%13, Nat.mod_lt _ (by decide)⟩
def permutation (h : Fin 13800) : Fin 13 → Fin 13 :=
  uniqueForward (familyPermutationIndex h)
def inversePermutation (h : Fin 13800) : Fin 13 → Fin 13 :=
  uniqueInverse (familyPermutationIndex h)

/-- All original fieldCube words equal this one literal word; finite proof pending. -/
def uniqueEmbeddingWords : Fin 1 → Nat := ![7542320445675980234044384206710163585]
def familyWordIndex (_ : Fin 13800) : Fin 1 := 0
def familyWord (h : Fin 13800) : Nat := uniqueEmbeddingWords (familyWordIndex h)
def alignedEmbedding (h : Fin 13800) (t : Fin 13) : Fin 2 → Fin 3 → F3 :=
  CompactSupportData.kernels3 (permutation h t)

/- The target field theorem is:
  ∀ h t a b, (SameColorSupportData.threes h).embeddings t a b = alignedEmbedding h t a b.
  These definitions alone do not prove it or a capacity theorem. -/
end
end TanukiP63.DFamilyAlignment
