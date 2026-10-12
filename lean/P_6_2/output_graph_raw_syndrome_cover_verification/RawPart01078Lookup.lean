import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part078
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part077
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01078Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block2496 else rawFrame01Block2497) else (if b < 3 then rawFrame01Block2498 else rawFrame01Block2499)) else (if b < 6 then (if b < 5 then rawFrame01Block2500 else rawFrame01Block2501) else (if b < 7 then rawFrame01Block2502 else rawFrame01Block2503))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block2504 else rawFrame01Block2505) else (if b < 11 then rawFrame01Block2506 else rawFrame01Block2507)) else (if b < 14 then (if b < 13 then rawFrame01Block2508 else rawFrame01Block2509) else (if b < 15 then rawFrame01Block2510 else rawFrame01Block2511)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block2512 else rawFrame01Block2513) else (if b < 19 then rawFrame01Block2514 else rawFrame01Block2515)) else (if b < 22 then (if b < 21 then rawFrame01Block2516 else rawFrame01Block2517) else (if b < 23 then rawFrame01Block2518 else rawFrame01Block2519))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block2520 else rawFrame01Block2521) else (if b < 27 then rawFrame01Block2522 else rawFrame01Block2523)) else (if b < 30 then (if b < 29 then rawFrame01Block2524 else rawFrame01Block2525) else (if b < 31 then rawFrame01Block2526 else rawFrame01Block2527))))) else #[]
def rawPart01078Previous : Array RawChoiceRecord := rawFrame01Block2495

end TanukiP62.RawSyndromeCover.CertificateData
