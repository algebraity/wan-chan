import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part016
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part015
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart09016Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame09Block0512 else rawFrame09Block0513) else (if b < 3 then rawFrame09Block0514 else rawFrame09Block0515)) else (if b < 6 then (if b < 5 then rawFrame09Block0516 else rawFrame09Block0517) else (if b < 7 then rawFrame09Block0518 else rawFrame09Block0519))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame09Block0520 else rawFrame09Block0521) else (if b < 11 then rawFrame09Block0522 else rawFrame09Block0523)) else (if b < 14 then (if b < 13 then rawFrame09Block0524 else rawFrame09Block0525) else (if b < 15 then rawFrame09Block0526 else rawFrame09Block0527)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame09Block0528 else rawFrame09Block0529) else (if b < 19 then rawFrame09Block0530 else rawFrame09Block0531)) else (if b < 22 then (if b < 21 then rawFrame09Block0532 else rawFrame09Block0533) else (if b < 23 then rawFrame09Block0534 else rawFrame09Block0535))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame09Block0536 else rawFrame09Block0537) else (if b < 27 then rawFrame09Block0538 else rawFrame09Block0539)) else (if b < 30 then (if b < 29 then rawFrame09Block0540 else rawFrame09Block0541) else (if b < 31 then rawFrame09Block0542 else rawFrame09Block0543))))) else #[]
def rawPart09016Previous : Array RawChoiceRecord := rawFrame09Block0511

end TanukiP62.RawSyndromeCover.CertificateData
