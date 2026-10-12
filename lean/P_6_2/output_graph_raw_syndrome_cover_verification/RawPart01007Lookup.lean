import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part007
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part006
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01007Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block0224 else rawFrame01Block0225) else (if b < 3 then rawFrame01Block0226 else rawFrame01Block0227)) else (if b < 6 then (if b < 5 then rawFrame01Block0228 else rawFrame01Block0229) else (if b < 7 then rawFrame01Block0230 else rawFrame01Block0231))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block0232 else rawFrame01Block0233) else (if b < 11 then rawFrame01Block0234 else rawFrame01Block0235)) else (if b < 14 then (if b < 13 then rawFrame01Block0236 else rawFrame01Block0237) else (if b < 15 then rawFrame01Block0238 else rawFrame01Block0239)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block0240 else rawFrame01Block0241) else (if b < 19 then rawFrame01Block0242 else rawFrame01Block0243)) else (if b < 22 then (if b < 21 then rawFrame01Block0244 else rawFrame01Block0245) else (if b < 23 then rawFrame01Block0246 else rawFrame01Block0247))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block0248 else rawFrame01Block0249) else (if b < 27 then rawFrame01Block0250 else rawFrame01Block0251)) else (if b < 30 then (if b < 29 then rawFrame01Block0252 else rawFrame01Block0253) else (if b < 31 then rawFrame01Block0254 else rawFrame01Block0255))))) else #[]
def rawPart01007Previous : Array RawChoiceRecord := rawFrame01Block0223

end TanukiP62.RawSyndromeCover.CertificateData
