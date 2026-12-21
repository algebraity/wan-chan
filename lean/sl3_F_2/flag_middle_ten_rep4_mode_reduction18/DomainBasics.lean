import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.DomainCheck00
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.DomainCheck01
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.DomainCheck02
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.DomainCheck03
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.DomainCheck04
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.DomainCheck05
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.BaseEquation00
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.BaseEquation01
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.BaseEquation02
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.BaseEquation03
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.BaseEquation04
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.BaseEquation05
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.BaseEquation06
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.BaseEquation07
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineEquation00
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineEquation01
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineEquation02
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineEquation03
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineEquation04
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineEquation05
namespace Sl3Rank.BinaryMinor.Rep4Domains
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

theorem all_domains_good4 (d : Fin 129) : (domains4 d).good := by
 by_cases h0 : d.val<24
 · exact domain_good_00 d (by omega) h0
 by_cases h1 : d.val<48
 · exact domain_good_01 d (by omega) h1
 by_cases h2 : d.val<72
 · exact domain_good_02 d (by omega) h2
 by_cases h3 : d.val<96
 · exact domain_good_03 d (by omega) h3
 by_cases h4 : d.val<120
 · exact domain_good_04 d (by omega) h4
 exact domain_good_05 d (by omega) d.isLt

theorem all_base_equations4 (m : Fin 64) (side : Bool) (t : Fin 13) :
 ((baseDomain4 m side t).equations.all
 (fun z => decide (z∈(rawBase4 m side t).map (fun w => w/2))))=true := by
 by_cases h0 : m.val<8
 · exact base_equations_00 m (by omega) h0 side t
 by_cases h1 : m.val<16
 · exact base_equations_01 m (by omega) h1 side t
 by_cases h2 : m.val<24
 · exact base_equations_02 m (by omega) h2 side t
 by_cases h3 : m.val<32
 · exact base_equations_03 m (by omega) h3 side t
 by_cases h4 : m.val<40
 · exact base_equations_04 m (by omega) h4 side t
 by_cases h5 : m.val<48
 · exact base_equations_05 m (by omega) h5 side t
 by_cases h6 : m.val<56
 · exact base_equations_06 m (by omega) h6 side t
 exact base_equations_07 m (by omega) m.isLt side t

theorem all_line_equations4 (i : Fin 6) (side : Bool) (k : Fin 7) (t : Fin 13) :
 ((lineDomain4 i side k t).equations.all
 (fun z => decide (z∈(rawLine4 i side k t).map (fun w => w/2))))=true := by
 fin_cases i
 · exact line_equations_00 side k t
 · exact line_equations_01 side k t
 · exact line_equations_02 side k t
 · exact line_equations_03 side k t
 · exact line_equations_04 side k t
 · exact line_equations_05 side k t

theorem raw_base_bounded4 (m : Fin 64) (side : Bool) (t : Fin 13)
 (z : ℕ) (hz : z∈rawBase4 m side t) : z<256 := by
 unfold rawBase4 at hz
 rcases List.mem_append.1 hz with hz | hz
 · obtain ⟨p,hp,hz⟩ := List.mem_flatMap.1 hz
   split_ifs at hz with ha
   · exact ((tight_geometry4 p hp).2.2.2 z hz).1
   · simp at hz
 · obtain ⟨f,hf,hz⟩ := List.mem_flatMap.1 hz
   split_ifs at hz with ha
   · exact ((near_geometry4 f).2.2.2 z hz).1
   · simp at hz

theorem raw_line_bounded4 (i : Fin 6) (side : Bool) (k : Fin 7) (t : Fin 13)
 (z : ℕ) (hz : z∈rawLine4 i side k t) : z<256 := by
 unfold rawLine4 at hz
 rcases List.mem_append.1 hz with hz | hz
 · exact raw_base_bounded4 _ _ _ z hz
 · split_ifs at hz with ha
   · exact (line_geometry4 k z hz).1
   · simp at hz

theorem base_member4 (m : Fin 64) (side : Bool) (t : Fin 13) (v : Fin 7 → F2)
 (hv : ∀ z∈rawBase4 m side t,(L*ᵥ v) ⬝ᵥ vec 8 z=0) :
 v∈spanL 7 (baseBasis4 m side t) := by
 apply LinearDomain7.mem_of_good _ (all_domains_good4 _) v
 intro z hz
 have hm := of_decide_eq_true (List.all_eq_true.1 (all_base_equations4 m side t) z hz)
 obtain ⟨k,hk,rfl⟩ := List.mem_map.1 hm
 rw [← projected_input_dot v k (raw_base_bounded4 m side t k hk)]
 exact hv k hk

theorem line_member4 (i : Fin 6) (side : Bool) (k : Fin 7) (t : Fin 13) (v : Fin 7 → F2)
 (hv : ∀ z∈rawLine4 i side k t,(L*ᵥ v) ⬝ᵥ vec 8 z=0) :
 v∈spanL 7 (lineBasis4 i side k t) := by
 apply LinearDomain7.mem_of_good _ (all_domains_good4 _) v
 intro z hz
 have hm := of_decide_eq_true (List.all_eq_true.1 (all_line_equations4 i side k t) z hz)
 obtain ⟨w,hw,rfl⟩ := List.mem_map.1 hm
 rw [← projected_input_dot v w (raw_line_bounded4 i side k t w hw)]
 exact hv w hw
end Sl3Rank.BinaryMinor.Rep4Domains
#print axioms Sl3Rank.BinaryMinor.Rep4Domains.base_member4
#print axioms Sl3Rank.BinaryMinor.Rep4Domains.line_member4
