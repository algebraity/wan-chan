import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part017
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part016
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart09017Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame09Block0544 else rawFrame09Block0545) else (if b < 3 then rawFrame09Block0546 else rawFrame09Block0547)) else (if b < 6 then (if b < 5 then rawFrame09Block0548 else rawFrame09Block0549) else (if b < 7 then rawFrame09Block0550 else rawFrame09Block0551))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame09Block0552 else rawFrame09Block0553) else (if b < 11 then rawFrame09Block0554 else rawFrame09Block0555)) else (if b < 14 then (if b < 13 then rawFrame09Block0556 else rawFrame09Block0557) else (if b < 15 then rawFrame09Block0558 else rawFrame09Block0559)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame09Block0560 else rawFrame09Block0561) else (if b < 19 then rawFrame09Block0562 else rawFrame09Block0563)) else (if b < 22 then (if b < 21 then rawFrame09Block0564 else rawFrame09Block0565) else (if b < 23 then rawFrame09Block0566 else rawFrame09Block0567))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame09Block0568 else rawFrame09Block0569) else (if b < 27 then rawFrame09Block0570 else rawFrame09Block0571)) else (if b < 30 then (if b < 29 then rawFrame09Block0572 else rawFrame09Block0573) else (if b < 31 then rawFrame09Block0574 else rawFrame09Block0575))))) else #[]
def rawPart09017Previous : Array RawChoiceRecord := rawFrame09Block0543

end TanukiP62.RawSyndromeCover.CertificateData
