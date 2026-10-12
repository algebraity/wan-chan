import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part070
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part069
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01070Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block2240 else rawFrame01Block2241) else (if b < 3 then rawFrame01Block2242 else rawFrame01Block2243)) else (if b < 6 then (if b < 5 then rawFrame01Block2244 else rawFrame01Block2245) else (if b < 7 then rawFrame01Block2246 else rawFrame01Block2247))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block2248 else rawFrame01Block2249) else (if b < 11 then rawFrame01Block2250 else rawFrame01Block2251)) else (if b < 14 then (if b < 13 then rawFrame01Block2252 else rawFrame01Block2253) else (if b < 15 then rawFrame01Block2254 else rawFrame01Block2255)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block2256 else rawFrame01Block2257) else (if b < 19 then rawFrame01Block2258 else rawFrame01Block2259)) else (if b < 22 then (if b < 21 then rawFrame01Block2260 else rawFrame01Block2261) else (if b < 23 then rawFrame01Block2262 else rawFrame01Block2263))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block2264 else rawFrame01Block2265) else (if b < 27 then rawFrame01Block2266 else rawFrame01Block2267)) else (if b < 30 then (if b < 29 then rawFrame01Block2268 else rawFrame01Block2269) else (if b < 31 then rawFrame01Block2270 else rawFrame01Block2271))))) else #[]
def rawPart01070Previous : Array RawChoiceRecord := rawFrame01Block2239

end TanukiP62.RawSyndromeCover.CertificateData
