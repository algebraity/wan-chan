import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart000
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart000
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAddressChecks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
namespace TanukiP62.OutputGraphObstruction.CertificateData
open OutputCodeObstruction DomainInverseData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem representativeBlock0000_payload_checked :
  ((representativeBlock0000.toList.zip domainInverseBlock0000.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (0+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0000_size_checked : (representativeBlock0000.size==16)=true := by decide +kernel
theorem domainInverseBlock0000_size_checked : (domainInverseBlock0000.size==16)=true := by decide +kernel
#print axioms representativeBlock0000_payload_checked

theorem representativeBlock0001_payload_checked :
  ((representativeBlock0001.toList.zip domainInverseBlock0001.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (16+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0001_size_checked : (representativeBlock0001.size==16)=true := by decide +kernel
theorem domainInverseBlock0001_size_checked : (domainInverseBlock0001.size==16)=true := by decide +kernel
#print axioms representativeBlock0001_payload_checked

theorem representativeBlock0002_payload_checked :
  ((representativeBlock0002.toList.zip domainInverseBlock0002.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (32+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0002_size_checked : (representativeBlock0002.size==16)=true := by decide +kernel
theorem domainInverseBlock0002_size_checked : (domainInverseBlock0002.size==16)=true := by decide +kernel
#print axioms representativeBlock0002_payload_checked

theorem representativeBlock0003_payload_checked :
  ((representativeBlock0003.toList.zip domainInverseBlock0003.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (48+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0003_size_checked : (representativeBlock0003.size==16)=true := by decide +kernel
theorem domainInverseBlock0003_size_checked : (domainInverseBlock0003.size==16)=true := by decide +kernel
#print axioms representativeBlock0003_payload_checked

end TanukiP62.OutputGraphObstruction.CertificateData
