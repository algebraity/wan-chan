import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart002
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart002
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAddressChecks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
namespace TanukiP62.OutputGraphObstruction.CertificateData
open OutputCodeObstruction DomainInverseData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem representativeBlock0008_payload_checked :
  ((representativeBlock0008.toList.zip domainInverseBlock0008.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (128+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0008_size_checked : (representativeBlock0008.size==16)=true := by decide +kernel
theorem domainInverseBlock0008_size_checked : (domainInverseBlock0008.size==16)=true := by decide +kernel
#print axioms representativeBlock0008_payload_checked

theorem representativeBlock0009_payload_checked :
  ((representativeBlock0009.toList.zip domainInverseBlock0009.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (144+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0009_size_checked : (representativeBlock0009.size==16)=true := by decide +kernel
theorem domainInverseBlock0009_size_checked : (domainInverseBlock0009.size==16)=true := by decide +kernel
#print axioms representativeBlock0009_payload_checked

theorem representativeBlock0010_payload_checked :
  ((representativeBlock0010.toList.zip domainInverseBlock0010.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (160+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0010_size_checked : (representativeBlock0010.size==16)=true := by decide +kernel
theorem domainInverseBlock0010_size_checked : (domainInverseBlock0010.size==16)=true := by decide +kernel
#print axioms representativeBlock0010_payload_checked

theorem representativeBlock0011_payload_checked :
  ((representativeBlock0011.toList.zip domainInverseBlock0011.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (176+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0011_size_checked : (representativeBlock0011.size==16)=true := by decide +kernel
theorem domainInverseBlock0011_size_checked : (domainInverseBlock0011.size==16)=true := by decide +kernel
#print axioms representativeBlock0011_payload_checked

end TanukiP62.OutputGraphObstruction.CertificateData
