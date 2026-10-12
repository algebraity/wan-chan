import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part012
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part011
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01012Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block0384 else rawFrame01Block0385) else (if b < 3 then rawFrame01Block0386 else rawFrame01Block0387)) else (if b < 6 then (if b < 5 then rawFrame01Block0388 else rawFrame01Block0389) else (if b < 7 then rawFrame01Block0390 else rawFrame01Block0391))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block0392 else rawFrame01Block0393) else (if b < 11 then rawFrame01Block0394 else rawFrame01Block0395)) else (if b < 14 then (if b < 13 then rawFrame01Block0396 else rawFrame01Block0397) else (if b < 15 then rawFrame01Block0398 else rawFrame01Block0399)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block0400 else rawFrame01Block0401) else (if b < 19 then rawFrame01Block0402 else rawFrame01Block0403)) else (if b < 22 then (if b < 21 then rawFrame01Block0404 else rawFrame01Block0405) else (if b < 23 then rawFrame01Block0406 else rawFrame01Block0407))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block0408 else rawFrame01Block0409) else (if b < 27 then rawFrame01Block0410 else rawFrame01Block0411)) else (if b < 30 then (if b < 29 then rawFrame01Block0412 else rawFrame01Block0413) else (if b < 31 then rawFrame01Block0414 else rawFrame01Block0415))))) else #[]
def rawPart01012Previous : Array RawChoiceRecord := rawFrame01Block0383

end TanukiP62.RawSyndromeCover.CertificateData
