import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part000
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart02000Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame02Block0000 else rawFrame02Block0001) else (if b < 3 then rawFrame02Block0002 else rawFrame02Block0003)) else (if b < 6 then (if b < 5 then rawFrame02Block0004 else rawFrame02Block0005) else (if b < 7 then rawFrame02Block0006 else rawFrame02Block0007))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame02Block0008 else rawFrame02Block0009) else (if b < 11 then rawFrame02Block0010 else rawFrame02Block0011)) else (if b < 14 then (if b < 13 then rawFrame02Block0012 else rawFrame02Block0013) else (if b < 15 then rawFrame02Block0014 else rawFrame02Block0015)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame02Block0016 else rawFrame02Block0017) else (if b < 19 then rawFrame02Block0018 else rawFrame02Block0019)) else (if b < 22 then (if b < 21 then rawFrame02Block0020 else rawFrame02Block0021) else (if b < 23 then rawFrame02Block0022 else rawFrame02Block0023))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame02Block0024 else rawFrame02Block0025) else (if b < 27 then rawFrame02Block0026 else rawFrame02Block0027)) else (if b < 30 then (if b < 29 then rawFrame02Block0028 else rawFrame02Block0029) else (if b < 31 then rawFrame02Block0030 else rawFrame02Block0031))))) else #[]
def rawPart02000Previous : Array RawChoiceRecord := #[]

end TanukiP62.RawSyndromeCover.CertificateData
