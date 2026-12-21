import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.DomainCheck00
import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.DomainCheck01
import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.DomainEquation00
import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.DomainEquation01
import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.DomainEquation02
import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.DomainEquation03
import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.DomainEquation04
import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.DomainEquation05
import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.DomainEquation06
import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.DomainEquation07
namespace Sl3Rank.BinaryMinor.Rep27Domains
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

theorem all_domains_good27 (d : Fin 26) : (domains27 d).good := by
 by_cases h : d.val<24
 · exact domain_good_00 d (by omega) h
 · exact domain_good_01 d (by omega) d.isLt

theorem all_domain_equations27 (m : Fin 64) (side : Bool) (t : Fin 13) :
 ((domainAt27 m side t).equations.all
  (fun z => decide (z∈(rawConstraints27 m side t).map (fun w => w/2))))=true := by
 by_cases h0 : m.val<8
 · exact domain_equations_00 m (by omega) h0 side t
 by_cases h1 : m.val<16
 · exact domain_equations_01 m (by omega) h1 side t
 by_cases h2 : m.val<24
 · exact domain_equations_02 m (by omega) h2 side t
 by_cases h3 : m.val<32
 · exact domain_equations_03 m (by omega) h3 side t
 by_cases h4 : m.val<40
 · exact domain_equations_04 m (by omega) h4 side t
 by_cases h5 : m.val<48
 · exact domain_equations_05 m (by omega) h5 side t
 by_cases h6 : m.val<56
 · exact domain_equations_06 m (by omega) h6 side t
 exact domain_equations_07 m (by omega) m.isLt side t

theorem raw_bounded27 (m : Fin 64) (side : Bool) (t : Fin 13)
 (z : ℕ) (hz : z∈rawConstraints27 m side t) : z<256 := by
 obtain ⟨f,hf,hz⟩ := List.mem_flatMap.1 hz
 split_ifs at hz with ha
 · exact ((near_geometry27 f).2.2.2 z hz).1
 · simp at hz

theorem domain_member27 (m : Fin 64) (side : Bool) (t : Fin 13) (v : Fin 7 → F2)
 (hv : ∀ z∈rawConstraints27 m side t,(L*ᵥ v) ⬝ᵥ vec 8 z=0) :
 v∈spanL 7 (basisAt27 m side t) := by
 apply LinearDomain7.mem_of_good _ (all_domains_good27 _) v
 intro z hz
 have hm := of_decide_eq_true (List.all_eq_true.1 (all_domain_equations27 m side t) z hz)
 obtain ⟨k,hk,rfl⟩ := List.mem_map.1 hm
 rw [← projected_input_dot v k (raw_bounded27 m side t k hk)]
 exact hv k hk
end Sl3Rank.BinaryMinor.Rep27Domains
#print axioms Sl3Rank.BinaryMinor.Rep27Domains.domain_member27
