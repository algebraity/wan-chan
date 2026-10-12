import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part015
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part014
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart02015Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame02Block0480 else rawFrame02Block0481) else (if b < 3 then rawFrame02Block0482 else rawFrame02Block0483)) else (if b < 6 then (if b < 5 then rawFrame02Block0484 else rawFrame02Block0485) else (if b < 7 then rawFrame02Block0486 else rawFrame02Block0487))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame02Block0488 else rawFrame02Block0489) else (if b < 11 then rawFrame02Block0490 else rawFrame02Block0491)) else (if b < 14 then (if b < 13 then rawFrame02Block0492 else rawFrame02Block0493) else (if b < 15 then rawFrame02Block0494 else rawFrame02Block0495)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame02Block0496 else rawFrame02Block0497) else (if b < 19 then rawFrame02Block0498 else rawFrame02Block0499)) else (if b < 22 then (if b < 21 then rawFrame02Block0500 else rawFrame02Block0501) else (if b < 23 then rawFrame02Block0502 else rawFrame02Block0503))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame02Block0504 else rawFrame02Block0505) else (if b < 27 then rawFrame02Block0506 else rawFrame02Block0507)) else (if b < 30 then (if b < 29 then rawFrame02Block0508 else rawFrame02Block0509) else (if b < 31 then rawFrame02Block0510 else rawFrame02Block0511))))) else #[]
def rawPart02015Previous : Array RawChoiceRecord := rawFrame02Block0479

end TanukiP62.RawSyndromeCover.CertificateData
