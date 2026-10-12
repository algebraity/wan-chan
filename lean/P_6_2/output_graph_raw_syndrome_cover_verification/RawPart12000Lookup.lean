import P_6_2.output_graph_raw_syndrome_cover_verification.Frame12Part000
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart12000Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<5 then (if b < 2 then (if b < 1 then rawFrame12Block0000 else rawFrame12Block0001) else (if b < 3 then rawFrame12Block0002 else (if b < 4 then rawFrame12Block0003 else rawFrame12Block0004))) else #[]
def rawPart12000Previous : Array RawChoiceRecord := #[]

end TanukiP62.RawSyndromeCover.CertificateData
