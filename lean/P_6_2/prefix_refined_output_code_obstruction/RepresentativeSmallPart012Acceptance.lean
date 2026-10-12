import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart012
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart012
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAddressChecks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
namespace TanukiP62.OutputGraphObstruction.CertificateData
open OutputCodeObstruction DomainInverseData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem representativeBlock0048_payload_checked :
  ((representativeBlock0048.toList.zip domainInverseBlock0048.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (768+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0048_size_checked : (representativeBlock0048.size==16)=true := by decide +kernel
theorem domainInverseBlock0048_size_checked : (domainInverseBlock0048.size==16)=true := by decide +kernel
#print axioms representativeBlock0048_payload_checked

theorem representativeBlock0049_payload_checked :
  ((representativeBlock0049.toList.zip domainInverseBlock0049.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (784+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0049_size_checked : (representativeBlock0049.size==16)=true := by decide +kernel
theorem domainInverseBlock0049_size_checked : (domainInverseBlock0049.size==16)=true := by decide +kernel
#print axioms representativeBlock0049_payload_checked

theorem representativeBlock0050_payload_checked :
  ((representativeBlock0050.toList.zip domainInverseBlock0050.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (800+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0050_size_checked : (representativeBlock0050.size==16)=true := by decide +kernel
theorem domainInverseBlock0050_size_checked : (domainInverseBlock0050.size==16)=true := by decide +kernel
#print axioms representativeBlock0050_payload_checked

theorem representativeBlock0051_payload_checked :
  ((representativeBlock0051.toList.zip domainInverseBlock0051.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (816+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0051_size_checked : (representativeBlock0051.size==16)=true := by decide +kernel
theorem domainInverseBlock0051_size_checked : (domainInverseBlock0051.size==16)=true := by decide +kernel
#print axioms representativeBlock0051_payload_checked

end TanukiP62.OutputGraphObstruction.CertificateData
