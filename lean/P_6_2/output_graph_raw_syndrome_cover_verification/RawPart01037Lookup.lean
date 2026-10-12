import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part037
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part036
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01037Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block1184 else rawFrame01Block1185) else (if b < 3 then rawFrame01Block1186 else rawFrame01Block1187)) else (if b < 6 then (if b < 5 then rawFrame01Block1188 else rawFrame01Block1189) else (if b < 7 then rawFrame01Block1190 else rawFrame01Block1191))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block1192 else rawFrame01Block1193) else (if b < 11 then rawFrame01Block1194 else rawFrame01Block1195)) else (if b < 14 then (if b < 13 then rawFrame01Block1196 else rawFrame01Block1197) else (if b < 15 then rawFrame01Block1198 else rawFrame01Block1199)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block1200 else rawFrame01Block1201) else (if b < 19 then rawFrame01Block1202 else rawFrame01Block1203)) else (if b < 22 then (if b < 21 then rawFrame01Block1204 else rawFrame01Block1205) else (if b < 23 then rawFrame01Block1206 else rawFrame01Block1207))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block1208 else rawFrame01Block1209) else (if b < 27 then rawFrame01Block1210 else rawFrame01Block1211)) else (if b < 30 then (if b < 29 then rawFrame01Block1212 else rawFrame01Block1213) else (if b < 31 then rawFrame01Block1214 else rawFrame01Block1215))))) else #[]
def rawPart01037Previous : Array RawChoiceRecord := rawFrame01Block1183

end TanukiP62.RawSyndromeCover.CertificateData
