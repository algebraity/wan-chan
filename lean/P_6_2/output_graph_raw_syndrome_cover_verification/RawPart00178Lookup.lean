import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part178
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part177
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00178Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block5696 else rawFrame00Block5697) else (if b < 3 then rawFrame00Block5698 else rawFrame00Block5699)) else (if b < 6 then (if b < 5 then rawFrame00Block5700 else rawFrame00Block5701) else (if b < 7 then rawFrame00Block5702 else rawFrame00Block5703))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block5704 else rawFrame00Block5705) else (if b < 11 then rawFrame00Block5706 else rawFrame00Block5707)) else (if b < 14 then (if b < 13 then rawFrame00Block5708 else rawFrame00Block5709) else (if b < 15 then rawFrame00Block5710 else rawFrame00Block5711)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block5712 else rawFrame00Block5713) else (if b < 19 then rawFrame00Block5714 else rawFrame00Block5715)) else (if b < 22 then (if b < 21 then rawFrame00Block5716 else rawFrame00Block5717) else (if b < 23 then rawFrame00Block5718 else rawFrame00Block5719))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block5720 else rawFrame00Block5721) else (if b < 27 then rawFrame00Block5722 else rawFrame00Block5723)) else (if b < 30 then (if b < 29 then rawFrame00Block5724 else rawFrame00Block5725) else (if b < 31 then rawFrame00Block5726 else rawFrame00Block5727))))) else #[]
def rawPart00178Previous : Array RawChoiceRecord := rawFrame00Block5695

end TanukiP62.RawSyndromeCover.CertificateData
