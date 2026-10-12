import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part041
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part040
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00041Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block1312 else rawFrame00Block1313) else (if b < 3 then rawFrame00Block1314 else rawFrame00Block1315)) else (if b < 6 then (if b < 5 then rawFrame00Block1316 else rawFrame00Block1317) else (if b < 7 then rawFrame00Block1318 else rawFrame00Block1319))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block1320 else rawFrame00Block1321) else (if b < 11 then rawFrame00Block1322 else rawFrame00Block1323)) else (if b < 14 then (if b < 13 then rawFrame00Block1324 else rawFrame00Block1325) else (if b < 15 then rawFrame00Block1326 else rawFrame00Block1327)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block1328 else rawFrame00Block1329) else (if b < 19 then rawFrame00Block1330 else rawFrame00Block1331)) else (if b < 22 then (if b < 21 then rawFrame00Block1332 else rawFrame00Block1333) else (if b < 23 then rawFrame00Block1334 else rawFrame00Block1335))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block1336 else rawFrame00Block1337) else (if b < 27 then rawFrame00Block1338 else rawFrame00Block1339)) else (if b < 30 then (if b < 29 then rawFrame00Block1340 else rawFrame00Block1341) else (if b < 31 then rawFrame00Block1342 else rawFrame00Block1343))))) else #[]
def rawPart00041Previous : Array RawChoiceRecord := rawFrame00Block1311

end TanukiP62.RawSyndromeCover.CertificateData
