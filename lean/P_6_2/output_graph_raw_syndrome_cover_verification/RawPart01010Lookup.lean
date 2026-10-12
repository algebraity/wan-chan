import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part010
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part009
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01010Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block0320 else rawFrame01Block0321) else (if b < 3 then rawFrame01Block0322 else rawFrame01Block0323)) else (if b < 6 then (if b < 5 then rawFrame01Block0324 else rawFrame01Block0325) else (if b < 7 then rawFrame01Block0326 else rawFrame01Block0327))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block0328 else rawFrame01Block0329) else (if b < 11 then rawFrame01Block0330 else rawFrame01Block0331)) else (if b < 14 then (if b < 13 then rawFrame01Block0332 else rawFrame01Block0333) else (if b < 15 then rawFrame01Block0334 else rawFrame01Block0335)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block0336 else rawFrame01Block0337) else (if b < 19 then rawFrame01Block0338 else rawFrame01Block0339)) else (if b < 22 then (if b < 21 then rawFrame01Block0340 else rawFrame01Block0341) else (if b < 23 then rawFrame01Block0342 else rawFrame01Block0343))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block0344 else rawFrame01Block0345) else (if b < 27 then rawFrame01Block0346 else rawFrame01Block0347)) else (if b < 30 then (if b < 29 then rawFrame01Block0348 else rawFrame01Block0349) else (if b < 31 then rawFrame01Block0350 else rawFrame01Block0351))))) else #[]
def rawPart01010Previous : Array RawChoiceRecord := rawFrame01Block0319

end TanukiP62.RawSyndromeCover.CertificateData
