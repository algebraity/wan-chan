import P_6_2.output_graph_raw_syndrome_cover_verification.Frame11Part001
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame11Part000
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart11001Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<3 then (if b < 1 then rawFrame11Block0032 else (if b < 2 then rawFrame11Block0033 else rawFrame11Block0034)) else #[]
def rawPart11001Previous : Array RawChoiceRecord := rawFrame11Block0031

end TanukiP62.RawSyndromeCover.CertificateData
