import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part012
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part011
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart09012Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame09Block0384 else rawFrame09Block0385) else (if b < 3 then rawFrame09Block0386 else rawFrame09Block0387)) else (if b < 6 then (if b < 5 then rawFrame09Block0388 else rawFrame09Block0389) else (if b < 7 then rawFrame09Block0390 else rawFrame09Block0391))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame09Block0392 else rawFrame09Block0393) else (if b < 11 then rawFrame09Block0394 else rawFrame09Block0395)) else (if b < 14 then (if b < 13 then rawFrame09Block0396 else rawFrame09Block0397) else (if b < 15 then rawFrame09Block0398 else rawFrame09Block0399)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame09Block0400 else rawFrame09Block0401) else (if b < 19 then rawFrame09Block0402 else rawFrame09Block0403)) else (if b < 22 then (if b < 21 then rawFrame09Block0404 else rawFrame09Block0405) else (if b < 23 then rawFrame09Block0406 else rawFrame09Block0407))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame09Block0408 else rawFrame09Block0409) else (if b < 27 then rawFrame09Block0410 else rawFrame09Block0411)) else (if b < 30 then (if b < 29 then rawFrame09Block0412 else rawFrame09Block0413) else (if b < 31 then rawFrame09Block0414 else rawFrame09Block0415))))) else #[]
def rawPart09012Previous : Array RawChoiceRecord := rawFrame09Block0383

end TanukiP62.RawSyndromeCover.CertificateData
