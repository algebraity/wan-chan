import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part029
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part028
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01029Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block0928 else rawFrame01Block0929) else (if b < 3 then rawFrame01Block0930 else rawFrame01Block0931)) else (if b < 6 then (if b < 5 then rawFrame01Block0932 else rawFrame01Block0933) else (if b < 7 then rawFrame01Block0934 else rawFrame01Block0935))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block0936 else rawFrame01Block0937) else (if b < 11 then rawFrame01Block0938 else rawFrame01Block0939)) else (if b < 14 then (if b < 13 then rawFrame01Block0940 else rawFrame01Block0941) else (if b < 15 then rawFrame01Block0942 else rawFrame01Block0943)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block0944 else rawFrame01Block0945) else (if b < 19 then rawFrame01Block0946 else rawFrame01Block0947)) else (if b < 22 then (if b < 21 then rawFrame01Block0948 else rawFrame01Block0949) else (if b < 23 then rawFrame01Block0950 else rawFrame01Block0951))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block0952 else rawFrame01Block0953) else (if b < 27 then rawFrame01Block0954 else rawFrame01Block0955)) else (if b < 30 then (if b < 29 then rawFrame01Block0956 else rawFrame01Block0957) else (if b < 31 then rawFrame01Block0958 else rawFrame01Block0959))))) else #[]
def rawPart01029Previous : Array RawChoiceRecord := rawFrame01Block0927

end TanukiP62.RawSyndromeCover.CertificateData
