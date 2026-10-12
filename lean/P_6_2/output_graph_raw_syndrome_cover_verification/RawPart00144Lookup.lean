import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part144
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part143
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00144Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block4608 else rawFrame00Block4609) else (if b < 3 then rawFrame00Block4610 else rawFrame00Block4611)) else (if b < 6 then (if b < 5 then rawFrame00Block4612 else rawFrame00Block4613) else (if b < 7 then rawFrame00Block4614 else rawFrame00Block4615))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block4616 else rawFrame00Block4617) else (if b < 11 then rawFrame00Block4618 else rawFrame00Block4619)) else (if b < 14 then (if b < 13 then rawFrame00Block4620 else rawFrame00Block4621) else (if b < 15 then rawFrame00Block4622 else rawFrame00Block4623)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block4624 else rawFrame00Block4625) else (if b < 19 then rawFrame00Block4626 else rawFrame00Block4627)) else (if b < 22 then (if b < 21 then rawFrame00Block4628 else rawFrame00Block4629) else (if b < 23 then rawFrame00Block4630 else rawFrame00Block4631))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block4632 else rawFrame00Block4633) else (if b < 27 then rawFrame00Block4634 else rawFrame00Block4635)) else (if b < 30 then (if b < 29 then rawFrame00Block4636 else rawFrame00Block4637) else (if b < 31 then rawFrame00Block4638 else rawFrame00Block4639))))) else #[]
def rawPart00144Previous : Array RawChoiceRecord := rawFrame00Block4607

end TanukiP62.RawSyndromeCover.CertificateData
