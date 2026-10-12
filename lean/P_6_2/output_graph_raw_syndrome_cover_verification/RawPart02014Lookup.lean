import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part014
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part013
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart02014Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame02Block0448 else rawFrame02Block0449) else (if b < 3 then rawFrame02Block0450 else rawFrame02Block0451)) else (if b < 6 then (if b < 5 then rawFrame02Block0452 else rawFrame02Block0453) else (if b < 7 then rawFrame02Block0454 else rawFrame02Block0455))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame02Block0456 else rawFrame02Block0457) else (if b < 11 then rawFrame02Block0458 else rawFrame02Block0459)) else (if b < 14 then (if b < 13 then rawFrame02Block0460 else rawFrame02Block0461) else (if b < 15 then rawFrame02Block0462 else rawFrame02Block0463)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame02Block0464 else rawFrame02Block0465) else (if b < 19 then rawFrame02Block0466 else rawFrame02Block0467)) else (if b < 22 then (if b < 21 then rawFrame02Block0468 else rawFrame02Block0469) else (if b < 23 then rawFrame02Block0470 else rawFrame02Block0471))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame02Block0472 else rawFrame02Block0473) else (if b < 27 then rawFrame02Block0474 else rawFrame02Block0475)) else (if b < 30 then (if b < 29 then rawFrame02Block0476 else rawFrame02Block0477) else (if b < 31 then rawFrame02Block0478 else rawFrame02Block0479))))) else #[]
def rawPart02014Previous : Array RawChoiceRecord := rawFrame02Block0447

end TanukiP62.RawSyndromeCover.CertificateData
