import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part013
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part012
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart09013Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame09Block0416 else rawFrame09Block0417) else (if b < 3 then rawFrame09Block0418 else rawFrame09Block0419)) else (if b < 6 then (if b < 5 then rawFrame09Block0420 else rawFrame09Block0421) else (if b < 7 then rawFrame09Block0422 else rawFrame09Block0423))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame09Block0424 else rawFrame09Block0425) else (if b < 11 then rawFrame09Block0426 else rawFrame09Block0427)) else (if b < 14 then (if b < 13 then rawFrame09Block0428 else rawFrame09Block0429) else (if b < 15 then rawFrame09Block0430 else rawFrame09Block0431)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame09Block0432 else rawFrame09Block0433) else (if b < 19 then rawFrame09Block0434 else rawFrame09Block0435)) else (if b < 22 then (if b < 21 then rawFrame09Block0436 else rawFrame09Block0437) else (if b < 23 then rawFrame09Block0438 else rawFrame09Block0439))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame09Block0440 else rawFrame09Block0441) else (if b < 27 then rawFrame09Block0442 else rawFrame09Block0443)) else (if b < 30 then (if b < 29 then rawFrame09Block0444 else rawFrame09Block0445) else (if b < 31 then rawFrame09Block0446 else rawFrame09Block0447))))) else #[]
def rawPart09013Previous : Array RawChoiceRecord := rawFrame09Block0415

end TanukiP62.RawSyndromeCover.CertificateData
