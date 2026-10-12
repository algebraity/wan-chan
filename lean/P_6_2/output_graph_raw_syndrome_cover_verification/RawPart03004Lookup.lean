import P_6_2.output_graph_raw_syndrome_cover_verification.Frame03Part004
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame03Part003
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart03004Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<4 then (if b < 2 then (if b < 1 then rawFrame03Block0128 else rawFrame03Block0129) else (if b < 3 then rawFrame03Block0130 else rawFrame03Block0131)) else #[]
def rawPart03004Previous : Array RawChoiceRecord := rawFrame03Block0127

end TanukiP62.RawSyndromeCover.CertificateData
