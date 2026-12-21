import sl3_F_2.flag_middle_ten_static_ram_replacements18.DomainCheck00
import sl3_F_2.flag_middle_ten_static_ram_replacements18.DomainCheck01
import sl3_F_2.flag_middle_ten_static_ram_replacements18.DomainCheck02
import sl3_F_2.flag_middle_ten_static_ram_replacements18.DomainCheck03
import sl3_F_2.flag_middle_ten_static_ram_replacements18.DomainCheck04
import sl3_F_2.flag_middle_ten_static_ram_replacements18.DomainCheck05
import sl3_F_2.flag_middle_ten_static_ram_replacements18.DomainCheck06
import sl3_F_2.flag_middle_ten_static_ram_replacements18.DomainCheck07
import sl3_F_2.flag_middle_ten_static_ram_replacements18.DomainEquation00
import sl3_F_2.flag_middle_ten_static_ram_replacements18.DomainEquation01
import sl3_F_2.flag_middle_ten_static_ram_replacements18.DomainEquation02
import sl3_F_2.flag_middle_ten_static_ram_replacements18.DomainEquation03
import sl3_F_2.flag_middle_ten_static_ram_replacements18.DomainEquation04
import sl3_F_2.flag_middle_ten_static_ram_replacements18.DomainEquation05
import sl3_F_2.flag_middle_ten_static_ram_replacements18.DomainEquation06
namespace Sl3Rank.BinaryMinor.Rep14Domains
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes Sl3.MinimalLive Sl3.FlagSlack
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

theorem all_domains_good (d : Fin 231) : (domains14 d).good := by
  by_cases h0 : d.val<32
  · exact domain_good_00 d (by omega) h0
  by_cases h1 : d.val<64
  · exact domain_good_01 d (by omega) h1
  by_cases h2 : d.val<96
  · exact domain_good_02 d (by omega) h2
  by_cases h3 : d.val<128
  · exact domain_good_03 d (by omega) h3
  by_cases h4 : d.val<160
  · exact domain_good_04 d (by omega) h4
  by_cases h5 : d.val<192
  · exact domain_good_05 d (by omega) h5
  by_cases h6 : d.val<224
  · exact domain_good_06 d (by omega) h6
  exact domain_good_07 d (by omega) d.isLt

theorem all_domain_equations (a b c : Fin 7) (t : Fin 13) :
    ((domains14 (slotDomain14 (choiceIndex14 a b c) t)).equations.all
      (fun z => decide (z∈(rawConstraints14 (choiceVector14 a b c) t).map (fun w => w/2))))=true := by
  fin_cases a
  · exact domain_equations_00 b c t
  · exact domain_equations_01 b c t
  · exact domain_equations_02 b c t
  · exact domain_equations_03 b c t
  · exact domain_equations_04 b c t
  · exact domain_equations_05 b c t
  · exact domain_equations_06 b c t

theorem raw_constraints_bounded (ch : Fin 3 → Fin 7) (t : Fin 13) :
    ∀ z∈rawConstraints14 ch t,z<256 := by
  intro z hz
  unfold rawConstraints14 at hz
  rcases List.mem_append.1 hz with hz | hz
  · obtain ⟨p,hp,hz⟩ := List.mem_flatMap.1 hz
    split_ifs at hz with hact
    · exact ((tightGeometry14 p hp).2.2.2 z hz).1
    · simp at hz
  · obtain ⟨f,hf,hz⟩ := List.mem_flatMap.1 hz
    split_ifs at hz with hact
    · exact (lineKernelGeometry14 f (ch f) z hz).1
    · simp at hz

/-- All selected ordinary vectors satisfying the actual raw full-input
constraints belong to the exact displayed branch basis. -/
theorem domain_member_of_raw_constraints (a b c : Fin 7) (t : Fin 13)
    (v : Fin 7 → F2)
    (hv : ∀ z∈rawConstraints14 (choiceVector14 a b c) t,(L*ᵥ v) ⬝ᵥ vec 8 z=0) :
    v∈spanL 7 (domains14 (slotDomain14 (choiceIndex14 a b c) t)).basisMasks := by
  apply LinearDomain7.mem_of_good _ (all_domains_good _) v
  intro z hz
  have hm := of_decide_eq_true (List.all_eq_true.1 (all_domain_equations a b c t) z hz)
  obtain ⟨k,hk,rfl⟩ := List.mem_map.1 hm
  rw [← projected_input_dot v k (raw_constraints_bounded _ _ k hk)]
  exact hv k hk
end Sl3Rank.BinaryMinor.Rep14Domains
#print axioms Sl3Rank.BinaryMinor.Rep14Domains.domain_member_of_raw_constraints
