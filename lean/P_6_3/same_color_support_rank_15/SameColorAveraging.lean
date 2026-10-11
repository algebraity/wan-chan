import P_6_3.sparse_product_minor_check.NatMatrixEquality
import P_6_3.sparse_product_minor_check.SameColorPlaneNatCheck

open scoped BigOperators
namespace TanukiP63.Support
noncomputable section
set_option maxHeartbeats 0

def sameColorThreePlaneIndex (z : SameColorSupportData.ThreeWitness) (k : Fin 13) :
    Fin 10706 := ⟨z.planeIndices k % 10706, Nat.mod_lt _ (by decide)⟩

def sameColorSeedThreeIndex (z : SameColorSupportData.SeedWitness) (k : Fin 40) :
    Fin 13800 := ⟨z.threeIndices k % 13800, Nat.mod_lt _ (by decide)⟩

def SameColorThreeEmbeddingNatValid (z : SameColorSupportData.ThreeWitness) : Prop :=
  ∀ k : Fin 13, NatProductEqual (natMatrix 2 3 (z.embeddings k))
    (natMatrix 3 6 z.basis)
    (natMatrix 2 6 (sameColorPair (SameColorSupportData.planes (sameColorThreePlaneIndex z k))))

def SameColorThreeEmbeddingValid (z : SameColorSupportData.ThreeWitness) : Prop :=
  ∀ k : Fin 13,
    sameColorPair (SameColorSupportData.planes (sameColorThreePlaneIndex z k)) =
      family z.basis z.embeddings k

def SameColorThreeThreshold (z : SameColorSupportData.ThreeWitness) : Prop :=
  12 * (z.lower - 1) < ∑ k : Fin 13,
    max 8 (SameColorSupportData.planes (sameColorThreePlaneIndex z k)).q

theorem same_color_three_embedding_of_nat_check (z : SameColorSupportData.ThreeWitness)
    (h : SameColorThreeEmbeddingNatValid z) : SameColorThreeEmbeddingValid z := by
  intro k
  have hm := matrix_product_equal_of_nat_check (z.embeddings k) z.basis
    (sameColorPair (SameColorSupportData.planes (sameColorThreePlaneIndex z k))) (h k)
  funext a i
  exact (congrFun (congrFun hm a) i).symm

/-- Every numerical premise remains explicit. The leaf plane bounds may be
inherited through a checked cover, rather than checked direct target minors. -/
theorem same_color_three_bound {r : Nat}
    (u : Fin r → VecIn) (z : SameColorSupportData.ThreeWitness)
    (hemb : SameColorThreeEmbeddingValid z)
    (hcap : ActivityCap z.embeddings 12) (hthreshold : SameColorThreeThreshold z)
    (hplanes : ∀ k : Fin 13,
      max 8 (SameColorSupportData.planes (sameColorThreePlaneIndex z k)).q ≤
        count u (sameColorPair (SameColorSupportData.planes (sameColorThreePlaneIndex z k)))) :
    z.lower ≤ count u z.basis := by
  apply averaged_lower u z.basis z.embeddings 12 z.lower hcap
    (fun k => max 8 (SameColorSupportData.planes (sameColorThreePlaneIndex z k)).q)
  · intro k
    rw [← hemb k]
    exact hplanes k
  · exact hthreshold

theorem same_color_three_bound_of_nat_check {r : Nat}
    (u : Fin r → VecIn) (z : SameColorSupportData.ThreeWitness)
    (hemb : SameColorThreeEmbeddingNatValid z)
    (hcap : ActivityCap z.embeddings 12) (hthreshold : SameColorThreeThreshold z)
    (hplanes : ∀ k : Fin 13,
      max 8 (SameColorSupportData.planes (sameColorThreePlaneIndex z k)).q ≤
        count u (sameColorPair (SameColorSupportData.planes (sameColorThreePlaneIndex z k)))) :
    z.lower ≤ count u z.basis :=
  same_color_three_bound u z (same_color_three_embedding_of_nat_check z hemb)
    hcap hthreshold hplanes

def SameColorSeedEmbeddingNatValid (z : SameColorSupportData.SeedWitness) : Prop :=
  ∀ k : Fin 40, NatProductEqual (natMatrix 3 4 (z.embeddings k))
    (natMatrix 4 6 z.basis)
    (natMatrix 3 6 (SameColorSupportData.threes (sameColorSeedThreeIndex z k)).basis)

def SameColorSeedEmbeddingValid (z : SameColorSupportData.SeedWitness) : Prop :=
  ∀ k : Fin 40,
    (SameColorSupportData.threes (sameColorSeedThreeIndex z k)).basis =
      family z.basis z.embeddings k

def SameColorSeedThreshold (z : SameColorSupportData.SeedWitness) : Prop :=
  39 * (z.lower - 1) < ∑ k : Fin 40,
    (SameColorSupportData.threes (sameColorSeedThreeIndex z k)).lower

theorem same_color_seed_embedding_of_nat_check (z : SameColorSupportData.SeedWitness)
    (h : SameColorSeedEmbeddingNatValid z) : SameColorSeedEmbeddingValid z := by
  intro k
  have hm := matrix_product_equal_of_nat_check (z.embeddings k) z.basis
    (SameColorSupportData.threes (sameColorSeedThreeIndex z k)).basis (h k)
  funext a i
  exact (congrFun (congrFun hm a) i).symm

/-- The forty target-three bounds may themselves be inherited from1510
representatives. No unused target-three embedding theorem is required. -/
theorem same_color_seed_bound {r : Nat}
    (u : Fin r → VecIn) (z : SameColorSupportData.SeedWitness)
    (hemb : SameColorSeedEmbeddingValid z)
    (hcap : ActivityCap z.embeddings 39) (hthreshold : SameColorSeedThreshold z)
    (hthrees : ∀ k : Fin 40,
      (SameColorSupportData.threes (sameColorSeedThreeIndex z k)).lower ≤
        count u (SameColorSupportData.threes (sameColorSeedThreeIndex z k)).basis) :
    z.lower ≤ count u z.basis := by
  apply averaged_lower u z.basis z.embeddings 39 z.lower hcap
    (fun k => (SameColorSupportData.threes (sameColorSeedThreeIndex z k)).lower)
  · intro k
    rw [← hemb k]
    exact hthrees k
  · exact hthreshold

theorem same_color_seed_bound_of_nat_check {r : Nat}
    (u : Fin r → VecIn) (z : SameColorSupportData.SeedWitness)
    (hemb : SameColorSeedEmbeddingNatValid z)
    (hcap : ActivityCap z.embeddings 39) (hthreshold : SameColorSeedThreshold z)
    (hthrees : ∀ k : Fin 40,
      (SameColorSupportData.threes (sameColorSeedThreeIndex z k)).lower ≤
        count u (SameColorSupportData.threes (sameColorSeedThreeIndex z k)).basis) :
    z.lower ≤ count u z.basis :=
  same_color_seed_bound u z (same_color_seed_embedding_of_nat_check z hemb)
    hcap hthreshold hthrees

#print axioms same_color_three_embedding_of_nat_check
#print axioms same_color_three_bound
#print axioms same_color_three_bound_of_nat_check
#print axioms same_color_seed_embedding_of_nat_check
#print axioms same_color_seed_bound
#print axioms same_color_seed_bound_of_nat_check
end
end TanukiP63.Support
