import P_6_3.same_color_support_rank_15.SeedSupport
import P_6_3.natural_pair_annihilation_check.PairChecks
import P_6_3.pair_key_scope.FiniteKeys
namespace TanukiP63.Support.SameColorComplete
noncomputable section
set_option maxHeartbeats 0

theorem all_original_same_color_pair_support
    (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut) (he : coefficientExact u v w) :
    ∀ i j : Fin 364, i ≠ j → SameColorSupportData.colors i = SameColorSupportData.colors j →
      SameColorSupportData.colors i < 4 → ∃ e : Fin 4 → VecIn,
        13 ≤ count u e ∧
        (∀ a, linearEval (SameColorSupportData.projective i) (e a) = 0) ∧
        (∀ a, linearEval (SameColorSupportData.projective j) (e a) = 0) :=
  all_same_color_pair_support PairFinite.all_original_pair_record_valid
    PairKeyScope.all_original_same_color_pair_key_coverage SameColorFinite.all_original_same_color_seed_support
    (fun g => (CompactAssembly.all_compact_transport_actual_valid g).1)
    (fun g => (CompactAssembly.all_compact_transport_actual_valid g).2) u v w he
#print axioms all_original_same_color_pair_support
end
end TanukiP63.Support.SameColorComplete
