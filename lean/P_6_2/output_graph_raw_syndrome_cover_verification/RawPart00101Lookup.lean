import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part101
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part100
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00101Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block3232 else rawFrame00Block3233) else (if b < 3 then rawFrame00Block3234 else rawFrame00Block3235)) else (if b < 6 then (if b < 5 then rawFrame00Block3236 else rawFrame00Block3237) else (if b < 7 then rawFrame00Block3238 else rawFrame00Block3239))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block3240 else rawFrame00Block3241) else (if b < 11 then rawFrame00Block3242 else rawFrame00Block3243)) else (if b < 14 then (if b < 13 then rawFrame00Block3244 else rawFrame00Block3245) else (if b < 15 then rawFrame00Block3246 else rawFrame00Block3247)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block3248 else rawFrame00Block3249) else (if b < 19 then rawFrame00Block3250 else rawFrame00Block3251)) else (if b < 22 then (if b < 21 then rawFrame00Block3252 else rawFrame00Block3253) else (if b < 23 then rawFrame00Block3254 else rawFrame00Block3255))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block3256 else rawFrame00Block3257) else (if b < 27 then rawFrame00Block3258 else rawFrame00Block3259)) else (if b < 30 then (if b < 29 then rawFrame00Block3260 else rawFrame00Block3261) else (if b < 31 then rawFrame00Block3262 else rawFrame00Block3263))))) else #[]
def rawPart00101Previous : Array RawChoiceRecord := rawFrame00Block3231

end TanukiP62.RawSyndromeCover.CertificateData
