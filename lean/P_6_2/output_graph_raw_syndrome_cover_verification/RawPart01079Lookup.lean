import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part079
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part078
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01079Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block2528 else rawFrame01Block2529) else (if b < 3 then rawFrame01Block2530 else rawFrame01Block2531)) else (if b < 6 then (if b < 5 then rawFrame01Block2532 else rawFrame01Block2533) else (if b < 7 then rawFrame01Block2534 else rawFrame01Block2535))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block2536 else rawFrame01Block2537) else (if b < 11 then rawFrame01Block2538 else rawFrame01Block2539)) else (if b < 14 then (if b < 13 then rawFrame01Block2540 else rawFrame01Block2541) else (if b < 15 then rawFrame01Block2542 else rawFrame01Block2543)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block2544 else rawFrame01Block2545) else (if b < 19 then rawFrame01Block2546 else rawFrame01Block2547)) else (if b < 22 then (if b < 21 then rawFrame01Block2548 else rawFrame01Block2549) else (if b < 23 then rawFrame01Block2550 else rawFrame01Block2551))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block2552 else rawFrame01Block2553) else (if b < 27 then rawFrame01Block2554 else rawFrame01Block2555)) else (if b < 30 then (if b < 29 then rawFrame01Block2556 else rawFrame01Block2557) else (if b < 31 then rawFrame01Block2558 else rawFrame01Block2559))))) else #[]
def rawPart01079Previous : Array RawChoiceRecord := rawFrame01Block2527

end TanukiP62.RawSyndromeCover.CertificateData
