import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part080
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part079
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01080Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<10 then (if b < 5 then (if b < 2 then (if b < 1 then rawFrame01Block2560 else rawFrame01Block2561) else (if b < 3 then rawFrame01Block2562 else (if b < 4 then rawFrame01Block2563 else rawFrame01Block2564))) else (if b < 7 then (if b < 6 then rawFrame01Block2565 else rawFrame01Block2566) else (if b < 8 then rawFrame01Block2567 else (if b < 9 then rawFrame01Block2568 else rawFrame01Block2569)))) else #[]
def rawPart01080Previous : Array RawChoiceRecord := rawFrame01Block2559

end TanukiP62.RawSyndromeCover.CertificateData
