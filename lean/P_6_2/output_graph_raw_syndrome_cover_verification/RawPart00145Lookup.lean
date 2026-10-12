import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part145
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part144
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00145Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block4640 else rawFrame00Block4641) else (if b < 3 then rawFrame00Block4642 else rawFrame00Block4643)) else (if b < 6 then (if b < 5 then rawFrame00Block4644 else rawFrame00Block4645) else (if b < 7 then rawFrame00Block4646 else rawFrame00Block4647))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block4648 else rawFrame00Block4649) else (if b < 11 then rawFrame00Block4650 else rawFrame00Block4651)) else (if b < 14 then (if b < 13 then rawFrame00Block4652 else rawFrame00Block4653) else (if b < 15 then rawFrame00Block4654 else rawFrame00Block4655)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block4656 else rawFrame00Block4657) else (if b < 19 then rawFrame00Block4658 else rawFrame00Block4659)) else (if b < 22 then (if b < 21 then rawFrame00Block4660 else rawFrame00Block4661) else (if b < 23 then rawFrame00Block4662 else rawFrame00Block4663))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block4664 else rawFrame00Block4665) else (if b < 27 then rawFrame00Block4666 else rawFrame00Block4667)) else (if b < 30 then (if b < 29 then rawFrame00Block4668 else rawFrame00Block4669) else (if b < 31 then rawFrame00Block4670 else rawFrame00Block4671))))) else #[]
def rawPart00145Previous : Array RawChoiceRecord := rawFrame00Block4639

end TanukiP62.RawSyndromeCover.CertificateData
