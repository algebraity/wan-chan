import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part162
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part161
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00162Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block5184 else rawFrame00Block5185) else (if b < 3 then rawFrame00Block5186 else rawFrame00Block5187)) else (if b < 6 then (if b < 5 then rawFrame00Block5188 else rawFrame00Block5189) else (if b < 7 then rawFrame00Block5190 else rawFrame00Block5191))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block5192 else rawFrame00Block5193) else (if b < 11 then rawFrame00Block5194 else rawFrame00Block5195)) else (if b < 14 then (if b < 13 then rawFrame00Block5196 else rawFrame00Block5197) else (if b < 15 then rawFrame00Block5198 else rawFrame00Block5199)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block5200 else rawFrame00Block5201) else (if b < 19 then rawFrame00Block5202 else rawFrame00Block5203)) else (if b < 22 then (if b < 21 then rawFrame00Block5204 else rawFrame00Block5205) else (if b < 23 then rawFrame00Block5206 else rawFrame00Block5207))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block5208 else rawFrame00Block5209) else (if b < 27 then rawFrame00Block5210 else rawFrame00Block5211)) else (if b < 30 then (if b < 29 then rawFrame00Block5212 else rawFrame00Block5213) else (if b < 31 then rawFrame00Block5214 else rawFrame00Block5215))))) else #[]
def rawPart00162Previous : Array RawChoiceRecord := rawFrame00Block5183

end TanukiP62.RawSyndromeCover.CertificateData
