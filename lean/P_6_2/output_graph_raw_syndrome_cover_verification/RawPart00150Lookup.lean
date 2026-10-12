import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part150
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part149
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00150Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block4800 else rawFrame00Block4801) else (if b < 3 then rawFrame00Block4802 else rawFrame00Block4803)) else (if b < 6 then (if b < 5 then rawFrame00Block4804 else rawFrame00Block4805) else (if b < 7 then rawFrame00Block4806 else rawFrame00Block4807))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block4808 else rawFrame00Block4809) else (if b < 11 then rawFrame00Block4810 else rawFrame00Block4811)) else (if b < 14 then (if b < 13 then rawFrame00Block4812 else rawFrame00Block4813) else (if b < 15 then rawFrame00Block4814 else rawFrame00Block4815)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block4816 else rawFrame00Block4817) else (if b < 19 then rawFrame00Block4818 else rawFrame00Block4819)) else (if b < 22 then (if b < 21 then rawFrame00Block4820 else rawFrame00Block4821) else (if b < 23 then rawFrame00Block4822 else rawFrame00Block4823))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block4824 else rawFrame00Block4825) else (if b < 27 then rawFrame00Block4826 else rawFrame00Block4827)) else (if b < 30 then (if b < 29 then rawFrame00Block4828 else rawFrame00Block4829) else (if b < 31 then rawFrame00Block4830 else rawFrame00Block4831))))) else #[]
def rawPart00150Previous : Array RawChoiceRecord := rawFrame00Block4799

end TanukiP62.RawSyndromeCover.CertificateData
