import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part094
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part093
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00094Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block3008 else rawFrame00Block3009) else (if b < 3 then rawFrame00Block3010 else rawFrame00Block3011)) else (if b < 6 then (if b < 5 then rawFrame00Block3012 else rawFrame00Block3013) else (if b < 7 then rawFrame00Block3014 else rawFrame00Block3015))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block3016 else rawFrame00Block3017) else (if b < 11 then rawFrame00Block3018 else rawFrame00Block3019)) else (if b < 14 then (if b < 13 then rawFrame00Block3020 else rawFrame00Block3021) else (if b < 15 then rawFrame00Block3022 else rawFrame00Block3023)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block3024 else rawFrame00Block3025) else (if b < 19 then rawFrame00Block3026 else rawFrame00Block3027)) else (if b < 22 then (if b < 21 then rawFrame00Block3028 else rawFrame00Block3029) else (if b < 23 then rawFrame00Block3030 else rawFrame00Block3031))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block3032 else rawFrame00Block3033) else (if b < 27 then rawFrame00Block3034 else rawFrame00Block3035)) else (if b < 30 then (if b < 29 then rawFrame00Block3036 else rawFrame00Block3037) else (if b < 31 then rawFrame00Block3038 else rawFrame00Block3039))))) else #[]
def rawPart00094Previous : Array RawChoiceRecord := rawFrame00Block3007

end TanukiP62.RawSyndromeCover.CertificateData
