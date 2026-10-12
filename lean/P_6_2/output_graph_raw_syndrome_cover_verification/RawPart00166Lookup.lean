import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part166
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part165
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00166Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block5312 else rawFrame00Block5313) else (if b < 3 then rawFrame00Block5314 else rawFrame00Block5315)) else (if b < 6 then (if b < 5 then rawFrame00Block5316 else rawFrame00Block5317) else (if b < 7 then rawFrame00Block5318 else rawFrame00Block5319))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block5320 else rawFrame00Block5321) else (if b < 11 then rawFrame00Block5322 else rawFrame00Block5323)) else (if b < 14 then (if b < 13 then rawFrame00Block5324 else rawFrame00Block5325) else (if b < 15 then rawFrame00Block5326 else rawFrame00Block5327)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block5328 else rawFrame00Block5329) else (if b < 19 then rawFrame00Block5330 else rawFrame00Block5331)) else (if b < 22 then (if b < 21 then rawFrame00Block5332 else rawFrame00Block5333) else (if b < 23 then rawFrame00Block5334 else rawFrame00Block5335))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block5336 else rawFrame00Block5337) else (if b < 27 then rawFrame00Block5338 else rawFrame00Block5339)) else (if b < 30 then (if b < 29 then rawFrame00Block5340 else rawFrame00Block5341) else (if b < 31 then rawFrame00Block5342 else rawFrame00Block5343))))) else #[]
def rawPart00166Previous : Array RawChoiceRecord := rawFrame00Block5311

end TanukiP62.RawSyndromeCover.CertificateData
