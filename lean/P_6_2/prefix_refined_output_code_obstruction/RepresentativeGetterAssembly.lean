import P_6_2.prefix_refined_output_code_obstruction.RepresentativeDataSmall
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseDataSmall
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeBlockChecks
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart000Acceptance
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart001Acceptance
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart002Acceptance
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart003Acceptance
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart004Acceptance
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart005Acceptance
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart006Acceptance
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart007Acceptance
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart008Acceptance
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart009Acceptance
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart010Acceptance
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart011Acceptance
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart012Acceptance
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart013Acceptance
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart014Acceptance
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart015Acceptance
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart016Acceptance
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart017Acceptance
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart018Acceptance
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart019Acceptance
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart020Acceptance
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart021Acceptance
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart022Acceptance
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart023Acceptance
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart024Acceptance
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart025Acceptance
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart026Acceptance
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart027Acceptance
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart028Acceptance
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart029Acceptance
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart030Acceptance
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart031Acceptance
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart032Acceptance
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart033Acceptance
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart034Acceptance
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart035Acceptance
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart036Acceptance
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart037Acceptance

namespace TanukiP62.OutputGraphObstruction.CertificateData
open OutputCodeObstruction DomainInverseData RawSyndromeCover.CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem representative_blocks_checked (b : Nat) (hb : b < 152) :
    representativeBlockCheck (16*b) getRawFrame (fun f => targetLengths[f]!)
      getNormalizedTarget (representativeBlock b) (domainInverseBlock b)=true := by
  interval_cases b
  · exact representativeBlock0000_payload_checked
  · exact representativeBlock0001_payload_checked
  · exact representativeBlock0002_payload_checked
  · exact representativeBlock0003_payload_checked
  · exact representativeBlock0004_payload_checked
  · exact representativeBlock0005_payload_checked
  · exact representativeBlock0006_payload_checked
  · exact representativeBlock0007_payload_checked
  · exact representativeBlock0008_payload_checked
  · exact representativeBlock0009_payload_checked
  · exact representativeBlock0010_payload_checked
  · exact representativeBlock0011_payload_checked
  · exact representativeBlock0012_payload_checked
  · exact representativeBlock0013_payload_checked
  · exact representativeBlock0014_payload_checked
  · exact representativeBlock0015_payload_checked
  · exact representativeBlock0016_payload_checked
  · exact representativeBlock0017_payload_checked
  · exact representativeBlock0018_payload_checked
  · exact representativeBlock0019_payload_checked
  · exact representativeBlock0020_payload_checked
  · exact representativeBlock0021_payload_checked
  · exact representativeBlock0022_payload_checked
  · exact representativeBlock0023_payload_checked
  · exact representativeBlock0024_payload_checked
  · exact representativeBlock0025_payload_checked
  · exact representativeBlock0026_payload_checked
  · exact representativeBlock0027_payload_checked
  · exact representativeBlock0028_payload_checked
  · exact representativeBlock0029_payload_checked
  · exact representativeBlock0030_payload_checked
  · exact representativeBlock0031_payload_checked
  · exact representativeBlock0032_payload_checked
  · exact representativeBlock0033_payload_checked
  · exact representativeBlock0034_payload_checked
  · exact representativeBlock0035_payload_checked
  · exact representativeBlock0036_payload_checked
  · exact representativeBlock0037_payload_checked
  · exact representativeBlock0038_payload_checked
  · exact representativeBlock0039_payload_checked
  · exact representativeBlock0040_payload_checked
  · exact representativeBlock0041_payload_checked
  · exact representativeBlock0042_payload_checked
  · exact representativeBlock0043_payload_checked
  · exact representativeBlock0044_payload_checked
  · exact representativeBlock0045_payload_checked
  · exact representativeBlock0046_payload_checked
  · exact representativeBlock0047_payload_checked
  · exact representativeBlock0048_payload_checked
  · exact representativeBlock0049_payload_checked
  · exact representativeBlock0050_payload_checked
  · exact representativeBlock0051_payload_checked
  · exact representativeBlock0052_payload_checked
  · exact representativeBlock0053_payload_checked
  · exact representativeBlock0054_payload_checked
  · exact representativeBlock0055_payload_checked
  · exact representativeBlock0056_payload_checked
  · exact representativeBlock0057_payload_checked
  · exact representativeBlock0058_payload_checked
  · exact representativeBlock0059_payload_checked
  · exact representativeBlock0060_payload_checked
  · exact representativeBlock0061_payload_checked
  · exact representativeBlock0062_payload_checked
  · exact representativeBlock0063_payload_checked
  · exact representativeBlock0064_payload_checked
  · exact representativeBlock0065_payload_checked
  · exact representativeBlock0066_payload_checked
  · exact representativeBlock0067_payload_checked
  · exact representativeBlock0068_payload_checked
  · exact representativeBlock0069_payload_checked
  · exact representativeBlock0070_payload_checked
  · exact representativeBlock0071_payload_checked
  · exact representativeBlock0072_payload_checked
  · exact representativeBlock0073_payload_checked
  · exact representativeBlock0074_payload_checked
  · exact representativeBlock0075_payload_checked
  · exact representativeBlock0076_payload_checked
  · exact representativeBlock0077_payload_checked
  · exact representativeBlock0078_payload_checked
  · exact representativeBlock0079_payload_checked
  · exact representativeBlock0080_payload_checked
  · exact representativeBlock0081_payload_checked
  · exact representativeBlock0082_payload_checked
  · exact representativeBlock0083_payload_checked
  · exact representativeBlock0084_payload_checked
  · exact representativeBlock0085_payload_checked
  · exact representativeBlock0086_payload_checked
  · exact representativeBlock0087_payload_checked
  · exact representativeBlock0088_payload_checked
  · exact representativeBlock0089_payload_checked
  · exact representativeBlock0090_payload_checked
  · exact representativeBlock0091_payload_checked
  · exact representativeBlock0092_payload_checked
  · exact representativeBlock0093_payload_checked
  · exact representativeBlock0094_payload_checked
  · exact representativeBlock0095_payload_checked
  · exact representativeBlock0096_payload_checked
  · exact representativeBlock0097_payload_checked
  · exact representativeBlock0098_payload_checked
  · exact representativeBlock0099_payload_checked
  · exact representativeBlock0100_payload_checked
  · exact representativeBlock0101_payload_checked
  · exact representativeBlock0102_payload_checked
  · exact representativeBlock0103_payload_checked
  · exact representativeBlock0104_payload_checked
  · exact representativeBlock0105_payload_checked
  · exact representativeBlock0106_payload_checked
  · exact representativeBlock0107_payload_checked
  · exact representativeBlock0108_payload_checked
  · exact representativeBlock0109_payload_checked
  · exact representativeBlock0110_payload_checked
  · exact representativeBlock0111_payload_checked
  · exact representativeBlock0112_payload_checked
  · exact representativeBlock0113_payload_checked
  · exact representativeBlock0114_payload_checked
  · exact representativeBlock0115_payload_checked
  · exact representativeBlock0116_payload_checked
  · exact representativeBlock0117_payload_checked
  · exact representativeBlock0118_payload_checked
  · exact representativeBlock0119_payload_checked
  · exact representativeBlock0120_payload_checked
  · exact representativeBlock0121_payload_checked
  · exact representativeBlock0122_payload_checked
  · exact representativeBlock0123_payload_checked
  · exact representativeBlock0124_payload_checked
  · exact representativeBlock0125_payload_checked
  · exact representativeBlock0126_payload_checked
  · exact representativeBlock0127_payload_checked
  · exact representativeBlock0128_payload_checked
  · exact representativeBlock0129_payload_checked
  · exact representativeBlock0130_payload_checked
  · exact representativeBlock0131_payload_checked
  · exact representativeBlock0132_payload_checked
  · exact representativeBlock0133_payload_checked
  · exact representativeBlock0134_payload_checked
  · exact representativeBlock0135_payload_checked
  · exact representativeBlock0136_payload_checked
  · exact representativeBlock0137_payload_checked
  · exact representativeBlock0138_payload_checked
  · exact representativeBlock0139_payload_checked
  · exact representativeBlock0140_payload_checked
  · exact representativeBlock0141_payload_checked
  · exact representativeBlock0142_payload_checked
  · exact representativeBlock0143_payload_checked
  · exact representativeBlock0144_payload_checked
  · exact representativeBlock0145_payload_checked
  · exact representativeBlock0146_payload_checked
  · exact representativeBlock0147_payload_checked
  · exact representativeBlock0148_payload_checked
  · exact representativeBlock0149_payload_checked
  · exact representativeBlock0150_payload_checked
  · exact representativeBlock0151_payload_checked

theorem representative_blocks_size (b : Nat) (hb : b < 152) :
    (representativeBlock b).size=min 16 (2431-16*b) ∧
    (domainInverseBlock b).size=min 16 (2431-16*b) := by
  interval_cases b
  · change representativeBlock0000.size=16 ∧ domainInverseBlock0000.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0000_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0000_size_checked⟩
  · change representativeBlock0001.size=16 ∧ domainInverseBlock0001.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0001_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0001_size_checked⟩
  · change representativeBlock0002.size=16 ∧ domainInverseBlock0002.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0002_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0002_size_checked⟩
  · change representativeBlock0003.size=16 ∧ domainInverseBlock0003.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0003_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0003_size_checked⟩
  · change representativeBlock0004.size=16 ∧ domainInverseBlock0004.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0004_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0004_size_checked⟩
  · change representativeBlock0005.size=16 ∧ domainInverseBlock0005.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0005_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0005_size_checked⟩
  · change representativeBlock0006.size=16 ∧ domainInverseBlock0006.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0006_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0006_size_checked⟩
  · change representativeBlock0007.size=16 ∧ domainInverseBlock0007.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0007_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0007_size_checked⟩
  · change representativeBlock0008.size=16 ∧ domainInverseBlock0008.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0008_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0008_size_checked⟩
  · change representativeBlock0009.size=16 ∧ domainInverseBlock0009.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0009_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0009_size_checked⟩
  · change representativeBlock0010.size=16 ∧ domainInverseBlock0010.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0010_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0010_size_checked⟩
  · change representativeBlock0011.size=16 ∧ domainInverseBlock0011.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0011_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0011_size_checked⟩
  · change representativeBlock0012.size=16 ∧ domainInverseBlock0012.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0012_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0012_size_checked⟩
  · change representativeBlock0013.size=16 ∧ domainInverseBlock0013.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0013_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0013_size_checked⟩
  · change representativeBlock0014.size=16 ∧ domainInverseBlock0014.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0014_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0014_size_checked⟩
  · change representativeBlock0015.size=16 ∧ domainInverseBlock0015.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0015_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0015_size_checked⟩
  · change representativeBlock0016.size=16 ∧ domainInverseBlock0016.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0016_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0016_size_checked⟩
  · change representativeBlock0017.size=16 ∧ domainInverseBlock0017.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0017_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0017_size_checked⟩
  · change representativeBlock0018.size=16 ∧ domainInverseBlock0018.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0018_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0018_size_checked⟩
  · change representativeBlock0019.size=16 ∧ domainInverseBlock0019.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0019_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0019_size_checked⟩
  · change representativeBlock0020.size=16 ∧ domainInverseBlock0020.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0020_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0020_size_checked⟩
  · change representativeBlock0021.size=16 ∧ domainInverseBlock0021.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0021_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0021_size_checked⟩
  · change representativeBlock0022.size=16 ∧ domainInverseBlock0022.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0022_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0022_size_checked⟩
  · change representativeBlock0023.size=16 ∧ domainInverseBlock0023.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0023_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0023_size_checked⟩
  · change representativeBlock0024.size=16 ∧ domainInverseBlock0024.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0024_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0024_size_checked⟩
  · change representativeBlock0025.size=16 ∧ domainInverseBlock0025.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0025_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0025_size_checked⟩
  · change representativeBlock0026.size=16 ∧ domainInverseBlock0026.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0026_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0026_size_checked⟩
  · change representativeBlock0027.size=16 ∧ domainInverseBlock0027.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0027_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0027_size_checked⟩
  · change representativeBlock0028.size=16 ∧ domainInverseBlock0028.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0028_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0028_size_checked⟩
  · change representativeBlock0029.size=16 ∧ domainInverseBlock0029.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0029_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0029_size_checked⟩
  · change representativeBlock0030.size=16 ∧ domainInverseBlock0030.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0030_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0030_size_checked⟩
  · change representativeBlock0031.size=16 ∧ domainInverseBlock0031.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0031_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0031_size_checked⟩
  · change representativeBlock0032.size=16 ∧ domainInverseBlock0032.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0032_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0032_size_checked⟩
  · change representativeBlock0033.size=16 ∧ domainInverseBlock0033.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0033_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0033_size_checked⟩
  · change representativeBlock0034.size=16 ∧ domainInverseBlock0034.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0034_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0034_size_checked⟩
  · change representativeBlock0035.size=16 ∧ domainInverseBlock0035.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0035_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0035_size_checked⟩
  · change representativeBlock0036.size=16 ∧ domainInverseBlock0036.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0036_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0036_size_checked⟩
  · change representativeBlock0037.size=16 ∧ domainInverseBlock0037.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0037_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0037_size_checked⟩
  · change representativeBlock0038.size=16 ∧ domainInverseBlock0038.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0038_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0038_size_checked⟩
  · change representativeBlock0039.size=16 ∧ domainInverseBlock0039.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0039_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0039_size_checked⟩
  · change representativeBlock0040.size=16 ∧ domainInverseBlock0040.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0040_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0040_size_checked⟩
  · change representativeBlock0041.size=16 ∧ domainInverseBlock0041.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0041_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0041_size_checked⟩
  · change representativeBlock0042.size=16 ∧ domainInverseBlock0042.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0042_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0042_size_checked⟩
  · change representativeBlock0043.size=16 ∧ domainInverseBlock0043.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0043_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0043_size_checked⟩
  · change representativeBlock0044.size=16 ∧ domainInverseBlock0044.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0044_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0044_size_checked⟩
  · change representativeBlock0045.size=16 ∧ domainInverseBlock0045.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0045_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0045_size_checked⟩
  · change representativeBlock0046.size=16 ∧ domainInverseBlock0046.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0046_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0046_size_checked⟩
  · change representativeBlock0047.size=16 ∧ domainInverseBlock0047.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0047_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0047_size_checked⟩
  · change representativeBlock0048.size=16 ∧ domainInverseBlock0048.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0048_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0048_size_checked⟩
  · change representativeBlock0049.size=16 ∧ domainInverseBlock0049.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0049_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0049_size_checked⟩
  · change representativeBlock0050.size=16 ∧ domainInverseBlock0050.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0050_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0050_size_checked⟩
  · change representativeBlock0051.size=16 ∧ domainInverseBlock0051.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0051_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0051_size_checked⟩
  · change representativeBlock0052.size=16 ∧ domainInverseBlock0052.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0052_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0052_size_checked⟩
  · change representativeBlock0053.size=16 ∧ domainInverseBlock0053.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0053_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0053_size_checked⟩
  · change representativeBlock0054.size=16 ∧ domainInverseBlock0054.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0054_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0054_size_checked⟩
  · change representativeBlock0055.size=16 ∧ domainInverseBlock0055.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0055_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0055_size_checked⟩
  · change representativeBlock0056.size=16 ∧ domainInverseBlock0056.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0056_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0056_size_checked⟩
  · change representativeBlock0057.size=16 ∧ domainInverseBlock0057.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0057_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0057_size_checked⟩
  · change representativeBlock0058.size=16 ∧ domainInverseBlock0058.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0058_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0058_size_checked⟩
  · change representativeBlock0059.size=16 ∧ domainInverseBlock0059.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0059_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0059_size_checked⟩
  · change representativeBlock0060.size=16 ∧ domainInverseBlock0060.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0060_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0060_size_checked⟩
  · change representativeBlock0061.size=16 ∧ domainInverseBlock0061.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0061_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0061_size_checked⟩
  · change representativeBlock0062.size=16 ∧ domainInverseBlock0062.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0062_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0062_size_checked⟩
  · change representativeBlock0063.size=16 ∧ domainInverseBlock0063.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0063_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0063_size_checked⟩
  · change representativeBlock0064.size=16 ∧ domainInverseBlock0064.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0064_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0064_size_checked⟩
  · change representativeBlock0065.size=16 ∧ domainInverseBlock0065.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0065_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0065_size_checked⟩
  · change representativeBlock0066.size=16 ∧ domainInverseBlock0066.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0066_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0066_size_checked⟩
  · change representativeBlock0067.size=16 ∧ domainInverseBlock0067.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0067_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0067_size_checked⟩
  · change representativeBlock0068.size=16 ∧ domainInverseBlock0068.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0068_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0068_size_checked⟩
  · change representativeBlock0069.size=16 ∧ domainInverseBlock0069.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0069_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0069_size_checked⟩
  · change representativeBlock0070.size=16 ∧ domainInverseBlock0070.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0070_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0070_size_checked⟩
  · change representativeBlock0071.size=16 ∧ domainInverseBlock0071.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0071_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0071_size_checked⟩
  · change representativeBlock0072.size=16 ∧ domainInverseBlock0072.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0072_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0072_size_checked⟩
  · change representativeBlock0073.size=16 ∧ domainInverseBlock0073.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0073_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0073_size_checked⟩
  · change representativeBlock0074.size=16 ∧ domainInverseBlock0074.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0074_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0074_size_checked⟩
  · change representativeBlock0075.size=16 ∧ domainInverseBlock0075.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0075_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0075_size_checked⟩
  · change representativeBlock0076.size=16 ∧ domainInverseBlock0076.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0076_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0076_size_checked⟩
  · change representativeBlock0077.size=16 ∧ domainInverseBlock0077.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0077_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0077_size_checked⟩
  · change representativeBlock0078.size=16 ∧ domainInverseBlock0078.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0078_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0078_size_checked⟩
  · change representativeBlock0079.size=16 ∧ domainInverseBlock0079.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0079_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0079_size_checked⟩
  · change representativeBlock0080.size=16 ∧ domainInverseBlock0080.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0080_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0080_size_checked⟩
  · change representativeBlock0081.size=16 ∧ domainInverseBlock0081.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0081_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0081_size_checked⟩
  · change representativeBlock0082.size=16 ∧ domainInverseBlock0082.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0082_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0082_size_checked⟩
  · change representativeBlock0083.size=16 ∧ domainInverseBlock0083.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0083_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0083_size_checked⟩
  · change representativeBlock0084.size=16 ∧ domainInverseBlock0084.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0084_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0084_size_checked⟩
  · change representativeBlock0085.size=16 ∧ domainInverseBlock0085.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0085_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0085_size_checked⟩
  · change representativeBlock0086.size=16 ∧ domainInverseBlock0086.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0086_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0086_size_checked⟩
  · change representativeBlock0087.size=16 ∧ domainInverseBlock0087.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0087_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0087_size_checked⟩
  · change representativeBlock0088.size=16 ∧ domainInverseBlock0088.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0088_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0088_size_checked⟩
  · change representativeBlock0089.size=16 ∧ domainInverseBlock0089.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0089_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0089_size_checked⟩
  · change representativeBlock0090.size=16 ∧ domainInverseBlock0090.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0090_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0090_size_checked⟩
  · change representativeBlock0091.size=16 ∧ domainInverseBlock0091.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0091_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0091_size_checked⟩
  · change representativeBlock0092.size=16 ∧ domainInverseBlock0092.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0092_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0092_size_checked⟩
  · change representativeBlock0093.size=16 ∧ domainInverseBlock0093.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0093_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0093_size_checked⟩
  · change representativeBlock0094.size=16 ∧ domainInverseBlock0094.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0094_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0094_size_checked⟩
  · change representativeBlock0095.size=16 ∧ domainInverseBlock0095.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0095_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0095_size_checked⟩
  · change representativeBlock0096.size=16 ∧ domainInverseBlock0096.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0096_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0096_size_checked⟩
  · change representativeBlock0097.size=16 ∧ domainInverseBlock0097.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0097_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0097_size_checked⟩
  · change representativeBlock0098.size=16 ∧ domainInverseBlock0098.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0098_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0098_size_checked⟩
  · change representativeBlock0099.size=16 ∧ domainInverseBlock0099.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0099_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0099_size_checked⟩
  · change representativeBlock0100.size=16 ∧ domainInverseBlock0100.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0100_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0100_size_checked⟩
  · change representativeBlock0101.size=16 ∧ domainInverseBlock0101.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0101_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0101_size_checked⟩
  · change representativeBlock0102.size=16 ∧ domainInverseBlock0102.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0102_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0102_size_checked⟩
  · change representativeBlock0103.size=16 ∧ domainInverseBlock0103.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0103_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0103_size_checked⟩
  · change representativeBlock0104.size=16 ∧ domainInverseBlock0104.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0104_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0104_size_checked⟩
  · change representativeBlock0105.size=16 ∧ domainInverseBlock0105.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0105_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0105_size_checked⟩
  · change representativeBlock0106.size=16 ∧ domainInverseBlock0106.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0106_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0106_size_checked⟩
  · change representativeBlock0107.size=16 ∧ domainInverseBlock0107.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0107_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0107_size_checked⟩
  · change representativeBlock0108.size=16 ∧ domainInverseBlock0108.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0108_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0108_size_checked⟩
  · change representativeBlock0109.size=16 ∧ domainInverseBlock0109.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0109_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0109_size_checked⟩
  · change representativeBlock0110.size=16 ∧ domainInverseBlock0110.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0110_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0110_size_checked⟩
  · change representativeBlock0111.size=16 ∧ domainInverseBlock0111.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0111_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0111_size_checked⟩
  · change representativeBlock0112.size=16 ∧ domainInverseBlock0112.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0112_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0112_size_checked⟩
  · change representativeBlock0113.size=16 ∧ domainInverseBlock0113.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0113_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0113_size_checked⟩
  · change representativeBlock0114.size=16 ∧ domainInverseBlock0114.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0114_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0114_size_checked⟩
  · change representativeBlock0115.size=16 ∧ domainInverseBlock0115.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0115_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0115_size_checked⟩
  · change representativeBlock0116.size=16 ∧ domainInverseBlock0116.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0116_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0116_size_checked⟩
  · change representativeBlock0117.size=16 ∧ domainInverseBlock0117.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0117_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0117_size_checked⟩
  · change representativeBlock0118.size=16 ∧ domainInverseBlock0118.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0118_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0118_size_checked⟩
  · change representativeBlock0119.size=16 ∧ domainInverseBlock0119.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0119_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0119_size_checked⟩
  · change representativeBlock0120.size=16 ∧ domainInverseBlock0120.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0120_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0120_size_checked⟩
  · change representativeBlock0121.size=16 ∧ domainInverseBlock0121.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0121_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0121_size_checked⟩
  · change representativeBlock0122.size=16 ∧ domainInverseBlock0122.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0122_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0122_size_checked⟩
  · change representativeBlock0123.size=16 ∧ domainInverseBlock0123.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0123_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0123_size_checked⟩
  · change representativeBlock0124.size=16 ∧ domainInverseBlock0124.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0124_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0124_size_checked⟩
  · change representativeBlock0125.size=16 ∧ domainInverseBlock0125.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0125_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0125_size_checked⟩
  · change representativeBlock0126.size=16 ∧ domainInverseBlock0126.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0126_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0126_size_checked⟩
  · change representativeBlock0127.size=16 ∧ domainInverseBlock0127.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0127_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0127_size_checked⟩
  · change representativeBlock0128.size=16 ∧ domainInverseBlock0128.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0128_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0128_size_checked⟩
  · change representativeBlock0129.size=16 ∧ domainInverseBlock0129.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0129_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0129_size_checked⟩
  · change representativeBlock0130.size=16 ∧ domainInverseBlock0130.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0130_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0130_size_checked⟩
  · change representativeBlock0131.size=16 ∧ domainInverseBlock0131.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0131_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0131_size_checked⟩
  · change representativeBlock0132.size=16 ∧ domainInverseBlock0132.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0132_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0132_size_checked⟩
  · change representativeBlock0133.size=16 ∧ domainInverseBlock0133.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0133_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0133_size_checked⟩
  · change representativeBlock0134.size=16 ∧ domainInverseBlock0134.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0134_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0134_size_checked⟩
  · change representativeBlock0135.size=16 ∧ domainInverseBlock0135.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0135_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0135_size_checked⟩
  · change representativeBlock0136.size=16 ∧ domainInverseBlock0136.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0136_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0136_size_checked⟩
  · change representativeBlock0137.size=16 ∧ domainInverseBlock0137.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0137_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0137_size_checked⟩
  · change representativeBlock0138.size=16 ∧ domainInverseBlock0138.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0138_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0138_size_checked⟩
  · change representativeBlock0139.size=16 ∧ domainInverseBlock0139.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0139_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0139_size_checked⟩
  · change representativeBlock0140.size=16 ∧ domainInverseBlock0140.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0140_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0140_size_checked⟩
  · change representativeBlock0141.size=16 ∧ domainInverseBlock0141.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0141_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0141_size_checked⟩
  · change representativeBlock0142.size=16 ∧ domainInverseBlock0142.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0142_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0142_size_checked⟩
  · change representativeBlock0143.size=16 ∧ domainInverseBlock0143.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0143_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0143_size_checked⟩
  · change representativeBlock0144.size=16 ∧ domainInverseBlock0144.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0144_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0144_size_checked⟩
  · change representativeBlock0145.size=16 ∧ domainInverseBlock0145.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0145_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0145_size_checked⟩
  · change representativeBlock0146.size=16 ∧ domainInverseBlock0146.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0146_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0146_size_checked⟩
  · change representativeBlock0147.size=16 ∧ domainInverseBlock0147.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0147_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0147_size_checked⟩
  · change representativeBlock0148.size=16 ∧ domainInverseBlock0148.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0148_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0148_size_checked⟩
  · change representativeBlock0149.size=16 ∧ domainInverseBlock0149.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0149_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0149_size_checked⟩
  · change representativeBlock0150.size=16 ∧ domainInverseBlock0150.size=16
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0150_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0150_size_checked⟩
  · change representativeBlock0151.size=15 ∧ domainInverseBlock0151.size=15
    exact ⟨by simpa only [beq_iff_eq] using representativeBlock0151_size_checked,
      by simpa only [beq_iff_eq] using domainInverseBlock0151_size_checked⟩

theorem representative_access_eq (j : Nat) (hj : j < 2431) :
    getRepresentative j=(representativeBlock (j/16))[j%16]! ∧
    getDomainInverse j=(domainInverseBlock (j/16))[j%16]! := by
  have hb : j/16 < 152 := by omega
  have hs := representative_blocks_size (j/16) hb
  have hi : j%16 < min 16 (2431-16*(j/16)) := by omega
  constructor
  · simp only [getRepresentative,Array.getD_eq_getD_getElem?,
      Array.getElem?_eq_getElem (show j%16 < (representativeBlock (j/16)).size by omega),
      Option.getD_some,getElem!_pos (representativeBlock (j/16)) (j%16) (show j%16 < (representativeBlock (j/16)).size by omega)]
  · simp only [getDomainInverse,Array.getD_eq_getD_getElem?,
      Array.getElem?_eq_getElem (show j%16 < (domainInverseBlock (j/16)).size by omega),
      Option.getD_some,getElem!_pos (domainInverseBlock (j/16)) (j%16) (show j%16 < (domainInverseBlock (j/16)).size by omega)]

theorem representative_getter_all (j : Nat) (hj : j < 2431) :
    representativeCheck (getRepresentative j) (getDomainInverse j)=true ∧
    representativeAddressCheck j (getRawFrame (getRepresentative j).familyIndex)
      targetLengths[(getRepresentative j).familyIndex]!
      (getNormalizedTarget (getRepresentative j).familyIndex) (getRepresentative j)=true := by
  have hb : j/16 < 152 := by omega
  have hs := representative_blocks_size (j/16) hb
  have hi : j%16 < min 16 (2431-16*(j/16)) := by omega
  have hh := representative_block_fields (16*(j/16)) getRawFrame
    (fun f => targetLengths[f]!) getNormalizedTarget (representativeBlock (j/16))
    (domainInverseBlock (j/16)) (representative_blocks_checked (j/16) hb)
    (j%16) (by omega) (by omega)
  have he : 16*(j/16)+j%16=j := by omega
  rw [he] at hh
  rw [representative_access_eq j hj |>.1,representative_access_eq j hj |>.2]
  exact ⟨representative_payload_sound _ _ hh.1,hh.2⟩

#print axioms representative_getter_all
#print axioms representative_access_eq
end TanukiP62.OutputGraphObstruction.CertificateData
