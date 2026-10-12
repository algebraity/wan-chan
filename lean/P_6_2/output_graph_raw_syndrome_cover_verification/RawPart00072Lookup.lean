import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part072
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part071
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00072Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block2304 else rawFrame00Block2305) else (if b < 3 then rawFrame00Block2306 else rawFrame00Block2307)) else (if b < 6 then (if b < 5 then rawFrame00Block2308 else rawFrame00Block2309) else (if b < 7 then rawFrame00Block2310 else rawFrame00Block2311))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block2312 else rawFrame00Block2313) else (if b < 11 then rawFrame00Block2314 else rawFrame00Block2315)) else (if b < 14 then (if b < 13 then rawFrame00Block2316 else rawFrame00Block2317) else (if b < 15 then rawFrame00Block2318 else rawFrame00Block2319)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block2320 else rawFrame00Block2321) else (if b < 19 then rawFrame00Block2322 else rawFrame00Block2323)) else (if b < 22 then (if b < 21 then rawFrame00Block2324 else rawFrame00Block2325) else (if b < 23 then rawFrame00Block2326 else rawFrame00Block2327))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block2328 else rawFrame00Block2329) else (if b < 27 then rawFrame00Block2330 else rawFrame00Block2331)) else (if b < 30 then (if b < 29 then rawFrame00Block2332 else rawFrame00Block2333) else (if b < 31 then rawFrame00Block2334 else rawFrame00Block2335))))) else #[]
def rawPart00072Previous : Array RawChoiceRecord := rawFrame00Block2303

end TanukiP62.RawSyndromeCover.CertificateData
