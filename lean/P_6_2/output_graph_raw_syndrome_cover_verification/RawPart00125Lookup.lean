import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part125
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part124
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00125Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block4000 else rawFrame00Block4001) else (if b < 3 then rawFrame00Block4002 else rawFrame00Block4003)) else (if b < 6 then (if b < 5 then rawFrame00Block4004 else rawFrame00Block4005) else (if b < 7 then rawFrame00Block4006 else rawFrame00Block4007))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block4008 else rawFrame00Block4009) else (if b < 11 then rawFrame00Block4010 else rawFrame00Block4011)) else (if b < 14 then (if b < 13 then rawFrame00Block4012 else rawFrame00Block4013) else (if b < 15 then rawFrame00Block4014 else rawFrame00Block4015)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block4016 else rawFrame00Block4017) else (if b < 19 then rawFrame00Block4018 else rawFrame00Block4019)) else (if b < 22 then (if b < 21 then rawFrame00Block4020 else rawFrame00Block4021) else (if b < 23 then rawFrame00Block4022 else rawFrame00Block4023))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block4024 else rawFrame00Block4025) else (if b < 27 then rawFrame00Block4026 else rawFrame00Block4027)) else (if b < 30 then (if b < 29 then rawFrame00Block4028 else rawFrame00Block4029) else (if b < 31 then rawFrame00Block4030 else rawFrame00Block4031))))) else #[]
def rawPart00125Previous : Array RawChoiceRecord := rawFrame00Block3999

end TanukiP62.RawSyndromeCover.CertificateData
