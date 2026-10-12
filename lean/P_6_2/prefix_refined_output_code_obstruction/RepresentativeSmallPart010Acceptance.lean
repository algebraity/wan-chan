import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart010
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart010
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAddressChecks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
namespace TanukiP62.OutputGraphObstruction.CertificateData
open OutputCodeObstruction DomainInverseData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem representativeBlock0040_payload_checked :
  ((representativeBlock0040.toList.zip domainInverseBlock0040.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (640+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0040_size_checked : (representativeBlock0040.size==16)=true := by decide +kernel
theorem domainInverseBlock0040_size_checked : (domainInverseBlock0040.size==16)=true := by decide +kernel
#print axioms representativeBlock0040_payload_checked

theorem representativeBlock0041_payload_checked :
  ((representativeBlock0041.toList.zip domainInverseBlock0041.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (656+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0041_size_checked : (representativeBlock0041.size==16)=true := by decide +kernel
theorem domainInverseBlock0041_size_checked : (domainInverseBlock0041.size==16)=true := by decide +kernel
#print axioms representativeBlock0041_payload_checked

theorem representativeBlock0042_payload_checked :
  ((representativeBlock0042.toList.zip domainInverseBlock0042.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (672+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0042_size_checked : (representativeBlock0042.size==16)=true := by decide +kernel
theorem domainInverseBlock0042_size_checked : (domainInverseBlock0042.size==16)=true := by decide +kernel
#print axioms representativeBlock0042_payload_checked

theorem representativeBlock0043_payload_checked :
  ((representativeBlock0043.toList.zip domainInverseBlock0043.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (688+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0043_size_checked : (representativeBlock0043.size==16)=true := by decide +kernel
theorem domainInverseBlock0043_size_checked : (domainInverseBlock0043.size==16)=true := by decide +kernel
#print axioms representativeBlock0043_payload_checked

end TanukiP62.OutputGraphObstruction.CertificateData
