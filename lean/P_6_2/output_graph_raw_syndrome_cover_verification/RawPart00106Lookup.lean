import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part106
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part105
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00106Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block3392 else rawFrame00Block3393) else (if b < 3 then rawFrame00Block3394 else rawFrame00Block3395)) else (if b < 6 then (if b < 5 then rawFrame00Block3396 else rawFrame00Block3397) else (if b < 7 then rawFrame00Block3398 else rawFrame00Block3399))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block3400 else rawFrame00Block3401) else (if b < 11 then rawFrame00Block3402 else rawFrame00Block3403)) else (if b < 14 then (if b < 13 then rawFrame00Block3404 else rawFrame00Block3405) else (if b < 15 then rawFrame00Block3406 else rawFrame00Block3407)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block3408 else rawFrame00Block3409) else (if b < 19 then rawFrame00Block3410 else rawFrame00Block3411)) else (if b < 22 then (if b < 21 then rawFrame00Block3412 else rawFrame00Block3413) else (if b < 23 then rawFrame00Block3414 else rawFrame00Block3415))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block3416 else rawFrame00Block3417) else (if b < 27 then rawFrame00Block3418 else rawFrame00Block3419)) else (if b < 30 then (if b < 29 then rawFrame00Block3420 else rawFrame00Block3421) else (if b < 31 then rawFrame00Block3422 else rawFrame00Block3423))))) else #[]
def rawPart00106Previous : Array RawChoiceRecord := rawFrame00Block3391

end TanukiP62.RawSyndromeCover.CertificateData
