import P_6_3.sparse_product_minor_check.SparseMinorCheck
import P_6_3.same_color_support_rank_15.SameColorSupportData

namespace TanukiP63.Support
noncomputable section
set_option maxHeartbeats 0

/-- The two immutable witness structures encode the same actual fields.
This explicit copy leaves every source table and original binding unchanged. -/
def sameColorCompactPlane (z : SameColorSupportData.PlaneWitness) :
    CompactSupportData.PlaneWitness :=
  { a := z.a, b := z.b, q := z.q, rows := z.rows, columns := z.columns,
    inverse := z.inverse, inputRows := z.inputRows, inputInverse := z.inputInverse }

def sameColorPair (z : SameColorSupportData.PlaneWitness) : Fin 2 → VecIn :=
  ![z.a,z.b]

def SameColorPlaneNatValid (z : SameColorSupportData.PlaneWitness) : Prop :=
  CompactPlaneNatValid (sameColorCompactPlane z)

instance (z : SameColorSupportData.PlaneWitness) : Decidable (SameColorPlaneNatValid z) := by
  unfold SameColorPlaneNatValid
  infer_instance

def SameColorPlaneValid (z : SameColorSupportData.PlaneWitness) : Prop :=
  CompactPlaneValid (sameColorCompactPlane z)

theorem same_color_plane_valid_of_nat_check (z : SameColorSupportData.PlaneWitness)
    (hz : SameColorPlaneNatValid z) : SameColorPlaneValid z :=
  compact_plane_valid_of_nat_check _ hz

/-- A verified natural modular witness gives the actual independent ordinary
formula support bound for the original same-color plane's two actual vectors. -/
theorem same_color_plane_bound {r : Nat}
    (u v : Fin r → VecIn) (w : Fin r → VecOut) (he : coefficientExact u v w)
    (z : SameColorSupportData.PlaneWitness) (hz : SameColorPlaneNatValid z) :
    max 8 z.q ≤ count u (sameColorPair z) := by
  exact compact_plane_bound u v w he (sameColorCompactPlane z)
    (same_color_plane_valid_of_nat_check z hz)

#print axioms same_color_plane_valid_of_nat_check
#print axioms same_color_plane_bound
end
end TanukiP63.Support
