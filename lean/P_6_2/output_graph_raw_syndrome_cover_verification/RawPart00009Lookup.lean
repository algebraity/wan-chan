import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part009
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part008
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00009Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block0288 else rawFrame00Block0289) else (if b < 3 then rawFrame00Block0290 else rawFrame00Block0291)) else (if b < 6 then (if b < 5 then rawFrame00Block0292 else rawFrame00Block0293) else (if b < 7 then rawFrame00Block0294 else rawFrame00Block0295))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block0296 else rawFrame00Block0297) else (if b < 11 then rawFrame00Block0298 else rawFrame00Block0299)) else (if b < 14 then (if b < 13 then rawFrame00Block0300 else rawFrame00Block0301) else (if b < 15 then rawFrame00Block0302 else rawFrame00Block0303)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block0304 else rawFrame00Block0305) else (if b < 19 then rawFrame00Block0306 else rawFrame00Block0307)) else (if b < 22 then (if b < 21 then rawFrame00Block0308 else rawFrame00Block0309) else (if b < 23 then rawFrame00Block0310 else rawFrame00Block0311))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block0312 else rawFrame00Block0313) else (if b < 27 then rawFrame00Block0314 else rawFrame00Block0315)) else (if b < 30 then (if b < 29 then rawFrame00Block0316 else rawFrame00Block0317) else (if b < 31 then rawFrame00Block0318 else rawFrame00Block0319))))) else #[]
def rawPart00009Previous : Array RawChoiceRecord := rawFrame00Block0287

end TanukiP62.RawSyndromeCover.CertificateData
