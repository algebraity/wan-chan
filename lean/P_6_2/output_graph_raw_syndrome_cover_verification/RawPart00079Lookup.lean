import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part079
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part078
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00079Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block2528 else rawFrame00Block2529) else (if b < 3 then rawFrame00Block2530 else rawFrame00Block2531)) else (if b < 6 then (if b < 5 then rawFrame00Block2532 else rawFrame00Block2533) else (if b < 7 then rawFrame00Block2534 else rawFrame00Block2535))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block2536 else rawFrame00Block2537) else (if b < 11 then rawFrame00Block2538 else rawFrame00Block2539)) else (if b < 14 then (if b < 13 then rawFrame00Block2540 else rawFrame00Block2541) else (if b < 15 then rawFrame00Block2542 else rawFrame00Block2543)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block2544 else rawFrame00Block2545) else (if b < 19 then rawFrame00Block2546 else rawFrame00Block2547)) else (if b < 22 then (if b < 21 then rawFrame00Block2548 else rawFrame00Block2549) else (if b < 23 then rawFrame00Block2550 else rawFrame00Block2551))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block2552 else rawFrame00Block2553) else (if b < 27 then rawFrame00Block2554 else rawFrame00Block2555)) else (if b < 30 then (if b < 29 then rawFrame00Block2556 else rawFrame00Block2557) else (if b < 31 then rawFrame00Block2558 else rawFrame00Block2559))))) else #[]
def rawPart00079Previous : Array RawChoiceRecord := rawFrame00Block2527

end TanukiP62.RawSyndromeCover.CertificateData
