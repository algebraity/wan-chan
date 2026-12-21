import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LineModeLookupCase00
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LineModeLookupCase01
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LineModeLookupCase02
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LineModeLookupCase03
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LineModeLookupCase04
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LineModeLookupCase05
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LineModeLookupCase06
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LineModeLookupCase07
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LineModeLookupCase08
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LineModeLookupCase09
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LineModeLookupCase10
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LineModeLookupCase11
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LineModeLookupCase12
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LineModeLookupCase13
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LineModeLookupCase14

namespace Sl3Rank.Sl3.Sem12SevenEightLineModes
open Matrix Finset Bits
set_option maxHeartbeats 60000000
set_option maxRecDepth 200000

theorem all15_side_mode_addressing (k : Fin 15) (side : Bool) (codes : Fin 3 → Fin 8)
    (hc : SingleCodeAdmissible k codes) : ModeAddressing k side codes := by
  fin_cases k
  · exact side_mode_addressing_00 side codes hc
  · exact side_mode_addressing_01 side codes hc
  · exact side_mode_addressing_02 side codes hc
  · exact side_mode_addressing_03 side codes hc
  · exact side_mode_addressing_04 side codes hc
  · exact side_mode_addressing_05 side codes hc
  · exact side_mode_addressing_06 side codes hc
  · exact side_mode_addressing_07 side codes hc
  · exact side_mode_addressing_08 side codes hc
  · exact side_mode_addressing_09 side codes hc
  · exact side_mode_addressing_10 side codes hc
  · exact side_mode_addressing_11 side codes hc
  · exact side_mode_addressing_12 side codes hc
  · exact side_mode_addressing_13 side codes hc
  · exact side_mode_addressing_14 side codes hc

theorem all5670_mode_kind_bounded (n : Fin 5670) : modeKind n≤2 := by
  have hn : n.val/378≤14 := by omega
  interval_cases h : n.val/378
  · have hh:=mode_kind_bounded_00 ⟨n.val%378,by omega⟩
    have he : (⟨0+n.val%378,by omega⟩ : Fin 5670)=n := by
      apply Fin.ext
      change 0+n.val%378=n.val
      omega
    simpa only [he] using hh
  · have hh:=mode_kind_bounded_01 ⟨n.val%378,by omega⟩
    have he : (⟨378+n.val%378,by omega⟩ : Fin 5670)=n := by
      apply Fin.ext
      change 378+n.val%378=n.val
      omega
    simpa only [he] using hh
  · have hh:=mode_kind_bounded_02 ⟨n.val%378,by omega⟩
    have he : (⟨756+n.val%378,by omega⟩ : Fin 5670)=n := by
      apply Fin.ext
      change 756+n.val%378=n.val
      omega
    simpa only [he] using hh
  · have hh:=mode_kind_bounded_03 ⟨n.val%378,by omega⟩
    have he : (⟨1134+n.val%378,by omega⟩ : Fin 5670)=n := by
      apply Fin.ext
      change 1134+n.val%378=n.val
      omega
    simpa only [he] using hh
  · have hh:=mode_kind_bounded_04 ⟨n.val%378,by omega⟩
    have he : (⟨1512+n.val%378,by omega⟩ : Fin 5670)=n := by
      apply Fin.ext
      change 1512+n.val%378=n.val
      omega
    simpa only [he] using hh
  · have hh:=mode_kind_bounded_05 ⟨n.val%378,by omega⟩
    have he : (⟨1890+n.val%378,by omega⟩ : Fin 5670)=n := by
      apply Fin.ext
      change 1890+n.val%378=n.val
      omega
    simpa only [he] using hh
  · have hh:=mode_kind_bounded_06 ⟨n.val%378,by omega⟩
    have he : (⟨2268+n.val%378,by omega⟩ : Fin 5670)=n := by
      apply Fin.ext
      change 2268+n.val%378=n.val
      omega
    simpa only [he] using hh
  · have hh:=mode_kind_bounded_07 ⟨n.val%378,by omega⟩
    have he : (⟨2646+n.val%378,by omega⟩ : Fin 5670)=n := by
      apply Fin.ext
      change 2646+n.val%378=n.val
      omega
    simpa only [he] using hh
  · have hh:=mode_kind_bounded_08 ⟨n.val%378,by omega⟩
    have he : (⟨3024+n.val%378,by omega⟩ : Fin 5670)=n := by
      apply Fin.ext
      change 3024+n.val%378=n.val
      omega
    simpa only [he] using hh
  · have hh:=mode_kind_bounded_09 ⟨n.val%378,by omega⟩
    have he : (⟨3402+n.val%378,by omega⟩ : Fin 5670)=n := by
      apply Fin.ext
      change 3402+n.val%378=n.val
      omega
    simpa only [he] using hh
  · have hh:=mode_kind_bounded_10 ⟨n.val%378,by omega⟩
    have he : (⟨3780+n.val%378,by omega⟩ : Fin 5670)=n := by
      apply Fin.ext
      change 3780+n.val%378=n.val
      omega
    simpa only [he] using hh
  · have hh:=mode_kind_bounded_11 ⟨n.val%378,by omega⟩
    have he : (⟨4158+n.val%378,by omega⟩ : Fin 5670)=n := by
      apply Fin.ext
      change 4158+n.val%378=n.val
      omega
    simpa only [he] using hh
  · have hh:=mode_kind_bounded_12 ⟨n.val%378,by omega⟩
    have he : (⟨4536+n.val%378,by omega⟩ : Fin 5670)=n := by
      apply Fin.ext
      change 4536+n.val%378=n.val
      omega
    simpa only [he] using hh
  · have hh:=mode_kind_bounded_13 ⟨n.val%378,by omega⟩
    have he : (⟨4914+n.val%378,by omega⟩ : Fin 5670)=n := by
      apply Fin.ext
      change 4914+n.val%378=n.val
      omega
    simpa only [he] using hh
  · have hh:=mode_kind_bounded_14 ⟨n.val%378,by omega⟩
    have he : (⟨5292+n.val%378,by omega⟩ : Fin 5670)=n := by
      apply Fin.ext
      change 5292+n.val%378=n.val
      omega
    simpa only [he] using hh

end Sl3Rank.Sl3.Sem12SevenEightLineModes
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.all15_side_mode_addressing
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.all5670_mode_kind_bounded
