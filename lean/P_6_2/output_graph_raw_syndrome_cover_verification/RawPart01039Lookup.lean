import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part039
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part038
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01039Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block1248 else rawFrame01Block1249) else (if b < 3 then rawFrame01Block1250 else rawFrame01Block1251)) else (if b < 6 then (if b < 5 then rawFrame01Block1252 else rawFrame01Block1253) else (if b < 7 then rawFrame01Block1254 else rawFrame01Block1255))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block1256 else rawFrame01Block1257) else (if b < 11 then rawFrame01Block1258 else rawFrame01Block1259)) else (if b < 14 then (if b < 13 then rawFrame01Block1260 else rawFrame01Block1261) else (if b < 15 then rawFrame01Block1262 else rawFrame01Block1263)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block1264 else rawFrame01Block1265) else (if b < 19 then rawFrame01Block1266 else rawFrame01Block1267)) else (if b < 22 then (if b < 21 then rawFrame01Block1268 else rawFrame01Block1269) else (if b < 23 then rawFrame01Block1270 else rawFrame01Block1271))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block1272 else rawFrame01Block1273) else (if b < 27 then rawFrame01Block1274 else rawFrame01Block1275)) else (if b < 30 then (if b < 29 then rawFrame01Block1276 else rawFrame01Block1277) else (if b < 31 then rawFrame01Block1278 else rawFrame01Block1279))))) else #[]
def rawPart01039Previous : Array RawChoiceRecord := rawFrame01Block1247

end TanukiP62.RawSyndromeCover.CertificateData
