import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part118
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part117
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00118Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block3776 else rawFrame00Block3777) else (if b < 3 then rawFrame00Block3778 else rawFrame00Block3779)) else (if b < 6 then (if b < 5 then rawFrame00Block3780 else rawFrame00Block3781) else (if b < 7 then rawFrame00Block3782 else rawFrame00Block3783))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block3784 else rawFrame00Block3785) else (if b < 11 then rawFrame00Block3786 else rawFrame00Block3787)) else (if b < 14 then (if b < 13 then rawFrame00Block3788 else rawFrame00Block3789) else (if b < 15 then rawFrame00Block3790 else rawFrame00Block3791)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block3792 else rawFrame00Block3793) else (if b < 19 then rawFrame00Block3794 else rawFrame00Block3795)) else (if b < 22 then (if b < 21 then rawFrame00Block3796 else rawFrame00Block3797) else (if b < 23 then rawFrame00Block3798 else rawFrame00Block3799))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block3800 else rawFrame00Block3801) else (if b < 27 then rawFrame00Block3802 else rawFrame00Block3803)) else (if b < 30 then (if b < 29 then rawFrame00Block3804 else rawFrame00Block3805) else (if b < 31 then rawFrame00Block3806 else rawFrame00Block3807))))) else #[]
def rawPart00118Previous : Array RawChoiceRecord := rawFrame00Block3775

end TanukiP62.RawSyndromeCover.CertificateData
