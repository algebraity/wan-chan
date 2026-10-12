import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part013
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part012
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01013Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block0416 else rawFrame01Block0417) else (if b < 3 then rawFrame01Block0418 else rawFrame01Block0419)) else (if b < 6 then (if b < 5 then rawFrame01Block0420 else rawFrame01Block0421) else (if b < 7 then rawFrame01Block0422 else rawFrame01Block0423))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block0424 else rawFrame01Block0425) else (if b < 11 then rawFrame01Block0426 else rawFrame01Block0427)) else (if b < 14 then (if b < 13 then rawFrame01Block0428 else rawFrame01Block0429) else (if b < 15 then rawFrame01Block0430 else rawFrame01Block0431)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block0432 else rawFrame01Block0433) else (if b < 19 then rawFrame01Block0434 else rawFrame01Block0435)) else (if b < 22 then (if b < 21 then rawFrame01Block0436 else rawFrame01Block0437) else (if b < 23 then rawFrame01Block0438 else rawFrame01Block0439))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block0440 else rawFrame01Block0441) else (if b < 27 then rawFrame01Block0442 else rawFrame01Block0443)) else (if b < 30 then (if b < 29 then rawFrame01Block0444 else rawFrame01Block0445) else (if b < 31 then rawFrame01Block0446 else rawFrame01Block0447))))) else #[]
def rawPart01013Previous : Array RawChoiceRecord := rawFrame01Block0415

end TanukiP62.RawSyndromeCover.CertificateData
