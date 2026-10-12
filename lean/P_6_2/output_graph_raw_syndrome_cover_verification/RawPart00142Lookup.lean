import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part142
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part141
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00142Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block4544 else rawFrame00Block4545) else (if b < 3 then rawFrame00Block4546 else rawFrame00Block4547)) else (if b < 6 then (if b < 5 then rawFrame00Block4548 else rawFrame00Block4549) else (if b < 7 then rawFrame00Block4550 else rawFrame00Block4551))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block4552 else rawFrame00Block4553) else (if b < 11 then rawFrame00Block4554 else rawFrame00Block4555)) else (if b < 14 then (if b < 13 then rawFrame00Block4556 else rawFrame00Block4557) else (if b < 15 then rawFrame00Block4558 else rawFrame00Block4559)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block4560 else rawFrame00Block4561) else (if b < 19 then rawFrame00Block4562 else rawFrame00Block4563)) else (if b < 22 then (if b < 21 then rawFrame00Block4564 else rawFrame00Block4565) else (if b < 23 then rawFrame00Block4566 else rawFrame00Block4567))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block4568 else rawFrame00Block4569) else (if b < 27 then rawFrame00Block4570 else rawFrame00Block4571)) else (if b < 30 then (if b < 29 then rawFrame00Block4572 else rawFrame00Block4573) else (if b < 31 then rawFrame00Block4574 else rawFrame00Block4575))))) else #[]
def rawPart00142Previous : Array RawChoiceRecord := rawFrame00Block4543

end TanukiP62.RawSyndromeCover.CertificateData
