import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part000
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01000Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block0000 else rawFrame01Block0001) else (if b < 3 then rawFrame01Block0002 else rawFrame01Block0003)) else (if b < 6 then (if b < 5 then rawFrame01Block0004 else rawFrame01Block0005) else (if b < 7 then rawFrame01Block0006 else rawFrame01Block0007))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block0008 else rawFrame01Block0009) else (if b < 11 then rawFrame01Block0010 else rawFrame01Block0011)) else (if b < 14 then (if b < 13 then rawFrame01Block0012 else rawFrame01Block0013) else (if b < 15 then rawFrame01Block0014 else rawFrame01Block0015)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block0016 else rawFrame01Block0017) else (if b < 19 then rawFrame01Block0018 else rawFrame01Block0019)) else (if b < 22 then (if b < 21 then rawFrame01Block0020 else rawFrame01Block0021) else (if b < 23 then rawFrame01Block0022 else rawFrame01Block0023))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block0024 else rawFrame01Block0025) else (if b < 27 then rawFrame01Block0026 else rawFrame01Block0027)) else (if b < 30 then (if b < 29 then rawFrame01Block0028 else rawFrame01Block0029) else (if b < 31 then rawFrame01Block0030 else rawFrame01Block0031))))) else #[]
def rawPart01000Previous : Array RawChoiceRecord := #[]

end TanukiP62.RawSyndromeCover.CertificateData
