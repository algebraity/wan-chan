import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart015
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart015
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAddressChecks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
namespace TanukiP62.OutputGraphObstruction.CertificateData
open OutputCodeObstruction DomainInverseData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem representativeBlock0060_payload_checked :
  ((representativeBlock0060.toList.zip domainInverseBlock0060.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (960+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0060_size_checked : (representativeBlock0060.size==16)=true := by decide +kernel
theorem domainInverseBlock0060_size_checked : (domainInverseBlock0060.size==16)=true := by decide +kernel
#print axioms representativeBlock0060_payload_checked

theorem representativeBlock0061_payload_checked :
  ((representativeBlock0061.toList.zip domainInverseBlock0061.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (976+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0061_size_checked : (representativeBlock0061.size==16)=true := by decide +kernel
theorem domainInverseBlock0061_size_checked : (domainInverseBlock0061.size==16)=true := by decide +kernel
#print axioms representativeBlock0061_payload_checked

theorem representativeBlock0062_payload_checked :
  ((representativeBlock0062.toList.zip domainInverseBlock0062.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (992+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0062_size_checked : (representativeBlock0062.size==16)=true := by decide +kernel
theorem domainInverseBlock0062_size_checked : (domainInverseBlock0062.size==16)=true := by decide +kernel
#print axioms representativeBlock0062_payload_checked

theorem representativeBlock0063_payload_checked :
  ((representativeBlock0063.toList.zip domainInverseBlock0063.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1008+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0063_size_checked : (representativeBlock0063.size==16)=true := by decide +kernel
theorem domainInverseBlock0063_size_checked : (domainInverseBlock0063.size==16)=true := by decide +kernel
#print axioms representativeBlock0063_payload_checked

end TanukiP62.OutputGraphObstruction.CertificateData
