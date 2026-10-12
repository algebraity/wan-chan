import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part007
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part006
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00007Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block0224 else rawFrame00Block0225) else (if b < 3 then rawFrame00Block0226 else rawFrame00Block0227)) else (if b < 6 then (if b < 5 then rawFrame00Block0228 else rawFrame00Block0229) else (if b < 7 then rawFrame00Block0230 else rawFrame00Block0231))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block0232 else rawFrame00Block0233) else (if b < 11 then rawFrame00Block0234 else rawFrame00Block0235)) else (if b < 14 then (if b < 13 then rawFrame00Block0236 else rawFrame00Block0237) else (if b < 15 then rawFrame00Block0238 else rawFrame00Block0239)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block0240 else rawFrame00Block0241) else (if b < 19 then rawFrame00Block0242 else rawFrame00Block0243)) else (if b < 22 then (if b < 21 then rawFrame00Block0244 else rawFrame00Block0245) else (if b < 23 then rawFrame00Block0246 else rawFrame00Block0247))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block0248 else rawFrame00Block0249) else (if b < 27 then rawFrame00Block0250 else rawFrame00Block0251)) else (if b < 30 then (if b < 29 then rawFrame00Block0252 else rawFrame00Block0253) else (if b < 31 then rawFrame00Block0254 else rawFrame00Block0255))))) else #[]
def rawPart00007Previous : Array RawChoiceRecord := rawFrame00Block0223

end TanukiP62.RawSyndromeCover.CertificateData
