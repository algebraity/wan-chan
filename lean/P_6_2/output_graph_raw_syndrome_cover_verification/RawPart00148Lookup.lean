import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part148
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part147
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00148Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block4736 else rawFrame00Block4737) else (if b < 3 then rawFrame00Block4738 else rawFrame00Block4739)) else (if b < 6 then (if b < 5 then rawFrame00Block4740 else rawFrame00Block4741) else (if b < 7 then rawFrame00Block4742 else rawFrame00Block4743))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block4744 else rawFrame00Block4745) else (if b < 11 then rawFrame00Block4746 else rawFrame00Block4747)) else (if b < 14 then (if b < 13 then rawFrame00Block4748 else rawFrame00Block4749) else (if b < 15 then rawFrame00Block4750 else rawFrame00Block4751)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block4752 else rawFrame00Block4753) else (if b < 19 then rawFrame00Block4754 else rawFrame00Block4755)) else (if b < 22 then (if b < 21 then rawFrame00Block4756 else rawFrame00Block4757) else (if b < 23 then rawFrame00Block4758 else rawFrame00Block4759))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block4760 else rawFrame00Block4761) else (if b < 27 then rawFrame00Block4762 else rawFrame00Block4763)) else (if b < 30 then (if b < 29 then rawFrame00Block4764 else rawFrame00Block4765) else (if b < 31 then rawFrame00Block4766 else rawFrame00Block4767))))) else #[]
def rawPart00148Previous : Array RawChoiceRecord := rawFrame00Block4735

end TanukiP62.RawSyndromeCover.CertificateData
