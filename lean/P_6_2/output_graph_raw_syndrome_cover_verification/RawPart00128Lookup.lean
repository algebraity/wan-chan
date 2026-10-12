import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part128
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part127
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00128Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block4096 else rawFrame00Block4097) else (if b < 3 then rawFrame00Block4098 else rawFrame00Block4099)) else (if b < 6 then (if b < 5 then rawFrame00Block4100 else rawFrame00Block4101) else (if b < 7 then rawFrame00Block4102 else rawFrame00Block4103))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block4104 else rawFrame00Block4105) else (if b < 11 then rawFrame00Block4106 else rawFrame00Block4107)) else (if b < 14 then (if b < 13 then rawFrame00Block4108 else rawFrame00Block4109) else (if b < 15 then rawFrame00Block4110 else rawFrame00Block4111)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block4112 else rawFrame00Block4113) else (if b < 19 then rawFrame00Block4114 else rawFrame00Block4115)) else (if b < 22 then (if b < 21 then rawFrame00Block4116 else rawFrame00Block4117) else (if b < 23 then rawFrame00Block4118 else rawFrame00Block4119))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block4120 else rawFrame00Block4121) else (if b < 27 then rawFrame00Block4122 else rawFrame00Block4123)) else (if b < 30 then (if b < 29 then rawFrame00Block4124 else rawFrame00Block4125) else (if b < 31 then rawFrame00Block4126 else rawFrame00Block4127))))) else #[]
def rawPart00128Previous : Array RawChoiceRecord := rawFrame00Block4095

end TanukiP62.RawSyndromeCover.CertificateData
