import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart033
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart033
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAddressChecks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
namespace TanukiP62.OutputGraphObstruction.CertificateData
open OutputCodeObstruction DomainInverseData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem representativeBlock0132_payload_checked :
  ((representativeBlock0132.toList.zip domainInverseBlock0132.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (2112+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0132_size_checked : (representativeBlock0132.size==16)=true := by decide +kernel
theorem domainInverseBlock0132_size_checked : (domainInverseBlock0132.size==16)=true := by decide +kernel
#print axioms representativeBlock0132_payload_checked

theorem representativeBlock0133_payload_checked :
  ((representativeBlock0133.toList.zip domainInverseBlock0133.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (2128+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0133_size_checked : (representativeBlock0133.size==16)=true := by decide +kernel
theorem domainInverseBlock0133_size_checked : (domainInverseBlock0133.size==16)=true := by decide +kernel
#print axioms representativeBlock0133_payload_checked

theorem representativeBlock0134_payload_checked :
  ((representativeBlock0134.toList.zip domainInverseBlock0134.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (2144+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0134_size_checked : (representativeBlock0134.size==16)=true := by decide +kernel
theorem domainInverseBlock0134_size_checked : (domainInverseBlock0134.size==16)=true := by decide +kernel
#print axioms representativeBlock0134_payload_checked

theorem representativeBlock0135_payload_checked :
  ((representativeBlock0135.toList.zip domainInverseBlock0135.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (2160+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0135_size_checked : (representativeBlock0135.size==16)=true := by decide +kernel
theorem domainInverseBlock0135_size_checked : (domainInverseBlock0135.size==16)=true := by decide +kernel
#print axioms representativeBlock0135_payload_checked

end TanukiP62.OutputGraphObstruction.CertificateData
