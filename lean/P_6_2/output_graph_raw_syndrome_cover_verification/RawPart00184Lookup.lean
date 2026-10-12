import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part184
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part183
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00184Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block5888 else rawFrame00Block5889) else (if b < 3 then rawFrame00Block5890 else rawFrame00Block5891)) else (if b < 6 then (if b < 5 then rawFrame00Block5892 else rawFrame00Block5893) else (if b < 7 then rawFrame00Block5894 else rawFrame00Block5895))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block5896 else rawFrame00Block5897) else (if b < 11 then rawFrame00Block5898 else rawFrame00Block5899)) else (if b < 14 then (if b < 13 then rawFrame00Block5900 else rawFrame00Block5901) else (if b < 15 then rawFrame00Block5902 else rawFrame00Block5903)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block5904 else rawFrame00Block5905) else (if b < 19 then rawFrame00Block5906 else rawFrame00Block5907)) else (if b < 22 then (if b < 21 then rawFrame00Block5908 else rawFrame00Block5909) else (if b < 23 then rawFrame00Block5910 else rawFrame00Block5911))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block5912 else rawFrame00Block5913) else (if b < 27 then rawFrame00Block5914 else rawFrame00Block5915)) else (if b < 30 then (if b < 29 then rawFrame00Block5916 else rawFrame00Block5917) else (if b < 31 then rawFrame00Block5918 else rawFrame00Block5919))))) else #[]
def rawPart00184Previous : Array RawChoiceRecord := rawFrame00Block5887

end TanukiP62.RawSyndromeCover.CertificateData
