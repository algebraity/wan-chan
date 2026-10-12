import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part190
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part189
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00190Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<23 then (if b < 11 then (if b < 5 then (if b < 2 then (if b < 1 then rawFrame00Block6080 else rawFrame00Block6081) else (if b < 3 then rawFrame00Block6082 else (if b < 4 then rawFrame00Block6083 else rawFrame00Block6084))) else (if b < 8 then (if b < 6 then rawFrame00Block6085 else (if b < 7 then rawFrame00Block6086 else rawFrame00Block6087)) else (if b < 9 then rawFrame00Block6088 else (if b < 10 then rawFrame00Block6089 else rawFrame00Block6090)))) else (if b < 17 then (if b < 14 then (if b < 12 then rawFrame00Block6091 else (if b < 13 then rawFrame00Block6092 else rawFrame00Block6093)) else (if b < 15 then rawFrame00Block6094 else (if b < 16 then rawFrame00Block6095 else rawFrame00Block6096))) else (if b < 20 then (if b < 18 then rawFrame00Block6097 else (if b < 19 then rawFrame00Block6098 else rawFrame00Block6099)) else (if b < 21 then rawFrame00Block6100 else (if b < 22 then rawFrame00Block6101 else rawFrame00Block6102))))) else #[]
def rawPart00190Previous : Array RawChoiceRecord := rawFrame00Block6079

end TanukiP62.RawSyndromeCover.CertificateData
