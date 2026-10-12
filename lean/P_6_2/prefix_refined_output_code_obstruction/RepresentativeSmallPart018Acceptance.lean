import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart018
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart018
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAddressChecks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
namespace TanukiP62.OutputGraphObstruction.CertificateData
open OutputCodeObstruction DomainInverseData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem representativeBlock0072_payload_checked :
  ((representativeBlock0072.toList.zip domainInverseBlock0072.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1152+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0072_size_checked : (representativeBlock0072.size==16)=true := by decide +kernel
theorem domainInverseBlock0072_size_checked : (domainInverseBlock0072.size==16)=true := by decide +kernel
#print axioms representativeBlock0072_payload_checked

theorem representativeBlock0073_payload_checked :
  ((representativeBlock0073.toList.zip domainInverseBlock0073.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1168+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0073_size_checked : (representativeBlock0073.size==16)=true := by decide +kernel
theorem domainInverseBlock0073_size_checked : (domainInverseBlock0073.size==16)=true := by decide +kernel
#print axioms representativeBlock0073_payload_checked

theorem representativeBlock0074_payload_checked :
  ((representativeBlock0074.toList.zip domainInverseBlock0074.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1184+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0074_size_checked : (representativeBlock0074.size==16)=true := by decide +kernel
theorem domainInverseBlock0074_size_checked : (domainInverseBlock0074.size==16)=true := by decide +kernel
#print axioms representativeBlock0074_payload_checked

theorem representativeBlock0075_payload_checked :
  ((representativeBlock0075.toList.zip domainInverseBlock0075.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1200+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0075_size_checked : (representativeBlock0075.size==16)=true := by decide +kernel
theorem domainInverseBlock0075_size_checked : (domainInverseBlock0075.size==16)=true := by decide +kernel
#print axioms representativeBlock0075_payload_checked

end TanukiP62.OutputGraphObstruction.CertificateData
