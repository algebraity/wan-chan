import P_6_2.prefix_refined_output_code_obstruction.CodeAddressData
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeDataSmall
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressChecks
namespace TanukiP62.OutputGraphObstruction.CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem codeAddressScope005_checked : (List.range 64).all (fun i => codeAddressCheck (getCodeAddress (320+i)) (getRepresentative (320+i)))=true := by decide +kernel
#print axioms codeAddressScope005_checked
end TanukiP62.OutputGraphObstruction.CertificateData
