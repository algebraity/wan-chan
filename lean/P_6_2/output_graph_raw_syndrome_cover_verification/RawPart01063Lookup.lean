import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part063
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part062
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01063Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block2016 else rawFrame01Block2017) else (if b < 3 then rawFrame01Block2018 else rawFrame01Block2019)) else (if b < 6 then (if b < 5 then rawFrame01Block2020 else rawFrame01Block2021) else (if b < 7 then rawFrame01Block2022 else rawFrame01Block2023))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block2024 else rawFrame01Block2025) else (if b < 11 then rawFrame01Block2026 else rawFrame01Block2027)) else (if b < 14 then (if b < 13 then rawFrame01Block2028 else rawFrame01Block2029) else (if b < 15 then rawFrame01Block2030 else rawFrame01Block2031)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block2032 else rawFrame01Block2033) else (if b < 19 then rawFrame01Block2034 else rawFrame01Block2035)) else (if b < 22 then (if b < 21 then rawFrame01Block2036 else rawFrame01Block2037) else (if b < 23 then rawFrame01Block2038 else rawFrame01Block2039))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block2040 else rawFrame01Block2041) else (if b < 27 then rawFrame01Block2042 else rawFrame01Block2043)) else (if b < 30 then (if b < 29 then rawFrame01Block2044 else rawFrame01Block2045) else (if b < 31 then rawFrame01Block2046 else rawFrame01Block2047))))) else #[]
def rawPart01063Previous : Array RawChoiceRecord := rawFrame01Block2015

end TanukiP62.RawSyndromeCover.CertificateData
