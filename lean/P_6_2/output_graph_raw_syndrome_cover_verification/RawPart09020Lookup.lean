import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part020
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part019
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart09020Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame09Block0640 else rawFrame09Block0641) else (if b < 3 then rawFrame09Block0642 else rawFrame09Block0643)) else (if b < 6 then (if b < 5 then rawFrame09Block0644 else rawFrame09Block0645) else (if b < 7 then rawFrame09Block0646 else rawFrame09Block0647))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame09Block0648 else rawFrame09Block0649) else (if b < 11 then rawFrame09Block0650 else rawFrame09Block0651)) else (if b < 14 then (if b < 13 then rawFrame09Block0652 else rawFrame09Block0653) else (if b < 15 then rawFrame09Block0654 else rawFrame09Block0655)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame09Block0656 else rawFrame09Block0657) else (if b < 19 then rawFrame09Block0658 else rawFrame09Block0659)) else (if b < 22 then (if b < 21 then rawFrame09Block0660 else rawFrame09Block0661) else (if b < 23 then rawFrame09Block0662 else rawFrame09Block0663))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame09Block0664 else rawFrame09Block0665) else (if b < 27 then rawFrame09Block0666 else rawFrame09Block0667)) else (if b < 30 then (if b < 29 then rawFrame09Block0668 else rawFrame09Block0669) else (if b < 31 then rawFrame09Block0670 else rawFrame09Block0671))))) else #[]
def rawPart09020Previous : Array RawChoiceRecord := rawFrame09Block0639

end TanukiP62.RawSyndromeCover.CertificateData
