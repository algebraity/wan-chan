import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part099
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part098
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00099Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block3168 else rawFrame00Block3169) else (if b < 3 then rawFrame00Block3170 else rawFrame00Block3171)) else (if b < 6 then (if b < 5 then rawFrame00Block3172 else rawFrame00Block3173) else (if b < 7 then rawFrame00Block3174 else rawFrame00Block3175))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block3176 else rawFrame00Block3177) else (if b < 11 then rawFrame00Block3178 else rawFrame00Block3179)) else (if b < 14 then (if b < 13 then rawFrame00Block3180 else rawFrame00Block3181) else (if b < 15 then rawFrame00Block3182 else rawFrame00Block3183)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block3184 else rawFrame00Block3185) else (if b < 19 then rawFrame00Block3186 else rawFrame00Block3187)) else (if b < 22 then (if b < 21 then rawFrame00Block3188 else rawFrame00Block3189) else (if b < 23 then rawFrame00Block3190 else rawFrame00Block3191))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block3192 else rawFrame00Block3193) else (if b < 27 then rawFrame00Block3194 else rawFrame00Block3195)) else (if b < 30 then (if b < 29 then rawFrame00Block3196 else rawFrame00Block3197) else (if b < 31 then rawFrame00Block3198 else rawFrame00Block3199))))) else #[]
def rawPart00099Previous : Array RawChoiceRecord := rawFrame00Block3167

end TanukiP62.RawSyndromeCover.CertificateData
