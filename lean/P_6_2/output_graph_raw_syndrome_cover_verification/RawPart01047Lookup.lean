import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part047
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part046
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01047Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block1504 else rawFrame01Block1505) else (if b < 3 then rawFrame01Block1506 else rawFrame01Block1507)) else (if b < 6 then (if b < 5 then rawFrame01Block1508 else rawFrame01Block1509) else (if b < 7 then rawFrame01Block1510 else rawFrame01Block1511))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block1512 else rawFrame01Block1513) else (if b < 11 then rawFrame01Block1514 else rawFrame01Block1515)) else (if b < 14 then (if b < 13 then rawFrame01Block1516 else rawFrame01Block1517) else (if b < 15 then rawFrame01Block1518 else rawFrame01Block1519)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block1520 else rawFrame01Block1521) else (if b < 19 then rawFrame01Block1522 else rawFrame01Block1523)) else (if b < 22 then (if b < 21 then rawFrame01Block1524 else rawFrame01Block1525) else (if b < 23 then rawFrame01Block1526 else rawFrame01Block1527))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block1528 else rawFrame01Block1529) else (if b < 27 then rawFrame01Block1530 else rawFrame01Block1531)) else (if b < 30 then (if b < 29 then rawFrame01Block1532 else rawFrame01Block1533) else (if b < 31 then rawFrame01Block1534 else rawFrame01Block1535))))) else #[]
def rawPart01047Previous : Array RawChoiceRecord := rawFrame01Block1503

end TanukiP62.RawSyndromeCover.CertificateData
