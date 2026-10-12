import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part015
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part014
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01015Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block0480 else rawFrame01Block0481) else (if b < 3 then rawFrame01Block0482 else rawFrame01Block0483)) else (if b < 6 then (if b < 5 then rawFrame01Block0484 else rawFrame01Block0485) else (if b < 7 then rawFrame01Block0486 else rawFrame01Block0487))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block0488 else rawFrame01Block0489) else (if b < 11 then rawFrame01Block0490 else rawFrame01Block0491)) else (if b < 14 then (if b < 13 then rawFrame01Block0492 else rawFrame01Block0493) else (if b < 15 then rawFrame01Block0494 else rawFrame01Block0495)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block0496 else rawFrame01Block0497) else (if b < 19 then rawFrame01Block0498 else rawFrame01Block0499)) else (if b < 22 then (if b < 21 then rawFrame01Block0500 else rawFrame01Block0501) else (if b < 23 then rawFrame01Block0502 else rawFrame01Block0503))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block0504 else rawFrame01Block0505) else (if b < 27 then rawFrame01Block0506 else rawFrame01Block0507)) else (if b < 30 then (if b < 29 then rawFrame01Block0508 else rawFrame01Block0509) else (if b < 31 then rawFrame01Block0510 else rawFrame01Block0511))))) else #[]
def rawPart01015Previous : Array RawChoiceRecord := rawFrame01Block0479

end TanukiP62.RawSyndromeCover.CertificateData
