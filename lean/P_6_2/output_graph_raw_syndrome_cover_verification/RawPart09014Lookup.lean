import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part014
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part013
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart09014Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame09Block0448 else rawFrame09Block0449) else (if b < 3 then rawFrame09Block0450 else rawFrame09Block0451)) else (if b < 6 then (if b < 5 then rawFrame09Block0452 else rawFrame09Block0453) else (if b < 7 then rawFrame09Block0454 else rawFrame09Block0455))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame09Block0456 else rawFrame09Block0457) else (if b < 11 then rawFrame09Block0458 else rawFrame09Block0459)) else (if b < 14 then (if b < 13 then rawFrame09Block0460 else rawFrame09Block0461) else (if b < 15 then rawFrame09Block0462 else rawFrame09Block0463)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame09Block0464 else rawFrame09Block0465) else (if b < 19 then rawFrame09Block0466 else rawFrame09Block0467)) else (if b < 22 then (if b < 21 then rawFrame09Block0468 else rawFrame09Block0469) else (if b < 23 then rawFrame09Block0470 else rawFrame09Block0471))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame09Block0472 else rawFrame09Block0473) else (if b < 27 then rawFrame09Block0474 else rawFrame09Block0475)) else (if b < 30 then (if b < 29 then rawFrame09Block0476 else rawFrame09Block0477) else (if b < 31 then rawFrame09Block0478 else rawFrame09Block0479))))) else #[]
def rawPart09014Previous : Array RawChoiceRecord := rawFrame09Block0447

end TanukiP62.RawSyndromeCover.CertificateData
