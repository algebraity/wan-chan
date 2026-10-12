import P_6_2.prefix_refined_output_code_obstruction.CodeAddressPart000
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressPart001
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressPart002

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphObstruction.CertificateData

def codeAddressBlock (b : Nat) : Array RawCodeAddress :=
  if b < 38 then (if b < 19 then (if b < 9 then (if b < 4 then (if b < 2 then (if b < 1 then codeAddressBlock0000 else codeAddressBlock0001) else (if b < 3 then codeAddressBlock0002 else codeAddressBlock0003)) else (if b < 6 then (if b < 5 then codeAddressBlock0004 else codeAddressBlock0005) else (if b < 7 then codeAddressBlock0006 else (if b < 8 then codeAddressBlock0007 else codeAddressBlock0008)))) else (if b < 14 then (if b < 11 then (if b < 10 then codeAddressBlock0009 else codeAddressBlock0010) else (if b < 12 then codeAddressBlock0011 else (if b < 13 then codeAddressBlock0012 else codeAddressBlock0013))) else (if b < 16 then (if b < 15 then codeAddressBlock0014 else codeAddressBlock0015) else (if b < 17 then codeAddressBlock0016 else (if b < 18 then codeAddressBlock0017 else codeAddressBlock0018))))) else (if b < 28 then (if b < 23 then (if b < 21 then (if b < 20 then codeAddressBlock0019 else codeAddressBlock0020) else (if b < 22 then codeAddressBlock0021 else codeAddressBlock0022)) else (if b < 25 then (if b < 24 then codeAddressBlock0023 else codeAddressBlock0024) else (if b < 26 then codeAddressBlock0025 else (if b < 27 then codeAddressBlock0026 else codeAddressBlock0027)))) else (if b < 33 then (if b < 30 then (if b < 29 then codeAddressBlock0028 else codeAddressBlock0029) else (if b < 31 then codeAddressBlock0030 else (if b < 32 then codeAddressBlock0031 else codeAddressBlock0032))) else (if b < 35 then (if b < 34 then codeAddressBlock0033 else codeAddressBlock0034) else (if b < 36 then codeAddressBlock0035 else (if b < 37 then codeAddressBlock0036 else codeAddressBlock0037)))))) else #[]

def getCodeAddress (i : Nat) : RawCodeAddress :=
  (codeAddressBlock (i / 64)).getD (i % 64) default

def codeAddressCount : Nat := 2431

end TanukiP62.OutputGraphObstruction.CertificateData
