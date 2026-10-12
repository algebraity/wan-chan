import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part011
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part010
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart02011Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame02Block0352 else rawFrame02Block0353) else (if b < 3 then rawFrame02Block0354 else rawFrame02Block0355)) else (if b < 6 then (if b < 5 then rawFrame02Block0356 else rawFrame02Block0357) else (if b < 7 then rawFrame02Block0358 else rawFrame02Block0359))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame02Block0360 else rawFrame02Block0361) else (if b < 11 then rawFrame02Block0362 else rawFrame02Block0363)) else (if b < 14 then (if b < 13 then rawFrame02Block0364 else rawFrame02Block0365) else (if b < 15 then rawFrame02Block0366 else rawFrame02Block0367)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame02Block0368 else rawFrame02Block0369) else (if b < 19 then rawFrame02Block0370 else rawFrame02Block0371)) else (if b < 22 then (if b < 21 then rawFrame02Block0372 else rawFrame02Block0373) else (if b < 23 then rawFrame02Block0374 else rawFrame02Block0375))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame02Block0376 else rawFrame02Block0377) else (if b < 27 then rawFrame02Block0378 else rawFrame02Block0379)) else (if b < 30 then (if b < 29 then rawFrame02Block0380 else rawFrame02Block0381) else (if b < 31 then rawFrame02Block0382 else rawFrame02Block0383))))) else #[]
def rawPart02011Previous : Array RawChoiceRecord := rawFrame02Block0351

end TanukiP62.RawSyndromeCover.CertificateData
