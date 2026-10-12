import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart000
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart001
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart002
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart003
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart004
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart005
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart006
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart007
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart008
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart009
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart010
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart011
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart012
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart013
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart014
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart015
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart016
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart017
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart018
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart019
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart020
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart021
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart022
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart023
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart024
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart025
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart026
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart027
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart028
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart029
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart030
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart031
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart032
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart033
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart034
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart035
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart036
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart037

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphObstruction.DomainInverseData

def domainInverseBlock (b : Nat) : Array RawDomainInverse :=
  if b < 152 then (if b < 76 then (if b < 38 then (if b < 19 then (if b < 9 then (if b < 4 then (if b < 2 then (if b < 1 then domainInverseBlock0000 else domainInverseBlock0001) else (if b < 3 then domainInverseBlock0002 else domainInverseBlock0003)) else (if b < 6 then (if b < 5 then domainInverseBlock0004 else domainInverseBlock0005) else (if b < 7 then domainInverseBlock0006 else (if b < 8 then domainInverseBlock0007 else domainInverseBlock0008)))) else (if b < 14 then (if b < 11 then (if b < 10 then domainInverseBlock0009 else domainInverseBlock0010) else (if b < 12 then domainInverseBlock0011 else (if b < 13 then domainInverseBlock0012 else domainInverseBlock0013))) else (if b < 16 then (if b < 15 then domainInverseBlock0014 else domainInverseBlock0015) else (if b < 17 then domainInverseBlock0016 else (if b < 18 then domainInverseBlock0017 else domainInverseBlock0018))))) else (if b < 28 then (if b < 23 then (if b < 21 then (if b < 20 then domainInverseBlock0019 else domainInverseBlock0020) else (if b < 22 then domainInverseBlock0021 else domainInverseBlock0022)) else (if b < 25 then (if b < 24 then domainInverseBlock0023 else domainInverseBlock0024) else (if b < 26 then domainInverseBlock0025 else (if b < 27 then domainInverseBlock0026 else domainInverseBlock0027)))) else (if b < 33 then (if b < 30 then (if b < 29 then domainInverseBlock0028 else domainInverseBlock0029) else (if b < 31 then domainInverseBlock0030 else (if b < 32 then domainInverseBlock0031 else domainInverseBlock0032))) else (if b < 35 then (if b < 34 then domainInverseBlock0033 else domainInverseBlock0034) else (if b < 36 then domainInverseBlock0035 else (if b < 37 then domainInverseBlock0036 else domainInverseBlock0037)))))) else (if b < 57 then (if b < 47 then (if b < 42 then (if b < 40 then (if b < 39 then domainInverseBlock0038 else domainInverseBlock0039) else (if b < 41 then domainInverseBlock0040 else domainInverseBlock0041)) else (if b < 44 then (if b < 43 then domainInverseBlock0042 else domainInverseBlock0043) else (if b < 45 then domainInverseBlock0044 else (if b < 46 then domainInverseBlock0045 else domainInverseBlock0046)))) else (if b < 52 then (if b < 49 then (if b < 48 then domainInverseBlock0047 else domainInverseBlock0048) else (if b < 50 then domainInverseBlock0049 else (if b < 51 then domainInverseBlock0050 else domainInverseBlock0051))) else (if b < 54 then (if b < 53 then domainInverseBlock0052 else domainInverseBlock0053) else (if b < 55 then domainInverseBlock0054 else (if b < 56 then domainInverseBlock0055 else domainInverseBlock0056))))) else (if b < 66 then (if b < 61 then (if b < 59 then (if b < 58 then domainInverseBlock0057 else domainInverseBlock0058) else (if b < 60 then domainInverseBlock0059 else domainInverseBlock0060)) else (if b < 63 then (if b < 62 then domainInverseBlock0061 else domainInverseBlock0062) else (if b < 64 then domainInverseBlock0063 else (if b < 65 then domainInverseBlock0064 else domainInverseBlock0065)))) else (if b < 71 then (if b < 68 then (if b < 67 then domainInverseBlock0066 else domainInverseBlock0067) else (if b < 69 then domainInverseBlock0068 else (if b < 70 then domainInverseBlock0069 else domainInverseBlock0070))) else (if b < 73 then (if b < 72 then domainInverseBlock0071 else domainInverseBlock0072) else (if b < 74 then domainInverseBlock0073 else (if b < 75 then domainInverseBlock0074 else domainInverseBlock0075))))))) else (if b < 114 then (if b < 95 then (if b < 85 then (if b < 80 then (if b < 78 then (if b < 77 then domainInverseBlock0076 else domainInverseBlock0077) else (if b < 79 then domainInverseBlock0078 else domainInverseBlock0079)) else (if b < 82 then (if b < 81 then domainInverseBlock0080 else domainInverseBlock0081) else (if b < 83 then domainInverseBlock0082 else (if b < 84 then domainInverseBlock0083 else domainInverseBlock0084)))) else (if b < 90 then (if b < 87 then (if b < 86 then domainInverseBlock0085 else domainInverseBlock0086) else (if b < 88 then domainInverseBlock0087 else (if b < 89 then domainInverseBlock0088 else domainInverseBlock0089))) else (if b < 92 then (if b < 91 then domainInverseBlock0090 else domainInverseBlock0091) else (if b < 93 then domainInverseBlock0092 else (if b < 94 then domainInverseBlock0093 else domainInverseBlock0094))))) else (if b < 104 then (if b < 99 then (if b < 97 then (if b < 96 then domainInverseBlock0095 else domainInverseBlock0096) else (if b < 98 then domainInverseBlock0097 else domainInverseBlock0098)) else (if b < 101 then (if b < 100 then domainInverseBlock0099 else domainInverseBlock0100) else (if b < 102 then domainInverseBlock0101 else (if b < 103 then domainInverseBlock0102 else domainInverseBlock0103)))) else (if b < 109 then (if b < 106 then (if b < 105 then domainInverseBlock0104 else domainInverseBlock0105) else (if b < 107 then domainInverseBlock0106 else (if b < 108 then domainInverseBlock0107 else domainInverseBlock0108))) else (if b < 111 then (if b < 110 then domainInverseBlock0109 else domainInverseBlock0110) else (if b < 112 then domainInverseBlock0111 else (if b < 113 then domainInverseBlock0112 else domainInverseBlock0113)))))) else (if b < 133 then (if b < 123 then (if b < 118 then (if b < 116 then (if b < 115 then domainInverseBlock0114 else domainInverseBlock0115) else (if b < 117 then domainInverseBlock0116 else domainInverseBlock0117)) else (if b < 120 then (if b < 119 then domainInverseBlock0118 else domainInverseBlock0119) else (if b < 121 then domainInverseBlock0120 else (if b < 122 then domainInverseBlock0121 else domainInverseBlock0122)))) else (if b < 128 then (if b < 125 then (if b < 124 then domainInverseBlock0123 else domainInverseBlock0124) else (if b < 126 then domainInverseBlock0125 else (if b < 127 then domainInverseBlock0126 else domainInverseBlock0127))) else (if b < 130 then (if b < 129 then domainInverseBlock0128 else domainInverseBlock0129) else (if b < 131 then domainInverseBlock0130 else (if b < 132 then domainInverseBlock0131 else domainInverseBlock0132))))) else (if b < 142 then (if b < 137 then (if b < 135 then (if b < 134 then domainInverseBlock0133 else domainInverseBlock0134) else (if b < 136 then domainInverseBlock0135 else domainInverseBlock0136)) else (if b < 139 then (if b < 138 then domainInverseBlock0137 else domainInverseBlock0138) else (if b < 140 then domainInverseBlock0139 else (if b < 141 then domainInverseBlock0140 else domainInverseBlock0141)))) else (if b < 147 then (if b < 144 then (if b < 143 then domainInverseBlock0142 else domainInverseBlock0143) else (if b < 145 then domainInverseBlock0144 else (if b < 146 then domainInverseBlock0145 else domainInverseBlock0146))) else (if b < 149 then (if b < 148 then domainInverseBlock0147 else domainInverseBlock0148) else (if b < 150 then domainInverseBlock0149 else (if b < 151 then domainInverseBlock0150 else domainInverseBlock0151)))))))) else #[]

def getDomainInverse (i : Nat) : RawDomainInverse :=
  (domainInverseBlock (i / 16)).getD (i % 16) default

def domainInverseCount : Nat := 2431

end TanukiP62.OutputGraphObstruction.DomainInverseData
