import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part174
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part173
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00174Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block5568 else rawFrame00Block5569) else (if b < 3 then rawFrame00Block5570 else rawFrame00Block5571)) else (if b < 6 then (if b < 5 then rawFrame00Block5572 else rawFrame00Block5573) else (if b < 7 then rawFrame00Block5574 else rawFrame00Block5575))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block5576 else rawFrame00Block5577) else (if b < 11 then rawFrame00Block5578 else rawFrame00Block5579)) else (if b < 14 then (if b < 13 then rawFrame00Block5580 else rawFrame00Block5581) else (if b < 15 then rawFrame00Block5582 else rawFrame00Block5583)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block5584 else rawFrame00Block5585) else (if b < 19 then rawFrame00Block5586 else rawFrame00Block5587)) else (if b < 22 then (if b < 21 then rawFrame00Block5588 else rawFrame00Block5589) else (if b < 23 then rawFrame00Block5590 else rawFrame00Block5591))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block5592 else rawFrame00Block5593) else (if b < 27 then rawFrame00Block5594 else rawFrame00Block5595)) else (if b < 30 then (if b < 29 then rawFrame00Block5596 else rawFrame00Block5597) else (if b < 31 then rawFrame00Block5598 else rawFrame00Block5599))))) else #[]
def rawPart00174Previous : Array RawChoiceRecord := rawFrame00Block5567

end TanukiP62.RawSyndromeCover.CertificateData
