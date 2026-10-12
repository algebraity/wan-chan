import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart007
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart007
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAddressChecks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
namespace TanukiP62.OutputGraphObstruction.CertificateData
open OutputCodeObstruction DomainInverseData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem representativeBlock0028_payload_checked :
  ((representativeBlock0028.toList.zip domainInverseBlock0028.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (448+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0028_size_checked : (representativeBlock0028.size==16)=true := by decide +kernel
theorem domainInverseBlock0028_size_checked : (domainInverseBlock0028.size==16)=true := by decide +kernel
#print axioms representativeBlock0028_payload_checked

theorem representativeBlock0029_payload_checked :
  ((representativeBlock0029.toList.zip domainInverseBlock0029.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (464+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0029_size_checked : (representativeBlock0029.size==16)=true := by decide +kernel
theorem domainInverseBlock0029_size_checked : (domainInverseBlock0029.size==16)=true := by decide +kernel
#print axioms representativeBlock0029_payload_checked

theorem representativeBlock0030_payload_checked :
  ((representativeBlock0030.toList.zip domainInverseBlock0030.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (480+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0030_size_checked : (representativeBlock0030.size==16)=true := by decide +kernel
theorem domainInverseBlock0030_size_checked : (domainInverseBlock0030.size==16)=true := by decide +kernel
#print axioms representativeBlock0030_payload_checked

theorem representativeBlock0031_payload_checked :
  ((representativeBlock0031.toList.zip domainInverseBlock0031.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (496+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0031_size_checked : (representativeBlock0031.size==16)=true := by decide +kernel
theorem domainInverseBlock0031_size_checked : (domainInverseBlock0031.size==16)=true := by decide +kernel
#print axioms representativeBlock0031_payload_checked

end TanukiP62.OutputGraphObstruction.CertificateData
