import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part083
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part082
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00083Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block2656 else rawFrame00Block2657) else (if b < 3 then rawFrame00Block2658 else rawFrame00Block2659)) else (if b < 6 then (if b < 5 then rawFrame00Block2660 else rawFrame00Block2661) else (if b < 7 then rawFrame00Block2662 else rawFrame00Block2663))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block2664 else rawFrame00Block2665) else (if b < 11 then rawFrame00Block2666 else rawFrame00Block2667)) else (if b < 14 then (if b < 13 then rawFrame00Block2668 else rawFrame00Block2669) else (if b < 15 then rawFrame00Block2670 else rawFrame00Block2671)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block2672 else rawFrame00Block2673) else (if b < 19 then rawFrame00Block2674 else rawFrame00Block2675)) else (if b < 22 then (if b < 21 then rawFrame00Block2676 else rawFrame00Block2677) else (if b < 23 then rawFrame00Block2678 else rawFrame00Block2679))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block2680 else rawFrame00Block2681) else (if b < 27 then rawFrame00Block2682 else rawFrame00Block2683)) else (if b < 30 then (if b < 29 then rawFrame00Block2684 else rawFrame00Block2685) else (if b < 31 then rawFrame00Block2686 else rawFrame00Block2687))))) else #[]
def rawPart00083Previous : Array RawChoiceRecord := rawFrame00Block2655

end TanukiP62.RawSyndromeCover.CertificateData
