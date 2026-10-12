import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part172
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part171
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00172Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block5504 else rawFrame00Block5505) else (if b < 3 then rawFrame00Block5506 else rawFrame00Block5507)) else (if b < 6 then (if b < 5 then rawFrame00Block5508 else rawFrame00Block5509) else (if b < 7 then rawFrame00Block5510 else rawFrame00Block5511))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block5512 else rawFrame00Block5513) else (if b < 11 then rawFrame00Block5514 else rawFrame00Block5515)) else (if b < 14 then (if b < 13 then rawFrame00Block5516 else rawFrame00Block5517) else (if b < 15 then rawFrame00Block5518 else rawFrame00Block5519)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block5520 else rawFrame00Block5521) else (if b < 19 then rawFrame00Block5522 else rawFrame00Block5523)) else (if b < 22 then (if b < 21 then rawFrame00Block5524 else rawFrame00Block5525) else (if b < 23 then rawFrame00Block5526 else rawFrame00Block5527))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block5528 else rawFrame00Block5529) else (if b < 27 then rawFrame00Block5530 else rawFrame00Block5531)) else (if b < 30 then (if b < 29 then rawFrame00Block5532 else rawFrame00Block5533) else (if b < 31 then rawFrame00Block5534 else rawFrame00Block5535))))) else #[]
def rawPart00172Previous : Array RawChoiceRecord := rawFrame00Block5503

end TanukiP62.RawSyndromeCover.CertificateData
