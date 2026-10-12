import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart030
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart030
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAddressChecks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
namespace TanukiP62.OutputGraphObstruction.CertificateData
open OutputCodeObstruction DomainInverseData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem representativeBlock0120_payload_checked :
  ((representativeBlock0120.toList.zip domainInverseBlock0120.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1920+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0120_size_checked : (representativeBlock0120.size==16)=true := by decide +kernel
theorem domainInverseBlock0120_size_checked : (domainInverseBlock0120.size==16)=true := by decide +kernel
#print axioms representativeBlock0120_payload_checked

theorem representativeBlock0121_payload_checked :
  ((representativeBlock0121.toList.zip domainInverseBlock0121.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1936+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0121_size_checked : (representativeBlock0121.size==16)=true := by decide +kernel
theorem domainInverseBlock0121_size_checked : (domainInverseBlock0121.size==16)=true := by decide +kernel
#print axioms representativeBlock0121_payload_checked

theorem representativeBlock0122_payload_checked :
  ((representativeBlock0122.toList.zip domainInverseBlock0122.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1952+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0122_size_checked : (representativeBlock0122.size==16)=true := by decide +kernel
theorem domainInverseBlock0122_size_checked : (domainInverseBlock0122.size==16)=true := by decide +kernel
#print axioms representativeBlock0122_payload_checked

theorem representativeBlock0123_payload_checked :
  ((representativeBlock0123.toList.zip domainInverseBlock0123.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1968+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0123_size_checked : (representativeBlock0123.size==16)=true := by decide +kernel
theorem domainInverseBlock0123_size_checked : (domainInverseBlock0123.size==16)=true := by decide +kernel
#print axioms representativeBlock0123_payload_checked

end TanukiP62.OutputGraphObstruction.CertificateData
