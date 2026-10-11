import P_6_3.same_color_support_rank_15.SeedChecks
import P_6_3.three_support_orbit_cover.SameColorThreeSupport
namespace TanukiP63.Support.SameColorFinite
noncomputable section
set_option maxHeartbeats 0

theorem all_original_same_color_seed_support
    (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut) (he : coefficientExact u v w) :
    ∀ i : Fin 492, (SameColorSupportData.seeds i).lower ≤ count u (SameColorSupportData.seeds i).basis :=
  all_same_color_seed_support ThreeFinite.all_original_same_color_three_support
    (fun a => (all_original_seed_valid a).2.1)
    (fun a => seed_activity_cap a (all_original_seed_valid a))
    (fun a => (all_original_seed_valid a).2.2.1) u v w he
#print axioms all_original_same_color_seed_support
end
end TanukiP63.Support.SameColorFinite
