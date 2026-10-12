import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part062
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part061
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00062Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block1984 else rawFrame00Block1985) else (if b < 3 then rawFrame00Block1986 else rawFrame00Block1987)) else (if b < 6 then (if b < 5 then rawFrame00Block1988 else rawFrame00Block1989) else (if b < 7 then rawFrame00Block1990 else rawFrame00Block1991))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block1992 else rawFrame00Block1993) else (if b < 11 then rawFrame00Block1994 else rawFrame00Block1995)) else (if b < 14 then (if b < 13 then rawFrame00Block1996 else rawFrame00Block1997) else (if b < 15 then rawFrame00Block1998 else rawFrame00Block1999)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block2000 else rawFrame00Block2001) else (if b < 19 then rawFrame00Block2002 else rawFrame00Block2003)) else (if b < 22 then (if b < 21 then rawFrame00Block2004 else rawFrame00Block2005) else (if b < 23 then rawFrame00Block2006 else rawFrame00Block2007))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block2008 else rawFrame00Block2009) else (if b < 27 then rawFrame00Block2010 else rawFrame00Block2011)) else (if b < 30 then (if b < 29 then rawFrame00Block2012 else rawFrame00Block2013) else (if b < 31 then rawFrame00Block2014 else rawFrame00Block2015))))) else #[]
def rawPart00062Previous : Array RawChoiceRecord := rawFrame00Block1983

end TanukiP62.RawSyndromeCover.CertificateData
