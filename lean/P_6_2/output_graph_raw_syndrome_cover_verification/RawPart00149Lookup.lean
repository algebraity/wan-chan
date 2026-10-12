import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part149
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part148
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00149Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block4768 else rawFrame00Block4769) else (if b < 3 then rawFrame00Block4770 else rawFrame00Block4771)) else (if b < 6 then (if b < 5 then rawFrame00Block4772 else rawFrame00Block4773) else (if b < 7 then rawFrame00Block4774 else rawFrame00Block4775))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block4776 else rawFrame00Block4777) else (if b < 11 then rawFrame00Block4778 else rawFrame00Block4779)) else (if b < 14 then (if b < 13 then rawFrame00Block4780 else rawFrame00Block4781) else (if b < 15 then rawFrame00Block4782 else rawFrame00Block4783)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block4784 else rawFrame00Block4785) else (if b < 19 then rawFrame00Block4786 else rawFrame00Block4787)) else (if b < 22 then (if b < 21 then rawFrame00Block4788 else rawFrame00Block4789) else (if b < 23 then rawFrame00Block4790 else rawFrame00Block4791))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block4792 else rawFrame00Block4793) else (if b < 27 then rawFrame00Block4794 else rawFrame00Block4795)) else (if b < 30 then (if b < 29 then rawFrame00Block4796 else rawFrame00Block4797) else (if b < 31 then rawFrame00Block4798 else rawFrame00Block4799))))) else #[]
def rawPart00149Previous : Array RawChoiceRecord := rawFrame00Block4767

end TanukiP62.RawSyndromeCover.CertificateData
