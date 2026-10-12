import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part042
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part041
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01042Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block1344 else rawFrame01Block1345) else (if b < 3 then rawFrame01Block1346 else rawFrame01Block1347)) else (if b < 6 then (if b < 5 then rawFrame01Block1348 else rawFrame01Block1349) else (if b < 7 then rawFrame01Block1350 else rawFrame01Block1351))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block1352 else rawFrame01Block1353) else (if b < 11 then rawFrame01Block1354 else rawFrame01Block1355)) else (if b < 14 then (if b < 13 then rawFrame01Block1356 else rawFrame01Block1357) else (if b < 15 then rawFrame01Block1358 else rawFrame01Block1359)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block1360 else rawFrame01Block1361) else (if b < 19 then rawFrame01Block1362 else rawFrame01Block1363)) else (if b < 22 then (if b < 21 then rawFrame01Block1364 else rawFrame01Block1365) else (if b < 23 then rawFrame01Block1366 else rawFrame01Block1367))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block1368 else rawFrame01Block1369) else (if b < 27 then rawFrame01Block1370 else rawFrame01Block1371)) else (if b < 30 then (if b < 29 then rawFrame01Block1372 else rawFrame01Block1373) else (if b < 31 then rawFrame01Block1374 else rawFrame01Block1375))))) else #[]
def rawPart01042Previous : Array RawChoiceRecord := rawFrame01Block1343

end TanukiP62.RawSyndromeCover.CertificateData
