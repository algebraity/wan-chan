import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part082
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part081
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00082Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block2624 else rawFrame00Block2625) else (if b < 3 then rawFrame00Block2626 else rawFrame00Block2627)) else (if b < 6 then (if b < 5 then rawFrame00Block2628 else rawFrame00Block2629) else (if b < 7 then rawFrame00Block2630 else rawFrame00Block2631))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block2632 else rawFrame00Block2633) else (if b < 11 then rawFrame00Block2634 else rawFrame00Block2635)) else (if b < 14 then (if b < 13 then rawFrame00Block2636 else rawFrame00Block2637) else (if b < 15 then rawFrame00Block2638 else rawFrame00Block2639)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block2640 else rawFrame00Block2641) else (if b < 19 then rawFrame00Block2642 else rawFrame00Block2643)) else (if b < 22 then (if b < 21 then rawFrame00Block2644 else rawFrame00Block2645) else (if b < 23 then rawFrame00Block2646 else rawFrame00Block2647))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block2648 else rawFrame00Block2649) else (if b < 27 then rawFrame00Block2650 else rawFrame00Block2651)) else (if b < 30 then (if b < 29 then rawFrame00Block2652 else rawFrame00Block2653) else (if b < 31 then rawFrame00Block2654 else rawFrame00Block2655))))) else #[]
def rawPart00082Previous : Array RawChoiceRecord := rawFrame00Block2623

end TanukiP62.RawSyndromeCover.CertificateData
