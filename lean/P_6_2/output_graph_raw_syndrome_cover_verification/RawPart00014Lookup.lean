import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part014
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part013
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00014Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block0448 else rawFrame00Block0449) else (if b < 3 then rawFrame00Block0450 else rawFrame00Block0451)) else (if b < 6 then (if b < 5 then rawFrame00Block0452 else rawFrame00Block0453) else (if b < 7 then rawFrame00Block0454 else rawFrame00Block0455))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block0456 else rawFrame00Block0457) else (if b < 11 then rawFrame00Block0458 else rawFrame00Block0459)) else (if b < 14 then (if b < 13 then rawFrame00Block0460 else rawFrame00Block0461) else (if b < 15 then rawFrame00Block0462 else rawFrame00Block0463)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block0464 else rawFrame00Block0465) else (if b < 19 then rawFrame00Block0466 else rawFrame00Block0467)) else (if b < 22 then (if b < 21 then rawFrame00Block0468 else rawFrame00Block0469) else (if b < 23 then rawFrame00Block0470 else rawFrame00Block0471))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block0472 else rawFrame00Block0473) else (if b < 27 then rawFrame00Block0474 else rawFrame00Block0475)) else (if b < 30 then (if b < 29 then rawFrame00Block0476 else rawFrame00Block0477) else (if b < 31 then rawFrame00Block0478 else rawFrame00Block0479))))) else #[]
def rawPart00014Previous : Array RawChoiceRecord := rawFrame00Block0447

end TanukiP62.RawSyndromeCover.CertificateData
