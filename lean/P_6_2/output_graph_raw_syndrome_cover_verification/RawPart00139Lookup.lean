import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part139
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part138
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00139Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block4448 else rawFrame00Block4449) else (if b < 3 then rawFrame00Block4450 else rawFrame00Block4451)) else (if b < 6 then (if b < 5 then rawFrame00Block4452 else rawFrame00Block4453) else (if b < 7 then rawFrame00Block4454 else rawFrame00Block4455))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block4456 else rawFrame00Block4457) else (if b < 11 then rawFrame00Block4458 else rawFrame00Block4459)) else (if b < 14 then (if b < 13 then rawFrame00Block4460 else rawFrame00Block4461) else (if b < 15 then rawFrame00Block4462 else rawFrame00Block4463)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block4464 else rawFrame00Block4465) else (if b < 19 then rawFrame00Block4466 else rawFrame00Block4467)) else (if b < 22 then (if b < 21 then rawFrame00Block4468 else rawFrame00Block4469) else (if b < 23 then rawFrame00Block4470 else rawFrame00Block4471))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block4472 else rawFrame00Block4473) else (if b < 27 then rawFrame00Block4474 else rawFrame00Block4475)) else (if b < 30 then (if b < 29 then rawFrame00Block4476 else rawFrame00Block4477) else (if b < 31 then rawFrame00Block4478 else rawFrame00Block4479))))) else #[]
def rawPart00139Previous : Array RawChoiceRecord := rawFrame00Block4447

end TanukiP62.RawSyndromeCover.CertificateData
