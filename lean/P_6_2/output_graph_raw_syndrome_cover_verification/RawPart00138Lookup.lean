import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part138
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part137
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00138Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block4416 else rawFrame00Block4417) else (if b < 3 then rawFrame00Block4418 else rawFrame00Block4419)) else (if b < 6 then (if b < 5 then rawFrame00Block4420 else rawFrame00Block4421) else (if b < 7 then rawFrame00Block4422 else rawFrame00Block4423))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block4424 else rawFrame00Block4425) else (if b < 11 then rawFrame00Block4426 else rawFrame00Block4427)) else (if b < 14 then (if b < 13 then rawFrame00Block4428 else rawFrame00Block4429) else (if b < 15 then rawFrame00Block4430 else rawFrame00Block4431)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block4432 else rawFrame00Block4433) else (if b < 19 then rawFrame00Block4434 else rawFrame00Block4435)) else (if b < 22 then (if b < 21 then rawFrame00Block4436 else rawFrame00Block4437) else (if b < 23 then rawFrame00Block4438 else rawFrame00Block4439))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block4440 else rawFrame00Block4441) else (if b < 27 then rawFrame00Block4442 else rawFrame00Block4443)) else (if b < 30 then (if b < 29 then rawFrame00Block4444 else rawFrame00Block4445) else (if b < 31 then rawFrame00Block4446 else rawFrame00Block4447))))) else #[]
def rawPart00138Previous : Array RawChoiceRecord := rawFrame00Block4415

end TanukiP62.RawSyndromeCover.CertificateData
