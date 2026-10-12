import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part095
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part094
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00095Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block3040 else rawFrame00Block3041) else (if b < 3 then rawFrame00Block3042 else rawFrame00Block3043)) else (if b < 6 then (if b < 5 then rawFrame00Block3044 else rawFrame00Block3045) else (if b < 7 then rawFrame00Block3046 else rawFrame00Block3047))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block3048 else rawFrame00Block3049) else (if b < 11 then rawFrame00Block3050 else rawFrame00Block3051)) else (if b < 14 then (if b < 13 then rawFrame00Block3052 else rawFrame00Block3053) else (if b < 15 then rawFrame00Block3054 else rawFrame00Block3055)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block3056 else rawFrame00Block3057) else (if b < 19 then rawFrame00Block3058 else rawFrame00Block3059)) else (if b < 22 then (if b < 21 then rawFrame00Block3060 else rawFrame00Block3061) else (if b < 23 then rawFrame00Block3062 else rawFrame00Block3063))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block3064 else rawFrame00Block3065) else (if b < 27 then rawFrame00Block3066 else rawFrame00Block3067)) else (if b < 30 then (if b < 29 then rawFrame00Block3068 else rawFrame00Block3069) else (if b < 31 then rawFrame00Block3070 else rawFrame00Block3071))))) else #[]
def rawPart00095Previous : Array RawChoiceRecord := rawFrame00Block3039

end TanukiP62.RawSyndromeCover.CertificateData
