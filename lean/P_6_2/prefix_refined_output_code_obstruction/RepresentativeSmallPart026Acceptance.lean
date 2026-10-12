import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart026
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart026
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAddressChecks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
namespace TanukiP62.OutputGraphObstruction.CertificateData
open OutputCodeObstruction DomainInverseData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem representativeBlock0104_payload_checked :
  ((representativeBlock0104.toList.zip domainInverseBlock0104.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1664+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0104_size_checked : (representativeBlock0104.size==16)=true := by decide +kernel
theorem domainInverseBlock0104_size_checked : (domainInverseBlock0104.size==16)=true := by decide +kernel
#print axioms representativeBlock0104_payload_checked

theorem representativeBlock0105_payload_checked :
  ((representativeBlock0105.toList.zip domainInverseBlock0105.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1680+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0105_size_checked : (representativeBlock0105.size==16)=true := by decide +kernel
theorem domainInverseBlock0105_size_checked : (domainInverseBlock0105.size==16)=true := by decide +kernel
#print axioms representativeBlock0105_payload_checked

theorem representativeBlock0106_payload_checked :
  ((representativeBlock0106.toList.zip domainInverseBlock0106.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1696+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0106_size_checked : (representativeBlock0106.size==16)=true := by decide +kernel
theorem domainInverseBlock0106_size_checked : (domainInverseBlock0106.size==16)=true := by decide +kernel
#print axioms representativeBlock0106_payload_checked

theorem representativeBlock0107_payload_checked :
  ((representativeBlock0107.toList.zip domainInverseBlock0107.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1712+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0107_size_checked : (representativeBlock0107.size==16)=true := by decide +kernel
theorem domainInverseBlock0107_size_checked : (domainInverseBlock0107.size==16)=true := by decide +kernel
#print axioms representativeBlock0107_payload_checked

end TanukiP62.OutputGraphObstruction.CertificateData
