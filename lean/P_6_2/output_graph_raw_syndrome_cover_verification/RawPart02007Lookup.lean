import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part007
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part006
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart02007Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame02Block0224 else rawFrame02Block0225) else (if b < 3 then rawFrame02Block0226 else rawFrame02Block0227)) else (if b < 6 then (if b < 5 then rawFrame02Block0228 else rawFrame02Block0229) else (if b < 7 then rawFrame02Block0230 else rawFrame02Block0231))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame02Block0232 else rawFrame02Block0233) else (if b < 11 then rawFrame02Block0234 else rawFrame02Block0235)) else (if b < 14 then (if b < 13 then rawFrame02Block0236 else rawFrame02Block0237) else (if b < 15 then rawFrame02Block0238 else rawFrame02Block0239)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame02Block0240 else rawFrame02Block0241) else (if b < 19 then rawFrame02Block0242 else rawFrame02Block0243)) else (if b < 22 then (if b < 21 then rawFrame02Block0244 else rawFrame02Block0245) else (if b < 23 then rawFrame02Block0246 else rawFrame02Block0247))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame02Block0248 else rawFrame02Block0249) else (if b < 27 then rawFrame02Block0250 else rawFrame02Block0251)) else (if b < 30 then (if b < 29 then rawFrame02Block0252 else rawFrame02Block0253) else (if b < 31 then rawFrame02Block0254 else rawFrame02Block0255))))) else #[]
def rawPart02007Previous : Array RawChoiceRecord := rawFrame02Block0223

end TanukiP62.RawSyndromeCover.CertificateData
