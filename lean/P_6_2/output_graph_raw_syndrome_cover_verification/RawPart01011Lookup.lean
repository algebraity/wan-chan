import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part011
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part010
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01011Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block0352 else rawFrame01Block0353) else (if b < 3 then rawFrame01Block0354 else rawFrame01Block0355)) else (if b < 6 then (if b < 5 then rawFrame01Block0356 else rawFrame01Block0357) else (if b < 7 then rawFrame01Block0358 else rawFrame01Block0359))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block0360 else rawFrame01Block0361) else (if b < 11 then rawFrame01Block0362 else rawFrame01Block0363)) else (if b < 14 then (if b < 13 then rawFrame01Block0364 else rawFrame01Block0365) else (if b < 15 then rawFrame01Block0366 else rawFrame01Block0367)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block0368 else rawFrame01Block0369) else (if b < 19 then rawFrame01Block0370 else rawFrame01Block0371)) else (if b < 22 then (if b < 21 then rawFrame01Block0372 else rawFrame01Block0373) else (if b < 23 then rawFrame01Block0374 else rawFrame01Block0375))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block0376 else rawFrame01Block0377) else (if b < 27 then rawFrame01Block0378 else rawFrame01Block0379)) else (if b < 30 then (if b < 29 then rawFrame01Block0380 else rawFrame01Block0381) else (if b < 31 then rawFrame01Block0382 else rawFrame01Block0383))))) else #[]
def rawPart01011Previous : Array RawChoiceRecord := rawFrame01Block0351

end TanukiP62.RawSyndromeCover.CertificateData
