import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part140
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part139
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00140Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block4480 else rawFrame00Block4481) else (if b < 3 then rawFrame00Block4482 else rawFrame00Block4483)) else (if b < 6 then (if b < 5 then rawFrame00Block4484 else rawFrame00Block4485) else (if b < 7 then rawFrame00Block4486 else rawFrame00Block4487))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block4488 else rawFrame00Block4489) else (if b < 11 then rawFrame00Block4490 else rawFrame00Block4491)) else (if b < 14 then (if b < 13 then rawFrame00Block4492 else rawFrame00Block4493) else (if b < 15 then rawFrame00Block4494 else rawFrame00Block4495)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block4496 else rawFrame00Block4497) else (if b < 19 then rawFrame00Block4498 else rawFrame00Block4499)) else (if b < 22 then (if b < 21 then rawFrame00Block4500 else rawFrame00Block4501) else (if b < 23 then rawFrame00Block4502 else rawFrame00Block4503))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block4504 else rawFrame00Block4505) else (if b < 27 then rawFrame00Block4506 else rawFrame00Block4507)) else (if b < 30 then (if b < 29 then rawFrame00Block4508 else rawFrame00Block4509) else (if b < 31 then rawFrame00Block4510 else rawFrame00Block4511))))) else #[]
def rawPart00140Previous : Array RawChoiceRecord := rawFrame00Block4479

end TanukiP62.RawSyndromeCover.CertificateData
