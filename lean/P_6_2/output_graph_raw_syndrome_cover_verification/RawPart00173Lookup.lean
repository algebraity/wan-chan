import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part173
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part172
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00173Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block5536 else rawFrame00Block5537) else (if b < 3 then rawFrame00Block5538 else rawFrame00Block5539)) else (if b < 6 then (if b < 5 then rawFrame00Block5540 else rawFrame00Block5541) else (if b < 7 then rawFrame00Block5542 else rawFrame00Block5543))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block5544 else rawFrame00Block5545) else (if b < 11 then rawFrame00Block5546 else rawFrame00Block5547)) else (if b < 14 then (if b < 13 then rawFrame00Block5548 else rawFrame00Block5549) else (if b < 15 then rawFrame00Block5550 else rawFrame00Block5551)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block5552 else rawFrame00Block5553) else (if b < 19 then rawFrame00Block5554 else rawFrame00Block5555)) else (if b < 22 then (if b < 21 then rawFrame00Block5556 else rawFrame00Block5557) else (if b < 23 then rawFrame00Block5558 else rawFrame00Block5559))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block5560 else rawFrame00Block5561) else (if b < 27 then rawFrame00Block5562 else rawFrame00Block5563)) else (if b < 30 then (if b < 29 then rawFrame00Block5564 else rawFrame00Block5565) else (if b < 31 then rawFrame00Block5566 else rawFrame00Block5567))))) else #[]
def rawPart00173Previous : Array RawChoiceRecord := rawFrame00Block5535

end TanukiP62.RawSyndromeCover.CertificateData
