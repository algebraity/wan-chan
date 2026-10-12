import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part102
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part101
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00102Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block3264 else rawFrame00Block3265) else (if b < 3 then rawFrame00Block3266 else rawFrame00Block3267)) else (if b < 6 then (if b < 5 then rawFrame00Block3268 else rawFrame00Block3269) else (if b < 7 then rawFrame00Block3270 else rawFrame00Block3271))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block3272 else rawFrame00Block3273) else (if b < 11 then rawFrame00Block3274 else rawFrame00Block3275)) else (if b < 14 then (if b < 13 then rawFrame00Block3276 else rawFrame00Block3277) else (if b < 15 then rawFrame00Block3278 else rawFrame00Block3279)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block3280 else rawFrame00Block3281) else (if b < 19 then rawFrame00Block3282 else rawFrame00Block3283)) else (if b < 22 then (if b < 21 then rawFrame00Block3284 else rawFrame00Block3285) else (if b < 23 then rawFrame00Block3286 else rawFrame00Block3287))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block3288 else rawFrame00Block3289) else (if b < 27 then rawFrame00Block3290 else rawFrame00Block3291)) else (if b < 30 then (if b < 29 then rawFrame00Block3292 else rawFrame00Block3293) else (if b < 31 then rawFrame00Block3294 else rawFrame00Block3295))))) else #[]
def rawPart00102Previous : Array RawChoiceRecord := rawFrame00Block3263

end TanukiP62.RawSyndromeCover.CertificateData
