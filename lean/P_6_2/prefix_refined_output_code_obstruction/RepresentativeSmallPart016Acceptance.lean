import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart016
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart016
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAddressChecks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
namespace TanukiP62.OutputGraphObstruction.CertificateData
open OutputCodeObstruction DomainInverseData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem representativeBlock0064_payload_checked :
  ((representativeBlock0064.toList.zip domainInverseBlock0064.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1024+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0064_size_checked : (representativeBlock0064.size==16)=true := by decide +kernel
theorem domainInverseBlock0064_size_checked : (domainInverseBlock0064.size==16)=true := by decide +kernel
#print axioms representativeBlock0064_payload_checked

theorem representativeBlock0065_payload_checked :
  ((representativeBlock0065.toList.zip domainInverseBlock0065.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1040+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0065_size_checked : (representativeBlock0065.size==16)=true := by decide +kernel
theorem domainInverseBlock0065_size_checked : (domainInverseBlock0065.size==16)=true := by decide +kernel
#print axioms representativeBlock0065_payload_checked

theorem representativeBlock0066_payload_checked :
  ((representativeBlock0066.toList.zip domainInverseBlock0066.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1056+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0066_size_checked : (representativeBlock0066.size==16)=true := by decide +kernel
theorem domainInverseBlock0066_size_checked : (domainInverseBlock0066.size==16)=true := by decide +kernel
#print axioms representativeBlock0066_payload_checked

theorem representativeBlock0067_payload_checked :
  ((representativeBlock0067.toList.zip domainInverseBlock0067.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1072+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0067_size_checked : (representativeBlock0067.size==16)=true := by decide +kernel
theorem domainInverseBlock0067_size_checked : (domainInverseBlock0067.size==16)=true := by decide +kernel
#print axioms representativeBlock0067_payload_checked

end TanukiP62.OutputGraphObstruction.CertificateData
