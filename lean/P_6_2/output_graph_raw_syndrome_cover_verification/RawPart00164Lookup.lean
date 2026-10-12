import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part164
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part163
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00164Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block5248 else rawFrame00Block5249) else (if b < 3 then rawFrame00Block5250 else rawFrame00Block5251)) else (if b < 6 then (if b < 5 then rawFrame00Block5252 else rawFrame00Block5253) else (if b < 7 then rawFrame00Block5254 else rawFrame00Block5255))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block5256 else rawFrame00Block5257) else (if b < 11 then rawFrame00Block5258 else rawFrame00Block5259)) else (if b < 14 then (if b < 13 then rawFrame00Block5260 else rawFrame00Block5261) else (if b < 15 then rawFrame00Block5262 else rawFrame00Block5263)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block5264 else rawFrame00Block5265) else (if b < 19 then rawFrame00Block5266 else rawFrame00Block5267)) else (if b < 22 then (if b < 21 then rawFrame00Block5268 else rawFrame00Block5269) else (if b < 23 then rawFrame00Block5270 else rawFrame00Block5271))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block5272 else rawFrame00Block5273) else (if b < 27 then rawFrame00Block5274 else rawFrame00Block5275)) else (if b < 30 then (if b < 29 then rawFrame00Block5276 else rawFrame00Block5277) else (if b < 31 then rawFrame00Block5278 else rawFrame00Block5279))))) else #[]
def rawPart00164Previous : Array RawChoiceRecord := rawFrame00Block5247

end TanukiP62.RawSyndromeCover.CertificateData
