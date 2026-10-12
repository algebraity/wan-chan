import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart035
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart035
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAddressChecks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
namespace TanukiP62.OutputGraphObstruction.CertificateData
open OutputCodeObstruction DomainInverseData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem representativeBlock0140_payload_checked :
  ((representativeBlock0140.toList.zip domainInverseBlock0140.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (2240+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0140_size_checked : (representativeBlock0140.size==16)=true := by decide +kernel
theorem domainInverseBlock0140_size_checked : (domainInverseBlock0140.size==16)=true := by decide +kernel
#print axioms representativeBlock0140_payload_checked

theorem representativeBlock0141_payload_checked :
  ((representativeBlock0141.toList.zip domainInverseBlock0141.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (2256+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0141_size_checked : (representativeBlock0141.size==16)=true := by decide +kernel
theorem domainInverseBlock0141_size_checked : (domainInverseBlock0141.size==16)=true := by decide +kernel
#print axioms representativeBlock0141_payload_checked

theorem representativeBlock0142_payload_checked :
  ((representativeBlock0142.toList.zip domainInverseBlock0142.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (2272+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0142_size_checked : (representativeBlock0142.size==16)=true := by decide +kernel
theorem domainInverseBlock0142_size_checked : (domainInverseBlock0142.size==16)=true := by decide +kernel
#print axioms representativeBlock0142_payload_checked

theorem representativeBlock0143_payload_checked :
  ((representativeBlock0143.toList.zip domainInverseBlock0143.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (2288+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0143_size_checked : (representativeBlock0143.size==16)=true := by decide +kernel
theorem domainInverseBlock0143_size_checked : (domainInverseBlock0143.size==16)=true := by decide +kernel
#print axioms representativeBlock0143_payload_checked

end TanukiP62.OutputGraphObstruction.CertificateData
