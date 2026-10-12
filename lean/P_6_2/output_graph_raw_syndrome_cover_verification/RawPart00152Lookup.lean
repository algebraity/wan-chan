import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part152
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part151
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00152Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block4864 else rawFrame00Block4865) else (if b < 3 then rawFrame00Block4866 else rawFrame00Block4867)) else (if b < 6 then (if b < 5 then rawFrame00Block4868 else rawFrame00Block4869) else (if b < 7 then rawFrame00Block4870 else rawFrame00Block4871))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block4872 else rawFrame00Block4873) else (if b < 11 then rawFrame00Block4874 else rawFrame00Block4875)) else (if b < 14 then (if b < 13 then rawFrame00Block4876 else rawFrame00Block4877) else (if b < 15 then rawFrame00Block4878 else rawFrame00Block4879)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block4880 else rawFrame00Block4881) else (if b < 19 then rawFrame00Block4882 else rawFrame00Block4883)) else (if b < 22 then (if b < 21 then rawFrame00Block4884 else rawFrame00Block4885) else (if b < 23 then rawFrame00Block4886 else rawFrame00Block4887))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block4888 else rawFrame00Block4889) else (if b < 27 then rawFrame00Block4890 else rawFrame00Block4891)) else (if b < 30 then (if b < 29 then rawFrame00Block4892 else rawFrame00Block4893) else (if b < 31 then rawFrame00Block4894 else rawFrame00Block4895))))) else #[]
def rawPart00152Previous : Array RawChoiceRecord := rawFrame00Block4863

end TanukiP62.RawSyndromeCover.CertificateData
