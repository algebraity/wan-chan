import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part015
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part014
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00015Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block0480 else rawFrame00Block0481) else (if b < 3 then rawFrame00Block0482 else rawFrame00Block0483)) else (if b < 6 then (if b < 5 then rawFrame00Block0484 else rawFrame00Block0485) else (if b < 7 then rawFrame00Block0486 else rawFrame00Block0487))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block0488 else rawFrame00Block0489) else (if b < 11 then rawFrame00Block0490 else rawFrame00Block0491)) else (if b < 14 then (if b < 13 then rawFrame00Block0492 else rawFrame00Block0493) else (if b < 15 then rawFrame00Block0494 else rawFrame00Block0495)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block0496 else rawFrame00Block0497) else (if b < 19 then rawFrame00Block0498 else rawFrame00Block0499)) else (if b < 22 then (if b < 21 then rawFrame00Block0500 else rawFrame00Block0501) else (if b < 23 then rawFrame00Block0502 else rawFrame00Block0503))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block0504 else rawFrame00Block0505) else (if b < 27 then rawFrame00Block0506 else rawFrame00Block0507)) else (if b < 30 then (if b < 29 then rawFrame00Block0508 else rawFrame00Block0509) else (if b < 31 then rawFrame00Block0510 else rawFrame00Block0511))))) else #[]
def rawPart00015Previous : Array RawChoiceRecord := rawFrame00Block0479

end TanukiP62.RawSyndromeCover.CertificateData
