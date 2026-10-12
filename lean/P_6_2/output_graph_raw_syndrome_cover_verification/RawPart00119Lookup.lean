import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part119
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part118
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00119Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block3808 else rawFrame00Block3809) else (if b < 3 then rawFrame00Block3810 else rawFrame00Block3811)) else (if b < 6 then (if b < 5 then rawFrame00Block3812 else rawFrame00Block3813) else (if b < 7 then rawFrame00Block3814 else rawFrame00Block3815))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block3816 else rawFrame00Block3817) else (if b < 11 then rawFrame00Block3818 else rawFrame00Block3819)) else (if b < 14 then (if b < 13 then rawFrame00Block3820 else rawFrame00Block3821) else (if b < 15 then rawFrame00Block3822 else rawFrame00Block3823)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block3824 else rawFrame00Block3825) else (if b < 19 then rawFrame00Block3826 else rawFrame00Block3827)) else (if b < 22 then (if b < 21 then rawFrame00Block3828 else rawFrame00Block3829) else (if b < 23 then rawFrame00Block3830 else rawFrame00Block3831))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block3832 else rawFrame00Block3833) else (if b < 27 then rawFrame00Block3834 else rawFrame00Block3835)) else (if b < 30 then (if b < 29 then rawFrame00Block3836 else rawFrame00Block3837) else (if b < 31 then rawFrame00Block3838 else rawFrame00Block3839))))) else #[]
def rawPart00119Previous : Array RawChoiceRecord := rawFrame00Block3807

end TanukiP62.RawSyndromeCover.CertificateData
