import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part029
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part028
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00029Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block0928 else rawFrame00Block0929) else (if b < 3 then rawFrame00Block0930 else rawFrame00Block0931)) else (if b < 6 then (if b < 5 then rawFrame00Block0932 else rawFrame00Block0933) else (if b < 7 then rawFrame00Block0934 else rawFrame00Block0935))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block0936 else rawFrame00Block0937) else (if b < 11 then rawFrame00Block0938 else rawFrame00Block0939)) else (if b < 14 then (if b < 13 then rawFrame00Block0940 else rawFrame00Block0941) else (if b < 15 then rawFrame00Block0942 else rawFrame00Block0943)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block0944 else rawFrame00Block0945) else (if b < 19 then rawFrame00Block0946 else rawFrame00Block0947)) else (if b < 22 then (if b < 21 then rawFrame00Block0948 else rawFrame00Block0949) else (if b < 23 then rawFrame00Block0950 else rawFrame00Block0951))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block0952 else rawFrame00Block0953) else (if b < 27 then rawFrame00Block0954 else rawFrame00Block0955)) else (if b < 30 then (if b < 29 then rawFrame00Block0956 else rawFrame00Block0957) else (if b < 31 then rawFrame00Block0958 else rawFrame00Block0959))))) else #[]
def rawPart00029Previous : Array RawChoiceRecord := rawFrame00Block0927

end TanukiP62.RawSyndromeCover.CertificateData
