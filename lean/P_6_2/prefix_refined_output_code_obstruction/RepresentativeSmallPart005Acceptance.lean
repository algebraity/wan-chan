import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart005
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart005
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAddressChecks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
namespace TanukiP62.OutputGraphObstruction.CertificateData
open OutputCodeObstruction DomainInverseData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem representativeBlock0020_payload_checked :
  ((representativeBlock0020.toList.zip domainInverseBlock0020.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (320+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0020_size_checked : (representativeBlock0020.size==16)=true := by decide +kernel
theorem domainInverseBlock0020_size_checked : (domainInverseBlock0020.size==16)=true := by decide +kernel
#print axioms representativeBlock0020_payload_checked

theorem representativeBlock0021_payload_checked :
  ((representativeBlock0021.toList.zip domainInverseBlock0021.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (336+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0021_size_checked : (representativeBlock0021.size==16)=true := by decide +kernel
theorem domainInverseBlock0021_size_checked : (domainInverseBlock0021.size==16)=true := by decide +kernel
#print axioms representativeBlock0021_payload_checked

theorem representativeBlock0022_payload_checked :
  ((representativeBlock0022.toList.zip domainInverseBlock0022.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (352+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0022_size_checked : (representativeBlock0022.size==16)=true := by decide +kernel
theorem domainInverseBlock0022_size_checked : (domainInverseBlock0022.size==16)=true := by decide +kernel
#print axioms representativeBlock0022_payload_checked

theorem representativeBlock0023_payload_checked :
  ((representativeBlock0023.toList.zip domainInverseBlock0023.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (368+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0023_size_checked : (representativeBlock0023.size==16)=true := by decide +kernel
theorem domainInverseBlock0023_size_checked : (domainInverseBlock0023.size==16)=true := by decide +kernel
#print axioms representativeBlock0023_payload_checked

end TanukiP62.OutputGraphObstruction.CertificateData
