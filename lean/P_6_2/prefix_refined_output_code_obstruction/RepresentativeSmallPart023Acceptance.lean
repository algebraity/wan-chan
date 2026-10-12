import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart023
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart023
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAddressChecks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
namespace TanukiP62.OutputGraphObstruction.CertificateData
open OutputCodeObstruction DomainInverseData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem representativeBlock0092_payload_checked :
  ((representativeBlock0092.toList.zip domainInverseBlock0092.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1472+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0092_size_checked : (representativeBlock0092.size==16)=true := by decide +kernel
theorem domainInverseBlock0092_size_checked : (domainInverseBlock0092.size==16)=true := by decide +kernel
#print axioms representativeBlock0092_payload_checked

theorem representativeBlock0093_payload_checked :
  ((representativeBlock0093.toList.zip domainInverseBlock0093.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1488+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0093_size_checked : (representativeBlock0093.size==16)=true := by decide +kernel
theorem domainInverseBlock0093_size_checked : (domainInverseBlock0093.size==16)=true := by decide +kernel
#print axioms representativeBlock0093_payload_checked

theorem representativeBlock0094_payload_checked :
  ((representativeBlock0094.toList.zip domainInverseBlock0094.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1504+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0094_size_checked : (representativeBlock0094.size==16)=true := by decide +kernel
theorem domainInverseBlock0094_size_checked : (domainInverseBlock0094.size==16)=true := by decide +kernel
#print axioms representativeBlock0094_payload_checked

theorem representativeBlock0095_payload_checked :
  ((representativeBlock0095.toList.zip domainInverseBlock0095.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1520+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0095_size_checked : (representativeBlock0095.size==16)=true := by decide +kernel
theorem domainInverseBlock0095_size_checked : (domainInverseBlock0095.size==16)=true := by decide +kernel
#print axioms representativeBlock0095_payload_checked

end TanukiP62.OutputGraphObstruction.CertificateData
