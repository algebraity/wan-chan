import P_6_3.finite_certificate_chunking.PlanesScope
import P_6_3.finite_certificate_chunking.ThreesScope
import P_6_3.finite_certificate_chunking.SeedsScope
import P_6_3.finite_certificate_chunking.PairsScope
import P_6_3.finite_certificate_chunking.PlaneCoversScope
import P_6_3.finite_certificate_chunking.ThreeCoversScope
import P_6_3.finite_certificate_chunking.PlaneRepresentativesScope
import P_6_3.finite_certificate_chunking.ThreeRepresentativesScope
import P_6_3.plane_support_orbit_cover.FiniteIndices
import P_6_3.three_support_orbit_cover.FiniteIndices
import P_6_3.same_color_support_rank_15.SeedFiniteIndices
import P_6_3.natural_pair_annihilation_check.NatPairRecordCheck

open scoped BigOperators
namespace TanukiP63.Support.CachedFinite
open ChunkedSupportData
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def CachedPlaneCoverNatValid (i : Fin 10706) : Prop :=
  let cw := cachedPlaneCovers i
  let source := cachedPlaneRepresentatives cw.representative
  let target := sameColorCompactPlane (cachedPlanes i)
  NatProductsEqual (natMatrix 2 6 (compactPair source))
    (natMatrix 6 6 (coverInput cw).transpose)
    (natMatrix 2 2 (Matrix.of cw.embedding)) (natMatrix 2 6 (compactPair target)) ∧
  max 8 target.q ≤ max 8 source.q

instance (i : Fin 10706) : Decidable (CachedPlaneCoverNatValid i) := by
  unfold CachedPlaneCoverNatValid
  infer_instance

theorem cached_plane_cover_eq (i : Fin 10706) :
    CachedPlaneCoverNatValid i = PlaneCoverNatValid
      (sameColorCompactPlane (SameColorSupportData.planes i)) (PlaneCoverData.sameColorCover i) := by
  unfold CachedPlaneCoverNatValid
  simp only [←original_sameColorCoverChunks_get_eq,←original_planeRepresentativeChunks_get_eq,
    ←original_planeChunks_get_eq]
  rfl

def CachedThreeCoverNatValid (i : Fin 13800) : Prop :=
  let cw := cachedThreeCovers i
  let source := cachedThrees (cachedThreeRepresentatives cw.representative)
  let target := cachedThrees i
  NatProductsEqual (natMatrix 3 6 source.basis)
    (natMatrix 6 6 (Matrix.of (threeCoverTransport cw).input).transpose)
    (natMatrix 3 3 (Matrix.of cw.embedding)) (natMatrix 3 6 target.basis) ∧
  target.lower ≤ source.lower

instance (i : Fin 13800) : Decidable (CachedThreeCoverNatValid i) := by
  unfold CachedThreeCoverNatValid
  infer_instance

theorem cached_three_cover_eq (i : Fin 13800) :
    CachedThreeCoverNatValid i = ThreeCoverNatValid (SameColorSupportData.threes i)
      (ThreeCoverData.cover i) := by
  unfold CachedThreeCoverNatValid
  simp only [←original_threeCoverChunks_get_eq,←original_threeRepresentativeChunks_get_eq,
    ←original_threeChunks_get_eq]
  rfl

def CachedSelectedSourceValid (i : Fin 1510) : Prop :=
  let z := cachedThrees (cachedThreeRepresentatives i)
  (∀ k : Fin 13, NatProductEqual (natMatrix 2 3 (z.embeddings k)) (natMatrix 3 6 z.basis)
    (natMatrix 2 6 (sameColorPair (cachedPlanes (sameColorThreePlaneIndex z k))))) ∧
  12 * (z.lower - 1) < ∑ k : Fin 13, max 8 (cachedPlanes (sameColorThreePlaneIndex z k)).q

instance (i : Fin 1510) : Decidable (CachedSelectedSourceValid i) := by
  unfold CachedSelectedSourceValid
  infer_instance

theorem cached_selected_source_eq (i : Fin 1510) :
    CachedSelectedSourceValid i = ThreeFinite.SelectedSourceValid i := by
  unfold CachedSelectedSourceValid
  simp only [←original_threeRepresentativeChunks_get_eq,←original_threeChunks_get_eq,
    ←original_planeChunks_get_eq]
  rfl

def CachedSeedValid (i : Fin 492) : Prop :=
  let z := cachedSeeds i
  (∀ h : Fin 40, NatProductEqual (natMatrix 3 3 (SameColorAlignment.coefficients i h))
    (natMatrix 3 4 (CompactSupportData.kernels4 h)) (natMatrix 3 4 (z.embeddings h))) ∧
  (∀ k : Fin 40, NatProductEqual (natMatrix 3 4 (z.embeddings k)) (natMatrix 4 6 z.basis)
    (natMatrix 3 6 (cachedThrees (sameColorSeedThreeIndex z k)).basis)) ∧
  (39 * (z.lower - 1) < ∑ k : Fin 40, (cachedThrees (sameColorSeedThreeIndex z k)).lower) ∧
  13 ≤ z.lower

instance (i : Fin 492) : Decidable (CachedSeedValid i) := by
  unfold CachedSeedValid
  infer_instance

theorem cached_seed_eq (i : Fin 492) : CachedSeedValid i = SameColorFinite.SeedValid i := by
  unfold CachedSeedValid
  simp only [←original_seedChunks_get_eq,←original_threeChunks_get_eq]
  rfl

def CachedPairRecordNatValid (i : Fin 16218) : Prop :=
  let z := cachedPairs i
  13 ≤ (cachedSeeds z.seed).lower ∧
    (∀ a : Fin 4, NatImageAnnihilates (SameColorSupportData.projective (pairLeft z))
      (pairInput z) ((cachedSeeds z.seed).basis a)) ∧
    (∀ a : Fin 4, NatImageAnnihilates (SameColorSupportData.projective (pairRight z))
      (pairInput z) ((cachedSeeds z.seed).basis a))

instance (i : Fin 16218) : Decidable (CachedPairRecordNatValid i) := by
  unfold CachedPairRecordNatValid
  infer_instance

theorem cached_pair_eq (i : Fin 16218) :
    CachedPairRecordNatValid i = PairRecordNatValid (SameColorSupportData.pairs i) := by
  unfold CachedPairRecordNatValid
  simp only [←original_pairChunks_get_eq,←original_seedChunks_get_eq]
  rfl

#print axioms cached_plane_cover_eq
#print axioms cached_three_cover_eq
#print axioms cached_selected_source_eq
#print axioms cached_seed_eq
#print axioms cached_pair_eq
end
end TanukiP63.Support.CachedFinite
