import P_6_2.output_graph_raw_syndrome_cover_verification.Frame06Part000
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart06000Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<3 then (if b < 1 then rawFrame06Block0000 else (if b < 2 then rawFrame06Block0001 else rawFrame06Block0002)) else #[]
def rawPart06000Previous : Array RawChoiceRecord := #[]

end TanukiP62.RawSyndromeCover.CertificateData
