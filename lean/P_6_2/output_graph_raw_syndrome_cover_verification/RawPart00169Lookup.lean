import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part169
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part168
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00169Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block5408 else rawFrame00Block5409) else (if b < 3 then rawFrame00Block5410 else rawFrame00Block5411)) else (if b < 6 then (if b < 5 then rawFrame00Block5412 else rawFrame00Block5413) else (if b < 7 then rawFrame00Block5414 else rawFrame00Block5415))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block5416 else rawFrame00Block5417) else (if b < 11 then rawFrame00Block5418 else rawFrame00Block5419)) else (if b < 14 then (if b < 13 then rawFrame00Block5420 else rawFrame00Block5421) else (if b < 15 then rawFrame00Block5422 else rawFrame00Block5423)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block5424 else rawFrame00Block5425) else (if b < 19 then rawFrame00Block5426 else rawFrame00Block5427)) else (if b < 22 then (if b < 21 then rawFrame00Block5428 else rawFrame00Block5429) else (if b < 23 then rawFrame00Block5430 else rawFrame00Block5431))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block5432 else rawFrame00Block5433) else (if b < 27 then rawFrame00Block5434 else rawFrame00Block5435)) else (if b < 30 then (if b < 29 then rawFrame00Block5436 else rawFrame00Block5437) else (if b < 31 then rawFrame00Block5438 else rawFrame00Block5439))))) else #[]
def rawPart00169Previous : Array RawChoiceRecord := rawFrame00Block5407

end TanukiP62.RawSyndromeCover.CertificateData
