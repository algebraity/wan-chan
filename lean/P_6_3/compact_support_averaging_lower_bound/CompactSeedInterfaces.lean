import P_6_3.sparse_product_minor_check.NatMatrixEquality
import P_6_3.compact_support_averaging_lower_bound.CanonicalKernel3Activity
import P_6_3.compact_support_averaging_lower_bound.CanonicalKernel4Activity

open scoped BigOperators
namespace TanukiP63.Support.CompactAssembly
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def natMatrixMul {m q n : Nat} (a : Matrix (Fin m) (Fin q) Nat)
    (b : Matrix (Fin q) (Fin n) Nat) : Matrix (Fin m) (Fin n) Nat :=
  fun i j => (∑ k : Fin q,a i k*b k j)%3

theorem nat_matrix_mul_cast {m q n : Nat} (a : Matrix (Fin m) (Fin q) Nat)
    (b : Matrix (Fin q) (Fin n) Nat) : castMatrix (natMatrixMul a b)=castMatrix a*castMatrix b := by
  ext i j
  exact (nat_dot_mod_sound (fun k => a i k) (fun k => b k j)
    ((∑ k : Fin q,a i k*b k j)%3) (by simp)).symm

def compactPlaneIndex (s : Fin 9) (h : Fin 40) (m : Fin 13) : Fin 946 :=
  ⟨((CompactSupportData.seeds s).planeIndices h m)%946,Nat.mod_lt _ (by decide)⟩

def compactPlaneBound (s : Fin 9) (h : Fin 40) (m : Fin 13) : Nat :=
  max 8 (CompactSupportData.planes (compactPlaneIndex s h m)).q

def CompactSeedNatScope (s : Fin 9) (h : Fin 40) (m : Fin 13) : Prop :=
  (CompactSupportData.seeds s).planeIndices h m<946 ∧
  NatProductEqual (natMatrix 2 3 (Matrix.of (CompactSupportData.kernels3 m)))
    (natMatrixMul (natMatrix 3 4 (Matrix.of (CompactSupportData.kernels4 h)))
      (natMatrix 4 6 (Matrix.of (CompactSupportData.seeds s).basis)))
    (natMatrix 2 6 (Matrix.of (compactPair (CompactSupportData.planes (compactPlaneIndex s h m)))))

instance (s : Fin 9) (h : Fin 40) (m : Fin 13) : Decidable (CompactSeedNatScope s h m) := by
  unfold CompactSeedNatScope
  infer_instance

def CompactSeedScope (s : Fin 9) (h : Fin 40) (m : Fin 13) : Prop :=
  (CompactSupportData.seeds s).planeIndices h m<946 ∧
  family (family (CompactSupportData.seeds s).basis CompactSupportData.kernels4 h)
    CompactSupportData.kernels3 m =
    compactPair (CompactSupportData.planes (compactPlaneIndex s h m))

theorem compact_seed_scope_of_nat_check (s : Fin 9) (h : Fin 40) (m : Fin 13)
    (hz : CompactSeedNatScope s h m) : CompactSeedScope s h m := by
  refine ⟨hz.1,?_⟩
  have hm := nat_product_equal_sound _ _ _ hz.2
  simp only [nat_matrix_mul_cast,cast_nat_matrix] at hm
  funext a i
  have hh := congrFun (congrFun hm a) i
  simpa only [family,combine,Matrix.mul_apply,Matrix.of_apply] using hh

def CompactSeedSumValid (s : Fin 9) : Prop :=
  (∀ h : Fin 40,12*((CompactSupportData.seeds s).threeBounds h-1)<
    ∑ m : Fin 13,compactPlaneBound s h m) ∧
  39*((CompactSupportData.seeds s).lower-1)<∑ h : Fin 40,(CompactSupportData.seeds s).threeBounds h

instance (s : Fin 9) : Decidable (CompactSeedSumValid s) := by
  unfold CompactSeedSumValid
  infer_instance

theorem compact_three_support
    (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut) (he : coefficientExact u v w)
    (hplanes : ∀ i : Fin 946,max 8 (CompactSupportData.planes i).q≤count u (compactPair (CompactSupportData.planes i)))
    (s : Fin 9) (h : Fin 40)
    (hscope : ∀ m : Fin 13,CompactSeedScope s h m) (hsums : CompactSeedSumValid s) :
    (CompactSupportData.seeds s).threeBounds h≤
      count u (family (CompactSupportData.seeds s).basis CompactSupportData.kernels4 h) := by
  apply averaged_lower u _ CompactSupportData.kernels3 12 _ canonical_kernel3_activity
    (compactPlaneBound s h)
  · intro m
    have hm := hplanes (compactPlaneIndex s h m)
    rw [← (hscope m).2] at hm
    exact hm
  · exact hsums.1 h

theorem compact_seed_support
    (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut) (he : coefficientExact u v w)
    (hplanes : ∀ i : Fin 946,max 8 (CompactSupportData.planes i).q≤count u (compactPair (CompactSupportData.planes i)))
    (s : Fin 9) (hscope : ∀ h m,CompactSeedScope s h m) (hsums : CompactSeedSumValid s) :
    (CompactSupportData.seeds s).lower≤count u (CompactSupportData.seeds s).basis := by
  apply averaged_lower u _ CompactSupportData.kernels4 39 _ canonical_kernel4_activity
    (CompactSupportData.seeds s).threeBounds
  · intro h
    exact compact_three_support u v w he hplanes s h (hscope h) hsums
  · exact hsums.2

#print axioms nat_matrix_mul_cast
#print axioms compact_seed_scope_of_nat_check
#print axioms compact_three_support
#print axioms compact_seed_support
end
end TanukiP63.Support.CompactAssembly
