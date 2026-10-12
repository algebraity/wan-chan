import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part015
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part014
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart09015Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame09Block0480 else rawFrame09Block0481) else (if b < 3 then rawFrame09Block0482 else rawFrame09Block0483)) else (if b < 6 then (if b < 5 then rawFrame09Block0484 else rawFrame09Block0485) else (if b < 7 then rawFrame09Block0486 else rawFrame09Block0487))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame09Block0488 else rawFrame09Block0489) else (if b < 11 then rawFrame09Block0490 else rawFrame09Block0491)) else (if b < 14 then (if b < 13 then rawFrame09Block0492 else rawFrame09Block0493) else (if b < 15 then rawFrame09Block0494 else rawFrame09Block0495)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame09Block0496 else rawFrame09Block0497) else (if b < 19 then rawFrame09Block0498 else rawFrame09Block0499)) else (if b < 22 then (if b < 21 then rawFrame09Block0500 else rawFrame09Block0501) else (if b < 23 then rawFrame09Block0502 else rawFrame09Block0503))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame09Block0504 else rawFrame09Block0505) else (if b < 27 then rawFrame09Block0506 else rawFrame09Block0507)) else (if b < 30 then (if b < 29 then rawFrame09Block0508 else rawFrame09Block0509) else (if b < 31 then rawFrame09Block0510 else rawFrame09Block0511))))) else #[]
def rawPart09015Previous : Array RawChoiceRecord := rawFrame09Block0479

end TanukiP62.RawSyndromeCover.CertificateData
