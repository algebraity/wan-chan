import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part063
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part062
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00063Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block2016 else rawFrame00Block2017) else (if b < 3 then rawFrame00Block2018 else rawFrame00Block2019)) else (if b < 6 then (if b < 5 then rawFrame00Block2020 else rawFrame00Block2021) else (if b < 7 then rawFrame00Block2022 else rawFrame00Block2023))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block2024 else rawFrame00Block2025) else (if b < 11 then rawFrame00Block2026 else rawFrame00Block2027)) else (if b < 14 then (if b < 13 then rawFrame00Block2028 else rawFrame00Block2029) else (if b < 15 then rawFrame00Block2030 else rawFrame00Block2031)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block2032 else rawFrame00Block2033) else (if b < 19 then rawFrame00Block2034 else rawFrame00Block2035)) else (if b < 22 then (if b < 21 then rawFrame00Block2036 else rawFrame00Block2037) else (if b < 23 then rawFrame00Block2038 else rawFrame00Block2039))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block2040 else rawFrame00Block2041) else (if b < 27 then rawFrame00Block2042 else rawFrame00Block2043)) else (if b < 30 then (if b < 29 then rawFrame00Block2044 else rawFrame00Block2045) else (if b < 31 then rawFrame00Block2046 else rawFrame00Block2047))))) else #[]
def rawPart00063Previous : Array RawChoiceRecord := rawFrame00Block2015

end TanukiP62.RawSyndromeCover.CertificateData
