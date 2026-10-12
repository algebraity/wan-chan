import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart021
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart021
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAddressChecks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
namespace TanukiP62.OutputGraphObstruction.CertificateData
open OutputCodeObstruction DomainInverseData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem representativeBlock0084_payload_checked :
  ((representativeBlock0084.toList.zip domainInverseBlock0084.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1344+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0084_size_checked : (representativeBlock0084.size==16)=true := by decide +kernel
theorem domainInverseBlock0084_size_checked : (domainInverseBlock0084.size==16)=true := by decide +kernel
#print axioms representativeBlock0084_payload_checked

theorem representativeBlock0085_payload_checked :
  ((representativeBlock0085.toList.zip domainInverseBlock0085.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1360+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0085_size_checked : (representativeBlock0085.size==16)=true := by decide +kernel
theorem domainInverseBlock0085_size_checked : (domainInverseBlock0085.size==16)=true := by decide +kernel
#print axioms representativeBlock0085_payload_checked

theorem representativeBlock0086_payload_checked :
  ((representativeBlock0086.toList.zip domainInverseBlock0086.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1376+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0086_size_checked : (representativeBlock0086.size==16)=true := by decide +kernel
theorem domainInverseBlock0086_size_checked : (domainInverseBlock0086.size==16)=true := by decide +kernel
#print axioms representativeBlock0086_payload_checked

theorem representativeBlock0087_payload_checked :
  ((representativeBlock0087.toList.zip domainInverseBlock0087.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1392+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0087_size_checked : (representativeBlock0087.size==16)=true := by decide +kernel
theorem domainInverseBlock0087_size_checked : (domainInverseBlock0087.size==16)=true := by decide +kernel
#print axioms representativeBlock0087_payload_checked

end TanukiP62.OutputGraphObstruction.CertificateData
