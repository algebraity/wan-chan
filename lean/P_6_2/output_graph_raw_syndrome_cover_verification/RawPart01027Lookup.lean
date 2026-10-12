import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part027
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part026
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01027Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block0864 else rawFrame01Block0865) else (if b < 3 then rawFrame01Block0866 else rawFrame01Block0867)) else (if b < 6 then (if b < 5 then rawFrame01Block0868 else rawFrame01Block0869) else (if b < 7 then rawFrame01Block0870 else rawFrame01Block0871))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block0872 else rawFrame01Block0873) else (if b < 11 then rawFrame01Block0874 else rawFrame01Block0875)) else (if b < 14 then (if b < 13 then rawFrame01Block0876 else rawFrame01Block0877) else (if b < 15 then rawFrame01Block0878 else rawFrame01Block0879)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block0880 else rawFrame01Block0881) else (if b < 19 then rawFrame01Block0882 else rawFrame01Block0883)) else (if b < 22 then (if b < 21 then rawFrame01Block0884 else rawFrame01Block0885) else (if b < 23 then rawFrame01Block0886 else rawFrame01Block0887))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block0888 else rawFrame01Block0889) else (if b < 27 then rawFrame01Block0890 else rawFrame01Block0891)) else (if b < 30 then (if b < 29 then rawFrame01Block0892 else rawFrame01Block0893) else (if b < 31 then rawFrame01Block0894 else rawFrame01Block0895))))) else #[]
def rawPart01027Previous : Array RawChoiceRecord := rawFrame01Block0863

end TanukiP62.RawSyndromeCover.CertificateData
