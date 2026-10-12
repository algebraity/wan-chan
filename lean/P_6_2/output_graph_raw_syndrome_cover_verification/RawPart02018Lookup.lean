import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part018
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part017
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart02018Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame02Block0576 else rawFrame02Block0577) else (if b < 3 then rawFrame02Block0578 else rawFrame02Block0579)) else (if b < 6 then (if b < 5 then rawFrame02Block0580 else rawFrame02Block0581) else (if b < 7 then rawFrame02Block0582 else rawFrame02Block0583))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame02Block0584 else rawFrame02Block0585) else (if b < 11 then rawFrame02Block0586 else rawFrame02Block0587)) else (if b < 14 then (if b < 13 then rawFrame02Block0588 else rawFrame02Block0589) else (if b < 15 then rawFrame02Block0590 else rawFrame02Block0591)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame02Block0592 else rawFrame02Block0593) else (if b < 19 then rawFrame02Block0594 else rawFrame02Block0595)) else (if b < 22 then (if b < 21 then rawFrame02Block0596 else rawFrame02Block0597) else (if b < 23 then rawFrame02Block0598 else rawFrame02Block0599))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame02Block0600 else rawFrame02Block0601) else (if b < 27 then rawFrame02Block0602 else rawFrame02Block0603)) else (if b < 30 then (if b < 29 then rawFrame02Block0604 else rawFrame02Block0605) else (if b < 31 then rawFrame02Block0606 else rawFrame02Block0607))))) else #[]
def rawPart02018Previous : Array RawChoiceRecord := rawFrame02Block0575

end TanukiP62.RawSyndromeCover.CertificateData
