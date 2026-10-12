import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart008
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart008
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAddressChecks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
namespace TanukiP62.OutputGraphObstruction.CertificateData
open OutputCodeObstruction DomainInverseData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem representativeBlock0032_payload_checked :
  ((representativeBlock0032.toList.zip domainInverseBlock0032.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (512+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0032_size_checked : (representativeBlock0032.size==16)=true := by decide +kernel
theorem domainInverseBlock0032_size_checked : (domainInverseBlock0032.size==16)=true := by decide +kernel
#print axioms representativeBlock0032_payload_checked

theorem representativeBlock0033_payload_checked :
  ((representativeBlock0033.toList.zip domainInverseBlock0033.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (528+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0033_size_checked : (representativeBlock0033.size==16)=true := by decide +kernel
theorem domainInverseBlock0033_size_checked : (domainInverseBlock0033.size==16)=true := by decide +kernel
#print axioms representativeBlock0033_payload_checked

theorem representativeBlock0034_payload_checked :
  ((representativeBlock0034.toList.zip domainInverseBlock0034.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (544+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0034_size_checked : (representativeBlock0034.size==16)=true := by decide +kernel
theorem domainInverseBlock0034_size_checked : (domainInverseBlock0034.size==16)=true := by decide +kernel
#print axioms representativeBlock0034_payload_checked

theorem representativeBlock0035_payload_checked :
  ((representativeBlock0035.toList.zip domainInverseBlock0035.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (560+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0035_size_checked : (representativeBlock0035.size==16)=true := by decide +kernel
theorem domainInverseBlock0035_size_checked : (domainInverseBlock0035.size==16)=true := by decide +kernel
#print axioms representativeBlock0035_payload_checked

end TanukiP62.OutputGraphObstruction.CertificateData
