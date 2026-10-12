import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part133
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part132
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00133Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block4256 else rawFrame00Block4257) else (if b < 3 then rawFrame00Block4258 else rawFrame00Block4259)) else (if b < 6 then (if b < 5 then rawFrame00Block4260 else rawFrame00Block4261) else (if b < 7 then rawFrame00Block4262 else rawFrame00Block4263))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block4264 else rawFrame00Block4265) else (if b < 11 then rawFrame00Block4266 else rawFrame00Block4267)) else (if b < 14 then (if b < 13 then rawFrame00Block4268 else rawFrame00Block4269) else (if b < 15 then rawFrame00Block4270 else rawFrame00Block4271)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block4272 else rawFrame00Block4273) else (if b < 19 then rawFrame00Block4274 else rawFrame00Block4275)) else (if b < 22 then (if b < 21 then rawFrame00Block4276 else rawFrame00Block4277) else (if b < 23 then rawFrame00Block4278 else rawFrame00Block4279))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block4280 else rawFrame00Block4281) else (if b < 27 then rawFrame00Block4282 else rawFrame00Block4283)) else (if b < 30 then (if b < 29 then rawFrame00Block4284 else rawFrame00Block4285) else (if b < 31 then rawFrame00Block4286 else rawFrame00Block4287))))) else #[]
def rawPart00133Previous : Array RawChoiceRecord := rawFrame00Block4255

end TanukiP62.RawSyndromeCover.CertificateData
