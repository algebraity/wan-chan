import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part013
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part012
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart02013Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame02Block0416 else rawFrame02Block0417) else (if b < 3 then rawFrame02Block0418 else rawFrame02Block0419)) else (if b < 6 then (if b < 5 then rawFrame02Block0420 else rawFrame02Block0421) else (if b < 7 then rawFrame02Block0422 else rawFrame02Block0423))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame02Block0424 else rawFrame02Block0425) else (if b < 11 then rawFrame02Block0426 else rawFrame02Block0427)) else (if b < 14 then (if b < 13 then rawFrame02Block0428 else rawFrame02Block0429) else (if b < 15 then rawFrame02Block0430 else rawFrame02Block0431)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame02Block0432 else rawFrame02Block0433) else (if b < 19 then rawFrame02Block0434 else rawFrame02Block0435)) else (if b < 22 then (if b < 21 then rawFrame02Block0436 else rawFrame02Block0437) else (if b < 23 then rawFrame02Block0438 else rawFrame02Block0439))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame02Block0440 else rawFrame02Block0441) else (if b < 27 then rawFrame02Block0442 else rawFrame02Block0443)) else (if b < 30 then (if b < 29 then rawFrame02Block0444 else rawFrame02Block0445) else (if b < 31 then rawFrame02Block0446 else rawFrame02Block0447))))) else #[]
def rawPart02013Previous : Array RawChoiceRecord := rawFrame02Block0415

end TanukiP62.RawSyndromeCover.CertificateData
