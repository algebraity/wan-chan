import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part153
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part152
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00153Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block4896 else rawFrame00Block4897) else (if b < 3 then rawFrame00Block4898 else rawFrame00Block4899)) else (if b < 6 then (if b < 5 then rawFrame00Block4900 else rawFrame00Block4901) else (if b < 7 then rawFrame00Block4902 else rawFrame00Block4903))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block4904 else rawFrame00Block4905) else (if b < 11 then rawFrame00Block4906 else rawFrame00Block4907)) else (if b < 14 then (if b < 13 then rawFrame00Block4908 else rawFrame00Block4909) else (if b < 15 then rawFrame00Block4910 else rawFrame00Block4911)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block4912 else rawFrame00Block4913) else (if b < 19 then rawFrame00Block4914 else rawFrame00Block4915)) else (if b < 22 then (if b < 21 then rawFrame00Block4916 else rawFrame00Block4917) else (if b < 23 then rawFrame00Block4918 else rawFrame00Block4919))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block4920 else rawFrame00Block4921) else (if b < 27 then rawFrame00Block4922 else rawFrame00Block4923)) else (if b < 30 then (if b < 29 then rawFrame00Block4924 else rawFrame00Block4925) else (if b < 31 then rawFrame00Block4926 else rawFrame00Block4927))))) else #[]
def rawPart00153Previous : Array RawChoiceRecord := rawFrame00Block4895

end TanukiP62.RawSyndromeCover.CertificateData
