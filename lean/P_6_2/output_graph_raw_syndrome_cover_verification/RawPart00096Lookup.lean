import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part096
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part095
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00096Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block3072 else rawFrame00Block3073) else (if b < 3 then rawFrame00Block3074 else rawFrame00Block3075)) else (if b < 6 then (if b < 5 then rawFrame00Block3076 else rawFrame00Block3077) else (if b < 7 then rawFrame00Block3078 else rawFrame00Block3079))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block3080 else rawFrame00Block3081) else (if b < 11 then rawFrame00Block3082 else rawFrame00Block3083)) else (if b < 14 then (if b < 13 then rawFrame00Block3084 else rawFrame00Block3085) else (if b < 15 then rawFrame00Block3086 else rawFrame00Block3087)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block3088 else rawFrame00Block3089) else (if b < 19 then rawFrame00Block3090 else rawFrame00Block3091)) else (if b < 22 then (if b < 21 then rawFrame00Block3092 else rawFrame00Block3093) else (if b < 23 then rawFrame00Block3094 else rawFrame00Block3095))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block3096 else rawFrame00Block3097) else (if b < 27 then rawFrame00Block3098 else rawFrame00Block3099)) else (if b < 30 then (if b < 29 then rawFrame00Block3100 else rawFrame00Block3101) else (if b < 31 then rawFrame00Block3102 else rawFrame00Block3103))))) else #[]
def rawPart00096Previous : Array RawChoiceRecord := rawFrame00Block3071

end TanukiP62.RawSyndromeCover.CertificateData
