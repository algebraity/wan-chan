import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part017
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part016
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00017Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block0544 else rawFrame00Block0545) else (if b < 3 then rawFrame00Block0546 else rawFrame00Block0547)) else (if b < 6 then (if b < 5 then rawFrame00Block0548 else rawFrame00Block0549) else (if b < 7 then rawFrame00Block0550 else rawFrame00Block0551))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block0552 else rawFrame00Block0553) else (if b < 11 then rawFrame00Block0554 else rawFrame00Block0555)) else (if b < 14 then (if b < 13 then rawFrame00Block0556 else rawFrame00Block0557) else (if b < 15 then rawFrame00Block0558 else rawFrame00Block0559)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block0560 else rawFrame00Block0561) else (if b < 19 then rawFrame00Block0562 else rawFrame00Block0563)) else (if b < 22 then (if b < 21 then rawFrame00Block0564 else rawFrame00Block0565) else (if b < 23 then rawFrame00Block0566 else rawFrame00Block0567))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block0568 else rawFrame00Block0569) else (if b < 27 then rawFrame00Block0570 else rawFrame00Block0571)) else (if b < 30 then (if b < 29 then rawFrame00Block0572 else rawFrame00Block0573) else (if b < 31 then rawFrame00Block0574 else rawFrame00Block0575))))) else #[]
def rawPart00017Previous : Array RawChoiceRecord := rawFrame00Block0543

end TanukiP62.RawSyndromeCover.CertificateData
