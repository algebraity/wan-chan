import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part026
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part025
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart09026Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame09Block0832 else rawFrame09Block0833) else (if b < 3 then rawFrame09Block0834 else rawFrame09Block0835)) else (if b < 6 then (if b < 5 then rawFrame09Block0836 else rawFrame09Block0837) else (if b < 7 then rawFrame09Block0838 else rawFrame09Block0839))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame09Block0840 else rawFrame09Block0841) else (if b < 11 then rawFrame09Block0842 else rawFrame09Block0843)) else (if b < 14 then (if b < 13 then rawFrame09Block0844 else rawFrame09Block0845) else (if b < 15 then rawFrame09Block0846 else rawFrame09Block0847)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame09Block0848 else rawFrame09Block0849) else (if b < 19 then rawFrame09Block0850 else rawFrame09Block0851)) else (if b < 22 then (if b < 21 then rawFrame09Block0852 else rawFrame09Block0853) else (if b < 23 then rawFrame09Block0854 else rawFrame09Block0855))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame09Block0856 else rawFrame09Block0857) else (if b < 27 then rawFrame09Block0858 else rawFrame09Block0859)) else (if b < 30 then (if b < 29 then rawFrame09Block0860 else rawFrame09Block0861) else (if b < 31 then rawFrame09Block0862 else rawFrame09Block0863))))) else #[]
def rawPart09026Previous : Array RawChoiceRecord := rawFrame09Block0831

end TanukiP62.RawSyndromeCover.CertificateData
