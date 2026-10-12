import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart031
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart031
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAddressChecks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
namespace TanukiP62.OutputGraphObstruction.CertificateData
open OutputCodeObstruction DomainInverseData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem representativeBlock0124_payload_checked :
  ((representativeBlock0124.toList.zip domainInverseBlock0124.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1984+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0124_size_checked : (representativeBlock0124.size==16)=true := by decide +kernel
theorem domainInverseBlock0124_size_checked : (domainInverseBlock0124.size==16)=true := by decide +kernel
#print axioms representativeBlock0124_payload_checked

theorem representativeBlock0125_payload_checked :
  ((representativeBlock0125.toList.zip domainInverseBlock0125.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (2000+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0125_size_checked : (representativeBlock0125.size==16)=true := by decide +kernel
theorem domainInverseBlock0125_size_checked : (domainInverseBlock0125.size==16)=true := by decide +kernel
#print axioms representativeBlock0125_payload_checked

theorem representativeBlock0126_payload_checked :
  ((representativeBlock0126.toList.zip domainInverseBlock0126.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (2016+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0126_size_checked : (representativeBlock0126.size==16)=true := by decide +kernel
theorem domainInverseBlock0126_size_checked : (domainInverseBlock0126.size==16)=true := by decide +kernel
#print axioms representativeBlock0126_payload_checked

theorem representativeBlock0127_payload_checked :
  ((representativeBlock0127.toList.zip domainInverseBlock0127.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (2032+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0127_size_checked : (representativeBlock0127.size==16)=true := by decide +kernel
theorem domainInverseBlock0127_size_checked : (domainInverseBlock0127.size==16)=true := by decide +kernel
#print axioms representativeBlock0127_payload_checked

end TanukiP62.OutputGraphObstruction.CertificateData
