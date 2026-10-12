import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part044
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part043
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00044Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block1408 else rawFrame00Block1409) else (if b < 3 then rawFrame00Block1410 else rawFrame00Block1411)) else (if b < 6 then (if b < 5 then rawFrame00Block1412 else rawFrame00Block1413) else (if b < 7 then rawFrame00Block1414 else rawFrame00Block1415))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block1416 else rawFrame00Block1417) else (if b < 11 then rawFrame00Block1418 else rawFrame00Block1419)) else (if b < 14 then (if b < 13 then rawFrame00Block1420 else rawFrame00Block1421) else (if b < 15 then rawFrame00Block1422 else rawFrame00Block1423)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block1424 else rawFrame00Block1425) else (if b < 19 then rawFrame00Block1426 else rawFrame00Block1427)) else (if b < 22 then (if b < 21 then rawFrame00Block1428 else rawFrame00Block1429) else (if b < 23 then rawFrame00Block1430 else rawFrame00Block1431))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block1432 else rawFrame00Block1433) else (if b < 27 then rawFrame00Block1434 else rawFrame00Block1435)) else (if b < 30 then (if b < 29 then rawFrame00Block1436 else rawFrame00Block1437) else (if b < 31 then rawFrame00Block1438 else rawFrame00Block1439))))) else #[]
def rawPart00044Previous : Array RawChoiceRecord := rawFrame00Block1407

end TanukiP62.RawSyndromeCover.CertificateData
