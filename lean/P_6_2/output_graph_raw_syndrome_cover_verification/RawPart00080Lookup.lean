import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part080
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part079
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00080Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block2560 else rawFrame00Block2561) else (if b < 3 then rawFrame00Block2562 else rawFrame00Block2563)) else (if b < 6 then (if b < 5 then rawFrame00Block2564 else rawFrame00Block2565) else (if b < 7 then rawFrame00Block2566 else rawFrame00Block2567))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block2568 else rawFrame00Block2569) else (if b < 11 then rawFrame00Block2570 else rawFrame00Block2571)) else (if b < 14 then (if b < 13 then rawFrame00Block2572 else rawFrame00Block2573) else (if b < 15 then rawFrame00Block2574 else rawFrame00Block2575)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block2576 else rawFrame00Block2577) else (if b < 19 then rawFrame00Block2578 else rawFrame00Block2579)) else (if b < 22 then (if b < 21 then rawFrame00Block2580 else rawFrame00Block2581) else (if b < 23 then rawFrame00Block2582 else rawFrame00Block2583))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block2584 else rawFrame00Block2585) else (if b < 27 then rawFrame00Block2586 else rawFrame00Block2587)) else (if b < 30 then (if b < 29 then rawFrame00Block2588 else rawFrame00Block2589) else (if b < 31 then rawFrame00Block2590 else rawFrame00Block2591))))) else #[]
def rawPart00080Previous : Array RawChoiceRecord := rawFrame00Block2559

end TanukiP62.RawSyndromeCover.CertificateData
