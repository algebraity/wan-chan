import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part008
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part007
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01008Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block0256 else rawFrame01Block0257) else (if b < 3 then rawFrame01Block0258 else rawFrame01Block0259)) else (if b < 6 then (if b < 5 then rawFrame01Block0260 else rawFrame01Block0261) else (if b < 7 then rawFrame01Block0262 else rawFrame01Block0263))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block0264 else rawFrame01Block0265) else (if b < 11 then rawFrame01Block0266 else rawFrame01Block0267)) else (if b < 14 then (if b < 13 then rawFrame01Block0268 else rawFrame01Block0269) else (if b < 15 then rawFrame01Block0270 else rawFrame01Block0271)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block0272 else rawFrame01Block0273) else (if b < 19 then rawFrame01Block0274 else rawFrame01Block0275)) else (if b < 22 then (if b < 21 then rawFrame01Block0276 else rawFrame01Block0277) else (if b < 23 then rawFrame01Block0278 else rawFrame01Block0279))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block0280 else rawFrame01Block0281) else (if b < 27 then rawFrame01Block0282 else rawFrame01Block0283)) else (if b < 30 then (if b < 29 then rawFrame01Block0284 else rawFrame01Block0285) else (if b < 31 then rawFrame01Block0286 else rawFrame01Block0287))))) else #[]
def rawPart01008Previous : Array RawChoiceRecord := rawFrame01Block0255

end TanukiP62.RawSyndromeCover.CertificateData
