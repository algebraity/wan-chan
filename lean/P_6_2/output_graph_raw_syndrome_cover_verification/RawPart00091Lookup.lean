import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part091
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part090
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00091Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block2912 else rawFrame00Block2913) else (if b < 3 then rawFrame00Block2914 else rawFrame00Block2915)) else (if b < 6 then (if b < 5 then rawFrame00Block2916 else rawFrame00Block2917) else (if b < 7 then rawFrame00Block2918 else rawFrame00Block2919))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block2920 else rawFrame00Block2921) else (if b < 11 then rawFrame00Block2922 else rawFrame00Block2923)) else (if b < 14 then (if b < 13 then rawFrame00Block2924 else rawFrame00Block2925) else (if b < 15 then rawFrame00Block2926 else rawFrame00Block2927)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block2928 else rawFrame00Block2929) else (if b < 19 then rawFrame00Block2930 else rawFrame00Block2931)) else (if b < 22 then (if b < 21 then rawFrame00Block2932 else rawFrame00Block2933) else (if b < 23 then rawFrame00Block2934 else rawFrame00Block2935))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block2936 else rawFrame00Block2937) else (if b < 27 then rawFrame00Block2938 else rawFrame00Block2939)) else (if b < 30 then (if b < 29 then rawFrame00Block2940 else rawFrame00Block2941) else (if b < 31 then rawFrame00Block2942 else rawFrame00Block2943))))) else #[]
def rawPart00091Previous : Array RawChoiceRecord := rawFrame00Block2911

end TanukiP62.RawSyndromeCover.CertificateData
