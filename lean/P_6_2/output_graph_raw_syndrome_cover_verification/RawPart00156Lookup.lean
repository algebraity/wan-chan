import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part156
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part155
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00156Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block4992 else rawFrame00Block4993) else (if b < 3 then rawFrame00Block4994 else rawFrame00Block4995)) else (if b < 6 then (if b < 5 then rawFrame00Block4996 else rawFrame00Block4997) else (if b < 7 then rawFrame00Block4998 else rawFrame00Block4999))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block5000 else rawFrame00Block5001) else (if b < 11 then rawFrame00Block5002 else rawFrame00Block5003)) else (if b < 14 then (if b < 13 then rawFrame00Block5004 else rawFrame00Block5005) else (if b < 15 then rawFrame00Block5006 else rawFrame00Block5007)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block5008 else rawFrame00Block5009) else (if b < 19 then rawFrame00Block5010 else rawFrame00Block5011)) else (if b < 22 then (if b < 21 then rawFrame00Block5012 else rawFrame00Block5013) else (if b < 23 then rawFrame00Block5014 else rawFrame00Block5015))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block5016 else rawFrame00Block5017) else (if b < 27 then rawFrame00Block5018 else rawFrame00Block5019)) else (if b < 30 then (if b < 29 then rawFrame00Block5020 else rawFrame00Block5021) else (if b < 31 then rawFrame00Block5022 else rawFrame00Block5023))))) else #[]
def rawPart00156Previous : Array RawChoiceRecord := rawFrame00Block4991

end TanukiP62.RawSyndromeCover.CertificateData
