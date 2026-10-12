import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part012
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part011
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00012Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block0384 else rawFrame00Block0385) else (if b < 3 then rawFrame00Block0386 else rawFrame00Block0387)) else (if b < 6 then (if b < 5 then rawFrame00Block0388 else rawFrame00Block0389) else (if b < 7 then rawFrame00Block0390 else rawFrame00Block0391))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block0392 else rawFrame00Block0393) else (if b < 11 then rawFrame00Block0394 else rawFrame00Block0395)) else (if b < 14 then (if b < 13 then rawFrame00Block0396 else rawFrame00Block0397) else (if b < 15 then rawFrame00Block0398 else rawFrame00Block0399)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block0400 else rawFrame00Block0401) else (if b < 19 then rawFrame00Block0402 else rawFrame00Block0403)) else (if b < 22 then (if b < 21 then rawFrame00Block0404 else rawFrame00Block0405) else (if b < 23 then rawFrame00Block0406 else rawFrame00Block0407))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block0408 else rawFrame00Block0409) else (if b < 27 then rawFrame00Block0410 else rawFrame00Block0411)) else (if b < 30 then (if b < 29 then rawFrame00Block0412 else rawFrame00Block0413) else (if b < 31 then rawFrame00Block0414 else rawFrame00Block0415))))) else #[]
def rawPart00012Previous : Array RawChoiceRecord := rawFrame00Block0383

end TanukiP62.RawSyndromeCover.CertificateData
