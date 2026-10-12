import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart014
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart014
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAddressChecks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
namespace TanukiP62.OutputGraphObstruction.CertificateData
open OutputCodeObstruction DomainInverseData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem representativeBlock0056_payload_checked :
  ((representativeBlock0056.toList.zip domainInverseBlock0056.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (896+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0056_size_checked : (representativeBlock0056.size==16)=true := by decide +kernel
theorem domainInverseBlock0056_size_checked : (domainInverseBlock0056.size==16)=true := by decide +kernel
#print axioms representativeBlock0056_payload_checked

theorem representativeBlock0057_payload_checked :
  ((representativeBlock0057.toList.zip domainInverseBlock0057.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (912+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0057_size_checked : (representativeBlock0057.size==16)=true := by decide +kernel
theorem domainInverseBlock0057_size_checked : (domainInverseBlock0057.size==16)=true := by decide +kernel
#print axioms representativeBlock0057_payload_checked

theorem representativeBlock0058_payload_checked :
  ((representativeBlock0058.toList.zip domainInverseBlock0058.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (928+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0058_size_checked : (representativeBlock0058.size==16)=true := by decide +kernel
theorem domainInverseBlock0058_size_checked : (domainInverseBlock0058.size==16)=true := by decide +kernel
#print axioms representativeBlock0058_payload_checked

theorem representativeBlock0059_payload_checked :
  ((representativeBlock0059.toList.zip domainInverseBlock0059.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (944+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0059_size_checked : (representativeBlock0059.size==16)=true := by decide +kernel
theorem domainInverseBlock0059_size_checked : (domainInverseBlock0059.size==16)=true := by decide +kernel
#print axioms representativeBlock0059_payload_checked

end TanukiP62.OutputGraphObstruction.CertificateData
