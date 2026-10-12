import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part087
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part086
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00087Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block2784 else rawFrame00Block2785) else (if b < 3 then rawFrame00Block2786 else rawFrame00Block2787)) else (if b < 6 then (if b < 5 then rawFrame00Block2788 else rawFrame00Block2789) else (if b < 7 then rawFrame00Block2790 else rawFrame00Block2791))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block2792 else rawFrame00Block2793) else (if b < 11 then rawFrame00Block2794 else rawFrame00Block2795)) else (if b < 14 then (if b < 13 then rawFrame00Block2796 else rawFrame00Block2797) else (if b < 15 then rawFrame00Block2798 else rawFrame00Block2799)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block2800 else rawFrame00Block2801) else (if b < 19 then rawFrame00Block2802 else rawFrame00Block2803)) else (if b < 22 then (if b < 21 then rawFrame00Block2804 else rawFrame00Block2805) else (if b < 23 then rawFrame00Block2806 else rawFrame00Block2807))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block2808 else rawFrame00Block2809) else (if b < 27 then rawFrame00Block2810 else rawFrame00Block2811)) else (if b < 30 then (if b < 29 then rawFrame00Block2812 else rawFrame00Block2813) else (if b < 31 then rawFrame00Block2814 else rawFrame00Block2815))))) else #[]
def rawPart00087Previous : Array RawChoiceRecord := rawFrame00Block2783

end TanukiP62.RawSyndromeCover.CertificateData
