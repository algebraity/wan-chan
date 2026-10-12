import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart027
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart027
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAddressChecks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
namespace TanukiP62.OutputGraphObstruction.CertificateData
open OutputCodeObstruction DomainInverseData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem representativeBlock0108_payload_checked :
  ((representativeBlock0108.toList.zip domainInverseBlock0108.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1728+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0108_size_checked : (representativeBlock0108.size==16)=true := by decide +kernel
theorem domainInverseBlock0108_size_checked : (domainInverseBlock0108.size==16)=true := by decide +kernel
#print axioms representativeBlock0108_payload_checked

theorem representativeBlock0109_payload_checked :
  ((representativeBlock0109.toList.zip domainInverseBlock0109.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1744+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0109_size_checked : (representativeBlock0109.size==16)=true := by decide +kernel
theorem domainInverseBlock0109_size_checked : (domainInverseBlock0109.size==16)=true := by decide +kernel
#print axioms representativeBlock0109_payload_checked

theorem representativeBlock0110_payload_checked :
  ((representativeBlock0110.toList.zip domainInverseBlock0110.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1760+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0110_size_checked : (representativeBlock0110.size==16)=true := by decide +kernel
theorem domainInverseBlock0110_size_checked : (domainInverseBlock0110.size==16)=true := by decide +kernel
#print axioms representativeBlock0110_payload_checked

theorem representativeBlock0111_payload_checked :
  ((representativeBlock0111.toList.zip domainInverseBlock0111.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1776+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0111_size_checked : (representativeBlock0111.size==16)=true := by decide +kernel
theorem domainInverseBlock0111_size_checked : (domainInverseBlock0111.size==16)=true := by decide +kernel
#print axioms representativeBlock0111_payload_checked

end TanukiP62.OutputGraphObstruction.CertificateData
