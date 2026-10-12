import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart024
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart024
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAddressChecks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
namespace TanukiP62.OutputGraphObstruction.CertificateData
open OutputCodeObstruction DomainInverseData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem representativeBlock0096_payload_checked :
  ((representativeBlock0096.toList.zip domainInverseBlock0096.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1536+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0096_size_checked : (representativeBlock0096.size==16)=true := by decide +kernel
theorem domainInverseBlock0096_size_checked : (domainInverseBlock0096.size==16)=true := by decide +kernel
#print axioms representativeBlock0096_payload_checked

theorem representativeBlock0097_payload_checked :
  ((representativeBlock0097.toList.zip domainInverseBlock0097.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1552+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0097_size_checked : (representativeBlock0097.size==16)=true := by decide +kernel
theorem domainInverseBlock0097_size_checked : (domainInverseBlock0097.size==16)=true := by decide +kernel
#print axioms representativeBlock0097_payload_checked

theorem representativeBlock0098_payload_checked :
  ((representativeBlock0098.toList.zip domainInverseBlock0098.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1568+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0098_size_checked : (representativeBlock0098.size==16)=true := by decide +kernel
theorem domainInverseBlock0098_size_checked : (domainInverseBlock0098.size==16)=true := by decide +kernel
#print axioms representativeBlock0098_payload_checked

theorem representativeBlock0099_payload_checked :
  ((representativeBlock0099.toList.zip domainInverseBlock0099.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1584+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0099_size_checked : (representativeBlock0099.size==16)=true := by decide +kernel
theorem domainInverseBlock0099_size_checked : (domainInverseBlock0099.size==16)=true := by decide +kernel
#print axioms representativeBlock0099_payload_checked

end TanukiP62.OutputGraphObstruction.CertificateData
