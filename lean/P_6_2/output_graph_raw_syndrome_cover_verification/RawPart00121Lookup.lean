import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part121
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part120
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00121Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block3872 else rawFrame00Block3873) else (if b < 3 then rawFrame00Block3874 else rawFrame00Block3875)) else (if b < 6 then (if b < 5 then rawFrame00Block3876 else rawFrame00Block3877) else (if b < 7 then rawFrame00Block3878 else rawFrame00Block3879))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block3880 else rawFrame00Block3881) else (if b < 11 then rawFrame00Block3882 else rawFrame00Block3883)) else (if b < 14 then (if b < 13 then rawFrame00Block3884 else rawFrame00Block3885) else (if b < 15 then rawFrame00Block3886 else rawFrame00Block3887)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block3888 else rawFrame00Block3889) else (if b < 19 then rawFrame00Block3890 else rawFrame00Block3891)) else (if b < 22 then (if b < 21 then rawFrame00Block3892 else rawFrame00Block3893) else (if b < 23 then rawFrame00Block3894 else rawFrame00Block3895))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block3896 else rawFrame00Block3897) else (if b < 27 then rawFrame00Block3898 else rawFrame00Block3899)) else (if b < 30 then (if b < 29 then rawFrame00Block3900 else rawFrame00Block3901) else (if b < 31 then rawFrame00Block3902 else rawFrame00Block3903))))) else #[]
def rawPart00121Previous : Array RawChoiceRecord := rawFrame00Block3871

end TanukiP62.RawSyndromeCover.CertificateData
