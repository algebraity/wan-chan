import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part053
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part052
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00053Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block1696 else rawFrame00Block1697) else (if b < 3 then rawFrame00Block1698 else rawFrame00Block1699)) else (if b < 6 then (if b < 5 then rawFrame00Block1700 else rawFrame00Block1701) else (if b < 7 then rawFrame00Block1702 else rawFrame00Block1703))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block1704 else rawFrame00Block1705) else (if b < 11 then rawFrame00Block1706 else rawFrame00Block1707)) else (if b < 14 then (if b < 13 then rawFrame00Block1708 else rawFrame00Block1709) else (if b < 15 then rawFrame00Block1710 else rawFrame00Block1711)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block1712 else rawFrame00Block1713) else (if b < 19 then rawFrame00Block1714 else rawFrame00Block1715)) else (if b < 22 then (if b < 21 then rawFrame00Block1716 else rawFrame00Block1717) else (if b < 23 then rawFrame00Block1718 else rawFrame00Block1719))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block1720 else rawFrame00Block1721) else (if b < 27 then rawFrame00Block1722 else rawFrame00Block1723)) else (if b < 30 then (if b < 29 then rawFrame00Block1724 else rawFrame00Block1725) else (if b < 31 then rawFrame00Block1726 else rawFrame00Block1727))))) else #[]
def rawPart00053Previous : Array RawChoiceRecord := rawFrame00Block1695

end TanukiP62.RawSyndromeCover.CertificateData
