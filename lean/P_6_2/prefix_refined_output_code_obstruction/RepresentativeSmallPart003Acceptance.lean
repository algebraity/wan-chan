import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart003
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart003
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAddressChecks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
namespace TanukiP62.OutputGraphObstruction.CertificateData
open OutputCodeObstruction DomainInverseData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem representativeBlock0012_payload_checked :
  ((representativeBlock0012.toList.zip domainInverseBlock0012.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (192+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0012_size_checked : (representativeBlock0012.size==16)=true := by decide +kernel
theorem domainInverseBlock0012_size_checked : (domainInverseBlock0012.size==16)=true := by decide +kernel
#print axioms representativeBlock0012_payload_checked

theorem representativeBlock0013_payload_checked :
  ((representativeBlock0013.toList.zip domainInverseBlock0013.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (208+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0013_size_checked : (representativeBlock0013.size==16)=true := by decide +kernel
theorem domainInverseBlock0013_size_checked : (domainInverseBlock0013.size==16)=true := by decide +kernel
#print axioms representativeBlock0013_payload_checked

theorem representativeBlock0014_payload_checked :
  ((representativeBlock0014.toList.zip domainInverseBlock0014.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (224+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0014_size_checked : (representativeBlock0014.size==16)=true := by decide +kernel
theorem domainInverseBlock0014_size_checked : (domainInverseBlock0014.size==16)=true := by decide +kernel
#print axioms representativeBlock0014_payload_checked

theorem representativeBlock0015_payload_checked :
  ((representativeBlock0015.toList.zip domainInverseBlock0015.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (240+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0015_size_checked : (representativeBlock0015.size==16)=true := by decide +kernel
theorem domainInverseBlock0015_size_checked : (domainInverseBlock0015.size==16)=true := by decide +kernel
#print axioms representativeBlock0015_payload_checked

end TanukiP62.OutputGraphObstruction.CertificateData
