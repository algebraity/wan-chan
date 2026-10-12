import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part076
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part075
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00076Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block2432 else rawFrame00Block2433) else (if b < 3 then rawFrame00Block2434 else rawFrame00Block2435)) else (if b < 6 then (if b < 5 then rawFrame00Block2436 else rawFrame00Block2437) else (if b < 7 then rawFrame00Block2438 else rawFrame00Block2439))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block2440 else rawFrame00Block2441) else (if b < 11 then rawFrame00Block2442 else rawFrame00Block2443)) else (if b < 14 then (if b < 13 then rawFrame00Block2444 else rawFrame00Block2445) else (if b < 15 then rawFrame00Block2446 else rawFrame00Block2447)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block2448 else rawFrame00Block2449) else (if b < 19 then rawFrame00Block2450 else rawFrame00Block2451)) else (if b < 22 then (if b < 21 then rawFrame00Block2452 else rawFrame00Block2453) else (if b < 23 then rawFrame00Block2454 else rawFrame00Block2455))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block2456 else rawFrame00Block2457) else (if b < 27 then rawFrame00Block2458 else rawFrame00Block2459)) else (if b < 30 then (if b < 29 then rawFrame00Block2460 else rawFrame00Block2461) else (if b < 31 then rawFrame00Block2462 else rawFrame00Block2463))))) else #[]
def rawPart00076Previous : Array RawChoiceRecord := rawFrame00Block2431

end TanukiP62.RawSyndromeCover.CertificateData
