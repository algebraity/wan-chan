import P_6_2.output_graph_raw_syndrome_cover_verification.Frame13Part000
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart13000Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<1 then rawFrame13Block0000 else #[]
def rawPart13000Previous : Array RawChoiceRecord := #[]

end TanukiP62.RawSyndromeCover.CertificateData
