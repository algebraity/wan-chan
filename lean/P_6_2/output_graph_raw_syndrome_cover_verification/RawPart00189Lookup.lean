import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part189
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part188
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00189Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block6048 else rawFrame00Block6049) else (if b < 3 then rawFrame00Block6050 else rawFrame00Block6051)) else (if b < 6 then (if b < 5 then rawFrame00Block6052 else rawFrame00Block6053) else (if b < 7 then rawFrame00Block6054 else rawFrame00Block6055))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block6056 else rawFrame00Block6057) else (if b < 11 then rawFrame00Block6058 else rawFrame00Block6059)) else (if b < 14 then (if b < 13 then rawFrame00Block6060 else rawFrame00Block6061) else (if b < 15 then rawFrame00Block6062 else rawFrame00Block6063)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block6064 else rawFrame00Block6065) else (if b < 19 then rawFrame00Block6066 else rawFrame00Block6067)) else (if b < 22 then (if b < 21 then rawFrame00Block6068 else rawFrame00Block6069) else (if b < 23 then rawFrame00Block6070 else rawFrame00Block6071))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block6072 else rawFrame00Block6073) else (if b < 27 then rawFrame00Block6074 else rawFrame00Block6075)) else (if b < 30 then (if b < 29 then rawFrame00Block6076 else rawFrame00Block6077) else (if b < 31 then rawFrame00Block6078 else rawFrame00Block6079))))) else #[]
def rawPart00189Previous : Array RawChoiceRecord := rawFrame00Block6047

end TanukiP62.RawSyndromeCover.CertificateData
