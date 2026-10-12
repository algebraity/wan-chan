import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part088
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part087
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00088Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block2816 else rawFrame00Block2817) else (if b < 3 then rawFrame00Block2818 else rawFrame00Block2819)) else (if b < 6 then (if b < 5 then rawFrame00Block2820 else rawFrame00Block2821) else (if b < 7 then rawFrame00Block2822 else rawFrame00Block2823))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block2824 else rawFrame00Block2825) else (if b < 11 then rawFrame00Block2826 else rawFrame00Block2827)) else (if b < 14 then (if b < 13 then rawFrame00Block2828 else rawFrame00Block2829) else (if b < 15 then rawFrame00Block2830 else rawFrame00Block2831)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block2832 else rawFrame00Block2833) else (if b < 19 then rawFrame00Block2834 else rawFrame00Block2835)) else (if b < 22 then (if b < 21 then rawFrame00Block2836 else rawFrame00Block2837) else (if b < 23 then rawFrame00Block2838 else rawFrame00Block2839))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block2840 else rawFrame00Block2841) else (if b < 27 then rawFrame00Block2842 else rawFrame00Block2843)) else (if b < 30 then (if b < 29 then rawFrame00Block2844 else rawFrame00Block2845) else (if b < 31 then rawFrame00Block2846 else rawFrame00Block2847))))) else #[]
def rawPart00088Previous : Array RawChoiceRecord := rawFrame00Block2815

end TanukiP62.RawSyndromeCover.CertificateData
