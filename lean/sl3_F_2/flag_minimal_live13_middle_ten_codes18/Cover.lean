import sl3_F_2.flag_minimal_live13_middle_ten_codes18.Blocks
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CoverCheck00
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CoverCheck01
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CoverCheck02
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CoverCheck03
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CoverCheck04
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CoverCheck05
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CoverCheck06
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CoverCheck07
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CoverCheck08
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CoverCheck09
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CoverCheck10
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CoverCheck11
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CoverCheck12
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CoverCheck13
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CoverCheck14
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CoverCheck15
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CoverCheck16
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CoverCheck17
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CoverCheck18
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CoverCheck19
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CoverCheck20
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CoverCheck21
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CoverCheck22
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CoverCheck23
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CoverCheck24
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CoverCheck25
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CoverCheck26
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CoverCheck27
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CoverCheck28
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CoverCheck29

namespace Sl3Rank.Sl3.FlagTenCodes
open Matrix Finset Bits
set_option maxHeartbeats 2000000
set_option maxRecDepth 100000

theorem exclusionCertificates_length : exclusionCertificates.length=11520 := by decide +kernel

theorem all_exclusions_checked : List.Forall₂ (fun p z => CertificateOK (makeCount p) z)
    parameters exclusionCertificates := by
  apply forall2_blocks _ _ parameters_length exclusionCertificates_length
  intro k
  fin_cases k
  · exact cover_checked_00
  · exact cover_checked_01
  · exact cover_checked_02
  · exact cover_checked_03
  · exact cover_checked_04
  · exact cover_checked_05
  · exact cover_checked_06
  · exact cover_checked_07
  · exact cover_checked_08
  · exact cover_checked_09
  · exact cover_checked_10
  · exact cover_checked_11
  · exact cover_checked_12
  · exact cover_checked_13
  · exact cover_checked_14
  · exact cover_checked_15
  · exact cover_checked_16
  · exact cover_checked_17
  · exact cover_checked_18
  · exact cover_checked_19
  · exact cover_checked_20
  · exact cover_checked_21
  · exact cover_checked_22
  · exact cover_checked_23
  · exact cover_checked_24
  · exact cover_checked_25
  · exact cover_checked_26
  · exact cover_checked_27
  · exact cover_checked_28
  · exact cover_checked_29

/-- Complete 11520-to64 count cover. All numerical exclusions are checked
against the algebraically generated source order, not a catalogue premise. -/
theorem complete_count_cover (c : Fin 16 → ℕ) (hz : c 0=0) (ht : ∑ q,c q=13)
    (h1 : incidence c 1=10) (h6 : incidence c 6=8) (h7 : incidence c 7=8)
    (hcap1 : c 1+c 7≤3) (hcap2 : c 3+c 13≤3)
    (hcap3 : c 5+c 11≤3) (hcap4 : c 9+c 15≤3) (hv : CoverValid c) :
    ∃ i : Fin 64,c=survivors.getD i (fun _ => 0) := by
  obtain ⟨p,hp,hc⟩ := parameters_complete c hz ht h1 h6 h7 hcap1 hcap2 hcap3 hcap4
  obtain ⟨z,hz,hcheck⟩ := forall2_witness all_exclusions_checked p hp
  rw [hc] at hcheck
  exact certificate_sound c hv z hcheck

end Sl3Rank.Sl3.FlagTenCodes
#print axioms Sl3Rank.Sl3.FlagTenCodes.complete_count_cover
