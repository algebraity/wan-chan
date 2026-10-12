import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart019
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart019
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAddressChecks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
namespace TanukiP62.OutputGraphObstruction.CertificateData
open OutputCodeObstruction DomainInverseData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem representativeBlock0076_payload_checked :
  ((representativeBlock0076.toList.zip domainInverseBlock0076.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1216+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0076_size_checked : (representativeBlock0076.size==16)=true := by decide +kernel
theorem domainInverseBlock0076_size_checked : (domainInverseBlock0076.size==16)=true := by decide +kernel
#print axioms representativeBlock0076_payload_checked

theorem representativeBlock0077_payload_checked :
  ((representativeBlock0077.toList.zip domainInverseBlock0077.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1232+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0077_size_checked : (representativeBlock0077.size==16)=true := by decide +kernel
theorem domainInverseBlock0077_size_checked : (domainInverseBlock0077.size==16)=true := by decide +kernel
#print axioms representativeBlock0077_payload_checked

theorem representativeBlock0078_payload_checked :
  ((representativeBlock0078.toList.zip domainInverseBlock0078.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1248+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0078_size_checked : (representativeBlock0078.size==16)=true := by decide +kernel
theorem domainInverseBlock0078_size_checked : (domainInverseBlock0078.size==16)=true := by decide +kernel
#print axioms representativeBlock0078_payload_checked

theorem representativeBlock0079_payload_checked :
  ((representativeBlock0079.toList.zip domainInverseBlock0079.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1264+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0079_size_checked : (representativeBlock0079.size==16)=true := by decide +kernel
theorem domainInverseBlock0079_size_checked : (domainInverseBlock0079.size==16)=true := by decide +kernel
#print axioms representativeBlock0079_payload_checked

end TanukiP62.OutputGraphObstruction.CertificateData
