import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart022
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart022
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAddressChecks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
namespace TanukiP62.OutputGraphObstruction.CertificateData
open OutputCodeObstruction DomainInverseData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem representativeBlock0088_payload_checked :
  ((representativeBlock0088.toList.zip domainInverseBlock0088.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1408+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0088_size_checked : (representativeBlock0088.size==16)=true := by decide +kernel
theorem domainInverseBlock0088_size_checked : (domainInverseBlock0088.size==16)=true := by decide +kernel
#print axioms representativeBlock0088_payload_checked

theorem representativeBlock0089_payload_checked :
  ((representativeBlock0089.toList.zip domainInverseBlock0089.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1424+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0089_size_checked : (representativeBlock0089.size==16)=true := by decide +kernel
theorem domainInverseBlock0089_size_checked : (domainInverseBlock0089.size==16)=true := by decide +kernel
#print axioms representativeBlock0089_payload_checked

theorem representativeBlock0090_payload_checked :
  ((representativeBlock0090.toList.zip domainInverseBlock0090.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1440+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0090_size_checked : (representativeBlock0090.size==16)=true := by decide +kernel
theorem domainInverseBlock0090_size_checked : (domainInverseBlock0090.size==16)=true := by decide +kernel
#print axioms representativeBlock0090_payload_checked

theorem representativeBlock0091_payload_checked :
  ((representativeBlock0091.toList.zip domainInverseBlock0091.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1456+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0091_size_checked : (representativeBlock0091.size==16)=true := by decide +kernel
theorem domainInverseBlock0091_size_checked : (domainInverseBlock0091.size==16)=true := by decide +kernel
#print axioms representativeBlock0091_payload_checked

end TanukiP62.OutputGraphObstruction.CertificateData
