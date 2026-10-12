import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part116
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part115
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00116Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block3712 else rawFrame00Block3713) else (if b < 3 then rawFrame00Block3714 else rawFrame00Block3715)) else (if b < 6 then (if b < 5 then rawFrame00Block3716 else rawFrame00Block3717) else (if b < 7 then rawFrame00Block3718 else rawFrame00Block3719))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block3720 else rawFrame00Block3721) else (if b < 11 then rawFrame00Block3722 else rawFrame00Block3723)) else (if b < 14 then (if b < 13 then rawFrame00Block3724 else rawFrame00Block3725) else (if b < 15 then rawFrame00Block3726 else rawFrame00Block3727)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block3728 else rawFrame00Block3729) else (if b < 19 then rawFrame00Block3730 else rawFrame00Block3731)) else (if b < 22 then (if b < 21 then rawFrame00Block3732 else rawFrame00Block3733) else (if b < 23 then rawFrame00Block3734 else rawFrame00Block3735))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block3736 else rawFrame00Block3737) else (if b < 27 then rawFrame00Block3738 else rawFrame00Block3739)) else (if b < 30 then (if b < 29 then rawFrame00Block3740 else rawFrame00Block3741) else (if b < 31 then rawFrame00Block3742 else rawFrame00Block3743))))) else #[]
def rawPart00116Previous : Array RawChoiceRecord := rawFrame00Block3711

end TanukiP62.RawSyndromeCover.CertificateData
