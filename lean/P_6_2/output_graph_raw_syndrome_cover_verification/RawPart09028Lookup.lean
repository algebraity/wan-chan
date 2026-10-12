import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part028
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part027
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart09028Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<4 then (if b < 2 then (if b < 1 then rawFrame09Block0896 else rawFrame09Block0897) else (if b < 3 then rawFrame09Block0898 else rawFrame09Block0899)) else #[]
def rawPart09028Previous : Array RawChoiceRecord := rawFrame09Block0895

end TanukiP62.RawSyndromeCover.CertificateData
