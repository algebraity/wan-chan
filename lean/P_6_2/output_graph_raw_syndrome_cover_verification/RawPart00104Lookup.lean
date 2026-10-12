import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part104
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part103
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00104Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block3328 else rawFrame00Block3329) else (if b < 3 then rawFrame00Block3330 else rawFrame00Block3331)) else (if b < 6 then (if b < 5 then rawFrame00Block3332 else rawFrame00Block3333) else (if b < 7 then rawFrame00Block3334 else rawFrame00Block3335))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block3336 else rawFrame00Block3337) else (if b < 11 then rawFrame00Block3338 else rawFrame00Block3339)) else (if b < 14 then (if b < 13 then rawFrame00Block3340 else rawFrame00Block3341) else (if b < 15 then rawFrame00Block3342 else rawFrame00Block3343)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block3344 else rawFrame00Block3345) else (if b < 19 then rawFrame00Block3346 else rawFrame00Block3347)) else (if b < 22 then (if b < 21 then rawFrame00Block3348 else rawFrame00Block3349) else (if b < 23 then rawFrame00Block3350 else rawFrame00Block3351))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block3352 else rawFrame00Block3353) else (if b < 27 then rawFrame00Block3354 else rawFrame00Block3355)) else (if b < 30 then (if b < 29 then rawFrame00Block3356 else rawFrame00Block3357) else (if b < 31 then rawFrame00Block3358 else rawFrame00Block3359))))) else #[]
def rawPart00104Previous : Array RawChoiceRecord := rawFrame00Block3327

end TanukiP62.RawSyndromeCover.CertificateData
