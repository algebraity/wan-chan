import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part041
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part040
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01041Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block1312 else rawFrame01Block1313) else (if b < 3 then rawFrame01Block1314 else rawFrame01Block1315)) else (if b < 6 then (if b < 5 then rawFrame01Block1316 else rawFrame01Block1317) else (if b < 7 then rawFrame01Block1318 else rawFrame01Block1319))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block1320 else rawFrame01Block1321) else (if b < 11 then rawFrame01Block1322 else rawFrame01Block1323)) else (if b < 14 then (if b < 13 then rawFrame01Block1324 else rawFrame01Block1325) else (if b < 15 then rawFrame01Block1326 else rawFrame01Block1327)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block1328 else rawFrame01Block1329) else (if b < 19 then rawFrame01Block1330 else rawFrame01Block1331)) else (if b < 22 then (if b < 21 then rawFrame01Block1332 else rawFrame01Block1333) else (if b < 23 then rawFrame01Block1334 else rawFrame01Block1335))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block1336 else rawFrame01Block1337) else (if b < 27 then rawFrame01Block1338 else rawFrame01Block1339)) else (if b < 30 then (if b < 29 then rawFrame01Block1340 else rawFrame01Block1341) else (if b < 31 then rawFrame01Block1342 else rawFrame01Block1343))))) else #[]
def rawPart01041Previous : Array RawChoiceRecord := rawFrame01Block1311

end TanukiP62.RawSyndromeCover.CertificateData
