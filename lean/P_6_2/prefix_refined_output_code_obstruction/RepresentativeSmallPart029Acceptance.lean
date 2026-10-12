import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart029
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart029
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAddressChecks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
namespace TanukiP62.OutputGraphObstruction.CertificateData
open OutputCodeObstruction DomainInverseData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem representativeBlock0116_payload_checked :
  ((representativeBlock0116.toList.zip domainInverseBlock0116.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1856+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0116_size_checked : (representativeBlock0116.size==16)=true := by decide +kernel
theorem domainInverseBlock0116_size_checked : (domainInverseBlock0116.size==16)=true := by decide +kernel
#print axioms representativeBlock0116_payload_checked

theorem representativeBlock0117_payload_checked :
  ((representativeBlock0117.toList.zip domainInverseBlock0117.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1872+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0117_size_checked : (representativeBlock0117.size==16)=true := by decide +kernel
theorem domainInverseBlock0117_size_checked : (domainInverseBlock0117.size==16)=true := by decide +kernel
#print axioms representativeBlock0117_payload_checked

theorem representativeBlock0118_payload_checked :
  ((representativeBlock0118.toList.zip domainInverseBlock0118.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1888+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0118_size_checked : (representativeBlock0118.size==16)=true := by decide +kernel
theorem domainInverseBlock0118_size_checked : (domainInverseBlock0118.size==16)=true := by decide +kernel
#print axioms representativeBlock0118_payload_checked

theorem representativeBlock0119_payload_checked :
  ((representativeBlock0119.toList.zip domainInverseBlock0119.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1904+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0119_size_checked : (representativeBlock0119.size==16)=true := by decide +kernel
theorem domainInverseBlock0119_size_checked : (domainInverseBlock0119.size==16)=true := by decide +kernel
#print axioms representativeBlock0119_payload_checked

end TanukiP62.OutputGraphObstruction.CertificateData
