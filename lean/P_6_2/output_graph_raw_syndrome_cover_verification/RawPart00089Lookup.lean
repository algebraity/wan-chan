import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part089
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part088
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00089Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block2848 else rawFrame00Block2849) else (if b < 3 then rawFrame00Block2850 else rawFrame00Block2851)) else (if b < 6 then (if b < 5 then rawFrame00Block2852 else rawFrame00Block2853) else (if b < 7 then rawFrame00Block2854 else rawFrame00Block2855))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block2856 else rawFrame00Block2857) else (if b < 11 then rawFrame00Block2858 else rawFrame00Block2859)) else (if b < 14 then (if b < 13 then rawFrame00Block2860 else rawFrame00Block2861) else (if b < 15 then rawFrame00Block2862 else rawFrame00Block2863)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block2864 else rawFrame00Block2865) else (if b < 19 then rawFrame00Block2866 else rawFrame00Block2867)) else (if b < 22 then (if b < 21 then rawFrame00Block2868 else rawFrame00Block2869) else (if b < 23 then rawFrame00Block2870 else rawFrame00Block2871))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block2872 else rawFrame00Block2873) else (if b < 27 then rawFrame00Block2874 else rawFrame00Block2875)) else (if b < 30 then (if b < 29 then rawFrame00Block2876 else rawFrame00Block2877) else (if b < 31 then rawFrame00Block2878 else rawFrame00Block2879))))) else #[]
def rawPart00089Previous : Array RawChoiceRecord := rawFrame00Block2847

end TanukiP62.RawSyndromeCover.CertificateData
