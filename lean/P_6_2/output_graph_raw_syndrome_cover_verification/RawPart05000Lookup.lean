import P_6_2.output_graph_raw_syndrome_cover_verification.Frame05Part000
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart05000Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<7 then (if b < 3 then (if b < 1 then rawFrame05Block0000 else (if b < 2 then rawFrame05Block0001 else rawFrame05Block0002)) else (if b < 5 then (if b < 4 then rawFrame05Block0003 else rawFrame05Block0004) else (if b < 6 then rawFrame05Block0005 else rawFrame05Block0006))) else #[]
def rawPart05000Previous : Array RawChoiceRecord := #[]

end TanukiP62.RawSyndromeCover.CertificateData
