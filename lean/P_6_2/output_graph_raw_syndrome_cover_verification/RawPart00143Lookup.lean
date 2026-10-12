import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part143
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part142
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00143Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block4576 else rawFrame00Block4577) else (if b < 3 then rawFrame00Block4578 else rawFrame00Block4579)) else (if b < 6 then (if b < 5 then rawFrame00Block4580 else rawFrame00Block4581) else (if b < 7 then rawFrame00Block4582 else rawFrame00Block4583))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block4584 else rawFrame00Block4585) else (if b < 11 then rawFrame00Block4586 else rawFrame00Block4587)) else (if b < 14 then (if b < 13 then rawFrame00Block4588 else rawFrame00Block4589) else (if b < 15 then rawFrame00Block4590 else rawFrame00Block4591)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block4592 else rawFrame00Block4593) else (if b < 19 then rawFrame00Block4594 else rawFrame00Block4595)) else (if b < 22 then (if b < 21 then rawFrame00Block4596 else rawFrame00Block4597) else (if b < 23 then rawFrame00Block4598 else rawFrame00Block4599))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block4600 else rawFrame00Block4601) else (if b < 27 then rawFrame00Block4602 else rawFrame00Block4603)) else (if b < 30 then (if b < 29 then rawFrame00Block4604 else rawFrame00Block4605) else (if b < 31 then rawFrame00Block4606 else rawFrame00Block4607))))) else #[]
def rawPart00143Previous : Array RawChoiceRecord := rawFrame00Block4575

end TanukiP62.RawSyndromeCover.CertificateData
