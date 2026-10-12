import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part137
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part136
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00137Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block4384 else rawFrame00Block4385) else (if b < 3 then rawFrame00Block4386 else rawFrame00Block4387)) else (if b < 6 then (if b < 5 then rawFrame00Block4388 else rawFrame00Block4389) else (if b < 7 then rawFrame00Block4390 else rawFrame00Block4391))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block4392 else rawFrame00Block4393) else (if b < 11 then rawFrame00Block4394 else rawFrame00Block4395)) else (if b < 14 then (if b < 13 then rawFrame00Block4396 else rawFrame00Block4397) else (if b < 15 then rawFrame00Block4398 else rawFrame00Block4399)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block4400 else rawFrame00Block4401) else (if b < 19 then rawFrame00Block4402 else rawFrame00Block4403)) else (if b < 22 then (if b < 21 then rawFrame00Block4404 else rawFrame00Block4405) else (if b < 23 then rawFrame00Block4406 else rawFrame00Block4407))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block4408 else rawFrame00Block4409) else (if b < 27 then rawFrame00Block4410 else rawFrame00Block4411)) else (if b < 30 then (if b < 29 then rawFrame00Block4412 else rawFrame00Block4413) else (if b < 31 then rawFrame00Block4414 else rawFrame00Block4415))))) else #[]
def rawPart00137Previous : Array RawChoiceRecord := rawFrame00Block4383

end TanukiP62.RawSyndromeCover.CertificateData
