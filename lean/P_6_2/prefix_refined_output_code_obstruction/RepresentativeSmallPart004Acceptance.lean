import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart004
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart004
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAddressChecks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
namespace TanukiP62.OutputGraphObstruction.CertificateData
open OutputCodeObstruction DomainInverseData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem representativeBlock0016_payload_checked :
  ((representativeBlock0016.toList.zip domainInverseBlock0016.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (256+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0016_size_checked : (representativeBlock0016.size==16)=true := by decide +kernel
theorem domainInverseBlock0016_size_checked : (domainInverseBlock0016.size==16)=true := by decide +kernel
#print axioms representativeBlock0016_payload_checked

theorem representativeBlock0017_payload_checked :
  ((representativeBlock0017.toList.zip domainInverseBlock0017.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (272+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0017_size_checked : (representativeBlock0017.size==16)=true := by decide +kernel
theorem domainInverseBlock0017_size_checked : (domainInverseBlock0017.size==16)=true := by decide +kernel
#print axioms representativeBlock0017_payload_checked

theorem representativeBlock0018_payload_checked :
  ((representativeBlock0018.toList.zip domainInverseBlock0018.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (288+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0018_size_checked : (representativeBlock0018.size==16)=true := by decide +kernel
theorem domainInverseBlock0018_size_checked : (domainInverseBlock0018.size==16)=true := by decide +kernel
#print axioms representativeBlock0018_payload_checked

theorem representativeBlock0019_payload_checked :
  ((representativeBlock0019.toList.zip domainInverseBlock0019.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (304+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0019_size_checked : (representativeBlock0019.size==16)=true := by decide +kernel
theorem domainInverseBlock0019_size_checked : (domainInverseBlock0019.size==16)=true := by decide +kernel
#print axioms representativeBlock0019_payload_checked

end TanukiP62.OutputGraphObstruction.CertificateData
