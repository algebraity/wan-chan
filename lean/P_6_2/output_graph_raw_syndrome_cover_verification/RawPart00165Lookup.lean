import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part165
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part164
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00165Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block5280 else rawFrame00Block5281) else (if b < 3 then rawFrame00Block5282 else rawFrame00Block5283)) else (if b < 6 then (if b < 5 then rawFrame00Block5284 else rawFrame00Block5285) else (if b < 7 then rawFrame00Block5286 else rawFrame00Block5287))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block5288 else rawFrame00Block5289) else (if b < 11 then rawFrame00Block5290 else rawFrame00Block5291)) else (if b < 14 then (if b < 13 then rawFrame00Block5292 else rawFrame00Block5293) else (if b < 15 then rawFrame00Block5294 else rawFrame00Block5295)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block5296 else rawFrame00Block5297) else (if b < 19 then rawFrame00Block5298 else rawFrame00Block5299)) else (if b < 22 then (if b < 21 then rawFrame00Block5300 else rawFrame00Block5301) else (if b < 23 then rawFrame00Block5302 else rawFrame00Block5303))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block5304 else rawFrame00Block5305) else (if b < 27 then rawFrame00Block5306 else rawFrame00Block5307)) else (if b < 30 then (if b < 29 then rawFrame00Block5308 else rawFrame00Block5309) else (if b < 31 then rawFrame00Block5310 else rawFrame00Block5311))))) else #[]
def rawPart00165Previous : Array RawChoiceRecord := rawFrame00Block5279

end TanukiP62.RawSyndromeCover.CertificateData
