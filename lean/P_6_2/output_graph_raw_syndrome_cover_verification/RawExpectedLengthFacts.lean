import P_6_2.output_graph_raw_syndrome_cover_verification.StreamAssembly

namespace TanukiP62.RawSyndromeCover.CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawExpectedCount (f : Nat) : Nat :=
  (#[(1562275:Nat),657800,177100,33649,4845,1540,560,105,153,230230,53130,8855,1140,231] : Array Nat).getD f 0

theorem raw_expected_count_frame (f : Nat) (hf : f<14) :
    rawExpectedCount f=(getRawFrame f).expectedLength := by
  interval_cases f <;> decide +kernel

#print axioms raw_expected_count_frame
end TanukiP62.RawSyndromeCover.CertificateData
