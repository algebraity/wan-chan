import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part183
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part182
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00183Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block5856 else rawFrame00Block5857) else (if b < 3 then rawFrame00Block5858 else rawFrame00Block5859)) else (if b < 6 then (if b < 5 then rawFrame00Block5860 else rawFrame00Block5861) else (if b < 7 then rawFrame00Block5862 else rawFrame00Block5863))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block5864 else rawFrame00Block5865) else (if b < 11 then rawFrame00Block5866 else rawFrame00Block5867)) else (if b < 14 then (if b < 13 then rawFrame00Block5868 else rawFrame00Block5869) else (if b < 15 then rawFrame00Block5870 else rawFrame00Block5871)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block5872 else rawFrame00Block5873) else (if b < 19 then rawFrame00Block5874 else rawFrame00Block5875)) else (if b < 22 then (if b < 21 then rawFrame00Block5876 else rawFrame00Block5877) else (if b < 23 then rawFrame00Block5878 else rawFrame00Block5879))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block5880 else rawFrame00Block5881) else (if b < 27 then rawFrame00Block5882 else rawFrame00Block5883)) else (if b < 30 then (if b < 29 then rawFrame00Block5884 else rawFrame00Block5885) else (if b < 31 then rawFrame00Block5886 else rawFrame00Block5887))))) else #[]
def rawPart00183Previous : Array RawChoiceRecord := rawFrame00Block5855

end TanukiP62.RawSyndromeCover.CertificateData
