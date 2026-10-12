import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part108
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part107
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00108Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block3456 else rawFrame00Block3457) else (if b < 3 then rawFrame00Block3458 else rawFrame00Block3459)) else (if b < 6 then (if b < 5 then rawFrame00Block3460 else rawFrame00Block3461) else (if b < 7 then rawFrame00Block3462 else rawFrame00Block3463))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block3464 else rawFrame00Block3465) else (if b < 11 then rawFrame00Block3466 else rawFrame00Block3467)) else (if b < 14 then (if b < 13 then rawFrame00Block3468 else rawFrame00Block3469) else (if b < 15 then rawFrame00Block3470 else rawFrame00Block3471)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block3472 else rawFrame00Block3473) else (if b < 19 then rawFrame00Block3474 else rawFrame00Block3475)) else (if b < 22 then (if b < 21 then rawFrame00Block3476 else rawFrame00Block3477) else (if b < 23 then rawFrame00Block3478 else rawFrame00Block3479))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block3480 else rawFrame00Block3481) else (if b < 27 then rawFrame00Block3482 else rawFrame00Block3483)) else (if b < 30 then (if b < 29 then rawFrame00Block3484 else rawFrame00Block3485) else (if b < 31 then rawFrame00Block3486 else rawFrame00Block3487))))) else #[]
def rawPart00108Previous : Array RawChoiceRecord := rawFrame00Block3455

end TanukiP62.RawSyndromeCover.CertificateData
