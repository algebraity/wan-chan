import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part117
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part116
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00117Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block3744 else rawFrame00Block3745) else (if b < 3 then rawFrame00Block3746 else rawFrame00Block3747)) else (if b < 6 then (if b < 5 then rawFrame00Block3748 else rawFrame00Block3749) else (if b < 7 then rawFrame00Block3750 else rawFrame00Block3751))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block3752 else rawFrame00Block3753) else (if b < 11 then rawFrame00Block3754 else rawFrame00Block3755)) else (if b < 14 then (if b < 13 then rawFrame00Block3756 else rawFrame00Block3757) else (if b < 15 then rawFrame00Block3758 else rawFrame00Block3759)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block3760 else rawFrame00Block3761) else (if b < 19 then rawFrame00Block3762 else rawFrame00Block3763)) else (if b < 22 then (if b < 21 then rawFrame00Block3764 else rawFrame00Block3765) else (if b < 23 then rawFrame00Block3766 else rawFrame00Block3767))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block3768 else rawFrame00Block3769) else (if b < 27 then rawFrame00Block3770 else rawFrame00Block3771)) else (if b < 30 then (if b < 29 then rawFrame00Block3772 else rawFrame00Block3773) else (if b < 31 then rawFrame00Block3774 else rawFrame00Block3775))))) else #[]
def rawPart00117Previous : Array RawChoiceRecord := rawFrame00Block3743

end TanukiP62.RawSyndromeCover.CertificateData
