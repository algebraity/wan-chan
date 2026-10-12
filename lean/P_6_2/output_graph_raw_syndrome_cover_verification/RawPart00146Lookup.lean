import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part146
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part145
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00146Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block4672 else rawFrame00Block4673) else (if b < 3 then rawFrame00Block4674 else rawFrame00Block4675)) else (if b < 6 then (if b < 5 then rawFrame00Block4676 else rawFrame00Block4677) else (if b < 7 then rawFrame00Block4678 else rawFrame00Block4679))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block4680 else rawFrame00Block4681) else (if b < 11 then rawFrame00Block4682 else rawFrame00Block4683)) else (if b < 14 then (if b < 13 then rawFrame00Block4684 else rawFrame00Block4685) else (if b < 15 then rawFrame00Block4686 else rawFrame00Block4687)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block4688 else rawFrame00Block4689) else (if b < 19 then rawFrame00Block4690 else rawFrame00Block4691)) else (if b < 22 then (if b < 21 then rawFrame00Block4692 else rawFrame00Block4693) else (if b < 23 then rawFrame00Block4694 else rawFrame00Block4695))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block4696 else rawFrame00Block4697) else (if b < 27 then rawFrame00Block4698 else rawFrame00Block4699)) else (if b < 30 then (if b < 29 then rawFrame00Block4700 else rawFrame00Block4701) else (if b < 31 then rawFrame00Block4702 else rawFrame00Block4703))))) else #[]
def rawPart00146Previous : Array RawChoiceRecord := rawFrame00Block4671

end TanukiP62.RawSyndromeCover.CertificateData
