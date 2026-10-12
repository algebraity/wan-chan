import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part115
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part114
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00115Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block3680 else rawFrame00Block3681) else (if b < 3 then rawFrame00Block3682 else rawFrame00Block3683)) else (if b < 6 then (if b < 5 then rawFrame00Block3684 else rawFrame00Block3685) else (if b < 7 then rawFrame00Block3686 else rawFrame00Block3687))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block3688 else rawFrame00Block3689) else (if b < 11 then rawFrame00Block3690 else rawFrame00Block3691)) else (if b < 14 then (if b < 13 then rawFrame00Block3692 else rawFrame00Block3693) else (if b < 15 then rawFrame00Block3694 else rawFrame00Block3695)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block3696 else rawFrame00Block3697) else (if b < 19 then rawFrame00Block3698 else rawFrame00Block3699)) else (if b < 22 then (if b < 21 then rawFrame00Block3700 else rawFrame00Block3701) else (if b < 23 then rawFrame00Block3702 else rawFrame00Block3703))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block3704 else rawFrame00Block3705) else (if b < 27 then rawFrame00Block3706 else rawFrame00Block3707)) else (if b < 30 then (if b < 29 then rawFrame00Block3708 else rawFrame00Block3709) else (if b < 31 then rawFrame00Block3710 else rawFrame00Block3711))))) else #[]
def rawPart00115Previous : Array RawChoiceRecord := rawFrame00Block3679

end TanukiP62.RawSyndromeCover.CertificateData
