import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part025
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part024
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart09025Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame09Block0800 else rawFrame09Block0801) else (if b < 3 then rawFrame09Block0802 else rawFrame09Block0803)) else (if b < 6 then (if b < 5 then rawFrame09Block0804 else rawFrame09Block0805) else (if b < 7 then rawFrame09Block0806 else rawFrame09Block0807))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame09Block0808 else rawFrame09Block0809) else (if b < 11 then rawFrame09Block0810 else rawFrame09Block0811)) else (if b < 14 then (if b < 13 then rawFrame09Block0812 else rawFrame09Block0813) else (if b < 15 then rawFrame09Block0814 else rawFrame09Block0815)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame09Block0816 else rawFrame09Block0817) else (if b < 19 then rawFrame09Block0818 else rawFrame09Block0819)) else (if b < 22 then (if b < 21 then rawFrame09Block0820 else rawFrame09Block0821) else (if b < 23 then rawFrame09Block0822 else rawFrame09Block0823))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame09Block0824 else rawFrame09Block0825) else (if b < 27 then rawFrame09Block0826 else rawFrame09Block0827)) else (if b < 30 then (if b < 29 then rawFrame09Block0828 else rawFrame09Block0829) else (if b < 31 then rawFrame09Block0830 else rawFrame09Block0831))))) else #[]
def rawPart09025Previous : Array RawChoiceRecord := rawFrame09Block0799

end TanukiP62.RawSyndromeCover.CertificateData
