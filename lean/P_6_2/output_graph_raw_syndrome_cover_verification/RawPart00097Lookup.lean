import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part097
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part096
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00097Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block3104 else rawFrame00Block3105) else (if b < 3 then rawFrame00Block3106 else rawFrame00Block3107)) else (if b < 6 then (if b < 5 then rawFrame00Block3108 else rawFrame00Block3109) else (if b < 7 then rawFrame00Block3110 else rawFrame00Block3111))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block3112 else rawFrame00Block3113) else (if b < 11 then rawFrame00Block3114 else rawFrame00Block3115)) else (if b < 14 then (if b < 13 then rawFrame00Block3116 else rawFrame00Block3117) else (if b < 15 then rawFrame00Block3118 else rawFrame00Block3119)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block3120 else rawFrame00Block3121) else (if b < 19 then rawFrame00Block3122 else rawFrame00Block3123)) else (if b < 22 then (if b < 21 then rawFrame00Block3124 else rawFrame00Block3125) else (if b < 23 then rawFrame00Block3126 else rawFrame00Block3127))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block3128 else rawFrame00Block3129) else (if b < 27 then rawFrame00Block3130 else rawFrame00Block3131)) else (if b < 30 then (if b < 29 then rawFrame00Block3132 else rawFrame00Block3133) else (if b < 31 then rawFrame00Block3134 else rawFrame00Block3135))))) else #[]
def rawPart00097Previous : Array RawChoiceRecord := rawFrame00Block3103

end TanukiP62.RawSyndromeCover.CertificateData
