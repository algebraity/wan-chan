import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part114
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part113
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00114Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block3648 else rawFrame00Block3649) else (if b < 3 then rawFrame00Block3650 else rawFrame00Block3651)) else (if b < 6 then (if b < 5 then rawFrame00Block3652 else rawFrame00Block3653) else (if b < 7 then rawFrame00Block3654 else rawFrame00Block3655))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block3656 else rawFrame00Block3657) else (if b < 11 then rawFrame00Block3658 else rawFrame00Block3659)) else (if b < 14 then (if b < 13 then rawFrame00Block3660 else rawFrame00Block3661) else (if b < 15 then rawFrame00Block3662 else rawFrame00Block3663)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block3664 else rawFrame00Block3665) else (if b < 19 then rawFrame00Block3666 else rawFrame00Block3667)) else (if b < 22 then (if b < 21 then rawFrame00Block3668 else rawFrame00Block3669) else (if b < 23 then rawFrame00Block3670 else rawFrame00Block3671))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block3672 else rawFrame00Block3673) else (if b < 27 then rawFrame00Block3674 else rawFrame00Block3675)) else (if b < 30 then (if b < 29 then rawFrame00Block3676 else rawFrame00Block3677) else (if b < 31 then rawFrame00Block3678 else rawFrame00Block3679))))) else #[]
def rawPart00114Previous : Array RawChoiceRecord := rawFrame00Block3647

end TanukiP62.RawSyndromeCover.CertificateData
