import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part126
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part125
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00126Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block4032 else rawFrame00Block4033) else (if b < 3 then rawFrame00Block4034 else rawFrame00Block4035)) else (if b < 6 then (if b < 5 then rawFrame00Block4036 else rawFrame00Block4037) else (if b < 7 then rawFrame00Block4038 else rawFrame00Block4039))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block4040 else rawFrame00Block4041) else (if b < 11 then rawFrame00Block4042 else rawFrame00Block4043)) else (if b < 14 then (if b < 13 then rawFrame00Block4044 else rawFrame00Block4045) else (if b < 15 then rawFrame00Block4046 else rawFrame00Block4047)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block4048 else rawFrame00Block4049) else (if b < 19 then rawFrame00Block4050 else rawFrame00Block4051)) else (if b < 22 then (if b < 21 then rawFrame00Block4052 else rawFrame00Block4053) else (if b < 23 then rawFrame00Block4054 else rawFrame00Block4055))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block4056 else rawFrame00Block4057) else (if b < 27 then rawFrame00Block4058 else rawFrame00Block4059)) else (if b < 30 then (if b < 29 then rawFrame00Block4060 else rawFrame00Block4061) else (if b < 31 then rawFrame00Block4062 else rawFrame00Block4063))))) else #[]
def rawPart00126Previous : Array RawChoiceRecord := rawFrame00Block4031

end TanukiP62.RawSyndromeCover.CertificateData
