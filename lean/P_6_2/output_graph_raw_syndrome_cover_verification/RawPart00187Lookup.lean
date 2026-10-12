import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part187
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part186
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00187Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block5984 else rawFrame00Block5985) else (if b < 3 then rawFrame00Block5986 else rawFrame00Block5987)) else (if b < 6 then (if b < 5 then rawFrame00Block5988 else rawFrame00Block5989) else (if b < 7 then rawFrame00Block5990 else rawFrame00Block5991))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block5992 else rawFrame00Block5993) else (if b < 11 then rawFrame00Block5994 else rawFrame00Block5995)) else (if b < 14 then (if b < 13 then rawFrame00Block5996 else rawFrame00Block5997) else (if b < 15 then rawFrame00Block5998 else rawFrame00Block5999)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block6000 else rawFrame00Block6001) else (if b < 19 then rawFrame00Block6002 else rawFrame00Block6003)) else (if b < 22 then (if b < 21 then rawFrame00Block6004 else rawFrame00Block6005) else (if b < 23 then rawFrame00Block6006 else rawFrame00Block6007))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block6008 else rawFrame00Block6009) else (if b < 27 then rawFrame00Block6010 else rawFrame00Block6011)) else (if b < 30 then (if b < 29 then rawFrame00Block6012 else rawFrame00Block6013) else (if b < 31 then rawFrame00Block6014 else rawFrame00Block6015))))) else #[]
def rawPart00187Previous : Array RawChoiceRecord := rawFrame00Block5983

end TanukiP62.RawSyndromeCover.CertificateData
