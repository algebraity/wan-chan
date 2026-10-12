import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part141
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part140
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00141Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block4512 else rawFrame00Block4513) else (if b < 3 then rawFrame00Block4514 else rawFrame00Block4515)) else (if b < 6 then (if b < 5 then rawFrame00Block4516 else rawFrame00Block4517) else (if b < 7 then rawFrame00Block4518 else rawFrame00Block4519))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block4520 else rawFrame00Block4521) else (if b < 11 then rawFrame00Block4522 else rawFrame00Block4523)) else (if b < 14 then (if b < 13 then rawFrame00Block4524 else rawFrame00Block4525) else (if b < 15 then rawFrame00Block4526 else rawFrame00Block4527)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block4528 else rawFrame00Block4529) else (if b < 19 then rawFrame00Block4530 else rawFrame00Block4531)) else (if b < 22 then (if b < 21 then rawFrame00Block4532 else rawFrame00Block4533) else (if b < 23 then rawFrame00Block4534 else rawFrame00Block4535))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block4536 else rawFrame00Block4537) else (if b < 27 then rawFrame00Block4538 else rawFrame00Block4539)) else (if b < 30 then (if b < 29 then rawFrame00Block4540 else rawFrame00Block4541) else (if b < 31 then rawFrame00Block4542 else rawFrame00Block4543))))) else #[]
def rawPart00141Previous : Array RawChoiceRecord := rawFrame00Block4511

end TanukiP62.RawSyndromeCover.CertificateData
