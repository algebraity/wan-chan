import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part009
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part008
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01009Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block0288 else rawFrame01Block0289) else (if b < 3 then rawFrame01Block0290 else rawFrame01Block0291)) else (if b < 6 then (if b < 5 then rawFrame01Block0292 else rawFrame01Block0293) else (if b < 7 then rawFrame01Block0294 else rawFrame01Block0295))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block0296 else rawFrame01Block0297) else (if b < 11 then rawFrame01Block0298 else rawFrame01Block0299)) else (if b < 14 then (if b < 13 then rawFrame01Block0300 else rawFrame01Block0301) else (if b < 15 then rawFrame01Block0302 else rawFrame01Block0303)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block0304 else rawFrame01Block0305) else (if b < 19 then rawFrame01Block0306 else rawFrame01Block0307)) else (if b < 22 then (if b < 21 then rawFrame01Block0308 else rawFrame01Block0309) else (if b < 23 then rawFrame01Block0310 else rawFrame01Block0311))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block0312 else rawFrame01Block0313) else (if b < 27 then rawFrame01Block0314 else rawFrame01Block0315)) else (if b < 30 then (if b < 29 then rawFrame01Block0316 else rawFrame01Block0317) else (if b < 31 then rawFrame01Block0318 else rawFrame01Block0319))))) else #[]
def rawPart01009Previous : Array RawChoiceRecord := rawFrame01Block0287

end TanukiP62.RawSyndromeCover.CertificateData
