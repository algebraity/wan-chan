import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk00
import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk01
import sl3_F_2.semisimple_minimal12_point6_family_cover_cached18.Chunk02
import sl3_F_2.semisimple_minimal12_point6_family_cover_cached18.Chunk03
import sl3_F_2.semisimple_minimal12_point6_family_cover_cached18.Chunk04
import sl3_F_2.semisimple_minimal12_point6_family_cover_cached18.Chunk05
import sl3_F_2.semisimple_minimal12_point6_family_cover_cached18.Chunk06
import sl3_F_2.semisimple_minimal12_point6_family_cover_cached18.Chunk07
import sl3_F_2.semisimple_minimal12_point6_family_cover_cached18.Chunk08
import sl3_F_2.semisimple_minimal12_point6_family_cover_cached18.Chunk09
import sl3_F_2.semisimple_minimal12_point6_family_cover_cached18.Chunk10
import sl3_F_2.semisimple_minimal12_point6_family_cover_cached18.Chunk11
import sl3_F_2.semisimple_minimal12_point6_family_cover_cached18.Chunk12
import sl3_F_2.semisimple_minimal12_point6_family_cover_cached18.Chunk13
import sl3_F_2.semisimple_minimal12_point6_family_cover_cached18.Chunk14
import sl3_F_2.semisimple_minimal12_point6_family_cover_cached18.Chunk15
import sl3_F_2.semisimple_minimal12_point6_family_cover_cached18.Chunk16
import sl3_F_2.semisimple_minimal12_point6_family_cover_blocks18.Chunk17
import sl3_F_2.semisimple_minimal12_point6_family_cover_blocks18.Chunk18
import sl3_F_2.semisimple_minimal12_point6_family_cover_blocks18.Chunk19
import sl3_F_2.semisimple_minimal12_point6_family_cover_blocks18.Chunk20
import sl3_F_2.semisimple_minimal12_point6_family_cover_blocks18.Chunk21
import sl3_F_2.semisimple_minimal12_point6_family_cover_blocks18.Chunk22
import sl3_F_2.semisimple_minimal12_point6_family_cover_blocks18.Chunk23
import sl3_F_2.semisimple_minimal12_point6_family_cover_blocks18.Chunk24
import sl3_F_2.semisimple_minimal12_point6_family_cover_blocks18.Chunk25
import sl3_F_2.semisimple_minimal12_point6_family_cover_blocks18.Chunk26
import sl3_F_2.semisimple_minimal12_point6_family_cover_blocks18.Chunk27
import sl3_F_2.semisimple_minimal12_point6_family_cover_blocks18.Chunk28
import sl3_F_2.semisimple_minimal12_point6_family_cover_blocks18.Chunk29
import sl3_F_2.semisimple_minimal12_point6_family_cover_blocks18.Chunk30
import sl3_F_2.semisimple_minimal12_point6_family_cover_blocks18.Chunk31
import sl3_F_2.semisimple_minimal12_point6_family_cover_blocks18.Chunk32
import sl3_F_2.semisimple_minimal12_point6_family_cover_blocks18.Chunk33
import sl3_F_2.semisimple_minimal12_point6_family_cover_blocks18.Chunk34
import sl3_F_2.semisimple_minimal12_point6_family_cover_blocks18.Chunk35
import sl3_F_2.semisimple_minimal12_point6_family_cover_blocks18.Chunk36
import sl3_F_2.semisimple_minimal12_point6_family_cover_blocks18.Chunk37
import sl3_F_2.semisimple_minimal12_point6_family_cover_blocks18.Chunk38
import sl3_F_2.semisimple_minimal12_point6_family_cover_blocks18.Chunk39
namespace Sl3Rank.Sl3.Sem12FamilyCover
open Matrix Finset Bits Sem12ProfileCounts
set_option maxHeartbeats 900000000
set_option maxRecDepth 200000

theorem all_family_dispatches_blocked : ∀ i : Fin 40,∀ a c : Fin 27,CheckedFamilyDispatch i a c := by
  intro i
  fin_cases i
  · exact family_dispatch_00
  · exact family_dispatch_01
  · exact family_dispatch_cached_02
  · exact family_dispatch_cached_03
  · exact family_dispatch_cached_04
  · exact family_dispatch_cached_05
  · exact family_dispatch_cached_06
  · exact family_dispatch_cached_07
  · exact family_dispatch_cached_08
  · exact family_dispatch_cached_09
  · exact family_dispatch_cached_10
  · exact family_dispatch_cached_11
  · exact family_dispatch_cached_12
  · exact family_dispatch_cached_13
  · exact family_dispatch_cached_14
  · exact family_dispatch_cached_15
  · exact family_dispatch_cached_16
  · exact family_dispatch_blocked_17
  · exact family_dispatch_blocked_18
  · exact family_dispatch_blocked_19
  · exact family_dispatch_blocked_20
  · exact family_dispatch_blocked_21
  · exact family_dispatch_blocked_22
  · exact family_dispatch_blocked_23
  · exact family_dispatch_blocked_24
  · exact family_dispatch_blocked_25
  · exact family_dispatch_blocked_26
  · exact family_dispatch_blocked_27
  · exact family_dispatch_blocked_28
  · exact family_dispatch_blocked_29
  · exact family_dispatch_blocked_30
  · exact family_dispatch_blocked_31
  · exact family_dispatch_blocked_32
  · exact family_dispatch_blocked_33
  · exact family_dispatch_blocked_34
  · exact family_dispatch_blocked_35
  · exact family_dispatch_blocked_36
  · exact family_dispatch_blocked_37
  · exact family_dispatch_blocked_38
  · exact family_dispatch_blocked_39

theorem every_representative_in_named_family_blocked (i : Fin 40) (a c : Fin 27)
    (hrep : isRepresentativePair i a c=true) :
    ∃ (family : Fin 7) (m : Fin (familySize family)),
      (familyKeyCodes family).getD m.val 0=keyCode i a c := by
  have h:=all_family_dispatches_blocked i a c hrep
  exact ⟨dispatchFamily i a c,⟨dispatchIndex i a c,h.1⟩,h.2⟩

end Sl3Rank.Sl3.Sem12FamilyCover
#print axioms Sl3Rank.Sl3.Sem12FamilyCover.all_family_dispatches_blocked
#print axioms Sl3Rank.Sl3.Sem12FamilyCover.every_representative_in_named_family_blocked
