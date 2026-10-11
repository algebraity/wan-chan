import P_6_3.compact_support_averaging_lower_bound.Planes
import P_6_3.compact_support_averaging_lower_bound.CompactSupportData

open scoped BigOperators
namespace TanukiP63.Support
noncomputable section
set_option maxHeartbeats 500000
set_option maxRecDepth 100000

def pairColumns (c : Fin 12) : Fin 2 × Fin 6 :=
  (⟨c.val/6,by omega⟩,⟨c.val%6,Nat.mod_lt _ (by decide)⟩)

def compactPair (z : CompactSupportData.PlaneWitness) : Fin 2 → VecIn := ![z.a,z.b]
def compactInputMinor (z : CompactSupportData.PlaneWitness) : Matrix (Fin 2) (Fin 2) F3 :=
  Matrix.of (fun i j => compactPair z j (z.inputRows i))
def compactProductMinor (z : CompactSupportData.PlaneWitness) : Matrix (Fin z.q) (Fin z.q) F3 :=
  (productMatrix (compactPair z)).submatrix z.rows (fun i => pairColumns (z.columns i))

def CompactPlaneValid (z : CompactSupportData.PlaneWitness) : Prop :=
  Matrix.of z.inputInverse * compactInputMinor z=1 ∧ compactProductMinor z * Matrix.of z.inverse=1

instance compactPlaneValidDecidable (z : CompactSupportData.PlaneWitness) : Decidable (CompactPlaneValid z) := by
  unfold CompactPlaneValid
  infer_instance

theorem compact_plane_bound {r : Nat} (u v : Fin r → VecIn) (w : Fin r → VecOut)
    (he : coefficientExact u v w) (z : CompactSupportData.PlaneWitness) (hz : CompactPlaneValid z) :
    max 8 z.q≤count u (compactPair z) := by
  apply max_le
  · exact inverse_input_plane_eight u v w he (compactPair z) z.inputRows (Matrix.of z.inputInverse) hz.1
  · exact inverse_minor_support u v w he (compactPair z) z.rows
      (fun i => pairColumns (z.columns i)) (Matrix.of z.inverse) hz.2

-- Single actual witness benchmark, not a whole-certificate claim.
theorem first_compact_plane_valid : CompactPlaneValid (CompactSupportData.planes 0) := by
  decide +kernel

#print axioms compact_plane_bound
#print axioms first_compact_plane_valid
end
end TanukiP63.Support
