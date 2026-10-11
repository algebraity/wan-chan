import C_6_2.local_hyperplane_rank_8_direct.Data

open scoped BigOperators
namespace TanukiC62.PackedCoverage
open LocalGeneric LocalB HyperplaneCertificate HyperplaneEquation
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option synthInstance.maxSize 100000

theorem mask_xor_point (a b : Nat) (r : Fin 4) :
    (mask (Nat.xor a b) : V4) r = mask a r + mask b r := by
  exact maskCoefficient_xor a b r.val

theorem mask_fold_xor_point (ls : List Nat) (r : Fin 4) :
    (mask (ls.foldl Nat.xor 0) : V4) r = (ls.map (fun m => (mask m : V4) r)).sum := by
  have hfold : ∀ start,
      (mask (ls.foldl Nat.xor start) : V4) r =
        mask start r + (ls.map (fun m => (mask m : V4) r)).sum := by
    induction ls with
    | nil => intro start; simp
    | cons m ms ih =>
      intro start
      rw [List.foldl_cons, ih, mask_xor_point]
      simp [List.map_cons, List.sum_cons, add_assoc]
  simpa [mask] using hfold 0

def packedProduct (p : Fin 7) (f : Fin 4096) (a : Fin 8) (x : Fin 16) : Nat :=
  (List.ofFn (fun i : Fin 4 =>
    if x.val.testBit i.val then outputMask p f (supportColumn p a i) else 0)).foldl Nat.xor 0

theorem packed_product_bridge (p : Fin 7) (f : Fin 4096) (a : Fin 8) (x : Fin 16) :
    (supportMatrix p f a).mulVec (mask x.val) = (mask (packedProduct p f a x) : V4) := by
  funext r
  change (∑ i : Fin 4, mask (outputMask p f (supportColumn p a i)) r * mask x.val i) = _
  unfold packedProduct
  rw [mask_fold_xor_point, List.map_ofFn, Fin.sum_ofFn]
  apply Finset.sum_congr rfl
  intro i _
  cases hx : x.val.testBit i.val <;> simp [mask, hx]

def packedBasisValid (p : Fin 7) (f : Fin 4096) : Prop :=
  ∀ a ∈ basisUnits p, ∀ x : Fin 16, x ≠ 0 → packedProduct p f a x ≠ 0

theorem basisValid_implies_packed (p : Fin 7) (f : Fin 4096) (h : basisValid p f) :
    packedBasisValid p f := by
  intro a ha x hx hz
  apply h a ha x hx
  rw [packed_product_bridge, hz]
  funext r
  simp [mask]

-- One profile per kernel declaration, to release reduction caches between profiles.
theorem packed_coverage_profile_0 : ∀ (f : Fin 4096), packedBasisValid 0 f →
    casePattern (caseIndex 0 f) = 0 ∧ caseFree (caseIndex 0 f) = f := by
  unfold packedBasisValid
  decide +kernel

#print axioms packed_coverage_profile_0

-- One profile per kernel declaration, to release reduction caches between profiles.
theorem packed_coverage_profile_1 : ∀ (f : Fin 4096), packedBasisValid 1 f →
    casePattern (caseIndex 1 f) = 1 ∧ caseFree (caseIndex 1 f) = f := by
  unfold packedBasisValid
  decide +kernel

#print axioms packed_coverage_profile_1

-- One profile per kernel declaration, to release reduction caches between profiles.
theorem packed_coverage_profile_2 : ∀ (f : Fin 4096), packedBasisValid 2 f →
    casePattern (caseIndex 2 f) = 2 ∧ caseFree (caseIndex 2 f) = f := by
  unfold packedBasisValid
  decide +kernel

#print axioms packed_coverage_profile_2

-- One profile per kernel declaration, to release reduction caches between profiles.
theorem packed_coverage_profile_3 : ∀ (f : Fin 4096), packedBasisValid 3 f →
    casePattern (caseIndex 3 f) = 3 ∧ caseFree (caseIndex 3 f) = f := by
  unfold packedBasisValid
  decide +kernel

#print axioms packed_coverage_profile_3

-- One profile per kernel declaration, to release reduction caches between profiles.
theorem packed_coverage_profile_4 : ∀ (f : Fin 4096), packedBasisValid 4 f →
    casePattern (caseIndex 4 f) = 4 ∧ caseFree (caseIndex 4 f) = f := by
  unfold packedBasisValid
  decide +kernel

#print axioms packed_coverage_profile_4

-- One profile per kernel declaration, to release reduction caches between profiles.
theorem packed_coverage_profile_5 : ∀ (f : Fin 4096), packedBasisValid 5 f →
    casePattern (caseIndex 5 f) = 5 ∧ caseFree (caseIndex 5 f) = f := by
  unfold packedBasisValid
  decide +kernel

#print axioms packed_coverage_profile_5

-- One profile per kernel declaration, to release reduction caches between profiles.
theorem packed_coverage_profile_6 : ∀ (f : Fin 4096), packedBasisValid 6 f →
    casePattern (caseIndex 6 f) = 6 ∧ caseFree (caseIndex 6 f) = f := by
  unfold packedBasisValid
  decide +kernel

#print axioms packed_coverage_profile_6

theorem packed_coverage : ∀ (p : Fin 7) (f : Fin 4096), packedBasisValid p f →
    casePattern (caseIndex p f) = p ∧ caseFree (caseIndex p f) = f := by
  intro p
  fin_cases p
  · exact packed_coverage_profile_0
  · exact packed_coverage_profile_1
  · exact packed_coverage_profile_2
  · exact packed_coverage_profile_3
  · exact packed_coverage_profile_4
  · exact packed_coverage_profile_5
  · exact packed_coverage_profile_6

theorem field_coverage (p : Fin 7) (f : Fin 4096) (h : basisValid p f) :
    casePattern (caseIndex p f) = p ∧ caseFree (caseIndex p f) = f :=
  packed_coverage p f (basisValid_implies_packed p f h)

#print axioms packed_product_bridge
#print axioms basisValid_implies_packed
#print axioms packed_coverage
#print axioms field_coverage
end
end TanukiC62.PackedCoverage
