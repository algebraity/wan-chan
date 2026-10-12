import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part157
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part156
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00157Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block5024 else rawFrame00Block5025) else (if b < 3 then rawFrame00Block5026 else rawFrame00Block5027)) else (if b < 6 then (if b < 5 then rawFrame00Block5028 else rawFrame00Block5029) else (if b < 7 then rawFrame00Block5030 else rawFrame00Block5031))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block5032 else rawFrame00Block5033) else (if b < 11 then rawFrame00Block5034 else rawFrame00Block5035)) else (if b < 14 then (if b < 13 then rawFrame00Block5036 else rawFrame00Block5037) else (if b < 15 then rawFrame00Block5038 else rawFrame00Block5039)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block5040 else rawFrame00Block5041) else (if b < 19 then rawFrame00Block5042 else rawFrame00Block5043)) else (if b < 22 then (if b < 21 then rawFrame00Block5044 else rawFrame00Block5045) else (if b < 23 then rawFrame00Block5046 else rawFrame00Block5047))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block5048 else rawFrame00Block5049) else (if b < 27 then rawFrame00Block5050 else rawFrame00Block5051)) else (if b < 30 then (if b < 29 then rawFrame00Block5052 else rawFrame00Block5053) else (if b < 31 then rawFrame00Block5054 else rawFrame00Block5055))))) else #[]
def rawPart00157Previous : Array RawChoiceRecord := rawFrame00Block5023

end TanukiP62.RawSyndromeCover.CertificateData
