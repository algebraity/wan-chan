import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part021
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part020
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart02021Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<20 then (if b < 10 then (if b < 5 then (if b < 2 then (if b < 1 then rawFrame02Block0672 else rawFrame02Block0673) else (if b < 3 then rawFrame02Block0674 else (if b < 4 then rawFrame02Block0675 else rawFrame02Block0676))) else (if b < 7 then (if b < 6 then rawFrame02Block0677 else rawFrame02Block0678) else (if b < 8 then rawFrame02Block0679 else (if b < 9 then rawFrame02Block0680 else rawFrame02Block0681)))) else (if b < 15 then (if b < 12 then (if b < 11 then rawFrame02Block0682 else rawFrame02Block0683) else (if b < 13 then rawFrame02Block0684 else (if b < 14 then rawFrame02Block0685 else rawFrame02Block0686))) else (if b < 17 then (if b < 16 then rawFrame02Block0687 else rawFrame02Block0688) else (if b < 18 then rawFrame02Block0689 else (if b < 19 then rawFrame02Block0690 else rawFrame02Block0691))))) else #[]
def rawPart02021Previous : Array RawChoiceRecord := rawFrame02Block0671

end TanukiP62.RawSyndromeCover.CertificateData
