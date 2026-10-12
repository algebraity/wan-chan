import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part151
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part150
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00151Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block4832 else rawFrame00Block4833) else (if b < 3 then rawFrame00Block4834 else rawFrame00Block4835)) else (if b < 6 then (if b < 5 then rawFrame00Block4836 else rawFrame00Block4837) else (if b < 7 then rawFrame00Block4838 else rawFrame00Block4839))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block4840 else rawFrame00Block4841) else (if b < 11 then rawFrame00Block4842 else rawFrame00Block4843)) else (if b < 14 then (if b < 13 then rawFrame00Block4844 else rawFrame00Block4845) else (if b < 15 then rawFrame00Block4846 else rawFrame00Block4847)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block4848 else rawFrame00Block4849) else (if b < 19 then rawFrame00Block4850 else rawFrame00Block4851)) else (if b < 22 then (if b < 21 then rawFrame00Block4852 else rawFrame00Block4853) else (if b < 23 then rawFrame00Block4854 else rawFrame00Block4855))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block4856 else rawFrame00Block4857) else (if b < 27 then rawFrame00Block4858 else rawFrame00Block4859)) else (if b < 30 then (if b < 29 then rawFrame00Block4860 else rawFrame00Block4861) else (if b < 31 then rawFrame00Block4862 else rawFrame00Block4863))))) else #[]
def rawPart00151Previous : Array RawChoiceRecord := rawFrame00Block4831

end TanukiP62.RawSyndromeCover.CertificateData
