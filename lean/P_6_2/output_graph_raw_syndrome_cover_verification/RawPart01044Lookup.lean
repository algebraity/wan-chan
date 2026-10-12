import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part044
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part043
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01044Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block1408 else rawFrame01Block1409) else (if b < 3 then rawFrame01Block1410 else rawFrame01Block1411)) else (if b < 6 then (if b < 5 then rawFrame01Block1412 else rawFrame01Block1413) else (if b < 7 then rawFrame01Block1414 else rawFrame01Block1415))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block1416 else rawFrame01Block1417) else (if b < 11 then rawFrame01Block1418 else rawFrame01Block1419)) else (if b < 14 then (if b < 13 then rawFrame01Block1420 else rawFrame01Block1421) else (if b < 15 then rawFrame01Block1422 else rawFrame01Block1423)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block1424 else rawFrame01Block1425) else (if b < 19 then rawFrame01Block1426 else rawFrame01Block1427)) else (if b < 22 then (if b < 21 then rawFrame01Block1428 else rawFrame01Block1429) else (if b < 23 then rawFrame01Block1430 else rawFrame01Block1431))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block1432 else rawFrame01Block1433) else (if b < 27 then rawFrame01Block1434 else rawFrame01Block1435)) else (if b < 30 then (if b < 29 then rawFrame01Block1436 else rawFrame01Block1437) else (if b < 31 then rawFrame01Block1438 else rawFrame01Block1439))))) else #[]
def rawPart01044Previous : Array RawChoiceRecord := rawFrame01Block1407

end TanukiP62.RawSyndromeCover.CertificateData
