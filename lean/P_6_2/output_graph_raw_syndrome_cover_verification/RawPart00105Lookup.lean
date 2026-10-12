import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part105
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part104
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00105Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block3360 else rawFrame00Block3361) else (if b < 3 then rawFrame00Block3362 else rawFrame00Block3363)) else (if b < 6 then (if b < 5 then rawFrame00Block3364 else rawFrame00Block3365) else (if b < 7 then rawFrame00Block3366 else rawFrame00Block3367))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block3368 else rawFrame00Block3369) else (if b < 11 then rawFrame00Block3370 else rawFrame00Block3371)) else (if b < 14 then (if b < 13 then rawFrame00Block3372 else rawFrame00Block3373) else (if b < 15 then rawFrame00Block3374 else rawFrame00Block3375)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block3376 else rawFrame00Block3377) else (if b < 19 then rawFrame00Block3378 else rawFrame00Block3379)) else (if b < 22 then (if b < 21 then rawFrame00Block3380 else rawFrame00Block3381) else (if b < 23 then rawFrame00Block3382 else rawFrame00Block3383))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block3384 else rawFrame00Block3385) else (if b < 27 then rawFrame00Block3386 else rawFrame00Block3387)) else (if b < 30 then (if b < 29 then rawFrame00Block3388 else rawFrame00Block3389) else (if b < 31 then rawFrame00Block3390 else rawFrame00Block3391))))) else #[]
def rawPart00105Previous : Array RawChoiceRecord := rawFrame00Block3359

end TanukiP62.RawSyndromeCover.CertificateData
