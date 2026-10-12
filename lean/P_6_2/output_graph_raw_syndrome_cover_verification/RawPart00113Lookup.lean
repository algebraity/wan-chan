import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part113
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part112
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00113Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block3616 else rawFrame00Block3617) else (if b < 3 then rawFrame00Block3618 else rawFrame00Block3619)) else (if b < 6 then (if b < 5 then rawFrame00Block3620 else rawFrame00Block3621) else (if b < 7 then rawFrame00Block3622 else rawFrame00Block3623))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block3624 else rawFrame00Block3625) else (if b < 11 then rawFrame00Block3626 else rawFrame00Block3627)) else (if b < 14 then (if b < 13 then rawFrame00Block3628 else rawFrame00Block3629) else (if b < 15 then rawFrame00Block3630 else rawFrame00Block3631)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block3632 else rawFrame00Block3633) else (if b < 19 then rawFrame00Block3634 else rawFrame00Block3635)) else (if b < 22 then (if b < 21 then rawFrame00Block3636 else rawFrame00Block3637) else (if b < 23 then rawFrame00Block3638 else rawFrame00Block3639))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block3640 else rawFrame00Block3641) else (if b < 27 then rawFrame00Block3642 else rawFrame00Block3643)) else (if b < 30 then (if b < 29 then rawFrame00Block3644 else rawFrame00Block3645) else (if b < 31 then rawFrame00Block3646 else rawFrame00Block3647))))) else #[]
def rawPart00113Previous : Array RawChoiceRecord := rawFrame00Block3615

end TanukiP62.RawSyndromeCover.CertificateData
