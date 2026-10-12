import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part132
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part131
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00132Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block4224 else rawFrame00Block4225) else (if b < 3 then rawFrame00Block4226 else rawFrame00Block4227)) else (if b < 6 then (if b < 5 then rawFrame00Block4228 else rawFrame00Block4229) else (if b < 7 then rawFrame00Block4230 else rawFrame00Block4231))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block4232 else rawFrame00Block4233) else (if b < 11 then rawFrame00Block4234 else rawFrame00Block4235)) else (if b < 14 then (if b < 13 then rawFrame00Block4236 else rawFrame00Block4237) else (if b < 15 then rawFrame00Block4238 else rawFrame00Block4239)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block4240 else rawFrame00Block4241) else (if b < 19 then rawFrame00Block4242 else rawFrame00Block4243)) else (if b < 22 then (if b < 21 then rawFrame00Block4244 else rawFrame00Block4245) else (if b < 23 then rawFrame00Block4246 else rawFrame00Block4247))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block4248 else rawFrame00Block4249) else (if b < 27 then rawFrame00Block4250 else rawFrame00Block4251)) else (if b < 30 then (if b < 29 then rawFrame00Block4252 else rawFrame00Block4253) else (if b < 31 then rawFrame00Block4254 else rawFrame00Block4255))))) else #[]
def rawPart00132Previous : Array RawChoiceRecord := rawFrame00Block4223

end TanukiP62.RawSyndromeCover.CertificateData
