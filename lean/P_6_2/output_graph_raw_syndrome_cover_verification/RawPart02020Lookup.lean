import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part020
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part019
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart02020Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame02Block0640 else rawFrame02Block0641) else (if b < 3 then rawFrame02Block0642 else rawFrame02Block0643)) else (if b < 6 then (if b < 5 then rawFrame02Block0644 else rawFrame02Block0645) else (if b < 7 then rawFrame02Block0646 else rawFrame02Block0647))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame02Block0648 else rawFrame02Block0649) else (if b < 11 then rawFrame02Block0650 else rawFrame02Block0651)) else (if b < 14 then (if b < 13 then rawFrame02Block0652 else rawFrame02Block0653) else (if b < 15 then rawFrame02Block0654 else rawFrame02Block0655)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame02Block0656 else rawFrame02Block0657) else (if b < 19 then rawFrame02Block0658 else rawFrame02Block0659)) else (if b < 22 then (if b < 21 then rawFrame02Block0660 else rawFrame02Block0661) else (if b < 23 then rawFrame02Block0662 else rawFrame02Block0663))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame02Block0664 else rawFrame02Block0665) else (if b < 27 then rawFrame02Block0666 else rawFrame02Block0667)) else (if b < 30 then (if b < 29 then rawFrame02Block0668 else rawFrame02Block0669) else (if b < 31 then rawFrame02Block0670 else rawFrame02Block0671))))) else #[]
def rawPart02020Previous : Array RawChoiceRecord := rawFrame02Block0639

end TanukiP62.RawSyndromeCover.CertificateData
