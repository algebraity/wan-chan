import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part090
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part089
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00090Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block2880 else rawFrame00Block2881) else (if b < 3 then rawFrame00Block2882 else rawFrame00Block2883)) else (if b < 6 then (if b < 5 then rawFrame00Block2884 else rawFrame00Block2885) else (if b < 7 then rawFrame00Block2886 else rawFrame00Block2887))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block2888 else rawFrame00Block2889) else (if b < 11 then rawFrame00Block2890 else rawFrame00Block2891)) else (if b < 14 then (if b < 13 then rawFrame00Block2892 else rawFrame00Block2893) else (if b < 15 then rawFrame00Block2894 else rawFrame00Block2895)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block2896 else rawFrame00Block2897) else (if b < 19 then rawFrame00Block2898 else rawFrame00Block2899)) else (if b < 22 then (if b < 21 then rawFrame00Block2900 else rawFrame00Block2901) else (if b < 23 then rawFrame00Block2902 else rawFrame00Block2903))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block2904 else rawFrame00Block2905) else (if b < 27 then rawFrame00Block2906 else rawFrame00Block2907)) else (if b < 30 then (if b < 29 then rawFrame00Block2908 else rawFrame00Block2909) else (if b < 31 then rawFrame00Block2910 else rawFrame00Block2911))))) else #[]
def rawPart00090Previous : Array RawChoiceRecord := rawFrame00Block2879

end TanukiP62.RawSyndromeCover.CertificateData
