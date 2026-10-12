import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart000
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart001
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart002
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart003
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart004
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart005
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart006
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart007
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart008
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart009
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart010
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart011
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart012
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart013
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart014
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart015
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart016
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart017
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart018
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart019
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart020
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart021
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart022
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart023
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart024
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart025
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart026
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart027
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart028
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart029
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart030
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart031
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart032
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart033
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart034
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart035
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart036
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart037

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphObstruction.CertificateData

def representativeBlock (b : Nat) : Array RawRepresentativeCode :=
  if b < 152 then (if b < 76 then (if b < 38 then (if b < 19 then (if b < 9 then (if b < 4 then (if b < 2 then (if b < 1 then representativeBlock0000 else representativeBlock0001) else (if b < 3 then representativeBlock0002 else representativeBlock0003)) else (if b < 6 then (if b < 5 then representativeBlock0004 else representativeBlock0005) else (if b < 7 then representativeBlock0006 else (if b < 8 then representativeBlock0007 else representativeBlock0008)))) else (if b < 14 then (if b < 11 then (if b < 10 then representativeBlock0009 else representativeBlock0010) else (if b < 12 then representativeBlock0011 else (if b < 13 then representativeBlock0012 else representativeBlock0013))) else (if b < 16 then (if b < 15 then representativeBlock0014 else representativeBlock0015) else (if b < 17 then representativeBlock0016 else (if b < 18 then representativeBlock0017 else representativeBlock0018))))) else (if b < 28 then (if b < 23 then (if b < 21 then (if b < 20 then representativeBlock0019 else representativeBlock0020) else (if b < 22 then representativeBlock0021 else representativeBlock0022)) else (if b < 25 then (if b < 24 then representativeBlock0023 else representativeBlock0024) else (if b < 26 then representativeBlock0025 else (if b < 27 then representativeBlock0026 else representativeBlock0027)))) else (if b < 33 then (if b < 30 then (if b < 29 then representativeBlock0028 else representativeBlock0029) else (if b < 31 then representativeBlock0030 else (if b < 32 then representativeBlock0031 else representativeBlock0032))) else (if b < 35 then (if b < 34 then representativeBlock0033 else representativeBlock0034) else (if b < 36 then representativeBlock0035 else (if b < 37 then representativeBlock0036 else representativeBlock0037)))))) else (if b < 57 then (if b < 47 then (if b < 42 then (if b < 40 then (if b < 39 then representativeBlock0038 else representativeBlock0039) else (if b < 41 then representativeBlock0040 else representativeBlock0041)) else (if b < 44 then (if b < 43 then representativeBlock0042 else representativeBlock0043) else (if b < 45 then representativeBlock0044 else (if b < 46 then representativeBlock0045 else representativeBlock0046)))) else (if b < 52 then (if b < 49 then (if b < 48 then representativeBlock0047 else representativeBlock0048) else (if b < 50 then representativeBlock0049 else (if b < 51 then representativeBlock0050 else representativeBlock0051))) else (if b < 54 then (if b < 53 then representativeBlock0052 else representativeBlock0053) else (if b < 55 then representativeBlock0054 else (if b < 56 then representativeBlock0055 else representativeBlock0056))))) else (if b < 66 then (if b < 61 then (if b < 59 then (if b < 58 then representativeBlock0057 else representativeBlock0058) else (if b < 60 then representativeBlock0059 else representativeBlock0060)) else (if b < 63 then (if b < 62 then representativeBlock0061 else representativeBlock0062) else (if b < 64 then representativeBlock0063 else (if b < 65 then representativeBlock0064 else representativeBlock0065)))) else (if b < 71 then (if b < 68 then (if b < 67 then representativeBlock0066 else representativeBlock0067) else (if b < 69 then representativeBlock0068 else (if b < 70 then representativeBlock0069 else representativeBlock0070))) else (if b < 73 then (if b < 72 then representativeBlock0071 else representativeBlock0072) else (if b < 74 then representativeBlock0073 else (if b < 75 then representativeBlock0074 else representativeBlock0075))))))) else (if b < 114 then (if b < 95 then (if b < 85 then (if b < 80 then (if b < 78 then (if b < 77 then representativeBlock0076 else representativeBlock0077) else (if b < 79 then representativeBlock0078 else representativeBlock0079)) else (if b < 82 then (if b < 81 then representativeBlock0080 else representativeBlock0081) else (if b < 83 then representativeBlock0082 else (if b < 84 then representativeBlock0083 else representativeBlock0084)))) else (if b < 90 then (if b < 87 then (if b < 86 then representativeBlock0085 else representativeBlock0086) else (if b < 88 then representativeBlock0087 else (if b < 89 then representativeBlock0088 else representativeBlock0089))) else (if b < 92 then (if b < 91 then representativeBlock0090 else representativeBlock0091) else (if b < 93 then representativeBlock0092 else (if b < 94 then representativeBlock0093 else representativeBlock0094))))) else (if b < 104 then (if b < 99 then (if b < 97 then (if b < 96 then representativeBlock0095 else representativeBlock0096) else (if b < 98 then representativeBlock0097 else representativeBlock0098)) else (if b < 101 then (if b < 100 then representativeBlock0099 else representativeBlock0100) else (if b < 102 then representativeBlock0101 else (if b < 103 then representativeBlock0102 else representativeBlock0103)))) else (if b < 109 then (if b < 106 then (if b < 105 then representativeBlock0104 else representativeBlock0105) else (if b < 107 then representativeBlock0106 else (if b < 108 then representativeBlock0107 else representativeBlock0108))) else (if b < 111 then (if b < 110 then representativeBlock0109 else representativeBlock0110) else (if b < 112 then representativeBlock0111 else (if b < 113 then representativeBlock0112 else representativeBlock0113)))))) else (if b < 133 then (if b < 123 then (if b < 118 then (if b < 116 then (if b < 115 then representativeBlock0114 else representativeBlock0115) else (if b < 117 then representativeBlock0116 else representativeBlock0117)) else (if b < 120 then (if b < 119 then representativeBlock0118 else representativeBlock0119) else (if b < 121 then representativeBlock0120 else (if b < 122 then representativeBlock0121 else representativeBlock0122)))) else (if b < 128 then (if b < 125 then (if b < 124 then representativeBlock0123 else representativeBlock0124) else (if b < 126 then representativeBlock0125 else (if b < 127 then representativeBlock0126 else representativeBlock0127))) else (if b < 130 then (if b < 129 then representativeBlock0128 else representativeBlock0129) else (if b < 131 then representativeBlock0130 else (if b < 132 then representativeBlock0131 else representativeBlock0132))))) else (if b < 142 then (if b < 137 then (if b < 135 then (if b < 134 then representativeBlock0133 else representativeBlock0134) else (if b < 136 then representativeBlock0135 else representativeBlock0136)) else (if b < 139 then (if b < 138 then representativeBlock0137 else representativeBlock0138) else (if b < 140 then representativeBlock0139 else (if b < 141 then representativeBlock0140 else representativeBlock0141)))) else (if b < 147 then (if b < 144 then (if b < 143 then representativeBlock0142 else representativeBlock0143) else (if b < 145 then representativeBlock0144 else (if b < 146 then representativeBlock0145 else representativeBlock0146))) else (if b < 149 then (if b < 148 then representativeBlock0147 else representativeBlock0148) else (if b < 150 then representativeBlock0149 else (if b < 151 then representativeBlock0150 else representativeBlock0151)))))))) else #[]

def getRepresentative (i : Nat) : RawRepresentativeCode :=
  (representativeBlock (i / 16)).getD (i % 16) default

def representativeCount : Nat := 2431

end TanukiP62.OutputGraphObstruction.CertificateData
