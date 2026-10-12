import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part188
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part187
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00188Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block6016 else rawFrame00Block6017) else (if b < 3 then rawFrame00Block6018 else rawFrame00Block6019)) else (if b < 6 then (if b < 5 then rawFrame00Block6020 else rawFrame00Block6021) else (if b < 7 then rawFrame00Block6022 else rawFrame00Block6023))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block6024 else rawFrame00Block6025) else (if b < 11 then rawFrame00Block6026 else rawFrame00Block6027)) else (if b < 14 then (if b < 13 then rawFrame00Block6028 else rawFrame00Block6029) else (if b < 15 then rawFrame00Block6030 else rawFrame00Block6031)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block6032 else rawFrame00Block6033) else (if b < 19 then rawFrame00Block6034 else rawFrame00Block6035)) else (if b < 22 then (if b < 21 then rawFrame00Block6036 else rawFrame00Block6037) else (if b < 23 then rawFrame00Block6038 else rawFrame00Block6039))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block6040 else rawFrame00Block6041) else (if b < 27 then rawFrame00Block6042 else rawFrame00Block6043)) else (if b < 30 then (if b < 29 then rawFrame00Block6044 else rawFrame00Block6045) else (if b < 31 then rawFrame00Block6046 else rawFrame00Block6047))))) else #[]
def rawPart00188Previous : Array RawChoiceRecord := rawFrame00Block6015

end TanukiP62.RawSyndromeCover.CertificateData
