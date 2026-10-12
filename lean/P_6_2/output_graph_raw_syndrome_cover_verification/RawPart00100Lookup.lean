import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part100
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part099
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00100Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block3200 else rawFrame00Block3201) else (if b < 3 then rawFrame00Block3202 else rawFrame00Block3203)) else (if b < 6 then (if b < 5 then rawFrame00Block3204 else rawFrame00Block3205) else (if b < 7 then rawFrame00Block3206 else rawFrame00Block3207))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block3208 else rawFrame00Block3209) else (if b < 11 then rawFrame00Block3210 else rawFrame00Block3211)) else (if b < 14 then (if b < 13 then rawFrame00Block3212 else rawFrame00Block3213) else (if b < 15 then rawFrame00Block3214 else rawFrame00Block3215)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block3216 else rawFrame00Block3217) else (if b < 19 then rawFrame00Block3218 else rawFrame00Block3219)) else (if b < 22 then (if b < 21 then rawFrame00Block3220 else rawFrame00Block3221) else (if b < 23 then rawFrame00Block3222 else rawFrame00Block3223))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block3224 else rawFrame00Block3225) else (if b < 27 then rawFrame00Block3226 else rawFrame00Block3227)) else (if b < 30 then (if b < 29 then rawFrame00Block3228 else rawFrame00Block3229) else (if b < 31 then rawFrame00Block3230 else rawFrame00Block3231))))) else #[]
def rawPart00100Previous : Array RawChoiceRecord := rawFrame00Block3199

end TanukiP62.RawSyndromeCover.CertificateData
