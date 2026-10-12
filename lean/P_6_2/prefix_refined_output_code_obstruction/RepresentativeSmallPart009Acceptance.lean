import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart009
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart009
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAddressChecks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
namespace TanukiP62.OutputGraphObstruction.CertificateData
open OutputCodeObstruction DomainInverseData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem representativeBlock0036_payload_checked :
  ((representativeBlock0036.toList.zip domainInverseBlock0036.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (576+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0036_size_checked : (representativeBlock0036.size==16)=true := by decide +kernel
theorem domainInverseBlock0036_size_checked : (domainInverseBlock0036.size==16)=true := by decide +kernel
#print axioms representativeBlock0036_payload_checked

theorem representativeBlock0037_payload_checked :
  ((representativeBlock0037.toList.zip domainInverseBlock0037.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (592+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0037_size_checked : (representativeBlock0037.size==16)=true := by decide +kernel
theorem domainInverseBlock0037_size_checked : (domainInverseBlock0037.size==16)=true := by decide +kernel
#print axioms representativeBlock0037_payload_checked

theorem representativeBlock0038_payload_checked :
  ((representativeBlock0038.toList.zip domainInverseBlock0038.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (608+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0038_size_checked : (representativeBlock0038.size==16)=true := by decide +kernel
theorem domainInverseBlock0038_size_checked : (domainInverseBlock0038.size==16)=true := by decide +kernel
#print axioms representativeBlock0038_payload_checked

theorem representativeBlock0039_payload_checked :
  ((representativeBlock0039.toList.zip domainInverseBlock0039.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (624+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0039_size_checked : (representativeBlock0039.size==16)=true := by decide +kernel
theorem domainInverseBlock0039_size_checked : (domainInverseBlock0039.size==16)=true := by decide +kernel
#print axioms representativeBlock0039_payload_checked

end TanukiP62.OutputGraphObstruction.CertificateData
