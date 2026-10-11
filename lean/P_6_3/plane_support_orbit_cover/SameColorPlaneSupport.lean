import P_6_3.plane_support_orbit_cover.SameColorCovers
import P_6_3.plane_support_orbit_cover.Representatives
import P_6_3.natural_product_transport_check.CompactTransportChecks
namespace TanukiP63.Support.PlaneFinite
noncomputable section
set_option maxHeartbeats 0

theorem all_original_same_color_plane_support
    (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut) (he : coefficientExact u v w) :
    ∀ i : Fin 10706, max 8 (SameColorSupportData.planes i).q ≤
      count u (sameColorPair (SameColorSupportData.planes i)) :=
  all_same_color_plane_support all_plane_representatives_nat_valid
    CompactAssembly.all_compact_transport_actual_valid all_original_same_color_cover_nat_valid u v w he
#print axioms all_original_same_color_plane_support
end
end TanukiP63.Support.PlaneFinite
