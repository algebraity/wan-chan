import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part018
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part017
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00018Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block0576 else rawFrame00Block0577) else (if b < 3 then rawFrame00Block0578 else rawFrame00Block0579)) else (if b < 6 then (if b < 5 then rawFrame00Block0580 else rawFrame00Block0581) else (if b < 7 then rawFrame00Block0582 else rawFrame00Block0583))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block0584 else rawFrame00Block0585) else (if b < 11 then rawFrame00Block0586 else rawFrame00Block0587)) else (if b < 14 then (if b < 13 then rawFrame00Block0588 else rawFrame00Block0589) else (if b < 15 then rawFrame00Block0590 else rawFrame00Block0591)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block0592 else rawFrame00Block0593) else (if b < 19 then rawFrame00Block0594 else rawFrame00Block0595)) else (if b < 22 then (if b < 21 then rawFrame00Block0596 else rawFrame00Block0597) else (if b < 23 then rawFrame00Block0598 else rawFrame00Block0599))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block0600 else rawFrame00Block0601) else (if b < 27 then rawFrame00Block0602 else rawFrame00Block0603)) else (if b < 30 then (if b < 29 then rawFrame00Block0604 else rawFrame00Block0605) else (if b < 31 then rawFrame00Block0606 else rawFrame00Block0607))))) else #[]
def rawPart00018Previous : Array RawChoiceRecord := rawFrame00Block0575

end TanukiP62.RawSyndromeCover.CertificateData
