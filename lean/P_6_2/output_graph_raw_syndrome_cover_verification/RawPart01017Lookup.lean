import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part017
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part016
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01017Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block0544 else rawFrame01Block0545) else (if b < 3 then rawFrame01Block0546 else rawFrame01Block0547)) else (if b < 6 then (if b < 5 then rawFrame01Block0548 else rawFrame01Block0549) else (if b < 7 then rawFrame01Block0550 else rawFrame01Block0551))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block0552 else rawFrame01Block0553) else (if b < 11 then rawFrame01Block0554 else rawFrame01Block0555)) else (if b < 14 then (if b < 13 then rawFrame01Block0556 else rawFrame01Block0557) else (if b < 15 then rawFrame01Block0558 else rawFrame01Block0559)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block0560 else rawFrame01Block0561) else (if b < 19 then rawFrame01Block0562 else rawFrame01Block0563)) else (if b < 22 then (if b < 21 then rawFrame01Block0564 else rawFrame01Block0565) else (if b < 23 then rawFrame01Block0566 else rawFrame01Block0567))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block0568 else rawFrame01Block0569) else (if b < 27 then rawFrame01Block0570 else rawFrame01Block0571)) else (if b < 30 then (if b < 29 then rawFrame01Block0572 else rawFrame01Block0573) else (if b < 31 then rawFrame01Block0574 else rawFrame01Block0575))))) else #[]
def rawPart01017Previous : Array RawChoiceRecord := rawFrame01Block0543

end TanukiP62.RawSyndromeCover.CertificateData
