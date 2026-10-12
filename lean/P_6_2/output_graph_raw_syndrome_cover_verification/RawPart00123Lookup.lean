import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part123
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part122
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00123Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block3936 else rawFrame00Block3937) else (if b < 3 then rawFrame00Block3938 else rawFrame00Block3939)) else (if b < 6 then (if b < 5 then rawFrame00Block3940 else rawFrame00Block3941) else (if b < 7 then rawFrame00Block3942 else rawFrame00Block3943))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block3944 else rawFrame00Block3945) else (if b < 11 then rawFrame00Block3946 else rawFrame00Block3947)) else (if b < 14 then (if b < 13 then rawFrame00Block3948 else rawFrame00Block3949) else (if b < 15 then rawFrame00Block3950 else rawFrame00Block3951)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block3952 else rawFrame00Block3953) else (if b < 19 then rawFrame00Block3954 else rawFrame00Block3955)) else (if b < 22 then (if b < 21 then rawFrame00Block3956 else rawFrame00Block3957) else (if b < 23 then rawFrame00Block3958 else rawFrame00Block3959))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block3960 else rawFrame00Block3961) else (if b < 27 then rawFrame00Block3962 else rawFrame00Block3963)) else (if b < 30 then (if b < 29 then rawFrame00Block3964 else rawFrame00Block3965) else (if b < 31 then rawFrame00Block3966 else rawFrame00Block3967))))) else #[]
def rawPart00123Previous : Array RawChoiceRecord := rawFrame00Block3935

end TanukiP62.RawSyndromeCover.CertificateData
