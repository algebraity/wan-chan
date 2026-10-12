import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part077
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part076
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00077Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block2464 else rawFrame00Block2465) else (if b < 3 then rawFrame00Block2466 else rawFrame00Block2467)) else (if b < 6 then (if b < 5 then rawFrame00Block2468 else rawFrame00Block2469) else (if b < 7 then rawFrame00Block2470 else rawFrame00Block2471))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block2472 else rawFrame00Block2473) else (if b < 11 then rawFrame00Block2474 else rawFrame00Block2475)) else (if b < 14 then (if b < 13 then rawFrame00Block2476 else rawFrame00Block2477) else (if b < 15 then rawFrame00Block2478 else rawFrame00Block2479)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block2480 else rawFrame00Block2481) else (if b < 19 then rawFrame00Block2482 else rawFrame00Block2483)) else (if b < 22 then (if b < 21 then rawFrame00Block2484 else rawFrame00Block2485) else (if b < 23 then rawFrame00Block2486 else rawFrame00Block2487))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block2488 else rawFrame00Block2489) else (if b < 27 then rawFrame00Block2490 else rawFrame00Block2491)) else (if b < 30 then (if b < 29 then rawFrame00Block2492 else rawFrame00Block2493) else (if b < 31 then rawFrame00Block2494 else rawFrame00Block2495))))) else #[]
def rawPart00077Previous : Array RawChoiceRecord := rawFrame00Block2463

end TanukiP62.RawSyndromeCover.CertificateData
