import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart017
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart017
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAddressChecks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
namespace TanukiP62.OutputGraphObstruction.CertificateData
open OutputCodeObstruction DomainInverseData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem representativeBlock0068_payload_checked :
  ((representativeBlock0068.toList.zip domainInverseBlock0068.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1088+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0068_size_checked : (representativeBlock0068.size==16)=true := by decide +kernel
theorem domainInverseBlock0068_size_checked : (domainInverseBlock0068.size==16)=true := by decide +kernel
#print axioms representativeBlock0068_payload_checked

theorem representativeBlock0069_payload_checked :
  ((representativeBlock0069.toList.zip domainInverseBlock0069.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1104+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0069_size_checked : (representativeBlock0069.size==16)=true := by decide +kernel
theorem domainInverseBlock0069_size_checked : (domainInverseBlock0069.size==16)=true := by decide +kernel
#print axioms representativeBlock0069_payload_checked

theorem representativeBlock0070_payload_checked :
  ((representativeBlock0070.toList.zip domainInverseBlock0070.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1120+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0070_size_checked : (representativeBlock0070.size==16)=true := by decide +kernel
theorem domainInverseBlock0070_size_checked : (domainInverseBlock0070.size==16)=true := by decide +kernel
#print axioms representativeBlock0070_payload_checked

theorem representativeBlock0071_payload_checked :
  ((representativeBlock0071.toList.zip domainInverseBlock0071.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1136+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0071_size_checked : (representativeBlock0071.size==16)=true := by decide +kernel
theorem domainInverseBlock0071_size_checked : (domainInverseBlock0071.size==16)=true := by decide +kernel
#print axioms representativeBlock0071_payload_checked

end TanukiP62.OutputGraphObstruction.CertificateData
