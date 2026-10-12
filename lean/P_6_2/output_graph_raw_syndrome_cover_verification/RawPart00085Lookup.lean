import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part085
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part084
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00085Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block2720 else rawFrame00Block2721) else (if b < 3 then rawFrame00Block2722 else rawFrame00Block2723)) else (if b < 6 then (if b < 5 then rawFrame00Block2724 else rawFrame00Block2725) else (if b < 7 then rawFrame00Block2726 else rawFrame00Block2727))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block2728 else rawFrame00Block2729) else (if b < 11 then rawFrame00Block2730 else rawFrame00Block2731)) else (if b < 14 then (if b < 13 then rawFrame00Block2732 else rawFrame00Block2733) else (if b < 15 then rawFrame00Block2734 else rawFrame00Block2735)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block2736 else rawFrame00Block2737) else (if b < 19 then rawFrame00Block2738 else rawFrame00Block2739)) else (if b < 22 then (if b < 21 then rawFrame00Block2740 else rawFrame00Block2741) else (if b < 23 then rawFrame00Block2742 else rawFrame00Block2743))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block2744 else rawFrame00Block2745) else (if b < 27 then rawFrame00Block2746 else rawFrame00Block2747)) else (if b < 30 then (if b < 29 then rawFrame00Block2748 else rawFrame00Block2749) else (if b < 31 then rawFrame00Block2750 else rawFrame00Block2751))))) else #[]
def rawPart00085Previous : Array RawChoiceRecord := rawFrame00Block2719

end TanukiP62.RawSyndromeCover.CertificateData
