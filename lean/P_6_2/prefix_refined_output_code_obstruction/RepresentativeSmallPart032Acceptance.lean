import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart032
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart032
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAddressChecks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
namespace TanukiP62.OutputGraphObstruction.CertificateData
open OutputCodeObstruction DomainInverseData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem representativeBlock0128_payload_checked :
  ((representativeBlock0128.toList.zip domainInverseBlock0128.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (2048+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0128_size_checked : (representativeBlock0128.size==16)=true := by decide +kernel
theorem domainInverseBlock0128_size_checked : (domainInverseBlock0128.size==16)=true := by decide +kernel
#print axioms representativeBlock0128_payload_checked

theorem representativeBlock0129_payload_checked :
  ((representativeBlock0129.toList.zip domainInverseBlock0129.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (2064+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0129_size_checked : (representativeBlock0129.size==16)=true := by decide +kernel
theorem domainInverseBlock0129_size_checked : (domainInverseBlock0129.size==16)=true := by decide +kernel
#print axioms representativeBlock0129_payload_checked

theorem representativeBlock0130_payload_checked :
  ((representativeBlock0130.toList.zip domainInverseBlock0130.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (2080+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0130_size_checked : (representativeBlock0130.size==16)=true := by decide +kernel
theorem domainInverseBlock0130_size_checked : (domainInverseBlock0130.size==16)=true := by decide +kernel
#print axioms representativeBlock0130_payload_checked

theorem representativeBlock0131_payload_checked :
  ((representativeBlock0131.toList.zip domainInverseBlock0131.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (2096+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0131_size_checked : (representativeBlock0131.size==16)=true := by decide +kernel
theorem domainInverseBlock0131_size_checked : (domainInverseBlock0131.size==16)=true := by decide +kernel
#print axioms representativeBlock0131_payload_checked

end TanukiP62.OutputGraphObstruction.CertificateData
