import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part124
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part123
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00124Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block3968 else rawFrame00Block3969) else (if b < 3 then rawFrame00Block3970 else rawFrame00Block3971)) else (if b < 6 then (if b < 5 then rawFrame00Block3972 else rawFrame00Block3973) else (if b < 7 then rawFrame00Block3974 else rawFrame00Block3975))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block3976 else rawFrame00Block3977) else (if b < 11 then rawFrame00Block3978 else rawFrame00Block3979)) else (if b < 14 then (if b < 13 then rawFrame00Block3980 else rawFrame00Block3981) else (if b < 15 then rawFrame00Block3982 else rawFrame00Block3983)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block3984 else rawFrame00Block3985) else (if b < 19 then rawFrame00Block3986 else rawFrame00Block3987)) else (if b < 22 then (if b < 21 then rawFrame00Block3988 else rawFrame00Block3989) else (if b < 23 then rawFrame00Block3990 else rawFrame00Block3991))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block3992 else rawFrame00Block3993) else (if b < 27 then rawFrame00Block3994 else rawFrame00Block3995)) else (if b < 30 then (if b < 29 then rawFrame00Block3996 else rawFrame00Block3997) else (if b < 31 then rawFrame00Block3998 else rawFrame00Block3999))))) else #[]
def rawPart00124Previous : Array RawChoiceRecord := rawFrame00Block3967

end TanukiP62.RawSyndromeCover.CertificateData
