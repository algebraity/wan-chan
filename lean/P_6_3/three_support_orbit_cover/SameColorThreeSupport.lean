import P_6_3.three_support_orbit_cover.SelectedSources
import P_6_3.three_support_orbit_cover.TargetCovers
import P_6_3.plane_support_orbit_cover.SameColorPlaneSupport
import P_6_3.natural_product_transport_check.CompactTransportChecks
namespace TanukiP63.Support.ThreeFinite
noncomputable section
set_option maxHeartbeats 0

theorem all_original_same_color_three_support
    (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut) (he : coefficientExact u v w) :
    ∀ i : Fin 13800, (SameColorSupportData.threes i).lower ≤ count u (SameColorSupportData.threes i).basis :=
  all_same_color_three_support PlaneFinite.all_original_same_color_plane_support
    (fun a => (all_original_selected_source_valid a).1) selected_source_activity_cap
    (fun a => (all_original_selected_source_valid a).2)
    (fun g => (CompactAssembly.all_compact_transport_actual_valid g).1)
    (fun g => (CompactAssembly.all_compact_transport_actual_valid g).2)
    all_original_three_cover_valid u v w he
#print axioms all_original_same_color_three_support
end
end TanukiP63.Support.ThreeFinite
