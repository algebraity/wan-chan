import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part147
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part146
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00147Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block4704 else rawFrame00Block4705) else (if b < 3 then rawFrame00Block4706 else rawFrame00Block4707)) else (if b < 6 then (if b < 5 then rawFrame00Block4708 else rawFrame00Block4709) else (if b < 7 then rawFrame00Block4710 else rawFrame00Block4711))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block4712 else rawFrame00Block4713) else (if b < 11 then rawFrame00Block4714 else rawFrame00Block4715)) else (if b < 14 then (if b < 13 then rawFrame00Block4716 else rawFrame00Block4717) else (if b < 15 then rawFrame00Block4718 else rawFrame00Block4719)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block4720 else rawFrame00Block4721) else (if b < 19 then rawFrame00Block4722 else rawFrame00Block4723)) else (if b < 22 then (if b < 21 then rawFrame00Block4724 else rawFrame00Block4725) else (if b < 23 then rawFrame00Block4726 else rawFrame00Block4727))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block4728 else rawFrame00Block4729) else (if b < 27 then rawFrame00Block4730 else rawFrame00Block4731)) else (if b < 30 then (if b < 29 then rawFrame00Block4732 else rawFrame00Block4733) else (if b < 31 then rawFrame00Block4734 else rawFrame00Block4735))))) else #[]
def rawPart00147Previous : Array RawChoiceRecord := rawFrame00Block4703

end TanukiP62.RawSyndromeCover.CertificateData
