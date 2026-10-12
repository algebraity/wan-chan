import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart025
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart025
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAddressChecks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
namespace TanukiP62.OutputGraphObstruction.CertificateData
open OutputCodeObstruction DomainInverseData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem representativeBlock0100_payload_checked :
  ((representativeBlock0100.toList.zip domainInverseBlock0100.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1600+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0100_size_checked : (representativeBlock0100.size==16)=true := by decide +kernel
theorem domainInverseBlock0100_size_checked : (domainInverseBlock0100.size==16)=true := by decide +kernel
#print axioms representativeBlock0100_payload_checked

theorem representativeBlock0101_payload_checked :
  ((representativeBlock0101.toList.zip domainInverseBlock0101.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1616+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0101_size_checked : (representativeBlock0101.size==16)=true := by decide +kernel
theorem domainInverseBlock0101_size_checked : (domainInverseBlock0101.size==16)=true := by decide +kernel
#print axioms representativeBlock0101_payload_checked

theorem representativeBlock0102_payload_checked :
  ((representativeBlock0102.toList.zip domainInverseBlock0102.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1632+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0102_size_checked : (representativeBlock0102.size==16)=true := by decide +kernel
theorem domainInverseBlock0102_size_checked : (domainInverseBlock0102.size==16)=true := by decide +kernel
#print axioms representativeBlock0102_payload_checked

theorem representativeBlock0103_payload_checked :
  ((representativeBlock0103.toList.zip domainInverseBlock0103.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1648+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0103_size_checked : (representativeBlock0103.size==16)=true := by decide +kernel
theorem domainInverseBlock0103_size_checked : (domainInverseBlock0103.size==16)=true := by decide +kernel
#print axioms representativeBlock0103_payload_checked

end TanukiP62.OutputGraphObstruction.CertificateData
