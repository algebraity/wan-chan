import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part170
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part169
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00170Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block5440 else rawFrame00Block5441) else (if b < 3 then rawFrame00Block5442 else rawFrame00Block5443)) else (if b < 6 then (if b < 5 then rawFrame00Block5444 else rawFrame00Block5445) else (if b < 7 then rawFrame00Block5446 else rawFrame00Block5447))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block5448 else rawFrame00Block5449) else (if b < 11 then rawFrame00Block5450 else rawFrame00Block5451)) else (if b < 14 then (if b < 13 then rawFrame00Block5452 else rawFrame00Block5453) else (if b < 15 then rawFrame00Block5454 else rawFrame00Block5455)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block5456 else rawFrame00Block5457) else (if b < 19 then rawFrame00Block5458 else rawFrame00Block5459)) else (if b < 22 then (if b < 21 then rawFrame00Block5460 else rawFrame00Block5461) else (if b < 23 then rawFrame00Block5462 else rawFrame00Block5463))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block5464 else rawFrame00Block5465) else (if b < 27 then rawFrame00Block5466 else rawFrame00Block5467)) else (if b < 30 then (if b < 29 then rawFrame00Block5468 else rawFrame00Block5469) else (if b < 31 then rawFrame00Block5470 else rawFrame00Block5471))))) else #[]
def rawPart00170Previous : Array RawChoiceRecord := rawFrame00Block5439

end TanukiP62.RawSyndromeCover.CertificateData
