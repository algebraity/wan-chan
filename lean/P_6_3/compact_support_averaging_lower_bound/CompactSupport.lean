import P_6_3.plane_support_orbit_cover.CompactCovers
import P_6_3.plane_support_orbit_cover.Representatives
import P_6_3.natural_product_transport_check.CompactTransportChecks
import P_6_3.compact_support_averaging_lower_bound.CompactSeedChecks

namespace TanukiP63.Support.CompactAssembly
noncomputable section
set_option maxHeartbeats 0

theorem all_original_compact_plane_support
    (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut) (he : coefficientExact u v w) :
    ∀ i : Fin 946, max 8 (CompactSupportData.planes i).q ≤
      count u (compactPair (CompactSupportData.planes i)) :=
  all_compact_plane_support PlaneFinite.all_plane_representatives_nat_valid
    all_compact_transport_actual_valid PlaneFinite.all_compact_cover_nat_valid u v w he

theorem all_original_compact_seed_support
    (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut) (he : coefficientExact u v w) :
    ∀ s : Fin 9, (CompactSupportData.seeds s).lower ≤ count u (CompactSupportData.seeds s).basis :=
  fun s => compact_seed_support u v w he (all_original_compact_plane_support u v w he)
    s (all_compact_seed_scope s) (all_compact_seed_sums_valid s)

#print axioms all_original_compact_plane_support
#print axioms all_original_compact_seed_support
end
end TanukiP63.Support.CompactAssembly
