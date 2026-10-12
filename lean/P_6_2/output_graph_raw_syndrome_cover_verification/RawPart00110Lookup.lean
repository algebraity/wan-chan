import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part110
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part109
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00110Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block3520 else rawFrame00Block3521) else (if b < 3 then rawFrame00Block3522 else rawFrame00Block3523)) else (if b < 6 then (if b < 5 then rawFrame00Block3524 else rawFrame00Block3525) else (if b < 7 then rawFrame00Block3526 else rawFrame00Block3527))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block3528 else rawFrame00Block3529) else (if b < 11 then rawFrame00Block3530 else rawFrame00Block3531)) else (if b < 14 then (if b < 13 then rawFrame00Block3532 else rawFrame00Block3533) else (if b < 15 then rawFrame00Block3534 else rawFrame00Block3535)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block3536 else rawFrame00Block3537) else (if b < 19 then rawFrame00Block3538 else rawFrame00Block3539)) else (if b < 22 then (if b < 21 then rawFrame00Block3540 else rawFrame00Block3541) else (if b < 23 then rawFrame00Block3542 else rawFrame00Block3543))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block3544 else rawFrame00Block3545) else (if b < 27 then rawFrame00Block3546 else rawFrame00Block3547)) else (if b < 30 then (if b < 29 then rawFrame00Block3548 else rawFrame00Block3549) else (if b < 31 then rawFrame00Block3550 else rawFrame00Block3551))))) else #[]
def rawPart00110Previous : Array RawChoiceRecord := rawFrame00Block3519

end TanukiP62.RawSyndromeCover.CertificateData
