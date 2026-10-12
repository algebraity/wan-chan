import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart011
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart011
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAddressChecks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
namespace TanukiP62.OutputGraphObstruction.CertificateData
open OutputCodeObstruction DomainInverseData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem representativeBlock0044_payload_checked :
  ((representativeBlock0044.toList.zip domainInverseBlock0044.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (704+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0044_size_checked : (representativeBlock0044.size==16)=true := by decide +kernel
theorem domainInverseBlock0044_size_checked : (domainInverseBlock0044.size==16)=true := by decide +kernel
#print axioms representativeBlock0044_payload_checked

theorem representativeBlock0045_payload_checked :
  ((representativeBlock0045.toList.zip domainInverseBlock0045.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (720+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0045_size_checked : (representativeBlock0045.size==16)=true := by decide +kernel
theorem domainInverseBlock0045_size_checked : (domainInverseBlock0045.size==16)=true := by decide +kernel
#print axioms representativeBlock0045_payload_checked

theorem representativeBlock0046_payload_checked :
  ((representativeBlock0046.toList.zip domainInverseBlock0046.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (736+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0046_size_checked : (representativeBlock0046.size==16)=true := by decide +kernel
theorem domainInverseBlock0046_size_checked : (domainInverseBlock0046.size==16)=true := by decide +kernel
#print axioms representativeBlock0046_payload_checked

theorem representativeBlock0047_payload_checked :
  ((representativeBlock0047.toList.zip domainInverseBlock0047.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (752+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0047_size_checked : (representativeBlock0047.size==16)=true := by decide +kernel
theorem domainInverseBlock0047_size_checked : (domainInverseBlock0047.size==16)=true := by decide +kernel
#print axioms representativeBlock0047_payload_checked

end TanukiP62.OutputGraphObstruction.CertificateData
