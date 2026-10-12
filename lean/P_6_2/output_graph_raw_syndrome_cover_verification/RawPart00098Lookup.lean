import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part098
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part097
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00098Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block3136 else rawFrame00Block3137) else (if b < 3 then rawFrame00Block3138 else rawFrame00Block3139)) else (if b < 6 then (if b < 5 then rawFrame00Block3140 else rawFrame00Block3141) else (if b < 7 then rawFrame00Block3142 else rawFrame00Block3143))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block3144 else rawFrame00Block3145) else (if b < 11 then rawFrame00Block3146 else rawFrame00Block3147)) else (if b < 14 then (if b < 13 then rawFrame00Block3148 else rawFrame00Block3149) else (if b < 15 then rawFrame00Block3150 else rawFrame00Block3151)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block3152 else rawFrame00Block3153) else (if b < 19 then rawFrame00Block3154 else rawFrame00Block3155)) else (if b < 22 then (if b < 21 then rawFrame00Block3156 else rawFrame00Block3157) else (if b < 23 then rawFrame00Block3158 else rawFrame00Block3159))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block3160 else rawFrame00Block3161) else (if b < 27 then rawFrame00Block3162 else rawFrame00Block3163)) else (if b < 30 then (if b < 29 then rawFrame00Block3164 else rawFrame00Block3165) else (if b < 31 then rawFrame00Block3166 else rawFrame00Block3167))))) else #[]
def rawPart00098Previous : Array RawChoiceRecord := rawFrame00Block3135

end TanukiP62.RawSyndromeCover.CertificateData
