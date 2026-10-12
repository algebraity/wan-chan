import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart020
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart020
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAddressChecks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
namespace TanukiP62.OutputGraphObstruction.CertificateData
open OutputCodeObstruction DomainInverseData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem representativeBlock0080_payload_checked :
  ((representativeBlock0080.toList.zip domainInverseBlock0080.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1280+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0080_size_checked : (representativeBlock0080.size==16)=true := by decide +kernel
theorem domainInverseBlock0080_size_checked : (domainInverseBlock0080.size==16)=true := by decide +kernel
#print axioms representativeBlock0080_payload_checked

theorem representativeBlock0081_payload_checked :
  ((representativeBlock0081.toList.zip domainInverseBlock0081.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1296+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0081_size_checked : (representativeBlock0081.size==16)=true := by decide +kernel
theorem domainInverseBlock0081_size_checked : (domainInverseBlock0081.size==16)=true := by decide +kernel
#print axioms representativeBlock0081_payload_checked

theorem representativeBlock0082_payload_checked :
  ((representativeBlock0082.toList.zip domainInverseBlock0082.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1312+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0082_size_checked : (representativeBlock0082.size==16)=true := by decide +kernel
theorem domainInverseBlock0082_size_checked : (domainInverseBlock0082.size==16)=true := by decide +kernel
#print axioms representativeBlock0082_payload_checked

theorem representativeBlock0083_payload_checked :
  ((representativeBlock0083.toList.zip domainInverseBlock0083.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1328+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0083_size_checked : (representativeBlock0083.size==16)=true := by decide +kernel
theorem domainInverseBlock0083_size_checked : (domainInverseBlock0083.size==16)=true := by decide +kernel
#print axioms representativeBlock0083_payload_checked

end TanukiP62.OutputGraphObstruction.CertificateData
