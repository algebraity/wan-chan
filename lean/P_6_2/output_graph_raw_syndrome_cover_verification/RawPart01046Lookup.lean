import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part046
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part045
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01046Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block1472 else rawFrame01Block1473) else (if b < 3 then rawFrame01Block1474 else rawFrame01Block1475)) else (if b < 6 then (if b < 5 then rawFrame01Block1476 else rawFrame01Block1477) else (if b < 7 then rawFrame01Block1478 else rawFrame01Block1479))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block1480 else rawFrame01Block1481) else (if b < 11 then rawFrame01Block1482 else rawFrame01Block1483)) else (if b < 14 then (if b < 13 then rawFrame01Block1484 else rawFrame01Block1485) else (if b < 15 then rawFrame01Block1486 else rawFrame01Block1487)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block1488 else rawFrame01Block1489) else (if b < 19 then rawFrame01Block1490 else rawFrame01Block1491)) else (if b < 22 then (if b < 21 then rawFrame01Block1492 else rawFrame01Block1493) else (if b < 23 then rawFrame01Block1494 else rawFrame01Block1495))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block1496 else rawFrame01Block1497) else (if b < 27 then rawFrame01Block1498 else rawFrame01Block1499)) else (if b < 30 then (if b < 29 then rawFrame01Block1500 else rawFrame01Block1501) else (if b < 31 then rawFrame01Block1502 else rawFrame01Block1503))))) else #[]
def rawPart01046Previous : Array RawChoiceRecord := rawFrame01Block1471

end TanukiP62.RawSyndromeCover.CertificateData
