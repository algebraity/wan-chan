import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part021
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part020
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart09021Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame09Block0672 else rawFrame09Block0673) else (if b < 3 then rawFrame09Block0674 else rawFrame09Block0675)) else (if b < 6 then (if b < 5 then rawFrame09Block0676 else rawFrame09Block0677) else (if b < 7 then rawFrame09Block0678 else rawFrame09Block0679))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame09Block0680 else rawFrame09Block0681) else (if b < 11 then rawFrame09Block0682 else rawFrame09Block0683)) else (if b < 14 then (if b < 13 then rawFrame09Block0684 else rawFrame09Block0685) else (if b < 15 then rawFrame09Block0686 else rawFrame09Block0687)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame09Block0688 else rawFrame09Block0689) else (if b < 19 then rawFrame09Block0690 else rawFrame09Block0691)) else (if b < 22 then (if b < 21 then rawFrame09Block0692 else rawFrame09Block0693) else (if b < 23 then rawFrame09Block0694 else rawFrame09Block0695))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame09Block0696 else rawFrame09Block0697) else (if b < 27 then rawFrame09Block0698 else rawFrame09Block0699)) else (if b < 30 then (if b < 29 then rawFrame09Block0700 else rawFrame09Block0701) else (if b < 31 then rawFrame09Block0702 else rawFrame09Block0703))))) else #[]
def rawPart09021Previous : Array RawChoiceRecord := rawFrame09Block0671

end TanukiP62.RawSyndromeCover.CertificateData
