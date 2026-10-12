import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part093
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part092
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00093Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block2976 else rawFrame00Block2977) else (if b < 3 then rawFrame00Block2978 else rawFrame00Block2979)) else (if b < 6 then (if b < 5 then rawFrame00Block2980 else rawFrame00Block2981) else (if b < 7 then rawFrame00Block2982 else rawFrame00Block2983))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block2984 else rawFrame00Block2985) else (if b < 11 then rawFrame00Block2986 else rawFrame00Block2987)) else (if b < 14 then (if b < 13 then rawFrame00Block2988 else rawFrame00Block2989) else (if b < 15 then rawFrame00Block2990 else rawFrame00Block2991)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block2992 else rawFrame00Block2993) else (if b < 19 then rawFrame00Block2994 else rawFrame00Block2995)) else (if b < 22 then (if b < 21 then rawFrame00Block2996 else rawFrame00Block2997) else (if b < 23 then rawFrame00Block2998 else rawFrame00Block2999))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block3000 else rawFrame00Block3001) else (if b < 27 then rawFrame00Block3002 else rawFrame00Block3003)) else (if b < 30 then (if b < 29 then rawFrame00Block3004 else rawFrame00Block3005) else (if b < 31 then rawFrame00Block3006 else rawFrame00Block3007))))) else #[]
def rawPart00093Previous : Array RawChoiceRecord := rawFrame00Block2975

end TanukiP62.RawSyndromeCover.CertificateData
