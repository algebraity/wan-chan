import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart001
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart001
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAddressChecks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
namespace TanukiP62.OutputGraphObstruction.CertificateData
open OutputCodeObstruction DomainInverseData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem representativeBlock0004_payload_checked :
  ((representativeBlock0004.toList.zip domainInverseBlock0004.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (64+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0004_size_checked : (representativeBlock0004.size==16)=true := by decide +kernel
theorem domainInverseBlock0004_size_checked : (domainInverseBlock0004.size==16)=true := by decide +kernel
#print axioms representativeBlock0004_payload_checked

theorem representativeBlock0005_payload_checked :
  ((representativeBlock0005.toList.zip domainInverseBlock0005.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (80+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0005_size_checked : (representativeBlock0005.size==16)=true := by decide +kernel
theorem domainInverseBlock0005_size_checked : (domainInverseBlock0005.size==16)=true := by decide +kernel
#print axioms representativeBlock0005_payload_checked

theorem representativeBlock0006_payload_checked :
  ((representativeBlock0006.toList.zip domainInverseBlock0006.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (96+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0006_size_checked : (representativeBlock0006.size==16)=true := by decide +kernel
theorem domainInverseBlock0006_size_checked : (domainInverseBlock0006.size==16)=true := by decide +kernel
#print axioms representativeBlock0006_payload_checked

theorem representativeBlock0007_payload_checked :
  ((representativeBlock0007.toList.zip domainInverseBlock0007.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (112+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0007_size_checked : (representativeBlock0007.size==16)=true := by decide +kernel
theorem domainInverseBlock0007_size_checked : (domainInverseBlock0007.size==16)=true := by decide +kernel
#print axioms representativeBlock0007_payload_checked

end TanukiP62.OutputGraphObstruction.CertificateData
