import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainChecks
import sl3_F_2.flag_middle_ten_final_mode_reduction18.Geometry
import sl3_F_2.flag_middle_ten_final_mode_reduction18.BaseEquation0_0
import sl3_F_2.flag_middle_ten_final_mode_reduction18.BaseEquation0_1
import sl3_F_2.flag_middle_ten_final_mode_reduction18.BaseEquation0_2
import sl3_F_2.flag_middle_ten_final_mode_reduction18.BaseEquation0_3
import sl3_F_2.flag_middle_ten_final_mode_reduction18.BaseEquation0_4
import sl3_F_2.flag_middle_ten_final_mode_reduction18.BaseEquation0_5
import sl3_F_2.flag_middle_ten_final_mode_reduction18.BaseEquation0_6
import sl3_F_2.flag_middle_ten_final_mode_reduction18.BaseEquation0_7
import sl3_F_2.flag_middle_ten_final_mode_reduction18.BaseEquation1_0
import sl3_F_2.flag_middle_ten_final_mode_reduction18.BaseEquation1_1
import sl3_F_2.flag_middle_ten_final_mode_reduction18.BaseEquation1_2
import sl3_F_2.flag_middle_ten_final_mode_reduction18.BaseEquation1_3
import sl3_F_2.flag_middle_ten_final_mode_reduction18.BaseEquation1_4
import sl3_F_2.flag_middle_ten_final_mode_reduction18.BaseEquation1_5
import sl3_F_2.flag_middle_ten_final_mode_reduction18.BaseEquation1_6
import sl3_F_2.flag_middle_ten_final_mode_reduction18.BaseEquation1_7
import sl3_F_2.flag_middle_ten_final_mode_reduction18.ModeEquation00
import sl3_F_2.flag_middle_ten_final_mode_reduction18.ModeEquation01
import sl3_F_2.flag_middle_ten_final_mode_reduction18.ModeEquation02
import sl3_F_2.flag_middle_ten_final_mode_reduction18.ModeEquation03
import sl3_F_2.flag_middle_ten_final_mode_reduction18.ModeEquation04
import sl3_F_2.flag_middle_ten_final_mode_reduction18.ModeEquation05
import sl3_F_2.flag_middle_ten_final_mode_reduction18.ModeEquation06
import sl3_F_2.flag_middle_ten_final_mode_reduction18.ModeEquation07
import sl3_F_2.flag_middle_ten_final_mode_reduction18.ModeEquation08
import sl3_F_2.flag_middle_ten_final_mode_reduction18.ModeEquation09
import sl3_F_2.flag_middle_ten_final_mode_reduction18.ModeEquation10
import sl3_F_2.flag_middle_ten_final_mode_reduction18.ModeEquation11
import sl3_F_2.flag_middle_ten_final_mode_reduction18.ModeEquation12
import sl3_F_2.flag_middle_ten_final_mode_reduction18.ModeEquation13
import sl3_F_2.flag_middle_ten_final_mode_reduction18.ModeEquation14
import sl3_F_2.flag_middle_ten_final_mode_reduction18.ModeEquation15
import sl3_F_2.flag_middle_ten_final_mode_reduction18.ModeEquation16
import sl3_F_2.flag_middle_ten_final_mode_reduction18.ModeEquation17
import sl3_F_2.flag_middle_ten_final_mode_reduction18.ModeEquation18
import sl3_F_2.flag_middle_ten_final_mode_reduction18.ModeEquation19
import sl3_F_2.flag_middle_ten_final_mode_reduction18.ModeEquation20
import sl3_F_2.flag_middle_ten_final_mode_reduction18.ModeEquation21
import sl3_F_2.flag_middle_ten_final_mode_reduction18.ModeEquation22
import sl3_F_2.flag_middle_ten_final_mode_reduction18.ModeEquation23
import sl3_F_2.flag_middle_ten_final_mode_reduction18.ModeEquation24
import sl3_F_2.flag_middle_ten_final_mode_reduction18.ModeEquation25
import sl3_F_2.flag_middle_ten_final_mode_reduction18.ModeEquation26
import sl3_F_2.flag_middle_ten_final_mode_reduction18.ModeEquation27
namespace Sl3Rank.BinaryMinor.FinalModes
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000
theorem all_base_equations (c : Fin 2) (m : Fin 64) (side : Bool) (t : Fin 13) :
 ((baseDomain c m side t).equations.all
 (fun z => decide (z∈(rawBase c m side t).map (fun w => w/2))))=true := by
 fin_cases c
 ·
   by_cases h0 : m.val<8
   · exact base_equations_0_0 m (by omega) h0 side t
   by_cases h1 : m.val<16
   · exact base_equations_0_1 m (by omega) h1 side t
   by_cases h2 : m.val<24
   · exact base_equations_0_2 m (by omega) h2 side t
   by_cases h3 : m.val<32
   · exact base_equations_0_3 m (by omega) h3 side t
   by_cases h4 : m.val<40
   · exact base_equations_0_4 m (by omega) h4 side t
   by_cases h5 : m.val<48
   · exact base_equations_0_5 m (by omega) h5 side t
   by_cases h6 : m.val<56
   · exact base_equations_0_6 m (by omega) h6 side t
   exact base_equations_0_7 m (by omega) m.isLt side t
 ·
   by_cases h0 : m.val<8
   · exact base_equations_1_0 m (by omega) h0 side t
   by_cases h1 : m.val<16
   · exact base_equations_1_1 m (by omega) h1 side t
   by_cases h2 : m.val<24
   · exact base_equations_1_2 m (by omega) h2 side t
   by_cases h3 : m.val<32
   · exact base_equations_1_3 m (by omega) h3 side t
   by_cases h4 : m.val<40
   · exact base_equations_1_4 m (by omega) h4 side t
   by_cases h5 : m.val<48
   · exact base_equations_1_5 m (by omega) h5 side t
   by_cases h6 : m.val<56
   · exact base_equations_1_6 m (by omega) h6 side t
   exact base_equations_1_7 m (by omega) m.isLt side t
theorem all_mode_equations (i : Fin 28) (a b c : Fin 7) (t : Fin 13) :
 ((modeDomain i a b c t).equations.all
 (fun z => decide (z∈(rawMode i a b c t).map (fun w => w/2))))=true := by
 fin_cases i
 · exact mode_equations_00 a b c t
 · exact mode_equations_01 a b c t
 · exact mode_equations_02 a b c t
 · exact mode_equations_03 a b c t
 · exact mode_equations_04 a b c t
 · exact mode_equations_05 a b c t
 · exact mode_equations_06 a b c t
 · exact mode_equations_07 a b c t
 · exact mode_equations_08 a b c t
 · exact mode_equations_09 a b c t
 · exact mode_equations_10 a b c t
 · exact mode_equations_11 a b c t
 · exact mode_equations_12 a b c t
 · exact mode_equations_13 a b c t
 · exact mode_equations_14 a b c t
 · exact mode_equations_15 a b c t
 · exact mode_equations_16 a b c t
 · exact mode_equations_17 a b c t
 · exact mode_equations_18 a b c t
 · exact mode_equations_19 a b c t
 · exact mode_equations_20 a b c t
 · exact mode_equations_21 a b c t
 · exact mode_equations_22 a b c t
 · exact mode_equations_23 a b c t
 · exact mode_equations_24 a b c t
 · exact mode_equations_25 a b c t
 · exact mode_equations_26 a b c t
 · exact mode_equations_27 a b c t
theorem base_member (c : Fin 2) (m : Fin 64) (side : Bool) (t : Fin 13)
 (v : Fin 7 → F2) (hv : ∀ z∈rawBase c m side t,(L*ᵥ v) ⬝ᵥ vec 8 z=0) :
 v∈spanL 7 (baseBasis c m side t) := by
 apply LinearDomain7.mem_of_good _ (all_domains_good _) v
 intro z hz
 have hm := of_decide_eq_true (List.all_eq_true.1 (all_base_equations c m side t) z hz)
 obtain ⟨w,hw,rfl⟩ := List.mem_map.1 hm
 rw [← projected_input_dot v w (raw_base_bounded c m side t w hw)]
 exact hv w hw

theorem mode_member (i : Fin 28) (a b c : Fin 7) (t : Fin 13)
 (v : Fin 7 → F2) (hv : ∀ z∈rawMode i a b c t,(L*ᵥ v) ⬝ᵥ vec 8 z=0) :
 v∈spanL 7 (modeBasis i a b c t) := by
 apply LinearDomain7.mem_of_good _ (all_domains_good _) v
 intro z hz
 have hm := of_decide_eq_true (List.all_eq_true.1 (all_mode_equations i a b c t) z hz)
 obtain ⟨w,hw,rfl⟩ := List.mem_map.1 hm
 rw [← projected_input_dot v w (raw_mode_bounded i a b c t w hw)]
 exact hv w hw

end Sl3Rank.BinaryMinor.FinalModes
#print axioms Sl3Rank.BinaryMinor.FinalModes.base_member
#print axioms Sl3Rank.BinaryMinor.FinalModes.mode_member
