import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk00
import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk01
import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk02
import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk03
import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk04
import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk05
import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk06
import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk07
import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk08
import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk09
import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk10
import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk11
import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk12
import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk13
import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk14
import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk15
import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk16
import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk17
import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk18
import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk19
import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk20
import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk21
import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk22
import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk23
import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk24
import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk25
import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk26
import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk27
import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk28
import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk29
import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk30
import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk31
import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk32
import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk33
import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk34
import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk35
import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk36
import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk37
import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk38
import sl3_F_2.semisimple_minimal12_point6_family_cover18.Chunk39
namespace Sl3Rank.Sl3.Sem12FamilyCover
open Matrix Finset Bits Sem12ProfileCounts
set_option maxHeartbeats 900000000
set_option maxRecDepth 200000

theorem all_family_dispatches : ∀ i : Fin 40,∀ a c : Fin 27,CheckedFamilyDispatch i a c := by
  intro i
  fin_cases i
  · exact family_dispatch_00
  · exact family_dispatch_01
  · exact family_dispatch_02
  · exact family_dispatch_03
  · exact family_dispatch_04
  · exact family_dispatch_05
  · exact family_dispatch_06
  · exact family_dispatch_07
  · exact family_dispatch_08
  · exact family_dispatch_09
  · exact family_dispatch_10
  · exact family_dispatch_11
  · exact family_dispatch_12
  · exact family_dispatch_13
  · exact family_dispatch_14
  · exact family_dispatch_15
  · exact family_dispatch_16
  · exact family_dispatch_17
  · exact family_dispatch_18
  · exact family_dispatch_19
  · exact family_dispatch_20
  · exact family_dispatch_21
  · exact family_dispatch_22
  · exact family_dispatch_23
  · exact family_dispatch_24
  · exact family_dispatch_25
  · exact family_dispatch_26
  · exact family_dispatch_27
  · exact family_dispatch_28
  · exact family_dispatch_29
  · exact family_dispatch_30
  · exact family_dispatch_31
  · exact family_dispatch_32
  · exact family_dispatch_33
  · exact family_dispatch_34
  · exact family_dispatch_35
  · exact family_dispatch_36
  · exact family_dispatch_37
  · exact family_dispatch_38
  · exact family_dispatch_39

/-- Exact finite family dispatch only; actual obstruction theorems remain separate. -/
theorem every_representative_in_named_family (i : Fin 40) (a c : Fin 27)
    (hrep : isRepresentativePair i a c=true) :
    ∃ (family : Fin 7) (m : Fin (familySize family)),
      (familyKeyCodes family).getD m.val 0=keyCode i a c := by
  have h:=all_family_dispatches i a c hrep
  exact ⟨dispatchFamily i a c,⟨dispatchIndex i a c,h.1⟩,h.2⟩

end Sl3Rank.Sl3.Sem12FamilyCover
#print axioms Sl3Rank.Sl3.Sem12FamilyCover.all_family_dispatches
#print axioms Sl3Rank.Sl3.Sem12FamilyCover.every_representative_in_named_family
