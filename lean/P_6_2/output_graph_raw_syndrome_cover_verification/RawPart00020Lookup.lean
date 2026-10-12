import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part020
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part019
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00020Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block0640 else rawFrame00Block0641) else (if b < 3 then rawFrame00Block0642 else rawFrame00Block0643)) else (if b < 6 then (if b < 5 then rawFrame00Block0644 else rawFrame00Block0645) else (if b < 7 then rawFrame00Block0646 else rawFrame00Block0647))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block0648 else rawFrame00Block0649) else (if b < 11 then rawFrame00Block0650 else rawFrame00Block0651)) else (if b < 14 then (if b < 13 then rawFrame00Block0652 else rawFrame00Block0653) else (if b < 15 then rawFrame00Block0654 else rawFrame00Block0655)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block0656 else rawFrame00Block0657) else (if b < 19 then rawFrame00Block0658 else rawFrame00Block0659)) else (if b < 22 then (if b < 21 then rawFrame00Block0660 else rawFrame00Block0661) else (if b < 23 then rawFrame00Block0662 else rawFrame00Block0663))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block0664 else rawFrame00Block0665) else (if b < 27 then rawFrame00Block0666 else rawFrame00Block0667)) else (if b < 30 then (if b < 29 then rawFrame00Block0668 else rawFrame00Block0669) else (if b < 31 then rawFrame00Block0670 else rawFrame00Block0671))))) else #[]
def rawPart00020Previous : Array RawChoiceRecord := rawFrame00Block0639

end TanukiP62.RawSyndromeCover.CertificateData
