import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.DomainChecks
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.Geometry
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.BaseEquation
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.ModeEquation0
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.ModeEquation1
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.ModeEquation2
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.ModeEquation3
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.ModeEquation4
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.ModeEquation5
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.ModeEquation6
namespace Sl3Rank.BinaryMinor.Rep26
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes Sl3.MinimalLive Sl3.FlagSlack
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000
theorem all_mode_equations (a b c : Fin 7) (t : Fin 13) :
 (domainEquations (slotIndex a b c t)).all
 (fun z => decide (z∈(rawConstraints a b c t).map (fun w => w/2)))=true := by
 fin_cases a
 · exact mode_equations_0 b c t
 · exact mode_equations_1 b c t
 · exact mode_equations_2 b c t
 · exact mode_equations_3 b c t
 · exact mode_equations_4 b c t
 · exact mode_equations_5 b c t
 · exact mode_equations_6 b c t
theorem base_member (t : Fin 13) (v : Fin 7 → F2)
 (hv : ∀ z∈rawBase t,(L*ᵥ v) ⬝ᵥ vec 8 z=0) : v∈spanL 7 (baseBasis t) := by
 apply LinearDomain7.mem_of_good _ (all_domains_good _) v
 intro z hz
 have hm := of_decide_eq_true (List.all_eq_true.1 (base_equations t) z hz)
 obtain ⟨w,hw,rfl⟩ := List.mem_map.1 hm
 rw [← projected_input_dot v w (raw_base_bounded t w hw)]
 exact hv w hw
theorem mode_member (a b c : Fin 7) (t : Fin 13) (v : Fin 7 → F2)
 (hv : ∀ z∈rawConstraints a b c t,(L*ᵥ v) ⬝ᵥ vec 8 z=0) :
 v∈spanL 7 (modeBasis a b c t) := by
 apply LinearDomain7.mem_of_good _ (all_domains_good _) v
 intro z hz
 have hm := of_decide_eq_true (List.all_eq_true.1 (all_mode_equations a b c t) z hz)
 obtain ⟨w,hw,rfl⟩ := List.mem_map.1 hm
 rw [← projected_input_dot v w (raw_mode_bounded a b c t w hw)]
 exact hv w hw
end Sl3Rank.BinaryMinor.Rep26
