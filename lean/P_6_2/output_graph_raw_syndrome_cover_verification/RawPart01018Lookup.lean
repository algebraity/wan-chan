import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part018
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part017
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01018Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block0576 else rawFrame01Block0577) else (if b < 3 then rawFrame01Block0578 else rawFrame01Block0579)) else (if b < 6 then (if b < 5 then rawFrame01Block0580 else rawFrame01Block0581) else (if b < 7 then rawFrame01Block0582 else rawFrame01Block0583))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block0584 else rawFrame01Block0585) else (if b < 11 then rawFrame01Block0586 else rawFrame01Block0587)) else (if b < 14 then (if b < 13 then rawFrame01Block0588 else rawFrame01Block0589) else (if b < 15 then rawFrame01Block0590 else rawFrame01Block0591)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block0592 else rawFrame01Block0593) else (if b < 19 then rawFrame01Block0594 else rawFrame01Block0595)) else (if b < 22 then (if b < 21 then rawFrame01Block0596 else rawFrame01Block0597) else (if b < 23 then rawFrame01Block0598 else rawFrame01Block0599))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block0600 else rawFrame01Block0601) else (if b < 27 then rawFrame01Block0602 else rawFrame01Block0603)) else (if b < 30 then (if b < 29 then rawFrame01Block0604 else rawFrame01Block0605) else (if b < 31 then rawFrame01Block0606 else rawFrame01Block0607))))) else #[]
def rawPart01018Previous : Array RawChoiceRecord := rawFrame01Block0575

end TanukiP62.RawSyndromeCover.CertificateData
