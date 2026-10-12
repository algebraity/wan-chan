import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part185
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part184
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00185Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block5920 else rawFrame00Block5921) else (if b < 3 then rawFrame00Block5922 else rawFrame00Block5923)) else (if b < 6 then (if b < 5 then rawFrame00Block5924 else rawFrame00Block5925) else (if b < 7 then rawFrame00Block5926 else rawFrame00Block5927))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block5928 else rawFrame00Block5929) else (if b < 11 then rawFrame00Block5930 else rawFrame00Block5931)) else (if b < 14 then (if b < 13 then rawFrame00Block5932 else rawFrame00Block5933) else (if b < 15 then rawFrame00Block5934 else rawFrame00Block5935)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block5936 else rawFrame00Block5937) else (if b < 19 then rawFrame00Block5938 else rawFrame00Block5939)) else (if b < 22 then (if b < 21 then rawFrame00Block5940 else rawFrame00Block5941) else (if b < 23 then rawFrame00Block5942 else rawFrame00Block5943))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block5944 else rawFrame00Block5945) else (if b < 27 then rawFrame00Block5946 else rawFrame00Block5947)) else (if b < 30 then (if b < 29 then rawFrame00Block5948 else rawFrame00Block5949) else (if b < 31 then rawFrame00Block5950 else rawFrame00Block5951))))) else #[]
def rawPart00185Previous : Array RawChoiceRecord := rawFrame00Block5919

end TanukiP62.RawSyndromeCover.CertificateData
