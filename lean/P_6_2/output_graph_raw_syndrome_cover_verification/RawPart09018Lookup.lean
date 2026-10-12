import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part018
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part017
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart09018Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame09Block0576 else rawFrame09Block0577) else (if b < 3 then rawFrame09Block0578 else rawFrame09Block0579)) else (if b < 6 then (if b < 5 then rawFrame09Block0580 else rawFrame09Block0581) else (if b < 7 then rawFrame09Block0582 else rawFrame09Block0583))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame09Block0584 else rawFrame09Block0585) else (if b < 11 then rawFrame09Block0586 else rawFrame09Block0587)) else (if b < 14 then (if b < 13 then rawFrame09Block0588 else rawFrame09Block0589) else (if b < 15 then rawFrame09Block0590 else rawFrame09Block0591)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame09Block0592 else rawFrame09Block0593) else (if b < 19 then rawFrame09Block0594 else rawFrame09Block0595)) else (if b < 22 then (if b < 21 then rawFrame09Block0596 else rawFrame09Block0597) else (if b < 23 then rawFrame09Block0598 else rawFrame09Block0599))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame09Block0600 else rawFrame09Block0601) else (if b < 27 then rawFrame09Block0602 else rawFrame09Block0603)) else (if b < 30 then (if b < 29 then rawFrame09Block0604 else rawFrame09Block0605) else (if b < 31 then rawFrame09Block0606 else rawFrame09Block0607))))) else #[]
def rawPart09018Previous : Array RawChoiceRecord := rawFrame09Block0575

end TanukiP62.RawSyndromeCover.CertificateData
