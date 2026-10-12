import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part026
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part025
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01026Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block0832 else rawFrame01Block0833) else (if b < 3 then rawFrame01Block0834 else rawFrame01Block0835)) else (if b < 6 then (if b < 5 then rawFrame01Block0836 else rawFrame01Block0837) else (if b < 7 then rawFrame01Block0838 else rawFrame01Block0839))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block0840 else rawFrame01Block0841) else (if b < 11 then rawFrame01Block0842 else rawFrame01Block0843)) else (if b < 14 then (if b < 13 then rawFrame01Block0844 else rawFrame01Block0845) else (if b < 15 then rawFrame01Block0846 else rawFrame01Block0847)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block0848 else rawFrame01Block0849) else (if b < 19 then rawFrame01Block0850 else rawFrame01Block0851)) else (if b < 22 then (if b < 21 then rawFrame01Block0852 else rawFrame01Block0853) else (if b < 23 then rawFrame01Block0854 else rawFrame01Block0855))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block0856 else rawFrame01Block0857) else (if b < 27 then rawFrame01Block0858 else rawFrame01Block0859)) else (if b < 30 then (if b < 29 then rawFrame01Block0860 else rawFrame01Block0861) else (if b < 31 then rawFrame01Block0862 else rawFrame01Block0863))))) else #[]
def rawPart01026Previous : Array RawChoiceRecord := rawFrame01Block0831

end TanukiP62.RawSyndromeCover.CertificateData
