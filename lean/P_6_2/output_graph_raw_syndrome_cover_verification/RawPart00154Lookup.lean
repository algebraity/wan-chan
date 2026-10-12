import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part154
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part153
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00154Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block4928 else rawFrame00Block4929) else (if b < 3 then rawFrame00Block4930 else rawFrame00Block4931)) else (if b < 6 then (if b < 5 then rawFrame00Block4932 else rawFrame00Block4933) else (if b < 7 then rawFrame00Block4934 else rawFrame00Block4935))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block4936 else rawFrame00Block4937) else (if b < 11 then rawFrame00Block4938 else rawFrame00Block4939)) else (if b < 14 then (if b < 13 then rawFrame00Block4940 else rawFrame00Block4941) else (if b < 15 then rawFrame00Block4942 else rawFrame00Block4943)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block4944 else rawFrame00Block4945) else (if b < 19 then rawFrame00Block4946 else rawFrame00Block4947)) else (if b < 22 then (if b < 21 then rawFrame00Block4948 else rawFrame00Block4949) else (if b < 23 then rawFrame00Block4950 else rawFrame00Block4951))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block4952 else rawFrame00Block4953) else (if b < 27 then rawFrame00Block4954 else rawFrame00Block4955)) else (if b < 30 then (if b < 29 then rawFrame00Block4956 else rawFrame00Block4957) else (if b < 31 then rawFrame00Block4958 else rawFrame00Block4959))))) else #[]
def rawPart00154Previous : Array RawChoiceRecord := rawFrame00Block4927

end TanukiP62.RawSyndromeCover.CertificateData
