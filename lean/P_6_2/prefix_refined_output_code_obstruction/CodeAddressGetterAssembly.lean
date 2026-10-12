import Mathlib.Tactic.IntervalCases
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressChecks
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressScope000Acceptance
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressScope001Acceptance
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressScope002Acceptance
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressScope003Acceptance
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressScope004Acceptance
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressScope005Acceptance
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressScope006Acceptance
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressScope007Acceptance
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressScope008Acceptance
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressScope009Acceptance
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressScope010Acceptance
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressScope011Acceptance
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressScope012Acceptance
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressScope013Acceptance
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressScope014Acceptance
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressScope015Acceptance
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressScope016Acceptance
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressScope017Acceptance
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressScope018Acceptance
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressScope019Acceptance
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressScope020Acceptance
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressScope021Acceptance
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressScope022Acceptance
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressScope023Acceptance
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressScope024Acceptance
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressScope025Acceptance
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressScope026Acceptance
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressScope027Acceptance
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressScope028Acceptance
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressScope029Acceptance
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressScope030Acceptance
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressScope031Acceptance
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressScope032Acceptance
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressScope033Acceptance
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressScope034Acceptance
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressScope035Acceptance
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressScope036Acceptance
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressScope037Acceptance

namespace TanukiP62.OutputGraphObstruction.CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem code_address_scopes_checked (b : Nat) (hb : b < 38) :
    (List.range (min 64 (2431-64*b))).all (fun i =>
      codeAddressCheck (getCodeAddress (64*b+i)) (getRepresentative (64*b+i)))=true := by
  interval_cases b
  · exact codeAddressScope000_checked
  · exact codeAddressScope001_checked
  · exact codeAddressScope002_checked
  · exact codeAddressScope003_checked
  · exact codeAddressScope004_checked
  · exact codeAddressScope005_checked
  · exact codeAddressScope006_checked
  · exact codeAddressScope007_checked
  · exact codeAddressScope008_checked
  · exact codeAddressScope009_checked
  · exact codeAddressScope010_checked
  · exact codeAddressScope011_checked
  · exact codeAddressScope012_checked
  · exact codeAddressScope013_checked
  · exact codeAddressScope014_checked
  · exact codeAddressScope015_checked
  · exact codeAddressScope016_checked
  · exact codeAddressScope017_checked
  · exact codeAddressScope018_checked
  · exact codeAddressScope019_checked
  · exact codeAddressScope020_checked
  · exact codeAddressScope021_checked
  · exact codeAddressScope022_checked
  · exact codeAddressScope023_checked
  · exact codeAddressScope024_checked
  · exact codeAddressScope025_checked
  · exact codeAddressScope026_checked
  · exact codeAddressScope027_checked
  · exact codeAddressScope028_checked
  · exact codeAddressScope029_checked
  · exact codeAddressScope030_checked
  · exact codeAddressScope031_checked
  · exact codeAddressScope032_checked
  · exact codeAddressScope033_checked
  · exact codeAddressScope034_checked
  · exact codeAddressScope035_checked
  · exact codeAddressScope036_checked
  · exact codeAddressScope037_checked

theorem code_address_getter_all (j : Nat) (hj : j < 2431) :
    (getCodeAddress j).familyIndex=(getRepresentative j).familyIndex ∧
    (getCodeAddress j).normalizedIndex=(getRepresentative j).normalizedIndex ∧
    (getCodeAddress j).singletonWord=(getRepresentative j).singletonWord := by
  have hb : j/64 < 38 := by omega
  have hi : j%64 < min 64 (2431-64*(j/64)) := by omega
  have h := range_check_at _ _ (code_address_scopes_checked (j/64) hb) (j%64) hi
  have he : 64*(j/64)+j%64=j := by omega
  rw [he] at h
  exact code_address_check_sound _ _ h

#print axioms code_address_getter_all
end TanukiP62.OutputGraphObstruction.CertificateData
