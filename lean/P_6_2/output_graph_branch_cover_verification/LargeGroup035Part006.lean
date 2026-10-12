import P_6_2.output_graph_branch_cover_verification.CaseExclusion
import P_6_2.output_graph_branch_cover_verification.Case2288
import P_6_2.output_graph_branch_cover_verification.Case2288WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2289
import P_6_2.output_graph_branch_cover_verification.Case2289WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2290
import P_6_2.output_graph_branch_cover_verification.Case2290WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2291
import P_6_2.output_graph_branch_cover_verification.Case2291WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2292
import P_6_2.output_graph_branch_cover_verification.Case2292WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2293
import P_6_2.output_graph_branch_cover_verification.Case2293WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2294
import P_6_2.output_graph_branch_cover_verification.Case2294WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2295
import P_6_2.output_graph_branch_cover_verification.Case2295WeightBinding
open TanukiP62.BooleanField TanukiP62.DistinctOutputProfile TanukiP62.OutputGraphSymmetry
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace TanukiP62.OutputGraphBranchCover.SplitCase2288
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2288.nodeCount Case2288.getRow Case2288.getWeight
theorem root_bound : Case2288.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2288.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2288.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2288.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2288.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2288.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2288.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2288.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2288.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2288.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case2288.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case2288.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case2288.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case2288.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case2288.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case2288.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case2288.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case2288.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case2288.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case2288.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case2288.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case2288.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case2288.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case2288.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case2288.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case2288.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case2288.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case2288.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case2288.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case2288.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case2288.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case2288.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case2288.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case2288.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case2288.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case2288.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case2288.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem block_00031 : blockCheck caseLookup 1984 Case2288.rowBlock00031=true := by decide +kernel
#print axioms block_00031
theorem block_00032 : blockCheck caseLookup 2048 Case2288.rowBlock00032=true := by decide +kernel
#print axioms block_00032
theorem block_00033 : blockCheck caseLookup 2112 Case2288.rowBlock00033=true := by decide +kernel
#print axioms block_00033
theorem block_00034 : blockCheck caseLookup 2176 Case2288.rowBlock00034=true := by decide +kernel
#print axioms block_00034
theorem block_00035 : blockCheck caseLookup 2240 Case2288.rowBlock00035=true := by decide +kernel
#print axioms block_00035
theorem block_00036 : blockCheck caseLookup 2304 Case2288.rowBlock00036=true := by decide +kernel
#print axioms block_00036
theorem block_00037 : blockCheck caseLookup 2368 Case2288.rowBlock00037=true := by decide +kernel
#print axioms block_00037
theorem block_00038 : blockCheck caseLookup 2432 Case2288.rowBlock00038=true := by decide +kernel
#print axioms block_00038
theorem block_00039 : blockCheck caseLookup 2496 Case2288.rowBlock00039=true := by decide +kernel
#print axioms block_00039
theorem block_00040 : blockCheck caseLookup 2560 Case2288.rowBlock00040=true := by decide +kernel
#print axioms block_00040
theorem block_00041 : blockCheck caseLookup 2624 Case2288.rowBlock00041=true := by decide +kernel
#print axioms block_00041
theorem block_00042 : blockCheck caseLookup 2688 Case2288.rowBlock00042=true := by decide +kernel
#print axioms block_00042
theorem block_00043 : blockCheck caseLookup 2752 Case2288.rowBlock00043=true := by decide +kernel
#print axioms block_00043
theorem block_00044 : blockCheck caseLookup 2816 Case2288.rowBlock00044=true := by decide +kernel
#print axioms block_00044
theorem block_00045 : blockCheck caseLookup 2880 Case2288.rowBlock00045=true := by decide +kernel
#print axioms block_00045
theorem block_00046 : blockCheck caseLookup 2944 Case2288.rowBlock00046=true := by decide +kernel
#print axioms block_00046
theorem block_00047 : blockCheck caseLookup 3008 Case2288.rowBlock00047=true := by decide +kernel
#print axioms block_00047
theorem block_00048 : blockCheck caseLookup 3072 Case2288.rowBlock00048=true := by decide +kernel
#print axioms block_00048
theorem block_00049 : blockCheck caseLookup 3136 Case2288.rowBlock00049=true := by decide +kernel
#print axioms block_00049
theorem block_00050 : blockCheck caseLookup 3200 Case2288.rowBlock00050=true := by decide +kernel
#print axioms block_00050
theorem block_00051 : blockCheck caseLookup 3264 Case2288.rowBlock00051=true := by decide +kernel
#print axioms block_00051
theorem block_00052 : blockCheck caseLookup 3328 Case2288.rowBlock00052=true := by decide +kernel
#print axioms block_00052
theorem block_00053 : blockCheck caseLookup 3392 Case2288.rowBlock00053=true := by decide +kernel
#print axioms block_00053
theorem block_00054 : blockCheck caseLookup 3456 Case2288.rowBlock00054=true := by decide +kernel
#print axioms block_00054
theorem block_00055 : blockCheck caseLookup 3520 Case2288.rowBlock00055=true := by decide +kernel
#print axioms block_00055
theorem block_00056 : blockCheck caseLookup 3584 Case2288.rowBlock00056=true := by decide +kernel
#print axioms block_00056
theorem block_00057 : blockCheck caseLookup 3648 Case2288.rowBlock00057=true := by decide +kernel
#print axioms block_00057
theorem block_00058 : blockCheck caseLookup 3712 Case2288.rowBlock00058=true := by decide +kernel
#print axioms block_00058
theorem block_00059 : blockCheck caseLookup 3776 Case2288.rowBlock00059=true := by decide +kernel
#print axioms block_00059
theorem block_00060 : blockCheck caseLookup 3840 Case2288.rowBlock00060=true := by decide +kernel
#print axioms block_00060
theorem block_00061 : blockCheck caseLookup 3904 Case2288.rowBlock00061=true := by decide +kernel
#print axioms block_00061
theorem block_00062 : blockCheck caseLookup 3968 Case2288.rowBlock00062=true := by decide +kernel
#print axioms block_00062
theorem block_00063 : blockCheck caseLookup 4032 Case2288.rowBlock00063=true := by decide +kernel
#print axioms block_00063
theorem block_00064 : blockCheck caseLookup 4096 Case2288.rowBlock00064=true := by decide +kernel
#print axioms block_00064
theorem block_00065 : blockCheck caseLookup 4160 Case2288.rowBlock00065=true := by decide +kernel
#print axioms block_00065
theorem block_00066 : blockCheck caseLookup 4224 Case2288.rowBlock00066=true := by decide +kernel
#print axioms block_00066
theorem block_00067 : blockCheck caseLookup 4288 Case2288.rowBlock00067=true := by decide +kernel
#print axioms block_00067
theorem block_00068 : blockCheck caseLookup 4352 Case2288.rowBlock00068=true := by decide +kernel
#print axioms block_00068
theorem block_00069 : blockCheck caseLookup 4416 Case2288.rowBlock00069=true := by decide +kernel
#print axioms block_00069
theorem block_00070 : blockCheck caseLookup 4480 Case2288.rowBlock00070=true := by decide +kernel
#print axioms block_00070
theorem block_00071 : blockCheck caseLookup 4544 Case2288.rowBlock00071=true := by decide +kernel
#print axioms block_00071
theorem block_00072 : blockCheck caseLookup 4608 Case2288.rowBlock00072=true := by decide +kernel
#print axioms block_00072
theorem block_00073 : blockCheck caseLookup 4672 Case2288.rowBlock00073=true := by decide +kernel
#print axioms block_00073
theorem block_00074 : blockCheck caseLookup 4736 Case2288.rowBlock00074=true := by decide +kernel
#print axioms block_00074
theorem block_00075 : blockCheck caseLookup 4800 Case2288.rowBlock00075=true := by decide +kernel
#print axioms block_00075
theorem block_00076 : blockCheck caseLookup 4864 Case2288.rowBlock00076=true := by decide +kernel
#print axioms block_00076
theorem block_00077 : blockCheck caseLookup 4928 Case2288.rowBlock00077=true := by decide +kernel
#print axioms block_00077
theorem block_00078 : blockCheck caseLookup 4992 Case2288.rowBlock00078=true := by decide +kernel
#print axioms block_00078
theorem block_00079 : blockCheck caseLookup 5056 Case2288.rowBlock00079=true := by decide +kernel
#print axioms block_00079
theorem block_00080 : blockCheck caseLookup 5120 Case2288.rowBlock00080=true := by decide +kernel
#print axioms block_00080
theorem block_00081 : blockCheck caseLookup 5184 Case2288.rowBlock00081=true := by decide +kernel
#print axioms block_00081
theorem block_00082 : blockCheck caseLookup 5248 Case2288.rowBlock00082=true := by decide +kernel
#print axioms block_00082
theorem block_00083 : blockCheck caseLookup 5312 Case2288.rowBlock00083=true := by decide +kernel
#print axioms block_00083
theorem block_00084 : blockCheck caseLookup 5376 Case2288.rowBlock00084=true := by decide +kernel
#print axioms block_00084
theorem block_00085 : blockCheck caseLookup 5440 Case2288.rowBlock00085=true := by decide +kernel
#print axioms block_00085
theorem block_00086 : blockCheck caseLookup 5504 Case2288.rowBlock00086=true := by decide +kernel
#print axioms block_00086
theorem block_00087 : blockCheck caseLookup 5568 Case2288.rowBlock00087=true := by decide +kernel
#print axioms block_00087
theorem block_00088 : blockCheck caseLookup 5632 Case2288.rowBlock00088=true := by decide +kernel
#print axioms block_00088
theorem block_00089 : blockCheck caseLookup 5696 Case2288.rowBlock00089=true := by decide +kernel
#print axioms block_00089
theorem block_00090 : blockCheck caseLookup 5760 Case2288.rowBlock00090=true := by decide +kernel
#print axioms block_00090
theorem block_00091 : blockCheck caseLookup 5824 Case2288.rowBlock00091=true := by decide +kernel
#print axioms block_00091
theorem block_00092 : blockCheck caseLookup 5888 Case2288.rowBlock00092=true := by decide +kernel
#print axioms block_00092
theorem block_00093 : blockCheck caseLookup 5952 Case2288.rowBlock00093=true := by decide +kernel
#print axioms block_00093
theorem block_00094 : blockCheck caseLookup 6016 Case2288.rowBlock00094=true := by decide +kernel
#print axioms block_00094
theorem block_00095 : blockCheck caseLookup 6080 Case2288.rowBlock00095=true := by decide +kernel
#print axioms block_00095
theorem block_00096 : blockCheck caseLookup 6144 Case2288.rowBlock00096=true := by decide +kernel
#print axioms block_00096
theorem block_00097 : blockCheck caseLookup 6208 Case2288.rowBlock00097=true := by decide +kernel
#print axioms block_00097
theorem block_00098 : blockCheck caseLookup 6272 Case2288.rowBlock00098=true := by decide +kernel
#print axioms block_00098
theorem block_00099 : blockCheck caseLookup 6336 Case2288.rowBlock00099=true := by decide +kernel
#print axioms block_00099
theorem block_00100 : blockCheck caseLookup 6400 Case2288.rowBlock00100=true := by decide +kernel
#print axioms block_00100
theorem block_00101 : blockCheck caseLookup 6464 Case2288.rowBlock00101=true := by decide +kernel
#print axioms block_00101
theorem block_00102 : blockCheck caseLookup 6528 Case2288.rowBlock00102=true := by decide +kernel
#print axioms block_00102
theorem block_00103 : blockCheck caseLookup 6592 Case2288.rowBlock00103=true := by decide +kernel
#print axioms block_00103
theorem block_00104 : blockCheck caseLookup 6656 Case2288.rowBlock00104=true := by decide +kernel
#print axioms block_00104
theorem block_00105 : blockCheck caseLookup 6720 Case2288.rowBlock00105=true := by decide +kernel
#print axioms block_00105
theorem block_00106 : blockCheck caseLookup 6784 Case2288.rowBlock00106=true := by decide +kernel
#print axioms block_00106
theorem block_00107 : blockCheck caseLookup 6848 Case2288.rowBlock00107=true := by decide +kernel
#print axioms block_00107
theorem block_00108 : blockCheck caseLookup 6912 Case2288.rowBlock00108=true := by decide +kernel
#print axioms block_00108
theorem block_00109 : blockCheck caseLookup 6976 Case2288.rowBlock00109=true := by decide +kernel
#print axioms block_00109
theorem block_00110 : blockCheck caseLookup 7040 Case2288.rowBlock00110=true := by decide +kernel
#print axioms block_00110
theorem block_00111 : blockCheck caseLookup 7104 Case2288.rowBlock00111=true := by decide +kernel
#print axioms block_00111
theorem block_00112 : blockCheck caseLookup 7168 Case2288.rowBlock00112=true := by decide +kernel
#print axioms block_00112
theorem block_00113 : blockCheck caseLookup 7232 Case2288.rowBlock00113=true := by decide +kernel
#print axioms block_00113
theorem block_00114 : blockCheck caseLookup 7296 Case2288.rowBlock00114=true := by decide +kernel
#print axioms block_00114
theorem block_00115 : blockCheck caseLookup 7360 Case2288.rowBlock00115=true := by decide +kernel
#print axioms block_00115
theorem block_00116 : blockCheck caseLookup 7424 Case2288.rowBlock00116=true := by decide +kernel
#print axioms block_00116
theorem block_00117 : blockCheck caseLookup 7488 Case2288.rowBlock00117=true := by decide +kernel
#print axioms block_00117
theorem block_00118 : blockCheck caseLookup 7552 Case2288.rowBlock00118=true := by decide +kernel
#print axioms block_00118
theorem block_00119 : blockCheck caseLookup 7616 Case2288.rowBlock00119=true := by decide +kernel
#print axioms block_00119
theorem block_00120 : blockCheck caseLookup 7680 Case2288.rowBlock00120=true := by decide +kernel
#print axioms block_00120
theorem block_00121 : blockCheck caseLookup 7744 Case2288.rowBlock00121=true := by decide +kernel
#print axioms block_00121
theorem block_00122 : blockCheck caseLookup 7808 Case2288.rowBlock00122=true := by decide +kernel
#print axioms block_00122
theorem block_00123 : blockCheck caseLookup 7872 Case2288.rowBlock00123=true := by decide +kernel
#print axioms block_00123
theorem block_00124 : blockCheck caseLookup 7936 Case2288.rowBlock00124=true := by decide +kernel
#print axioms block_00124
theorem block_00125 : blockCheck caseLookup 8000 Case2288.rowBlock00125=true := by decide +kernel
#print axioms block_00125
theorem block_00126 : blockCheck caseLookup 8064 Case2288.rowBlock00126=true := by decide +kernel
#print axioms block_00126
theorem block_00127 : blockCheck caseLookup 8128 Case2288.rowBlock00127=true := by decide +kernel
#print axioms block_00127
theorem block_00128 : blockCheck caseLookup 8192 Case2288.rowBlock00128=true := by decide +kernel
#print axioms block_00128
theorem block_00129 : blockCheck caseLookup 8256 Case2288.rowBlock00129=true := by decide +kernel
#print axioms block_00129
theorem block_00130 : blockCheck caseLookup 8320 Case2288.rowBlock00130=true := by decide +kernel
#print axioms block_00130
theorem block_00131 : blockCheck caseLookup 8384 Case2288.rowBlock00131=true := by decide +kernel
#print axioms block_00131
theorem block_00132 : blockCheck caseLookup 8448 Case2288.rowBlock00132=true := by decide +kernel
#print axioms block_00132
theorem block_00133 : blockCheck caseLookup 8512 Case2288.rowBlock00133=true := by decide +kernel
#print axioms block_00133
theorem block_00134 : blockCheck caseLookup 8576 Case2288.rowBlock00134=true := by decide +kernel
#print axioms block_00134
theorem block_00135 : blockCheck caseLookup 8640 Case2288.rowBlock00135=true := by decide +kernel
#print axioms block_00135
theorem block_00136 : blockCheck caseLookup 8704 Case2288.rowBlock00136=true := by decide +kernel
#print axioms block_00136
theorem block_00137 : blockCheck caseLookup 8768 Case2288.rowBlock00137=true := by decide +kernel
#print axioms block_00137
theorem block_00138 : blockCheck caseLookup 8832 Case2288.rowBlock00138=true := by decide +kernel
#print axioms block_00138
theorem block_00139 : blockCheck caseLookup 8896 Case2288.rowBlock00139=true := by decide +kernel
#print axioms block_00139
theorem block_00140 : blockCheck caseLookup 8960 Case2288.rowBlock00140=true := by decide +kernel
#print axioms block_00140
theorem block_00141 : blockCheck caseLookup 9024 Case2288.rowBlock00141=true := by decide +kernel
#print axioms block_00141
theorem block_00142 : blockCheck caseLookup 9088 Case2288.rowBlock00142=true := by decide +kernel
#print axioms block_00142
theorem block_00143 : blockCheck caseLookup 9152 Case2288.rowBlock00143=true := by decide +kernel
#print axioms block_00143
theorem block_00144 : blockCheck caseLookup 9216 Case2288.rowBlock00144=true := by decide +kernel
#print axioms block_00144
theorem block_00145 : blockCheck caseLookup 9280 Case2288.rowBlock00145=true := by decide +kernel
#print axioms block_00145
theorem block_00146 : blockCheck caseLookup 9344 Case2288.rowBlock00146=true := by decide +kernel
#print axioms block_00146
theorem block_00147 : blockCheck caseLookup 9408 Case2288.rowBlock00147=true := by decide +kernel
#print axioms block_00147
theorem block_00148 : blockCheck caseLookup 9472 Case2288.rowBlock00148=true := by decide +kernel
#print axioms block_00148
theorem block_00149 : blockCheck caseLookup 9536 Case2288.rowBlock00149=true := by decide +kernel
#print axioms block_00149
theorem block_00150 : blockCheck caseLookup 9600 Case2288.rowBlock00150=true := by decide +kernel
#print axioms block_00150
theorem block_00151 : blockCheck caseLookup 9664 Case2288.rowBlock00151=true := by decide +kernel
#print axioms block_00151
theorem block_00152 : blockCheck caseLookup 9728 Case2288.rowBlock00152=true := by decide +kernel
#print axioms block_00152
theorem block_00153 : blockCheck caseLookup 9792 Case2288.rowBlock00153=true := by decide +kernel
#print axioms block_00153
theorem block_00154 : blockCheck caseLookup 9856 Case2288.rowBlock00154=true := by decide +kernel
#print axioms block_00154
theorem block_00155 : blockCheck caseLookup 9920 Case2288.rowBlock00155=true := by decide +kernel
#print axioms block_00155
theorem block_00156 : blockCheck caseLookup 9984 Case2288.rowBlock00156=true := by decide +kernel
#print axioms block_00156
theorem block_00157 : blockCheck caseLookup 10048 Case2288.rowBlock00157=true := by decide +kernel
#print axioms block_00157
theorem block_00158 : blockCheck caseLookup 10112 Case2288.rowBlock00158=true := by decide +kernel
#print axioms block_00158
theorem block_00159 : blockCheck caseLookup 10176 Case2288.rowBlock00159=true := by decide +kernel
#print axioms block_00159
theorem block_00160 : blockCheck caseLookup 10240 Case2288.rowBlock00160=true := by decide +kernel
#print axioms block_00160
theorem block_00161 : blockCheck caseLookup 10304 Case2288.rowBlock00161=true := by decide +kernel
#print axioms block_00161
theorem block_00162 : blockCheck caseLookup 10368 Case2288.rowBlock00162=true := by decide +kernel
#print axioms block_00162
theorem block_00163 : blockCheck caseLookup 10432 Case2288.rowBlock00163=true := by decide +kernel
#print axioms block_00163
theorem block_00164 : blockCheck caseLookup 10496 Case2288.rowBlock00164=true := by decide +kernel
#print axioms block_00164
theorem block_00165 : blockCheck caseLookup 10560 Case2288.rowBlock00165=true := by decide +kernel
#print axioms block_00165
theorem block_00166 : blockCheck caseLookup 10624 Case2288.rowBlock00166=true := by decide +kernel
#print axioms block_00166
theorem block_00167 : blockCheck caseLookup 10688 Case2288.rowBlock00167=true := by decide +kernel
#print axioms block_00167
theorem block_00168 : blockCheck caseLookup 10752 Case2288.rowBlock00168=true := by decide +kernel
#print axioms block_00168
theorem block_00169 : blockCheck caseLookup 10816 Case2288.rowBlock00169=true := by decide +kernel
#print axioms block_00169
theorem block_00170 : blockCheck caseLookup 10880 Case2288.rowBlock00170=true := by decide +kernel
#print axioms block_00170
theorem block_00171 : blockCheck caseLookup 10944 Case2288.rowBlock00171=true := by decide +kernel
#print axioms block_00171
theorem block_00172 : blockCheck caseLookup 11008 Case2288.rowBlock00172=true := by decide +kernel
#print axioms block_00172
theorem block_00173 : blockCheck caseLookup 11072 Case2288.rowBlock00173=true := by decide +kernel
#print axioms block_00173
theorem block_00174 : blockCheck caseLookup 11136 Case2288.rowBlock00174=true := by decide +kernel
#print axioms block_00174
theorem block_00175 : blockCheck caseLookup 11200 Case2288.rowBlock00175=true := by decide +kernel
#print axioms block_00175
theorem block_00176 : blockCheck caseLookup 11264 Case2288.rowBlock00176=true := by decide +kernel
#print axioms block_00176
theorem block_00177 : blockCheck caseLookup 11328 Case2288.rowBlock00177=true := by decide +kernel
#print axioms block_00177
theorem block_00178 : blockCheck caseLookup 11392 Case2288.rowBlock00178=true := by decide +kernel
#print axioms block_00178
theorem block_00179 : blockCheck caseLookup 11456 Case2288.rowBlock00179=true := by decide +kernel
#print axioms block_00179
theorem block_00180 : blockCheck caseLookup 11520 Case2288.rowBlock00180=true := by decide +kernel
#print axioms block_00180
theorem block_00181 : blockCheck caseLookup 11584 Case2288.rowBlock00181=true := by decide +kernel
#print axioms block_00181
theorem block_00182 : blockCheck caseLookup 11648 Case2288.rowBlock00182=true := by decide +kernel
#print axioms block_00182
theorem block_00183 : blockCheck caseLookup 11712 Case2288.rowBlock00183=true := by decide +kernel
#print axioms block_00183
theorem block_00184 : blockCheck caseLookup 11776 Case2288.rowBlock00184=true := by decide +kernel
#print axioms block_00184
theorem block_00185 : blockCheck caseLookup 11840 Case2288.rowBlock00185=true := by decide +kernel
#print axioms block_00185
theorem block_00186 : blockCheck caseLookup 11904 Case2288.rowBlock00186=true := by decide +kernel
#print axioms block_00186
theorem block_00187 : blockCheck caseLookup 11968 Case2288.rowBlock00187=true := by decide +kernel
#print axioms block_00187
theorem block_00188 : blockCheck caseLookup 12032 Case2288.rowBlock00188=true := by decide +kernel
#print axioms block_00188
theorem block_00189 : blockCheck caseLookup 12096 Case2288.rowBlock00189=true := by decide +kernel
#print axioms block_00189
theorem block_00190 : blockCheck caseLookup 12160 Case2288.rowBlock00190=true := by decide +kernel
#print axioms block_00190
theorem block_00191 : blockCheck caseLookup 12224 Case2288.rowBlock00191=true := by decide +kernel
#print axioms block_00191
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2288.rowBlock b)=true := by
  change b<192 at hb
  by_cases h96 : b<96
  ·
    by_cases h48 : b<48
    ·
      by_cases h24 : b<24
      ·
        by_cases h12 : b<12
        ·
          by_cases h6 : b<6
          ·
            by_cases h3 : b<3
            ·
              by_cases h1 : b<1
              ·
                have he : b=0 := by omega
                subst b
                change blockCheck caseLookup (64*0) Case2288.rowBlock00000=true
                exact block_00000
              ·
                by_cases h2 : b<2
                ·
                  have he : b=1 := by omega
                  subst b
                  change blockCheck caseLookup (64*1) Case2288.rowBlock00001=true
                  exact block_00001
                ·
                  have he : b=2 := by omega
                  subst b
                  change blockCheck caseLookup (64*2) Case2288.rowBlock00002=true
                  exact block_00002
            ·
              by_cases h4 : b<4
              ·
                have he : b=3 := by omega
                subst b
                change blockCheck caseLookup (64*3) Case2288.rowBlock00003=true
                exact block_00003
              ·
                by_cases h5 : b<5
                ·
                  have he : b=4 := by omega
                  subst b
                  change blockCheck caseLookup (64*4) Case2288.rowBlock00004=true
                  exact block_00004
                ·
                  have he : b=5 := by omega
                  subst b
                  change blockCheck caseLookup (64*5) Case2288.rowBlock00005=true
                  exact block_00005
          ·
            by_cases h9 : b<9
            ·
              by_cases h7 : b<7
              ·
                have he : b=6 := by omega
                subst b
                change blockCheck caseLookup (64*6) Case2288.rowBlock00006=true
                exact block_00006
              ·
                by_cases h8 : b<8
                ·
                  have he : b=7 := by omega
                  subst b
                  change blockCheck caseLookup (64*7) Case2288.rowBlock00007=true
                  exact block_00007
                ·
                  have he : b=8 := by omega
                  subst b
                  change blockCheck caseLookup (64*8) Case2288.rowBlock00008=true
                  exact block_00008
            ·
              by_cases h10 : b<10
              ·
                have he : b=9 := by omega
                subst b
                change blockCheck caseLookup (64*9) Case2288.rowBlock00009=true
                exact block_00009
              ·
                by_cases h11 : b<11
                ·
                  have he : b=10 := by omega
                  subst b
                  change blockCheck caseLookup (64*10) Case2288.rowBlock00010=true
                  exact block_00010
                ·
                  have he : b=11 := by omega
                  subst b
                  change blockCheck caseLookup (64*11) Case2288.rowBlock00011=true
                  exact block_00011
        ·
          by_cases h18 : b<18
          ·
            by_cases h15 : b<15
            ·
              by_cases h13 : b<13
              ·
                have he : b=12 := by omega
                subst b
                change blockCheck caseLookup (64*12) Case2288.rowBlock00012=true
                exact block_00012
              ·
                by_cases h14 : b<14
                ·
                  have he : b=13 := by omega
                  subst b
                  change blockCheck caseLookup (64*13) Case2288.rowBlock00013=true
                  exact block_00013
                ·
                  have he : b=14 := by omega
                  subst b
                  change blockCheck caseLookup (64*14) Case2288.rowBlock00014=true
                  exact block_00014
            ·
              by_cases h16 : b<16
              ·
                have he : b=15 := by omega
                subst b
                change blockCheck caseLookup (64*15) Case2288.rowBlock00015=true
                exact block_00015
              ·
                by_cases h17 : b<17
                ·
                  have he : b=16 := by omega
                  subst b
                  change blockCheck caseLookup (64*16) Case2288.rowBlock00016=true
                  exact block_00016
                ·
                  have he : b=17 := by omega
                  subst b
                  change blockCheck caseLookup (64*17) Case2288.rowBlock00017=true
                  exact block_00017
          ·
            by_cases h21 : b<21
            ·
              by_cases h19 : b<19
              ·
                have he : b=18 := by omega
                subst b
                change blockCheck caseLookup (64*18) Case2288.rowBlock00018=true
                exact block_00018
              ·
                by_cases h20 : b<20
                ·
                  have he : b=19 := by omega
                  subst b
                  change blockCheck caseLookup (64*19) Case2288.rowBlock00019=true
                  exact block_00019
                ·
                  have he : b=20 := by omega
                  subst b
                  change blockCheck caseLookup (64*20) Case2288.rowBlock00020=true
                  exact block_00020
            ·
              by_cases h22 : b<22
              ·
                have he : b=21 := by omega
                subst b
                change blockCheck caseLookup (64*21) Case2288.rowBlock00021=true
                exact block_00021
              ·
                by_cases h23 : b<23
                ·
                  have he : b=22 := by omega
                  subst b
                  change blockCheck caseLookup (64*22) Case2288.rowBlock00022=true
                  exact block_00022
                ·
                  have he : b=23 := by omega
                  subst b
                  change blockCheck caseLookup (64*23) Case2288.rowBlock00023=true
                  exact block_00023
      ·
        by_cases h36 : b<36
        ·
          by_cases h30 : b<30
          ·
            by_cases h27 : b<27
            ·
              by_cases h25 : b<25
              ·
                have he : b=24 := by omega
                subst b
                change blockCheck caseLookup (64*24) Case2288.rowBlock00024=true
                exact block_00024
              ·
                by_cases h26 : b<26
                ·
                  have he : b=25 := by omega
                  subst b
                  change blockCheck caseLookup (64*25) Case2288.rowBlock00025=true
                  exact block_00025
                ·
                  have he : b=26 := by omega
                  subst b
                  change blockCheck caseLookup (64*26) Case2288.rowBlock00026=true
                  exact block_00026
            ·
              by_cases h28 : b<28
              ·
                have he : b=27 := by omega
                subst b
                change blockCheck caseLookup (64*27) Case2288.rowBlock00027=true
                exact block_00027
              ·
                by_cases h29 : b<29
                ·
                  have he : b=28 := by omega
                  subst b
                  change blockCheck caseLookup (64*28) Case2288.rowBlock00028=true
                  exact block_00028
                ·
                  have he : b=29 := by omega
                  subst b
                  change blockCheck caseLookup (64*29) Case2288.rowBlock00029=true
                  exact block_00029
          ·
            by_cases h33 : b<33
            ·
              by_cases h31 : b<31
              ·
                have he : b=30 := by omega
                subst b
                change blockCheck caseLookup (64*30) Case2288.rowBlock00030=true
                exact block_00030
              ·
                by_cases h32 : b<32
                ·
                  have he : b=31 := by omega
                  subst b
                  change blockCheck caseLookup (64*31) Case2288.rowBlock00031=true
                  exact block_00031
                ·
                  have he : b=32 := by omega
                  subst b
                  change blockCheck caseLookup (64*32) Case2288.rowBlock00032=true
                  exact block_00032
            ·
              by_cases h34 : b<34
              ·
                have he : b=33 := by omega
                subst b
                change blockCheck caseLookup (64*33) Case2288.rowBlock00033=true
                exact block_00033
              ·
                by_cases h35 : b<35
                ·
                  have he : b=34 := by omega
                  subst b
                  change blockCheck caseLookup (64*34) Case2288.rowBlock00034=true
                  exact block_00034
                ·
                  have he : b=35 := by omega
                  subst b
                  change blockCheck caseLookup (64*35) Case2288.rowBlock00035=true
                  exact block_00035
        ·
          by_cases h42 : b<42
          ·
            by_cases h39 : b<39
            ·
              by_cases h37 : b<37
              ·
                have he : b=36 := by omega
                subst b
                change blockCheck caseLookup (64*36) Case2288.rowBlock00036=true
                exact block_00036
              ·
                by_cases h38 : b<38
                ·
                  have he : b=37 := by omega
                  subst b
                  change blockCheck caseLookup (64*37) Case2288.rowBlock00037=true
                  exact block_00037
                ·
                  have he : b=38 := by omega
                  subst b
                  change blockCheck caseLookup (64*38) Case2288.rowBlock00038=true
                  exact block_00038
            ·
              by_cases h40 : b<40
              ·
                have he : b=39 := by omega
                subst b
                change blockCheck caseLookup (64*39) Case2288.rowBlock00039=true
                exact block_00039
              ·
                by_cases h41 : b<41
                ·
                  have he : b=40 := by omega
                  subst b
                  change blockCheck caseLookup (64*40) Case2288.rowBlock00040=true
                  exact block_00040
                ·
                  have he : b=41 := by omega
                  subst b
                  change blockCheck caseLookup (64*41) Case2288.rowBlock00041=true
                  exact block_00041
          ·
            by_cases h45 : b<45
            ·
              by_cases h43 : b<43
              ·
                have he : b=42 := by omega
                subst b
                change blockCheck caseLookup (64*42) Case2288.rowBlock00042=true
                exact block_00042
              ·
                by_cases h44 : b<44
                ·
                  have he : b=43 := by omega
                  subst b
                  change blockCheck caseLookup (64*43) Case2288.rowBlock00043=true
                  exact block_00043
                ·
                  have he : b=44 := by omega
                  subst b
                  change blockCheck caseLookup (64*44) Case2288.rowBlock00044=true
                  exact block_00044
            ·
              by_cases h46 : b<46
              ·
                have he : b=45 := by omega
                subst b
                change blockCheck caseLookup (64*45) Case2288.rowBlock00045=true
                exact block_00045
              ·
                by_cases h47 : b<47
                ·
                  have he : b=46 := by omega
                  subst b
                  change blockCheck caseLookup (64*46) Case2288.rowBlock00046=true
                  exact block_00046
                ·
                  have he : b=47 := by omega
                  subst b
                  change blockCheck caseLookup (64*47) Case2288.rowBlock00047=true
                  exact block_00047
    ·
      by_cases h72 : b<72
      ·
        by_cases h60 : b<60
        ·
          by_cases h54 : b<54
          ·
            by_cases h51 : b<51
            ·
              by_cases h49 : b<49
              ·
                have he : b=48 := by omega
                subst b
                change blockCheck caseLookup (64*48) Case2288.rowBlock00048=true
                exact block_00048
              ·
                by_cases h50 : b<50
                ·
                  have he : b=49 := by omega
                  subst b
                  change blockCheck caseLookup (64*49) Case2288.rowBlock00049=true
                  exact block_00049
                ·
                  have he : b=50 := by omega
                  subst b
                  change blockCheck caseLookup (64*50) Case2288.rowBlock00050=true
                  exact block_00050
            ·
              by_cases h52 : b<52
              ·
                have he : b=51 := by omega
                subst b
                change blockCheck caseLookup (64*51) Case2288.rowBlock00051=true
                exact block_00051
              ·
                by_cases h53 : b<53
                ·
                  have he : b=52 := by omega
                  subst b
                  change blockCheck caseLookup (64*52) Case2288.rowBlock00052=true
                  exact block_00052
                ·
                  have he : b=53 := by omega
                  subst b
                  change blockCheck caseLookup (64*53) Case2288.rowBlock00053=true
                  exact block_00053
          ·
            by_cases h57 : b<57
            ·
              by_cases h55 : b<55
              ·
                have he : b=54 := by omega
                subst b
                change blockCheck caseLookup (64*54) Case2288.rowBlock00054=true
                exact block_00054
              ·
                by_cases h56 : b<56
                ·
                  have he : b=55 := by omega
                  subst b
                  change blockCheck caseLookup (64*55) Case2288.rowBlock00055=true
                  exact block_00055
                ·
                  have he : b=56 := by omega
                  subst b
                  change blockCheck caseLookup (64*56) Case2288.rowBlock00056=true
                  exact block_00056
            ·
              by_cases h58 : b<58
              ·
                have he : b=57 := by omega
                subst b
                change blockCheck caseLookup (64*57) Case2288.rowBlock00057=true
                exact block_00057
              ·
                by_cases h59 : b<59
                ·
                  have he : b=58 := by omega
                  subst b
                  change blockCheck caseLookup (64*58) Case2288.rowBlock00058=true
                  exact block_00058
                ·
                  have he : b=59 := by omega
                  subst b
                  change blockCheck caseLookup (64*59) Case2288.rowBlock00059=true
                  exact block_00059
        ·
          by_cases h66 : b<66
          ·
            by_cases h63 : b<63
            ·
              by_cases h61 : b<61
              ·
                have he : b=60 := by omega
                subst b
                change blockCheck caseLookup (64*60) Case2288.rowBlock00060=true
                exact block_00060
              ·
                by_cases h62 : b<62
                ·
                  have he : b=61 := by omega
                  subst b
                  change blockCheck caseLookup (64*61) Case2288.rowBlock00061=true
                  exact block_00061
                ·
                  have he : b=62 := by omega
                  subst b
                  change blockCheck caseLookup (64*62) Case2288.rowBlock00062=true
                  exact block_00062
            ·
              by_cases h64 : b<64
              ·
                have he : b=63 := by omega
                subst b
                change blockCheck caseLookup (64*63) Case2288.rowBlock00063=true
                exact block_00063
              ·
                by_cases h65 : b<65
                ·
                  have he : b=64 := by omega
                  subst b
                  change blockCheck caseLookup (64*64) Case2288.rowBlock00064=true
                  exact block_00064
                ·
                  have he : b=65 := by omega
                  subst b
                  change blockCheck caseLookup (64*65) Case2288.rowBlock00065=true
                  exact block_00065
          ·
            by_cases h69 : b<69
            ·
              by_cases h67 : b<67
              ·
                have he : b=66 := by omega
                subst b
                change blockCheck caseLookup (64*66) Case2288.rowBlock00066=true
                exact block_00066
              ·
                by_cases h68 : b<68
                ·
                  have he : b=67 := by omega
                  subst b
                  change blockCheck caseLookup (64*67) Case2288.rowBlock00067=true
                  exact block_00067
                ·
                  have he : b=68 := by omega
                  subst b
                  change blockCheck caseLookup (64*68) Case2288.rowBlock00068=true
                  exact block_00068
            ·
              by_cases h70 : b<70
              ·
                have he : b=69 := by omega
                subst b
                change blockCheck caseLookup (64*69) Case2288.rowBlock00069=true
                exact block_00069
              ·
                by_cases h71 : b<71
                ·
                  have he : b=70 := by omega
                  subst b
                  change blockCheck caseLookup (64*70) Case2288.rowBlock00070=true
                  exact block_00070
                ·
                  have he : b=71 := by omega
                  subst b
                  change blockCheck caseLookup (64*71) Case2288.rowBlock00071=true
                  exact block_00071
      ·
        by_cases h84 : b<84
        ·
          by_cases h78 : b<78
          ·
            by_cases h75 : b<75
            ·
              by_cases h73 : b<73
              ·
                have he : b=72 := by omega
                subst b
                change blockCheck caseLookup (64*72) Case2288.rowBlock00072=true
                exact block_00072
              ·
                by_cases h74 : b<74
                ·
                  have he : b=73 := by omega
                  subst b
                  change blockCheck caseLookup (64*73) Case2288.rowBlock00073=true
                  exact block_00073
                ·
                  have he : b=74 := by omega
                  subst b
                  change blockCheck caseLookup (64*74) Case2288.rowBlock00074=true
                  exact block_00074
            ·
              by_cases h76 : b<76
              ·
                have he : b=75 := by omega
                subst b
                change blockCheck caseLookup (64*75) Case2288.rowBlock00075=true
                exact block_00075
              ·
                by_cases h77 : b<77
                ·
                  have he : b=76 := by omega
                  subst b
                  change blockCheck caseLookup (64*76) Case2288.rowBlock00076=true
                  exact block_00076
                ·
                  have he : b=77 := by omega
                  subst b
                  change blockCheck caseLookup (64*77) Case2288.rowBlock00077=true
                  exact block_00077
          ·
            by_cases h81 : b<81
            ·
              by_cases h79 : b<79
              ·
                have he : b=78 := by omega
                subst b
                change blockCheck caseLookup (64*78) Case2288.rowBlock00078=true
                exact block_00078
              ·
                by_cases h80 : b<80
                ·
                  have he : b=79 := by omega
                  subst b
                  change blockCheck caseLookup (64*79) Case2288.rowBlock00079=true
                  exact block_00079
                ·
                  have he : b=80 := by omega
                  subst b
                  change blockCheck caseLookup (64*80) Case2288.rowBlock00080=true
                  exact block_00080
            ·
              by_cases h82 : b<82
              ·
                have he : b=81 := by omega
                subst b
                change blockCheck caseLookup (64*81) Case2288.rowBlock00081=true
                exact block_00081
              ·
                by_cases h83 : b<83
                ·
                  have he : b=82 := by omega
                  subst b
                  change blockCheck caseLookup (64*82) Case2288.rowBlock00082=true
                  exact block_00082
                ·
                  have he : b=83 := by omega
                  subst b
                  change blockCheck caseLookup (64*83) Case2288.rowBlock00083=true
                  exact block_00083
        ·
          by_cases h90 : b<90
          ·
            by_cases h87 : b<87
            ·
              by_cases h85 : b<85
              ·
                have he : b=84 := by omega
                subst b
                change blockCheck caseLookup (64*84) Case2288.rowBlock00084=true
                exact block_00084
              ·
                by_cases h86 : b<86
                ·
                  have he : b=85 := by omega
                  subst b
                  change blockCheck caseLookup (64*85) Case2288.rowBlock00085=true
                  exact block_00085
                ·
                  have he : b=86 := by omega
                  subst b
                  change blockCheck caseLookup (64*86) Case2288.rowBlock00086=true
                  exact block_00086
            ·
              by_cases h88 : b<88
              ·
                have he : b=87 := by omega
                subst b
                change blockCheck caseLookup (64*87) Case2288.rowBlock00087=true
                exact block_00087
              ·
                by_cases h89 : b<89
                ·
                  have he : b=88 := by omega
                  subst b
                  change blockCheck caseLookup (64*88) Case2288.rowBlock00088=true
                  exact block_00088
                ·
                  have he : b=89 := by omega
                  subst b
                  change blockCheck caseLookup (64*89) Case2288.rowBlock00089=true
                  exact block_00089
          ·
            by_cases h93 : b<93
            ·
              by_cases h91 : b<91
              ·
                have he : b=90 := by omega
                subst b
                change blockCheck caseLookup (64*90) Case2288.rowBlock00090=true
                exact block_00090
              ·
                by_cases h92 : b<92
                ·
                  have he : b=91 := by omega
                  subst b
                  change blockCheck caseLookup (64*91) Case2288.rowBlock00091=true
                  exact block_00091
                ·
                  have he : b=92 := by omega
                  subst b
                  change blockCheck caseLookup (64*92) Case2288.rowBlock00092=true
                  exact block_00092
            ·
              by_cases h94 : b<94
              ·
                have he : b=93 := by omega
                subst b
                change blockCheck caseLookup (64*93) Case2288.rowBlock00093=true
                exact block_00093
              ·
                by_cases h95 : b<95
                ·
                  have he : b=94 := by omega
                  subst b
                  change blockCheck caseLookup (64*94) Case2288.rowBlock00094=true
                  exact block_00094
                ·
                  have he : b=95 := by omega
                  subst b
                  change blockCheck caseLookup (64*95) Case2288.rowBlock00095=true
                  exact block_00095
  ·
    by_cases h144 : b<144
    ·
      by_cases h120 : b<120
      ·
        by_cases h108 : b<108
        ·
          by_cases h102 : b<102
          ·
            by_cases h99 : b<99
            ·
              by_cases h97 : b<97
              ·
                have he : b=96 := by omega
                subst b
                change blockCheck caseLookup (64*96) Case2288.rowBlock00096=true
                exact block_00096
              ·
                by_cases h98 : b<98
                ·
                  have he : b=97 := by omega
                  subst b
                  change blockCheck caseLookup (64*97) Case2288.rowBlock00097=true
                  exact block_00097
                ·
                  have he : b=98 := by omega
                  subst b
                  change blockCheck caseLookup (64*98) Case2288.rowBlock00098=true
                  exact block_00098
            ·
              by_cases h100 : b<100
              ·
                have he : b=99 := by omega
                subst b
                change blockCheck caseLookup (64*99) Case2288.rowBlock00099=true
                exact block_00099
              ·
                by_cases h101 : b<101
                ·
                  have he : b=100 := by omega
                  subst b
                  change blockCheck caseLookup (64*100) Case2288.rowBlock00100=true
                  exact block_00100
                ·
                  have he : b=101 := by omega
                  subst b
                  change blockCheck caseLookup (64*101) Case2288.rowBlock00101=true
                  exact block_00101
          ·
            by_cases h105 : b<105
            ·
              by_cases h103 : b<103
              ·
                have he : b=102 := by omega
                subst b
                change blockCheck caseLookup (64*102) Case2288.rowBlock00102=true
                exact block_00102
              ·
                by_cases h104 : b<104
                ·
                  have he : b=103 := by omega
                  subst b
                  change blockCheck caseLookup (64*103) Case2288.rowBlock00103=true
                  exact block_00103
                ·
                  have he : b=104 := by omega
                  subst b
                  change blockCheck caseLookup (64*104) Case2288.rowBlock00104=true
                  exact block_00104
            ·
              by_cases h106 : b<106
              ·
                have he : b=105 := by omega
                subst b
                change blockCheck caseLookup (64*105) Case2288.rowBlock00105=true
                exact block_00105
              ·
                by_cases h107 : b<107
                ·
                  have he : b=106 := by omega
                  subst b
                  change blockCheck caseLookup (64*106) Case2288.rowBlock00106=true
                  exact block_00106
                ·
                  have he : b=107 := by omega
                  subst b
                  change blockCheck caseLookup (64*107) Case2288.rowBlock00107=true
                  exact block_00107
        ·
          by_cases h114 : b<114
          ·
            by_cases h111 : b<111
            ·
              by_cases h109 : b<109
              ·
                have he : b=108 := by omega
                subst b
                change blockCheck caseLookup (64*108) Case2288.rowBlock00108=true
                exact block_00108
              ·
                by_cases h110 : b<110
                ·
                  have he : b=109 := by omega
                  subst b
                  change blockCheck caseLookup (64*109) Case2288.rowBlock00109=true
                  exact block_00109
                ·
                  have he : b=110 := by omega
                  subst b
                  change blockCheck caseLookup (64*110) Case2288.rowBlock00110=true
                  exact block_00110
            ·
              by_cases h112 : b<112
              ·
                have he : b=111 := by omega
                subst b
                change blockCheck caseLookup (64*111) Case2288.rowBlock00111=true
                exact block_00111
              ·
                by_cases h113 : b<113
                ·
                  have he : b=112 := by omega
                  subst b
                  change blockCheck caseLookup (64*112) Case2288.rowBlock00112=true
                  exact block_00112
                ·
                  have he : b=113 := by omega
                  subst b
                  change blockCheck caseLookup (64*113) Case2288.rowBlock00113=true
                  exact block_00113
          ·
            by_cases h117 : b<117
            ·
              by_cases h115 : b<115
              ·
                have he : b=114 := by omega
                subst b
                change blockCheck caseLookup (64*114) Case2288.rowBlock00114=true
                exact block_00114
              ·
                by_cases h116 : b<116
                ·
                  have he : b=115 := by omega
                  subst b
                  change blockCheck caseLookup (64*115) Case2288.rowBlock00115=true
                  exact block_00115
                ·
                  have he : b=116 := by omega
                  subst b
                  change blockCheck caseLookup (64*116) Case2288.rowBlock00116=true
                  exact block_00116
            ·
              by_cases h118 : b<118
              ·
                have he : b=117 := by omega
                subst b
                change blockCheck caseLookup (64*117) Case2288.rowBlock00117=true
                exact block_00117
              ·
                by_cases h119 : b<119
                ·
                  have he : b=118 := by omega
                  subst b
                  change blockCheck caseLookup (64*118) Case2288.rowBlock00118=true
                  exact block_00118
                ·
                  have he : b=119 := by omega
                  subst b
                  change blockCheck caseLookup (64*119) Case2288.rowBlock00119=true
                  exact block_00119
      ·
        by_cases h132 : b<132
        ·
          by_cases h126 : b<126
          ·
            by_cases h123 : b<123
            ·
              by_cases h121 : b<121
              ·
                have he : b=120 := by omega
                subst b
                change blockCheck caseLookup (64*120) Case2288.rowBlock00120=true
                exact block_00120
              ·
                by_cases h122 : b<122
                ·
                  have he : b=121 := by omega
                  subst b
                  change blockCheck caseLookup (64*121) Case2288.rowBlock00121=true
                  exact block_00121
                ·
                  have he : b=122 := by omega
                  subst b
                  change blockCheck caseLookup (64*122) Case2288.rowBlock00122=true
                  exact block_00122
            ·
              by_cases h124 : b<124
              ·
                have he : b=123 := by omega
                subst b
                change blockCheck caseLookup (64*123) Case2288.rowBlock00123=true
                exact block_00123
              ·
                by_cases h125 : b<125
                ·
                  have he : b=124 := by omega
                  subst b
                  change blockCheck caseLookup (64*124) Case2288.rowBlock00124=true
                  exact block_00124
                ·
                  have he : b=125 := by omega
                  subst b
                  change blockCheck caseLookup (64*125) Case2288.rowBlock00125=true
                  exact block_00125
          ·
            by_cases h129 : b<129
            ·
              by_cases h127 : b<127
              ·
                have he : b=126 := by omega
                subst b
                change blockCheck caseLookup (64*126) Case2288.rowBlock00126=true
                exact block_00126
              ·
                by_cases h128 : b<128
                ·
                  have he : b=127 := by omega
                  subst b
                  change blockCheck caseLookup (64*127) Case2288.rowBlock00127=true
                  exact block_00127
                ·
                  have he : b=128 := by omega
                  subst b
                  change blockCheck caseLookup (64*128) Case2288.rowBlock00128=true
                  exact block_00128
            ·
              by_cases h130 : b<130
              ·
                have he : b=129 := by omega
                subst b
                change blockCheck caseLookup (64*129) Case2288.rowBlock00129=true
                exact block_00129
              ·
                by_cases h131 : b<131
                ·
                  have he : b=130 := by omega
                  subst b
                  change blockCheck caseLookup (64*130) Case2288.rowBlock00130=true
                  exact block_00130
                ·
                  have he : b=131 := by omega
                  subst b
                  change blockCheck caseLookup (64*131) Case2288.rowBlock00131=true
                  exact block_00131
        ·
          by_cases h138 : b<138
          ·
            by_cases h135 : b<135
            ·
              by_cases h133 : b<133
              ·
                have he : b=132 := by omega
                subst b
                change blockCheck caseLookup (64*132) Case2288.rowBlock00132=true
                exact block_00132
              ·
                by_cases h134 : b<134
                ·
                  have he : b=133 := by omega
                  subst b
                  change blockCheck caseLookup (64*133) Case2288.rowBlock00133=true
                  exact block_00133
                ·
                  have he : b=134 := by omega
                  subst b
                  change blockCheck caseLookup (64*134) Case2288.rowBlock00134=true
                  exact block_00134
            ·
              by_cases h136 : b<136
              ·
                have he : b=135 := by omega
                subst b
                change blockCheck caseLookup (64*135) Case2288.rowBlock00135=true
                exact block_00135
              ·
                by_cases h137 : b<137
                ·
                  have he : b=136 := by omega
                  subst b
                  change blockCheck caseLookup (64*136) Case2288.rowBlock00136=true
                  exact block_00136
                ·
                  have he : b=137 := by omega
                  subst b
                  change blockCheck caseLookup (64*137) Case2288.rowBlock00137=true
                  exact block_00137
          ·
            by_cases h141 : b<141
            ·
              by_cases h139 : b<139
              ·
                have he : b=138 := by omega
                subst b
                change blockCheck caseLookup (64*138) Case2288.rowBlock00138=true
                exact block_00138
              ·
                by_cases h140 : b<140
                ·
                  have he : b=139 := by omega
                  subst b
                  change blockCheck caseLookup (64*139) Case2288.rowBlock00139=true
                  exact block_00139
                ·
                  have he : b=140 := by omega
                  subst b
                  change blockCheck caseLookup (64*140) Case2288.rowBlock00140=true
                  exact block_00140
            ·
              by_cases h142 : b<142
              ·
                have he : b=141 := by omega
                subst b
                change blockCheck caseLookup (64*141) Case2288.rowBlock00141=true
                exact block_00141
              ·
                by_cases h143 : b<143
                ·
                  have he : b=142 := by omega
                  subst b
                  change blockCheck caseLookup (64*142) Case2288.rowBlock00142=true
                  exact block_00142
                ·
                  have he : b=143 := by omega
                  subst b
                  change blockCheck caseLookup (64*143) Case2288.rowBlock00143=true
                  exact block_00143
    ·
      by_cases h168 : b<168
      ·
        by_cases h156 : b<156
        ·
          by_cases h150 : b<150
          ·
            by_cases h147 : b<147
            ·
              by_cases h145 : b<145
              ·
                have he : b=144 := by omega
                subst b
                change blockCheck caseLookup (64*144) Case2288.rowBlock00144=true
                exact block_00144
              ·
                by_cases h146 : b<146
                ·
                  have he : b=145 := by omega
                  subst b
                  change blockCheck caseLookup (64*145) Case2288.rowBlock00145=true
                  exact block_00145
                ·
                  have he : b=146 := by omega
                  subst b
                  change blockCheck caseLookup (64*146) Case2288.rowBlock00146=true
                  exact block_00146
            ·
              by_cases h148 : b<148
              ·
                have he : b=147 := by omega
                subst b
                change blockCheck caseLookup (64*147) Case2288.rowBlock00147=true
                exact block_00147
              ·
                by_cases h149 : b<149
                ·
                  have he : b=148 := by omega
                  subst b
                  change blockCheck caseLookup (64*148) Case2288.rowBlock00148=true
                  exact block_00148
                ·
                  have he : b=149 := by omega
                  subst b
                  change blockCheck caseLookup (64*149) Case2288.rowBlock00149=true
                  exact block_00149
          ·
            by_cases h153 : b<153
            ·
              by_cases h151 : b<151
              ·
                have he : b=150 := by omega
                subst b
                change blockCheck caseLookup (64*150) Case2288.rowBlock00150=true
                exact block_00150
              ·
                by_cases h152 : b<152
                ·
                  have he : b=151 := by omega
                  subst b
                  change blockCheck caseLookup (64*151) Case2288.rowBlock00151=true
                  exact block_00151
                ·
                  have he : b=152 := by omega
                  subst b
                  change blockCheck caseLookup (64*152) Case2288.rowBlock00152=true
                  exact block_00152
            ·
              by_cases h154 : b<154
              ·
                have he : b=153 := by omega
                subst b
                change blockCheck caseLookup (64*153) Case2288.rowBlock00153=true
                exact block_00153
              ·
                by_cases h155 : b<155
                ·
                  have he : b=154 := by omega
                  subst b
                  change blockCheck caseLookup (64*154) Case2288.rowBlock00154=true
                  exact block_00154
                ·
                  have he : b=155 := by omega
                  subst b
                  change blockCheck caseLookup (64*155) Case2288.rowBlock00155=true
                  exact block_00155
        ·
          by_cases h162 : b<162
          ·
            by_cases h159 : b<159
            ·
              by_cases h157 : b<157
              ·
                have he : b=156 := by omega
                subst b
                change blockCheck caseLookup (64*156) Case2288.rowBlock00156=true
                exact block_00156
              ·
                by_cases h158 : b<158
                ·
                  have he : b=157 := by omega
                  subst b
                  change blockCheck caseLookup (64*157) Case2288.rowBlock00157=true
                  exact block_00157
                ·
                  have he : b=158 := by omega
                  subst b
                  change blockCheck caseLookup (64*158) Case2288.rowBlock00158=true
                  exact block_00158
            ·
              by_cases h160 : b<160
              ·
                have he : b=159 := by omega
                subst b
                change blockCheck caseLookup (64*159) Case2288.rowBlock00159=true
                exact block_00159
              ·
                by_cases h161 : b<161
                ·
                  have he : b=160 := by omega
                  subst b
                  change blockCheck caseLookup (64*160) Case2288.rowBlock00160=true
                  exact block_00160
                ·
                  have he : b=161 := by omega
                  subst b
                  change blockCheck caseLookup (64*161) Case2288.rowBlock00161=true
                  exact block_00161
          ·
            by_cases h165 : b<165
            ·
              by_cases h163 : b<163
              ·
                have he : b=162 := by omega
                subst b
                change blockCheck caseLookup (64*162) Case2288.rowBlock00162=true
                exact block_00162
              ·
                by_cases h164 : b<164
                ·
                  have he : b=163 := by omega
                  subst b
                  change blockCheck caseLookup (64*163) Case2288.rowBlock00163=true
                  exact block_00163
                ·
                  have he : b=164 := by omega
                  subst b
                  change blockCheck caseLookup (64*164) Case2288.rowBlock00164=true
                  exact block_00164
            ·
              by_cases h166 : b<166
              ·
                have he : b=165 := by omega
                subst b
                change blockCheck caseLookup (64*165) Case2288.rowBlock00165=true
                exact block_00165
              ·
                by_cases h167 : b<167
                ·
                  have he : b=166 := by omega
                  subst b
                  change blockCheck caseLookup (64*166) Case2288.rowBlock00166=true
                  exact block_00166
                ·
                  have he : b=167 := by omega
                  subst b
                  change blockCheck caseLookup (64*167) Case2288.rowBlock00167=true
                  exact block_00167
      ·
        by_cases h180 : b<180
        ·
          by_cases h174 : b<174
          ·
            by_cases h171 : b<171
            ·
              by_cases h169 : b<169
              ·
                have he : b=168 := by omega
                subst b
                change blockCheck caseLookup (64*168) Case2288.rowBlock00168=true
                exact block_00168
              ·
                by_cases h170 : b<170
                ·
                  have he : b=169 := by omega
                  subst b
                  change blockCheck caseLookup (64*169) Case2288.rowBlock00169=true
                  exact block_00169
                ·
                  have he : b=170 := by omega
                  subst b
                  change blockCheck caseLookup (64*170) Case2288.rowBlock00170=true
                  exact block_00170
            ·
              by_cases h172 : b<172
              ·
                have he : b=171 := by omega
                subst b
                change blockCheck caseLookup (64*171) Case2288.rowBlock00171=true
                exact block_00171
              ·
                by_cases h173 : b<173
                ·
                  have he : b=172 := by omega
                  subst b
                  change blockCheck caseLookup (64*172) Case2288.rowBlock00172=true
                  exact block_00172
                ·
                  have he : b=173 := by omega
                  subst b
                  change blockCheck caseLookup (64*173) Case2288.rowBlock00173=true
                  exact block_00173
          ·
            by_cases h177 : b<177
            ·
              by_cases h175 : b<175
              ·
                have he : b=174 := by omega
                subst b
                change blockCheck caseLookup (64*174) Case2288.rowBlock00174=true
                exact block_00174
              ·
                by_cases h176 : b<176
                ·
                  have he : b=175 := by omega
                  subst b
                  change blockCheck caseLookup (64*175) Case2288.rowBlock00175=true
                  exact block_00175
                ·
                  have he : b=176 := by omega
                  subst b
                  change blockCheck caseLookup (64*176) Case2288.rowBlock00176=true
                  exact block_00176
            ·
              by_cases h178 : b<178
              ·
                have he : b=177 := by omega
                subst b
                change blockCheck caseLookup (64*177) Case2288.rowBlock00177=true
                exact block_00177
              ·
                by_cases h179 : b<179
                ·
                  have he : b=178 := by omega
                  subst b
                  change blockCheck caseLookup (64*178) Case2288.rowBlock00178=true
                  exact block_00178
                ·
                  have he : b=179 := by omega
                  subst b
                  change blockCheck caseLookup (64*179) Case2288.rowBlock00179=true
                  exact block_00179
        ·
          by_cases h186 : b<186
          ·
            by_cases h183 : b<183
            ·
              by_cases h181 : b<181
              ·
                have he : b=180 := by omega
                subst b
                change blockCheck caseLookup (64*180) Case2288.rowBlock00180=true
                exact block_00180
              ·
                by_cases h182 : b<182
                ·
                  have he : b=181 := by omega
                  subst b
                  change blockCheck caseLookup (64*181) Case2288.rowBlock00181=true
                  exact block_00181
                ·
                  have he : b=182 := by omega
                  subst b
                  change blockCheck caseLookup (64*182) Case2288.rowBlock00182=true
                  exact block_00182
            ·
              by_cases h184 : b<184
              ·
                have he : b=183 := by omega
                subst b
                change blockCheck caseLookup (64*183) Case2288.rowBlock00183=true
                exact block_00183
              ·
                by_cases h185 : b<185
                ·
                  have he : b=184 := by omega
                  subst b
                  change blockCheck caseLookup (64*184) Case2288.rowBlock00184=true
                  exact block_00184
                ·
                  have he : b=185 := by omega
                  subst b
                  change blockCheck caseLookup (64*185) Case2288.rowBlock00185=true
                  exact block_00185
          ·
            by_cases h189 : b<189
            ·
              by_cases h187 : b<187
              ·
                have he : b=186 := by omega
                subst b
                change blockCheck caseLookup (64*186) Case2288.rowBlock00186=true
                exact block_00186
              ·
                by_cases h188 : b<188
                ·
                  have he : b=187 := by omega
                  subst b
                  change blockCheck caseLookup (64*187) Case2288.rowBlock00187=true
                  exact block_00187
                ·
                  have he : b=188 := by omega
                  subst b
                  change blockCheck caseLookup (64*188) Case2288.rowBlock00188=true
                  exact block_00188
            ·
              by_cases h190 : b<190
              ·
                have he : b=189 := by omega
                subst b
                change blockCheck caseLookup (64*189) Case2288.rowBlock00189=true
                exact block_00189
              ·
                by_cases h191 : b<191
                ·
                  have he : b=190 := by omega
                  subst b
                  change blockCheck caseLookup (64*190) Case2288.rowBlock00190=true
                  exact block_00190
                ·
                  have he : b=191 := by omega
                  subst b
                  change blockCheck caseLookup (64*191) Case2288.rowBlock00191=true
                  exact block_00191
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2288.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2288.nodeCount Case2288.getRow Case2288.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2288.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2288.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2288.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2288
namespace TanukiP62.OutputGraphBranchCover.SplitCase2289
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2289.nodeCount Case2289.getRow Case2289.getWeight
theorem root_bound : Case2289.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2289.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2289.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2289.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2289.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2289.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2289.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2289.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2289.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2289.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case2289.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case2289.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case2289.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case2289.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case2289.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case2289.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case2289.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case2289.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case2289.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case2289.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case2289.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case2289.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case2289.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case2289.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case2289.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case2289.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case2289.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case2289.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case2289.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case2289.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case2289.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case2289.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case2289.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case2289.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case2289.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case2289.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case2289.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem block_00031 : blockCheck caseLookup 1984 Case2289.rowBlock00031=true := by decide +kernel
#print axioms block_00031
theorem block_00032 : blockCheck caseLookup 2048 Case2289.rowBlock00032=true := by decide +kernel
#print axioms block_00032
theorem block_00033 : blockCheck caseLookup 2112 Case2289.rowBlock00033=true := by decide +kernel
#print axioms block_00033
theorem block_00034 : blockCheck caseLookup 2176 Case2289.rowBlock00034=true := by decide +kernel
#print axioms block_00034
theorem block_00035 : blockCheck caseLookup 2240 Case2289.rowBlock00035=true := by decide +kernel
#print axioms block_00035
theorem block_00036 : blockCheck caseLookup 2304 Case2289.rowBlock00036=true := by decide +kernel
#print axioms block_00036
theorem block_00037 : blockCheck caseLookup 2368 Case2289.rowBlock00037=true := by decide +kernel
#print axioms block_00037
theorem block_00038 : blockCheck caseLookup 2432 Case2289.rowBlock00038=true := by decide +kernel
#print axioms block_00038
theorem block_00039 : blockCheck caseLookup 2496 Case2289.rowBlock00039=true := by decide +kernel
#print axioms block_00039
theorem block_00040 : blockCheck caseLookup 2560 Case2289.rowBlock00040=true := by decide +kernel
#print axioms block_00040
theorem block_00041 : blockCheck caseLookup 2624 Case2289.rowBlock00041=true := by decide +kernel
#print axioms block_00041
theorem block_00042 : blockCheck caseLookup 2688 Case2289.rowBlock00042=true := by decide +kernel
#print axioms block_00042
theorem block_00043 : blockCheck caseLookup 2752 Case2289.rowBlock00043=true := by decide +kernel
#print axioms block_00043
theorem block_00044 : blockCheck caseLookup 2816 Case2289.rowBlock00044=true := by decide +kernel
#print axioms block_00044
theorem block_00045 : blockCheck caseLookup 2880 Case2289.rowBlock00045=true := by decide +kernel
#print axioms block_00045
theorem block_00046 : blockCheck caseLookup 2944 Case2289.rowBlock00046=true := by decide +kernel
#print axioms block_00046
theorem block_00047 : blockCheck caseLookup 3008 Case2289.rowBlock00047=true := by decide +kernel
#print axioms block_00047
theorem block_00048 : blockCheck caseLookup 3072 Case2289.rowBlock00048=true := by decide +kernel
#print axioms block_00048
theorem block_00049 : blockCheck caseLookup 3136 Case2289.rowBlock00049=true := by decide +kernel
#print axioms block_00049
theorem block_00050 : blockCheck caseLookup 3200 Case2289.rowBlock00050=true := by decide +kernel
#print axioms block_00050
theorem block_00051 : blockCheck caseLookup 3264 Case2289.rowBlock00051=true := by decide +kernel
#print axioms block_00051
theorem block_00052 : blockCheck caseLookup 3328 Case2289.rowBlock00052=true := by decide +kernel
#print axioms block_00052
theorem block_00053 : blockCheck caseLookup 3392 Case2289.rowBlock00053=true := by decide +kernel
#print axioms block_00053
theorem block_00054 : blockCheck caseLookup 3456 Case2289.rowBlock00054=true := by decide +kernel
#print axioms block_00054
theorem block_00055 : blockCheck caseLookup 3520 Case2289.rowBlock00055=true := by decide +kernel
#print axioms block_00055
theorem block_00056 : blockCheck caseLookup 3584 Case2289.rowBlock00056=true := by decide +kernel
#print axioms block_00056
theorem block_00057 : blockCheck caseLookup 3648 Case2289.rowBlock00057=true := by decide +kernel
#print axioms block_00057
theorem block_00058 : blockCheck caseLookup 3712 Case2289.rowBlock00058=true := by decide +kernel
#print axioms block_00058
theorem block_00059 : blockCheck caseLookup 3776 Case2289.rowBlock00059=true := by decide +kernel
#print axioms block_00059
theorem block_00060 : blockCheck caseLookup 3840 Case2289.rowBlock00060=true := by decide +kernel
#print axioms block_00060
theorem block_00061 : blockCheck caseLookup 3904 Case2289.rowBlock00061=true := by decide +kernel
#print axioms block_00061
theorem block_00062 : blockCheck caseLookup 3968 Case2289.rowBlock00062=true := by decide +kernel
#print axioms block_00062
theorem block_00063 : blockCheck caseLookup 4032 Case2289.rowBlock00063=true := by decide +kernel
#print axioms block_00063
theorem block_00064 : blockCheck caseLookup 4096 Case2289.rowBlock00064=true := by decide +kernel
#print axioms block_00064
theorem block_00065 : blockCheck caseLookup 4160 Case2289.rowBlock00065=true := by decide +kernel
#print axioms block_00065
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2289.rowBlock b)=true := by
  change b<66 at hb
  by_cases h33 : b<33
  ·
    by_cases h16 : b<16
    ·
      by_cases h8 : b<8
      ·
        by_cases h4 : b<4
        ·
          by_cases h2 : b<2
          ·
            by_cases h1 : b<1
            ·
              have he : b=0 := by omega
              subst b
              change blockCheck caseLookup (64*0) Case2289.rowBlock00000=true
              exact block_00000
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck caseLookup (64*1) Case2289.rowBlock00001=true
              exact block_00001
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck caseLookup (64*2) Case2289.rowBlock00002=true
              exact block_00002
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck caseLookup (64*3) Case2289.rowBlock00003=true
              exact block_00003
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck caseLookup (64*4) Case2289.rowBlock00004=true
              exact block_00004
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck caseLookup (64*5) Case2289.rowBlock00005=true
              exact block_00005
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck caseLookup (64*6) Case2289.rowBlock00006=true
              exact block_00006
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck caseLookup (64*7) Case2289.rowBlock00007=true
              exact block_00007
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck caseLookup (64*8) Case2289.rowBlock00008=true
              exact block_00008
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck caseLookup (64*9) Case2289.rowBlock00009=true
              exact block_00009
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck caseLookup (64*10) Case2289.rowBlock00010=true
              exact block_00010
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck caseLookup (64*11) Case2289.rowBlock00011=true
              exact block_00011
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck caseLookup (64*12) Case2289.rowBlock00012=true
              exact block_00012
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck caseLookup (64*13) Case2289.rowBlock00013=true
              exact block_00013
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck caseLookup (64*14) Case2289.rowBlock00014=true
              exact block_00014
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck caseLookup (64*15) Case2289.rowBlock00015=true
              exact block_00015
    ·
      by_cases h24 : b<24
      ·
        by_cases h20 : b<20
        ·
          by_cases h18 : b<18
          ·
            by_cases h17 : b<17
            ·
              have he : b=16 := by omega
              subst b
              change blockCheck caseLookup (64*16) Case2289.rowBlock00016=true
              exact block_00016
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck caseLookup (64*17) Case2289.rowBlock00017=true
              exact block_00017
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck caseLookup (64*18) Case2289.rowBlock00018=true
              exact block_00018
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck caseLookup (64*19) Case2289.rowBlock00019=true
              exact block_00019
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck caseLookup (64*20) Case2289.rowBlock00020=true
              exact block_00020
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck caseLookup (64*21) Case2289.rowBlock00021=true
              exact block_00021
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck caseLookup (64*22) Case2289.rowBlock00022=true
              exact block_00022
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck caseLookup (64*23) Case2289.rowBlock00023=true
              exact block_00023
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck caseLookup (64*24) Case2289.rowBlock00024=true
              exact block_00024
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck caseLookup (64*25) Case2289.rowBlock00025=true
              exact block_00025
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck caseLookup (64*26) Case2289.rowBlock00026=true
              exact block_00026
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck caseLookup (64*27) Case2289.rowBlock00027=true
              exact block_00027
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck caseLookup (64*28) Case2289.rowBlock00028=true
              exact block_00028
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck caseLookup (64*29) Case2289.rowBlock00029=true
              exact block_00029
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck caseLookup (64*30) Case2289.rowBlock00030=true
              exact block_00030
            ·
              by_cases h32 : b<32
              ·
                have he : b=31 := by omega
                subst b
                change blockCheck caseLookup (64*31) Case2289.rowBlock00031=true
                exact block_00031
              ·
                have he : b=32 := by omega
                subst b
                change blockCheck caseLookup (64*32) Case2289.rowBlock00032=true
                exact block_00032
  ·
    by_cases h49 : b<49
    ·
      by_cases h41 : b<41
      ·
        by_cases h37 : b<37
        ·
          by_cases h35 : b<35
          ·
            by_cases h34 : b<34
            ·
              have he : b=33 := by omega
              subst b
              change blockCheck caseLookup (64*33) Case2289.rowBlock00033=true
              exact block_00033
            ·
              have he : b=34 := by omega
              subst b
              change blockCheck caseLookup (64*34) Case2289.rowBlock00034=true
              exact block_00034
          ·
            by_cases h36 : b<36
            ·
              have he : b=35 := by omega
              subst b
              change blockCheck caseLookup (64*35) Case2289.rowBlock00035=true
              exact block_00035
            ·
              have he : b=36 := by omega
              subst b
              change blockCheck caseLookup (64*36) Case2289.rowBlock00036=true
              exact block_00036
        ·
          by_cases h39 : b<39
          ·
            by_cases h38 : b<38
            ·
              have he : b=37 := by omega
              subst b
              change blockCheck caseLookup (64*37) Case2289.rowBlock00037=true
              exact block_00037
            ·
              have he : b=38 := by omega
              subst b
              change blockCheck caseLookup (64*38) Case2289.rowBlock00038=true
              exact block_00038
          ·
            by_cases h40 : b<40
            ·
              have he : b=39 := by omega
              subst b
              change blockCheck caseLookup (64*39) Case2289.rowBlock00039=true
              exact block_00039
            ·
              have he : b=40 := by omega
              subst b
              change blockCheck caseLookup (64*40) Case2289.rowBlock00040=true
              exact block_00040
      ·
        by_cases h45 : b<45
        ·
          by_cases h43 : b<43
          ·
            by_cases h42 : b<42
            ·
              have he : b=41 := by omega
              subst b
              change blockCheck caseLookup (64*41) Case2289.rowBlock00041=true
              exact block_00041
            ·
              have he : b=42 := by omega
              subst b
              change blockCheck caseLookup (64*42) Case2289.rowBlock00042=true
              exact block_00042
          ·
            by_cases h44 : b<44
            ·
              have he : b=43 := by omega
              subst b
              change blockCheck caseLookup (64*43) Case2289.rowBlock00043=true
              exact block_00043
            ·
              have he : b=44 := by omega
              subst b
              change blockCheck caseLookup (64*44) Case2289.rowBlock00044=true
              exact block_00044
        ·
          by_cases h47 : b<47
          ·
            by_cases h46 : b<46
            ·
              have he : b=45 := by omega
              subst b
              change blockCheck caseLookup (64*45) Case2289.rowBlock00045=true
              exact block_00045
            ·
              have he : b=46 := by omega
              subst b
              change blockCheck caseLookup (64*46) Case2289.rowBlock00046=true
              exact block_00046
          ·
            by_cases h48 : b<48
            ·
              have he : b=47 := by omega
              subst b
              change blockCheck caseLookup (64*47) Case2289.rowBlock00047=true
              exact block_00047
            ·
              have he : b=48 := by omega
              subst b
              change blockCheck caseLookup (64*48) Case2289.rowBlock00048=true
              exact block_00048
    ·
      by_cases h57 : b<57
      ·
        by_cases h53 : b<53
        ·
          by_cases h51 : b<51
          ·
            by_cases h50 : b<50
            ·
              have he : b=49 := by omega
              subst b
              change blockCheck caseLookup (64*49) Case2289.rowBlock00049=true
              exact block_00049
            ·
              have he : b=50 := by omega
              subst b
              change blockCheck caseLookup (64*50) Case2289.rowBlock00050=true
              exact block_00050
          ·
            by_cases h52 : b<52
            ·
              have he : b=51 := by omega
              subst b
              change blockCheck caseLookup (64*51) Case2289.rowBlock00051=true
              exact block_00051
            ·
              have he : b=52 := by omega
              subst b
              change blockCheck caseLookup (64*52) Case2289.rowBlock00052=true
              exact block_00052
        ·
          by_cases h55 : b<55
          ·
            by_cases h54 : b<54
            ·
              have he : b=53 := by omega
              subst b
              change blockCheck caseLookup (64*53) Case2289.rowBlock00053=true
              exact block_00053
            ·
              have he : b=54 := by omega
              subst b
              change blockCheck caseLookup (64*54) Case2289.rowBlock00054=true
              exact block_00054
          ·
            by_cases h56 : b<56
            ·
              have he : b=55 := by omega
              subst b
              change blockCheck caseLookup (64*55) Case2289.rowBlock00055=true
              exact block_00055
            ·
              have he : b=56 := by omega
              subst b
              change blockCheck caseLookup (64*56) Case2289.rowBlock00056=true
              exact block_00056
      ·
        by_cases h61 : b<61
        ·
          by_cases h59 : b<59
          ·
            by_cases h58 : b<58
            ·
              have he : b=57 := by omega
              subst b
              change blockCheck caseLookup (64*57) Case2289.rowBlock00057=true
              exact block_00057
            ·
              have he : b=58 := by omega
              subst b
              change blockCheck caseLookup (64*58) Case2289.rowBlock00058=true
              exact block_00058
          ·
            by_cases h60 : b<60
            ·
              have he : b=59 := by omega
              subst b
              change blockCheck caseLookup (64*59) Case2289.rowBlock00059=true
              exact block_00059
            ·
              have he : b=60 := by omega
              subst b
              change blockCheck caseLookup (64*60) Case2289.rowBlock00060=true
              exact block_00060
        ·
          by_cases h63 : b<63
          ·
            by_cases h62 : b<62
            ·
              have he : b=61 := by omega
              subst b
              change blockCheck caseLookup (64*61) Case2289.rowBlock00061=true
              exact block_00061
            ·
              have he : b=62 := by omega
              subst b
              change blockCheck caseLookup (64*62) Case2289.rowBlock00062=true
              exact block_00062
          ·
            by_cases h64 : b<64
            ·
              have he : b=63 := by omega
              subst b
              change blockCheck caseLookup (64*63) Case2289.rowBlock00063=true
              exact block_00063
            ·
              by_cases h65 : b<65
              ·
                have he : b=64 := by omega
                subst b
                change blockCheck caseLookup (64*64) Case2289.rowBlock00064=true
                exact block_00064
              ·
                have he : b=65 := by omega
                subst b
                change blockCheck caseLookup (64*65) Case2289.rowBlock00065=true
                exact block_00065
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2289.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2289.nodeCount Case2289.getRow Case2289.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2289.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2289.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2289.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2289
namespace TanukiP62.OutputGraphBranchCover.SplitCase2290
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2290.nodeCount Case2290.getRow Case2290.getWeight
theorem root_bound : Case2290.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2290.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2290.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2290.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2290.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2290.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2290.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2290.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2290.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2290.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case2290.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case2290.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case2290.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case2290.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case2290.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case2290.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case2290.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case2290.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case2290.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case2290.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case2290.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case2290.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case2290.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case2290.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case2290.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case2290.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case2290.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case2290.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case2290.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case2290.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case2290.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case2290.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case2290.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case2290.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case2290.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case2290.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case2290.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem block_00031 : blockCheck caseLookup 1984 Case2290.rowBlock00031=true := by decide +kernel
#print axioms block_00031
theorem block_00032 : blockCheck caseLookup 2048 Case2290.rowBlock00032=true := by decide +kernel
#print axioms block_00032
theorem block_00033 : blockCheck caseLookup 2112 Case2290.rowBlock00033=true := by decide +kernel
#print axioms block_00033
theorem block_00034 : blockCheck caseLookup 2176 Case2290.rowBlock00034=true := by decide +kernel
#print axioms block_00034
theorem block_00035 : blockCheck caseLookup 2240 Case2290.rowBlock00035=true := by decide +kernel
#print axioms block_00035
theorem block_00036 : blockCheck caseLookup 2304 Case2290.rowBlock00036=true := by decide +kernel
#print axioms block_00036
theorem block_00037 : blockCheck caseLookup 2368 Case2290.rowBlock00037=true := by decide +kernel
#print axioms block_00037
theorem block_00038 : blockCheck caseLookup 2432 Case2290.rowBlock00038=true := by decide +kernel
#print axioms block_00038
theorem block_00039 : blockCheck caseLookup 2496 Case2290.rowBlock00039=true := by decide +kernel
#print axioms block_00039
theorem block_00040 : blockCheck caseLookup 2560 Case2290.rowBlock00040=true := by decide +kernel
#print axioms block_00040
theorem block_00041 : blockCheck caseLookup 2624 Case2290.rowBlock00041=true := by decide +kernel
#print axioms block_00041
theorem block_00042 : blockCheck caseLookup 2688 Case2290.rowBlock00042=true := by decide +kernel
#print axioms block_00042
theorem block_00043 : blockCheck caseLookup 2752 Case2290.rowBlock00043=true := by decide +kernel
#print axioms block_00043
theorem block_00044 : blockCheck caseLookup 2816 Case2290.rowBlock00044=true := by decide +kernel
#print axioms block_00044
theorem block_00045 : blockCheck caseLookup 2880 Case2290.rowBlock00045=true := by decide +kernel
#print axioms block_00045
theorem block_00046 : blockCheck caseLookup 2944 Case2290.rowBlock00046=true := by decide +kernel
#print axioms block_00046
theorem block_00047 : blockCheck caseLookup 3008 Case2290.rowBlock00047=true := by decide +kernel
#print axioms block_00047
theorem block_00048 : blockCheck caseLookup 3072 Case2290.rowBlock00048=true := by decide +kernel
#print axioms block_00048
theorem block_00049 : blockCheck caseLookup 3136 Case2290.rowBlock00049=true := by decide +kernel
#print axioms block_00049
theorem block_00050 : blockCheck caseLookup 3200 Case2290.rowBlock00050=true := by decide +kernel
#print axioms block_00050
theorem block_00051 : blockCheck caseLookup 3264 Case2290.rowBlock00051=true := by decide +kernel
#print axioms block_00051
theorem block_00052 : blockCheck caseLookup 3328 Case2290.rowBlock00052=true := by decide +kernel
#print axioms block_00052
theorem block_00053 : blockCheck caseLookup 3392 Case2290.rowBlock00053=true := by decide +kernel
#print axioms block_00053
theorem block_00054 : blockCheck caseLookup 3456 Case2290.rowBlock00054=true := by decide +kernel
#print axioms block_00054
theorem block_00055 : blockCheck caseLookup 3520 Case2290.rowBlock00055=true := by decide +kernel
#print axioms block_00055
theorem block_00056 : blockCheck caseLookup 3584 Case2290.rowBlock00056=true := by decide +kernel
#print axioms block_00056
theorem block_00057 : blockCheck caseLookup 3648 Case2290.rowBlock00057=true := by decide +kernel
#print axioms block_00057
theorem block_00058 : blockCheck caseLookup 3712 Case2290.rowBlock00058=true := by decide +kernel
#print axioms block_00058
theorem block_00059 : blockCheck caseLookup 3776 Case2290.rowBlock00059=true := by decide +kernel
#print axioms block_00059
theorem block_00060 : blockCheck caseLookup 3840 Case2290.rowBlock00060=true := by decide +kernel
#print axioms block_00060
theorem block_00061 : blockCheck caseLookup 3904 Case2290.rowBlock00061=true := by decide +kernel
#print axioms block_00061
theorem block_00062 : blockCheck caseLookup 3968 Case2290.rowBlock00062=true := by decide +kernel
#print axioms block_00062
theorem block_00063 : blockCheck caseLookup 4032 Case2290.rowBlock00063=true := by decide +kernel
#print axioms block_00063
theorem block_00064 : blockCheck caseLookup 4096 Case2290.rowBlock00064=true := by decide +kernel
#print axioms block_00064
theorem block_00065 : blockCheck caseLookup 4160 Case2290.rowBlock00065=true := by decide +kernel
#print axioms block_00065
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2290.rowBlock b)=true := by
  change b<66 at hb
  by_cases h33 : b<33
  ·
    by_cases h16 : b<16
    ·
      by_cases h8 : b<8
      ·
        by_cases h4 : b<4
        ·
          by_cases h2 : b<2
          ·
            by_cases h1 : b<1
            ·
              have he : b=0 := by omega
              subst b
              change blockCheck caseLookup (64*0) Case2290.rowBlock00000=true
              exact block_00000
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck caseLookup (64*1) Case2290.rowBlock00001=true
              exact block_00001
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck caseLookup (64*2) Case2290.rowBlock00002=true
              exact block_00002
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck caseLookup (64*3) Case2290.rowBlock00003=true
              exact block_00003
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck caseLookup (64*4) Case2290.rowBlock00004=true
              exact block_00004
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck caseLookup (64*5) Case2290.rowBlock00005=true
              exact block_00005
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck caseLookup (64*6) Case2290.rowBlock00006=true
              exact block_00006
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck caseLookup (64*7) Case2290.rowBlock00007=true
              exact block_00007
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck caseLookup (64*8) Case2290.rowBlock00008=true
              exact block_00008
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck caseLookup (64*9) Case2290.rowBlock00009=true
              exact block_00009
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck caseLookup (64*10) Case2290.rowBlock00010=true
              exact block_00010
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck caseLookup (64*11) Case2290.rowBlock00011=true
              exact block_00011
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck caseLookup (64*12) Case2290.rowBlock00012=true
              exact block_00012
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck caseLookup (64*13) Case2290.rowBlock00013=true
              exact block_00013
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck caseLookup (64*14) Case2290.rowBlock00014=true
              exact block_00014
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck caseLookup (64*15) Case2290.rowBlock00015=true
              exact block_00015
    ·
      by_cases h24 : b<24
      ·
        by_cases h20 : b<20
        ·
          by_cases h18 : b<18
          ·
            by_cases h17 : b<17
            ·
              have he : b=16 := by omega
              subst b
              change blockCheck caseLookup (64*16) Case2290.rowBlock00016=true
              exact block_00016
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck caseLookup (64*17) Case2290.rowBlock00017=true
              exact block_00017
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck caseLookup (64*18) Case2290.rowBlock00018=true
              exact block_00018
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck caseLookup (64*19) Case2290.rowBlock00019=true
              exact block_00019
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck caseLookup (64*20) Case2290.rowBlock00020=true
              exact block_00020
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck caseLookup (64*21) Case2290.rowBlock00021=true
              exact block_00021
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck caseLookup (64*22) Case2290.rowBlock00022=true
              exact block_00022
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck caseLookup (64*23) Case2290.rowBlock00023=true
              exact block_00023
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck caseLookup (64*24) Case2290.rowBlock00024=true
              exact block_00024
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck caseLookup (64*25) Case2290.rowBlock00025=true
              exact block_00025
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck caseLookup (64*26) Case2290.rowBlock00026=true
              exact block_00026
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck caseLookup (64*27) Case2290.rowBlock00027=true
              exact block_00027
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck caseLookup (64*28) Case2290.rowBlock00028=true
              exact block_00028
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck caseLookup (64*29) Case2290.rowBlock00029=true
              exact block_00029
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck caseLookup (64*30) Case2290.rowBlock00030=true
              exact block_00030
            ·
              by_cases h32 : b<32
              ·
                have he : b=31 := by omega
                subst b
                change blockCheck caseLookup (64*31) Case2290.rowBlock00031=true
                exact block_00031
              ·
                have he : b=32 := by omega
                subst b
                change blockCheck caseLookup (64*32) Case2290.rowBlock00032=true
                exact block_00032
  ·
    by_cases h49 : b<49
    ·
      by_cases h41 : b<41
      ·
        by_cases h37 : b<37
        ·
          by_cases h35 : b<35
          ·
            by_cases h34 : b<34
            ·
              have he : b=33 := by omega
              subst b
              change blockCheck caseLookup (64*33) Case2290.rowBlock00033=true
              exact block_00033
            ·
              have he : b=34 := by omega
              subst b
              change blockCheck caseLookup (64*34) Case2290.rowBlock00034=true
              exact block_00034
          ·
            by_cases h36 : b<36
            ·
              have he : b=35 := by omega
              subst b
              change blockCheck caseLookup (64*35) Case2290.rowBlock00035=true
              exact block_00035
            ·
              have he : b=36 := by omega
              subst b
              change blockCheck caseLookup (64*36) Case2290.rowBlock00036=true
              exact block_00036
        ·
          by_cases h39 : b<39
          ·
            by_cases h38 : b<38
            ·
              have he : b=37 := by omega
              subst b
              change blockCheck caseLookup (64*37) Case2290.rowBlock00037=true
              exact block_00037
            ·
              have he : b=38 := by omega
              subst b
              change blockCheck caseLookup (64*38) Case2290.rowBlock00038=true
              exact block_00038
          ·
            by_cases h40 : b<40
            ·
              have he : b=39 := by omega
              subst b
              change blockCheck caseLookup (64*39) Case2290.rowBlock00039=true
              exact block_00039
            ·
              have he : b=40 := by omega
              subst b
              change blockCheck caseLookup (64*40) Case2290.rowBlock00040=true
              exact block_00040
      ·
        by_cases h45 : b<45
        ·
          by_cases h43 : b<43
          ·
            by_cases h42 : b<42
            ·
              have he : b=41 := by omega
              subst b
              change blockCheck caseLookup (64*41) Case2290.rowBlock00041=true
              exact block_00041
            ·
              have he : b=42 := by omega
              subst b
              change blockCheck caseLookup (64*42) Case2290.rowBlock00042=true
              exact block_00042
          ·
            by_cases h44 : b<44
            ·
              have he : b=43 := by omega
              subst b
              change blockCheck caseLookup (64*43) Case2290.rowBlock00043=true
              exact block_00043
            ·
              have he : b=44 := by omega
              subst b
              change blockCheck caseLookup (64*44) Case2290.rowBlock00044=true
              exact block_00044
        ·
          by_cases h47 : b<47
          ·
            by_cases h46 : b<46
            ·
              have he : b=45 := by omega
              subst b
              change blockCheck caseLookup (64*45) Case2290.rowBlock00045=true
              exact block_00045
            ·
              have he : b=46 := by omega
              subst b
              change blockCheck caseLookup (64*46) Case2290.rowBlock00046=true
              exact block_00046
          ·
            by_cases h48 : b<48
            ·
              have he : b=47 := by omega
              subst b
              change blockCheck caseLookup (64*47) Case2290.rowBlock00047=true
              exact block_00047
            ·
              have he : b=48 := by omega
              subst b
              change blockCheck caseLookup (64*48) Case2290.rowBlock00048=true
              exact block_00048
    ·
      by_cases h57 : b<57
      ·
        by_cases h53 : b<53
        ·
          by_cases h51 : b<51
          ·
            by_cases h50 : b<50
            ·
              have he : b=49 := by omega
              subst b
              change blockCheck caseLookup (64*49) Case2290.rowBlock00049=true
              exact block_00049
            ·
              have he : b=50 := by omega
              subst b
              change blockCheck caseLookup (64*50) Case2290.rowBlock00050=true
              exact block_00050
          ·
            by_cases h52 : b<52
            ·
              have he : b=51 := by omega
              subst b
              change blockCheck caseLookup (64*51) Case2290.rowBlock00051=true
              exact block_00051
            ·
              have he : b=52 := by omega
              subst b
              change blockCheck caseLookup (64*52) Case2290.rowBlock00052=true
              exact block_00052
        ·
          by_cases h55 : b<55
          ·
            by_cases h54 : b<54
            ·
              have he : b=53 := by omega
              subst b
              change blockCheck caseLookup (64*53) Case2290.rowBlock00053=true
              exact block_00053
            ·
              have he : b=54 := by omega
              subst b
              change blockCheck caseLookup (64*54) Case2290.rowBlock00054=true
              exact block_00054
          ·
            by_cases h56 : b<56
            ·
              have he : b=55 := by omega
              subst b
              change blockCheck caseLookup (64*55) Case2290.rowBlock00055=true
              exact block_00055
            ·
              have he : b=56 := by omega
              subst b
              change blockCheck caseLookup (64*56) Case2290.rowBlock00056=true
              exact block_00056
      ·
        by_cases h61 : b<61
        ·
          by_cases h59 : b<59
          ·
            by_cases h58 : b<58
            ·
              have he : b=57 := by omega
              subst b
              change blockCheck caseLookup (64*57) Case2290.rowBlock00057=true
              exact block_00057
            ·
              have he : b=58 := by omega
              subst b
              change blockCheck caseLookup (64*58) Case2290.rowBlock00058=true
              exact block_00058
          ·
            by_cases h60 : b<60
            ·
              have he : b=59 := by omega
              subst b
              change blockCheck caseLookup (64*59) Case2290.rowBlock00059=true
              exact block_00059
            ·
              have he : b=60 := by omega
              subst b
              change blockCheck caseLookup (64*60) Case2290.rowBlock00060=true
              exact block_00060
        ·
          by_cases h63 : b<63
          ·
            by_cases h62 : b<62
            ·
              have he : b=61 := by omega
              subst b
              change blockCheck caseLookup (64*61) Case2290.rowBlock00061=true
              exact block_00061
            ·
              have he : b=62 := by omega
              subst b
              change blockCheck caseLookup (64*62) Case2290.rowBlock00062=true
              exact block_00062
          ·
            by_cases h64 : b<64
            ·
              have he : b=63 := by omega
              subst b
              change blockCheck caseLookup (64*63) Case2290.rowBlock00063=true
              exact block_00063
            ·
              by_cases h65 : b<65
              ·
                have he : b=64 := by omega
                subst b
                change blockCheck caseLookup (64*64) Case2290.rowBlock00064=true
                exact block_00064
              ·
                have he : b=65 := by omega
                subst b
                change blockCheck caseLookup (64*65) Case2290.rowBlock00065=true
                exact block_00065
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2290.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2290.nodeCount Case2290.getRow Case2290.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2290.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2290.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2290.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2290
namespace TanukiP62.OutputGraphBranchCover.SplitCase2291
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2291.nodeCount Case2291.getRow Case2291.getWeight
theorem root_bound : Case2291.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2291.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2291.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2291.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2291.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2291.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2291.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2291.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2291.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2291.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case2291.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case2291.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case2291.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case2291.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case2291.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case2291.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case2291.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case2291.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case2291.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case2291.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case2291.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case2291.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case2291.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case2291.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case2291.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case2291.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case2291.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case2291.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case2291.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case2291.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case2291.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case2291.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case2291.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case2291.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case2291.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case2291.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case2291.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem block_00031 : blockCheck caseLookup 1984 Case2291.rowBlock00031=true := by decide +kernel
#print axioms block_00031
theorem block_00032 : blockCheck caseLookup 2048 Case2291.rowBlock00032=true := by decide +kernel
#print axioms block_00032
theorem block_00033 : blockCheck caseLookup 2112 Case2291.rowBlock00033=true := by decide +kernel
#print axioms block_00033
theorem block_00034 : blockCheck caseLookup 2176 Case2291.rowBlock00034=true := by decide +kernel
#print axioms block_00034
theorem block_00035 : blockCheck caseLookup 2240 Case2291.rowBlock00035=true := by decide +kernel
#print axioms block_00035
theorem block_00036 : blockCheck caseLookup 2304 Case2291.rowBlock00036=true := by decide +kernel
#print axioms block_00036
theorem block_00037 : blockCheck caseLookup 2368 Case2291.rowBlock00037=true := by decide +kernel
#print axioms block_00037
theorem block_00038 : blockCheck caseLookup 2432 Case2291.rowBlock00038=true := by decide +kernel
#print axioms block_00038
theorem block_00039 : blockCheck caseLookup 2496 Case2291.rowBlock00039=true := by decide +kernel
#print axioms block_00039
theorem block_00040 : blockCheck caseLookup 2560 Case2291.rowBlock00040=true := by decide +kernel
#print axioms block_00040
theorem block_00041 : blockCheck caseLookup 2624 Case2291.rowBlock00041=true := by decide +kernel
#print axioms block_00041
theorem block_00042 : blockCheck caseLookup 2688 Case2291.rowBlock00042=true := by decide +kernel
#print axioms block_00042
theorem block_00043 : blockCheck caseLookup 2752 Case2291.rowBlock00043=true := by decide +kernel
#print axioms block_00043
theorem block_00044 : blockCheck caseLookup 2816 Case2291.rowBlock00044=true := by decide +kernel
#print axioms block_00044
theorem block_00045 : blockCheck caseLookup 2880 Case2291.rowBlock00045=true := by decide +kernel
#print axioms block_00045
theorem block_00046 : blockCheck caseLookup 2944 Case2291.rowBlock00046=true := by decide +kernel
#print axioms block_00046
theorem block_00047 : blockCheck caseLookup 3008 Case2291.rowBlock00047=true := by decide +kernel
#print axioms block_00047
theorem block_00048 : blockCheck caseLookup 3072 Case2291.rowBlock00048=true := by decide +kernel
#print axioms block_00048
theorem block_00049 : blockCheck caseLookup 3136 Case2291.rowBlock00049=true := by decide +kernel
#print axioms block_00049
theorem block_00050 : blockCheck caseLookup 3200 Case2291.rowBlock00050=true := by decide +kernel
#print axioms block_00050
theorem block_00051 : blockCheck caseLookup 3264 Case2291.rowBlock00051=true := by decide +kernel
#print axioms block_00051
theorem block_00052 : blockCheck caseLookup 3328 Case2291.rowBlock00052=true := by decide +kernel
#print axioms block_00052
theorem block_00053 : blockCheck caseLookup 3392 Case2291.rowBlock00053=true := by decide +kernel
#print axioms block_00053
theorem block_00054 : blockCheck caseLookup 3456 Case2291.rowBlock00054=true := by decide +kernel
#print axioms block_00054
theorem block_00055 : blockCheck caseLookup 3520 Case2291.rowBlock00055=true := by decide +kernel
#print axioms block_00055
theorem block_00056 : blockCheck caseLookup 3584 Case2291.rowBlock00056=true := by decide +kernel
#print axioms block_00056
theorem block_00057 : blockCheck caseLookup 3648 Case2291.rowBlock00057=true := by decide +kernel
#print axioms block_00057
theorem block_00058 : blockCheck caseLookup 3712 Case2291.rowBlock00058=true := by decide +kernel
#print axioms block_00058
theorem block_00059 : blockCheck caseLookup 3776 Case2291.rowBlock00059=true := by decide +kernel
#print axioms block_00059
theorem block_00060 : blockCheck caseLookup 3840 Case2291.rowBlock00060=true := by decide +kernel
#print axioms block_00060
theorem block_00061 : blockCheck caseLookup 3904 Case2291.rowBlock00061=true := by decide +kernel
#print axioms block_00061
theorem block_00062 : blockCheck caseLookup 3968 Case2291.rowBlock00062=true := by decide +kernel
#print axioms block_00062
theorem block_00063 : blockCheck caseLookup 4032 Case2291.rowBlock00063=true := by decide +kernel
#print axioms block_00063
theorem block_00064 : blockCheck caseLookup 4096 Case2291.rowBlock00064=true := by decide +kernel
#print axioms block_00064
theorem block_00065 : blockCheck caseLookup 4160 Case2291.rowBlock00065=true := by decide +kernel
#print axioms block_00065
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2291.rowBlock b)=true := by
  change b<66 at hb
  by_cases h33 : b<33
  ·
    by_cases h16 : b<16
    ·
      by_cases h8 : b<8
      ·
        by_cases h4 : b<4
        ·
          by_cases h2 : b<2
          ·
            by_cases h1 : b<1
            ·
              have he : b=0 := by omega
              subst b
              change blockCheck caseLookup (64*0) Case2291.rowBlock00000=true
              exact block_00000
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck caseLookup (64*1) Case2291.rowBlock00001=true
              exact block_00001
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck caseLookup (64*2) Case2291.rowBlock00002=true
              exact block_00002
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck caseLookup (64*3) Case2291.rowBlock00003=true
              exact block_00003
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck caseLookup (64*4) Case2291.rowBlock00004=true
              exact block_00004
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck caseLookup (64*5) Case2291.rowBlock00005=true
              exact block_00005
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck caseLookup (64*6) Case2291.rowBlock00006=true
              exact block_00006
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck caseLookup (64*7) Case2291.rowBlock00007=true
              exact block_00007
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck caseLookup (64*8) Case2291.rowBlock00008=true
              exact block_00008
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck caseLookup (64*9) Case2291.rowBlock00009=true
              exact block_00009
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck caseLookup (64*10) Case2291.rowBlock00010=true
              exact block_00010
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck caseLookup (64*11) Case2291.rowBlock00011=true
              exact block_00011
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck caseLookup (64*12) Case2291.rowBlock00012=true
              exact block_00012
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck caseLookup (64*13) Case2291.rowBlock00013=true
              exact block_00013
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck caseLookup (64*14) Case2291.rowBlock00014=true
              exact block_00014
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck caseLookup (64*15) Case2291.rowBlock00015=true
              exact block_00015
    ·
      by_cases h24 : b<24
      ·
        by_cases h20 : b<20
        ·
          by_cases h18 : b<18
          ·
            by_cases h17 : b<17
            ·
              have he : b=16 := by omega
              subst b
              change blockCheck caseLookup (64*16) Case2291.rowBlock00016=true
              exact block_00016
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck caseLookup (64*17) Case2291.rowBlock00017=true
              exact block_00017
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck caseLookup (64*18) Case2291.rowBlock00018=true
              exact block_00018
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck caseLookup (64*19) Case2291.rowBlock00019=true
              exact block_00019
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck caseLookup (64*20) Case2291.rowBlock00020=true
              exact block_00020
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck caseLookup (64*21) Case2291.rowBlock00021=true
              exact block_00021
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck caseLookup (64*22) Case2291.rowBlock00022=true
              exact block_00022
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck caseLookup (64*23) Case2291.rowBlock00023=true
              exact block_00023
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck caseLookup (64*24) Case2291.rowBlock00024=true
              exact block_00024
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck caseLookup (64*25) Case2291.rowBlock00025=true
              exact block_00025
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck caseLookup (64*26) Case2291.rowBlock00026=true
              exact block_00026
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck caseLookup (64*27) Case2291.rowBlock00027=true
              exact block_00027
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck caseLookup (64*28) Case2291.rowBlock00028=true
              exact block_00028
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck caseLookup (64*29) Case2291.rowBlock00029=true
              exact block_00029
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck caseLookup (64*30) Case2291.rowBlock00030=true
              exact block_00030
            ·
              by_cases h32 : b<32
              ·
                have he : b=31 := by omega
                subst b
                change blockCheck caseLookup (64*31) Case2291.rowBlock00031=true
                exact block_00031
              ·
                have he : b=32 := by omega
                subst b
                change blockCheck caseLookup (64*32) Case2291.rowBlock00032=true
                exact block_00032
  ·
    by_cases h49 : b<49
    ·
      by_cases h41 : b<41
      ·
        by_cases h37 : b<37
        ·
          by_cases h35 : b<35
          ·
            by_cases h34 : b<34
            ·
              have he : b=33 := by omega
              subst b
              change blockCheck caseLookup (64*33) Case2291.rowBlock00033=true
              exact block_00033
            ·
              have he : b=34 := by omega
              subst b
              change blockCheck caseLookup (64*34) Case2291.rowBlock00034=true
              exact block_00034
          ·
            by_cases h36 : b<36
            ·
              have he : b=35 := by omega
              subst b
              change blockCheck caseLookup (64*35) Case2291.rowBlock00035=true
              exact block_00035
            ·
              have he : b=36 := by omega
              subst b
              change blockCheck caseLookup (64*36) Case2291.rowBlock00036=true
              exact block_00036
        ·
          by_cases h39 : b<39
          ·
            by_cases h38 : b<38
            ·
              have he : b=37 := by omega
              subst b
              change blockCheck caseLookup (64*37) Case2291.rowBlock00037=true
              exact block_00037
            ·
              have he : b=38 := by omega
              subst b
              change blockCheck caseLookup (64*38) Case2291.rowBlock00038=true
              exact block_00038
          ·
            by_cases h40 : b<40
            ·
              have he : b=39 := by omega
              subst b
              change blockCheck caseLookup (64*39) Case2291.rowBlock00039=true
              exact block_00039
            ·
              have he : b=40 := by omega
              subst b
              change blockCheck caseLookup (64*40) Case2291.rowBlock00040=true
              exact block_00040
      ·
        by_cases h45 : b<45
        ·
          by_cases h43 : b<43
          ·
            by_cases h42 : b<42
            ·
              have he : b=41 := by omega
              subst b
              change blockCheck caseLookup (64*41) Case2291.rowBlock00041=true
              exact block_00041
            ·
              have he : b=42 := by omega
              subst b
              change blockCheck caseLookup (64*42) Case2291.rowBlock00042=true
              exact block_00042
          ·
            by_cases h44 : b<44
            ·
              have he : b=43 := by omega
              subst b
              change blockCheck caseLookup (64*43) Case2291.rowBlock00043=true
              exact block_00043
            ·
              have he : b=44 := by omega
              subst b
              change blockCheck caseLookup (64*44) Case2291.rowBlock00044=true
              exact block_00044
        ·
          by_cases h47 : b<47
          ·
            by_cases h46 : b<46
            ·
              have he : b=45 := by omega
              subst b
              change blockCheck caseLookup (64*45) Case2291.rowBlock00045=true
              exact block_00045
            ·
              have he : b=46 := by omega
              subst b
              change blockCheck caseLookup (64*46) Case2291.rowBlock00046=true
              exact block_00046
          ·
            by_cases h48 : b<48
            ·
              have he : b=47 := by omega
              subst b
              change blockCheck caseLookup (64*47) Case2291.rowBlock00047=true
              exact block_00047
            ·
              have he : b=48 := by omega
              subst b
              change blockCheck caseLookup (64*48) Case2291.rowBlock00048=true
              exact block_00048
    ·
      by_cases h57 : b<57
      ·
        by_cases h53 : b<53
        ·
          by_cases h51 : b<51
          ·
            by_cases h50 : b<50
            ·
              have he : b=49 := by omega
              subst b
              change blockCheck caseLookup (64*49) Case2291.rowBlock00049=true
              exact block_00049
            ·
              have he : b=50 := by omega
              subst b
              change blockCheck caseLookup (64*50) Case2291.rowBlock00050=true
              exact block_00050
          ·
            by_cases h52 : b<52
            ·
              have he : b=51 := by omega
              subst b
              change blockCheck caseLookup (64*51) Case2291.rowBlock00051=true
              exact block_00051
            ·
              have he : b=52 := by omega
              subst b
              change blockCheck caseLookup (64*52) Case2291.rowBlock00052=true
              exact block_00052
        ·
          by_cases h55 : b<55
          ·
            by_cases h54 : b<54
            ·
              have he : b=53 := by omega
              subst b
              change blockCheck caseLookup (64*53) Case2291.rowBlock00053=true
              exact block_00053
            ·
              have he : b=54 := by omega
              subst b
              change blockCheck caseLookup (64*54) Case2291.rowBlock00054=true
              exact block_00054
          ·
            by_cases h56 : b<56
            ·
              have he : b=55 := by omega
              subst b
              change blockCheck caseLookup (64*55) Case2291.rowBlock00055=true
              exact block_00055
            ·
              have he : b=56 := by omega
              subst b
              change blockCheck caseLookup (64*56) Case2291.rowBlock00056=true
              exact block_00056
      ·
        by_cases h61 : b<61
        ·
          by_cases h59 : b<59
          ·
            by_cases h58 : b<58
            ·
              have he : b=57 := by omega
              subst b
              change blockCheck caseLookup (64*57) Case2291.rowBlock00057=true
              exact block_00057
            ·
              have he : b=58 := by omega
              subst b
              change blockCheck caseLookup (64*58) Case2291.rowBlock00058=true
              exact block_00058
          ·
            by_cases h60 : b<60
            ·
              have he : b=59 := by omega
              subst b
              change blockCheck caseLookup (64*59) Case2291.rowBlock00059=true
              exact block_00059
            ·
              have he : b=60 := by omega
              subst b
              change blockCheck caseLookup (64*60) Case2291.rowBlock00060=true
              exact block_00060
        ·
          by_cases h63 : b<63
          ·
            by_cases h62 : b<62
            ·
              have he : b=61 := by omega
              subst b
              change blockCheck caseLookup (64*61) Case2291.rowBlock00061=true
              exact block_00061
            ·
              have he : b=62 := by omega
              subst b
              change blockCheck caseLookup (64*62) Case2291.rowBlock00062=true
              exact block_00062
          ·
            by_cases h64 : b<64
            ·
              have he : b=63 := by omega
              subst b
              change blockCheck caseLookup (64*63) Case2291.rowBlock00063=true
              exact block_00063
            ·
              by_cases h65 : b<65
              ·
                have he : b=64 := by omega
                subst b
                change blockCheck caseLookup (64*64) Case2291.rowBlock00064=true
                exact block_00064
              ·
                have he : b=65 := by omega
                subst b
                change blockCheck caseLookup (64*65) Case2291.rowBlock00065=true
                exact block_00065
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2291.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2291.nodeCount Case2291.getRow Case2291.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2291.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2291.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2291.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2291
namespace TanukiP62.OutputGraphBranchCover.SplitCase2292
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2292.nodeCount Case2292.getRow Case2292.getWeight
theorem root_bound : Case2292.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2292.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2292.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2292.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2292.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2292.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2292.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2292.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2292.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2292.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case2292.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case2292.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case2292.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case2292.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case2292.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case2292.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case2292.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case2292.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case2292.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case2292.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case2292.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case2292.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case2292.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case2292.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case2292.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case2292.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case2292.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case2292.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case2292.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case2292.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case2292.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case2292.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case2292.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case2292.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case2292.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case2292.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case2292.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem block_00031 : blockCheck caseLookup 1984 Case2292.rowBlock00031=true := by decide +kernel
#print axioms block_00031
theorem block_00032 : blockCheck caseLookup 2048 Case2292.rowBlock00032=true := by decide +kernel
#print axioms block_00032
theorem block_00033 : blockCheck caseLookup 2112 Case2292.rowBlock00033=true := by decide +kernel
#print axioms block_00033
theorem block_00034 : blockCheck caseLookup 2176 Case2292.rowBlock00034=true := by decide +kernel
#print axioms block_00034
theorem block_00035 : blockCheck caseLookup 2240 Case2292.rowBlock00035=true := by decide +kernel
#print axioms block_00035
theorem block_00036 : blockCheck caseLookup 2304 Case2292.rowBlock00036=true := by decide +kernel
#print axioms block_00036
theorem block_00037 : blockCheck caseLookup 2368 Case2292.rowBlock00037=true := by decide +kernel
#print axioms block_00037
theorem block_00038 : blockCheck caseLookup 2432 Case2292.rowBlock00038=true := by decide +kernel
#print axioms block_00038
theorem block_00039 : blockCheck caseLookup 2496 Case2292.rowBlock00039=true := by decide +kernel
#print axioms block_00039
theorem block_00040 : blockCheck caseLookup 2560 Case2292.rowBlock00040=true := by decide +kernel
#print axioms block_00040
theorem block_00041 : blockCheck caseLookup 2624 Case2292.rowBlock00041=true := by decide +kernel
#print axioms block_00041
theorem block_00042 : blockCheck caseLookup 2688 Case2292.rowBlock00042=true := by decide +kernel
#print axioms block_00042
theorem block_00043 : blockCheck caseLookup 2752 Case2292.rowBlock00043=true := by decide +kernel
#print axioms block_00043
theorem block_00044 : blockCheck caseLookup 2816 Case2292.rowBlock00044=true := by decide +kernel
#print axioms block_00044
theorem block_00045 : blockCheck caseLookup 2880 Case2292.rowBlock00045=true := by decide +kernel
#print axioms block_00045
theorem block_00046 : blockCheck caseLookup 2944 Case2292.rowBlock00046=true := by decide +kernel
#print axioms block_00046
theorem block_00047 : blockCheck caseLookup 3008 Case2292.rowBlock00047=true := by decide +kernel
#print axioms block_00047
theorem block_00048 : blockCheck caseLookup 3072 Case2292.rowBlock00048=true := by decide +kernel
#print axioms block_00048
theorem block_00049 : blockCheck caseLookup 3136 Case2292.rowBlock00049=true := by decide +kernel
#print axioms block_00049
theorem block_00050 : blockCheck caseLookup 3200 Case2292.rowBlock00050=true := by decide +kernel
#print axioms block_00050
theorem block_00051 : blockCheck caseLookup 3264 Case2292.rowBlock00051=true := by decide +kernel
#print axioms block_00051
theorem block_00052 : blockCheck caseLookup 3328 Case2292.rowBlock00052=true := by decide +kernel
#print axioms block_00052
theorem block_00053 : blockCheck caseLookup 3392 Case2292.rowBlock00053=true := by decide +kernel
#print axioms block_00053
theorem block_00054 : blockCheck caseLookup 3456 Case2292.rowBlock00054=true := by decide +kernel
#print axioms block_00054
theorem block_00055 : blockCheck caseLookup 3520 Case2292.rowBlock00055=true := by decide +kernel
#print axioms block_00055
theorem block_00056 : blockCheck caseLookup 3584 Case2292.rowBlock00056=true := by decide +kernel
#print axioms block_00056
theorem block_00057 : blockCheck caseLookup 3648 Case2292.rowBlock00057=true := by decide +kernel
#print axioms block_00057
theorem block_00058 : blockCheck caseLookup 3712 Case2292.rowBlock00058=true := by decide +kernel
#print axioms block_00058
theorem block_00059 : blockCheck caseLookup 3776 Case2292.rowBlock00059=true := by decide +kernel
#print axioms block_00059
theorem block_00060 : blockCheck caseLookup 3840 Case2292.rowBlock00060=true := by decide +kernel
#print axioms block_00060
theorem block_00061 : blockCheck caseLookup 3904 Case2292.rowBlock00061=true := by decide +kernel
#print axioms block_00061
theorem block_00062 : blockCheck caseLookup 3968 Case2292.rowBlock00062=true := by decide +kernel
#print axioms block_00062
theorem block_00063 : blockCheck caseLookup 4032 Case2292.rowBlock00063=true := by decide +kernel
#print axioms block_00063
theorem block_00064 : blockCheck caseLookup 4096 Case2292.rowBlock00064=true := by decide +kernel
#print axioms block_00064
theorem block_00065 : blockCheck caseLookup 4160 Case2292.rowBlock00065=true := by decide +kernel
#print axioms block_00065
theorem block_00066 : blockCheck caseLookup 4224 Case2292.rowBlock00066=true := by decide +kernel
#print axioms block_00066
theorem block_00067 : blockCheck caseLookup 4288 Case2292.rowBlock00067=true := by decide +kernel
#print axioms block_00067
theorem block_00068 : blockCheck caseLookup 4352 Case2292.rowBlock00068=true := by decide +kernel
#print axioms block_00068
theorem block_00069 : blockCheck caseLookup 4416 Case2292.rowBlock00069=true := by decide +kernel
#print axioms block_00069
theorem block_00070 : blockCheck caseLookup 4480 Case2292.rowBlock00070=true := by decide +kernel
#print axioms block_00070
theorem block_00071 : blockCheck caseLookup 4544 Case2292.rowBlock00071=true := by decide +kernel
#print axioms block_00071
theorem block_00072 : blockCheck caseLookup 4608 Case2292.rowBlock00072=true := by decide +kernel
#print axioms block_00072
theorem block_00073 : blockCheck caseLookup 4672 Case2292.rowBlock00073=true := by decide +kernel
#print axioms block_00073
theorem block_00074 : blockCheck caseLookup 4736 Case2292.rowBlock00074=true := by decide +kernel
#print axioms block_00074
theorem block_00075 : blockCheck caseLookup 4800 Case2292.rowBlock00075=true := by decide +kernel
#print axioms block_00075
theorem block_00076 : blockCheck caseLookup 4864 Case2292.rowBlock00076=true := by decide +kernel
#print axioms block_00076
theorem block_00077 : blockCheck caseLookup 4928 Case2292.rowBlock00077=true := by decide +kernel
#print axioms block_00077
theorem block_00078 : blockCheck caseLookup 4992 Case2292.rowBlock00078=true := by decide +kernel
#print axioms block_00078
theorem block_00079 : blockCheck caseLookup 5056 Case2292.rowBlock00079=true := by decide +kernel
#print axioms block_00079
theorem block_00080 : blockCheck caseLookup 5120 Case2292.rowBlock00080=true := by decide +kernel
#print axioms block_00080
theorem block_00081 : blockCheck caseLookup 5184 Case2292.rowBlock00081=true := by decide +kernel
#print axioms block_00081
theorem block_00082 : blockCheck caseLookup 5248 Case2292.rowBlock00082=true := by decide +kernel
#print axioms block_00082
theorem block_00083 : blockCheck caseLookup 5312 Case2292.rowBlock00083=true := by decide +kernel
#print axioms block_00083
theorem block_00084 : blockCheck caseLookup 5376 Case2292.rowBlock00084=true := by decide +kernel
#print axioms block_00084
theorem block_00085 : blockCheck caseLookup 5440 Case2292.rowBlock00085=true := by decide +kernel
#print axioms block_00085
theorem block_00086 : blockCheck caseLookup 5504 Case2292.rowBlock00086=true := by decide +kernel
#print axioms block_00086
theorem block_00087 : blockCheck caseLookup 5568 Case2292.rowBlock00087=true := by decide +kernel
#print axioms block_00087
theorem block_00088 : blockCheck caseLookup 5632 Case2292.rowBlock00088=true := by decide +kernel
#print axioms block_00088
theorem block_00089 : blockCheck caseLookup 5696 Case2292.rowBlock00089=true := by decide +kernel
#print axioms block_00089
theorem block_00090 : blockCheck caseLookup 5760 Case2292.rowBlock00090=true := by decide +kernel
#print axioms block_00090
theorem block_00091 : blockCheck caseLookup 5824 Case2292.rowBlock00091=true := by decide +kernel
#print axioms block_00091
theorem block_00092 : blockCheck caseLookup 5888 Case2292.rowBlock00092=true := by decide +kernel
#print axioms block_00092
theorem block_00093 : blockCheck caseLookup 5952 Case2292.rowBlock00093=true := by decide +kernel
#print axioms block_00093
theorem block_00094 : blockCheck caseLookup 6016 Case2292.rowBlock00094=true := by decide +kernel
#print axioms block_00094
theorem block_00095 : blockCheck caseLookup 6080 Case2292.rowBlock00095=true := by decide +kernel
#print axioms block_00095
theorem block_00096 : blockCheck caseLookup 6144 Case2292.rowBlock00096=true := by decide +kernel
#print axioms block_00096
theorem block_00097 : blockCheck caseLookup 6208 Case2292.rowBlock00097=true := by decide +kernel
#print axioms block_00097
theorem block_00098 : blockCheck caseLookup 6272 Case2292.rowBlock00098=true := by decide +kernel
#print axioms block_00098
theorem block_00099 : blockCheck caseLookup 6336 Case2292.rowBlock00099=true := by decide +kernel
#print axioms block_00099
theorem block_00100 : blockCheck caseLookup 6400 Case2292.rowBlock00100=true := by decide +kernel
#print axioms block_00100
theorem block_00101 : blockCheck caseLookup 6464 Case2292.rowBlock00101=true := by decide +kernel
#print axioms block_00101
theorem block_00102 : blockCheck caseLookup 6528 Case2292.rowBlock00102=true := by decide +kernel
#print axioms block_00102
theorem block_00103 : blockCheck caseLookup 6592 Case2292.rowBlock00103=true := by decide +kernel
#print axioms block_00103
theorem block_00104 : blockCheck caseLookup 6656 Case2292.rowBlock00104=true := by decide +kernel
#print axioms block_00104
theorem block_00105 : blockCheck caseLookup 6720 Case2292.rowBlock00105=true := by decide +kernel
#print axioms block_00105
theorem block_00106 : blockCheck caseLookup 6784 Case2292.rowBlock00106=true := by decide +kernel
#print axioms block_00106
theorem block_00107 : blockCheck caseLookup 6848 Case2292.rowBlock00107=true := by decide +kernel
#print axioms block_00107
theorem block_00108 : blockCheck caseLookup 6912 Case2292.rowBlock00108=true := by decide +kernel
#print axioms block_00108
theorem block_00109 : blockCheck caseLookup 6976 Case2292.rowBlock00109=true := by decide +kernel
#print axioms block_00109
theorem block_00110 : blockCheck caseLookup 7040 Case2292.rowBlock00110=true := by decide +kernel
#print axioms block_00110
theorem block_00111 : blockCheck caseLookup 7104 Case2292.rowBlock00111=true := by decide +kernel
#print axioms block_00111
theorem block_00112 : blockCheck caseLookup 7168 Case2292.rowBlock00112=true := by decide +kernel
#print axioms block_00112
theorem block_00113 : blockCheck caseLookup 7232 Case2292.rowBlock00113=true := by decide +kernel
#print axioms block_00113
theorem block_00114 : blockCheck caseLookup 7296 Case2292.rowBlock00114=true := by decide +kernel
#print axioms block_00114
theorem block_00115 : blockCheck caseLookup 7360 Case2292.rowBlock00115=true := by decide +kernel
#print axioms block_00115
theorem block_00116 : blockCheck caseLookup 7424 Case2292.rowBlock00116=true := by decide +kernel
#print axioms block_00116
theorem block_00117 : blockCheck caseLookup 7488 Case2292.rowBlock00117=true := by decide +kernel
#print axioms block_00117
theorem block_00118 : blockCheck caseLookup 7552 Case2292.rowBlock00118=true := by decide +kernel
#print axioms block_00118
theorem block_00119 : blockCheck caseLookup 7616 Case2292.rowBlock00119=true := by decide +kernel
#print axioms block_00119
theorem block_00120 : blockCheck caseLookup 7680 Case2292.rowBlock00120=true := by decide +kernel
#print axioms block_00120
theorem block_00121 : blockCheck caseLookup 7744 Case2292.rowBlock00121=true := by decide +kernel
#print axioms block_00121
theorem block_00122 : blockCheck caseLookup 7808 Case2292.rowBlock00122=true := by decide +kernel
#print axioms block_00122
theorem block_00123 : blockCheck caseLookup 7872 Case2292.rowBlock00123=true := by decide +kernel
#print axioms block_00123
theorem block_00124 : blockCheck caseLookup 7936 Case2292.rowBlock00124=true := by decide +kernel
#print axioms block_00124
theorem block_00125 : blockCheck caseLookup 8000 Case2292.rowBlock00125=true := by decide +kernel
#print axioms block_00125
theorem block_00126 : blockCheck caseLookup 8064 Case2292.rowBlock00126=true := by decide +kernel
#print axioms block_00126
theorem block_00127 : blockCheck caseLookup 8128 Case2292.rowBlock00127=true := by decide +kernel
#print axioms block_00127
theorem block_00128 : blockCheck caseLookup 8192 Case2292.rowBlock00128=true := by decide +kernel
#print axioms block_00128
theorem block_00129 : blockCheck caseLookup 8256 Case2292.rowBlock00129=true := by decide +kernel
#print axioms block_00129
theorem block_00130 : blockCheck caseLookup 8320 Case2292.rowBlock00130=true := by decide +kernel
#print axioms block_00130
theorem block_00131 : blockCheck caseLookup 8384 Case2292.rowBlock00131=true := by decide +kernel
#print axioms block_00131
theorem block_00132 : blockCheck caseLookup 8448 Case2292.rowBlock00132=true := by decide +kernel
#print axioms block_00132
theorem block_00133 : blockCheck caseLookup 8512 Case2292.rowBlock00133=true := by decide +kernel
#print axioms block_00133
theorem block_00134 : blockCheck caseLookup 8576 Case2292.rowBlock00134=true := by decide +kernel
#print axioms block_00134
theorem block_00135 : blockCheck caseLookup 8640 Case2292.rowBlock00135=true := by decide +kernel
#print axioms block_00135
theorem block_00136 : blockCheck caseLookup 8704 Case2292.rowBlock00136=true := by decide +kernel
#print axioms block_00136
theorem block_00137 : blockCheck caseLookup 8768 Case2292.rowBlock00137=true := by decide +kernel
#print axioms block_00137
theorem block_00138 : blockCheck caseLookup 8832 Case2292.rowBlock00138=true := by decide +kernel
#print axioms block_00138
theorem block_00139 : blockCheck caseLookup 8896 Case2292.rowBlock00139=true := by decide +kernel
#print axioms block_00139
theorem block_00140 : blockCheck caseLookup 8960 Case2292.rowBlock00140=true := by decide +kernel
#print axioms block_00140
theorem block_00141 : blockCheck caseLookup 9024 Case2292.rowBlock00141=true := by decide +kernel
#print axioms block_00141
theorem block_00142 : blockCheck caseLookup 9088 Case2292.rowBlock00142=true := by decide +kernel
#print axioms block_00142
theorem block_00143 : blockCheck caseLookup 9152 Case2292.rowBlock00143=true := by decide +kernel
#print axioms block_00143
theorem block_00144 : blockCheck caseLookup 9216 Case2292.rowBlock00144=true := by decide +kernel
#print axioms block_00144
theorem block_00145 : blockCheck caseLookup 9280 Case2292.rowBlock00145=true := by decide +kernel
#print axioms block_00145
theorem block_00146 : blockCheck caseLookup 9344 Case2292.rowBlock00146=true := by decide +kernel
#print axioms block_00146
theorem block_00147 : blockCheck caseLookup 9408 Case2292.rowBlock00147=true := by decide +kernel
#print axioms block_00147
theorem block_00148 : blockCheck caseLookup 9472 Case2292.rowBlock00148=true := by decide +kernel
#print axioms block_00148
theorem block_00149 : blockCheck caseLookup 9536 Case2292.rowBlock00149=true := by decide +kernel
#print axioms block_00149
theorem block_00150 : blockCheck caseLookup 9600 Case2292.rowBlock00150=true := by decide +kernel
#print axioms block_00150
theorem block_00151 : blockCheck caseLookup 9664 Case2292.rowBlock00151=true := by decide +kernel
#print axioms block_00151
theorem block_00152 : blockCheck caseLookup 9728 Case2292.rowBlock00152=true := by decide +kernel
#print axioms block_00152
theorem block_00153 : blockCheck caseLookup 9792 Case2292.rowBlock00153=true := by decide +kernel
#print axioms block_00153
theorem block_00154 : blockCheck caseLookup 9856 Case2292.rowBlock00154=true := by decide +kernel
#print axioms block_00154
theorem block_00155 : blockCheck caseLookup 9920 Case2292.rowBlock00155=true := by decide +kernel
#print axioms block_00155
theorem block_00156 : blockCheck caseLookup 9984 Case2292.rowBlock00156=true := by decide +kernel
#print axioms block_00156
theorem block_00157 : blockCheck caseLookup 10048 Case2292.rowBlock00157=true := by decide +kernel
#print axioms block_00157
theorem block_00158 : blockCheck caseLookup 10112 Case2292.rowBlock00158=true := by decide +kernel
#print axioms block_00158
theorem block_00159 : blockCheck caseLookup 10176 Case2292.rowBlock00159=true := by decide +kernel
#print axioms block_00159
theorem block_00160 : blockCheck caseLookup 10240 Case2292.rowBlock00160=true := by decide +kernel
#print axioms block_00160
theorem block_00161 : blockCheck caseLookup 10304 Case2292.rowBlock00161=true := by decide +kernel
#print axioms block_00161
theorem block_00162 : blockCheck caseLookup 10368 Case2292.rowBlock00162=true := by decide +kernel
#print axioms block_00162
theorem block_00163 : blockCheck caseLookup 10432 Case2292.rowBlock00163=true := by decide +kernel
#print axioms block_00163
theorem block_00164 : blockCheck caseLookup 10496 Case2292.rowBlock00164=true := by decide +kernel
#print axioms block_00164
theorem block_00165 : blockCheck caseLookup 10560 Case2292.rowBlock00165=true := by decide +kernel
#print axioms block_00165
theorem block_00166 : blockCheck caseLookup 10624 Case2292.rowBlock00166=true := by decide +kernel
#print axioms block_00166
theorem block_00167 : blockCheck caseLookup 10688 Case2292.rowBlock00167=true := by decide +kernel
#print axioms block_00167
theorem block_00168 : blockCheck caseLookup 10752 Case2292.rowBlock00168=true := by decide +kernel
#print axioms block_00168
theorem block_00169 : blockCheck caseLookup 10816 Case2292.rowBlock00169=true := by decide +kernel
#print axioms block_00169
theorem block_00170 : blockCheck caseLookup 10880 Case2292.rowBlock00170=true := by decide +kernel
#print axioms block_00170
theorem block_00171 : blockCheck caseLookup 10944 Case2292.rowBlock00171=true := by decide +kernel
#print axioms block_00171
theorem block_00172 : blockCheck caseLookup 11008 Case2292.rowBlock00172=true := by decide +kernel
#print axioms block_00172
theorem block_00173 : blockCheck caseLookup 11072 Case2292.rowBlock00173=true := by decide +kernel
#print axioms block_00173
theorem block_00174 : blockCheck caseLookup 11136 Case2292.rowBlock00174=true := by decide +kernel
#print axioms block_00174
theorem block_00175 : blockCheck caseLookup 11200 Case2292.rowBlock00175=true := by decide +kernel
#print axioms block_00175
theorem block_00176 : blockCheck caseLookup 11264 Case2292.rowBlock00176=true := by decide +kernel
#print axioms block_00176
theorem block_00177 : blockCheck caseLookup 11328 Case2292.rowBlock00177=true := by decide +kernel
#print axioms block_00177
theorem block_00178 : blockCheck caseLookup 11392 Case2292.rowBlock00178=true := by decide +kernel
#print axioms block_00178
theorem block_00179 : blockCheck caseLookup 11456 Case2292.rowBlock00179=true := by decide +kernel
#print axioms block_00179
theorem block_00180 : blockCheck caseLookup 11520 Case2292.rowBlock00180=true := by decide +kernel
#print axioms block_00180
theorem block_00181 : blockCheck caseLookup 11584 Case2292.rowBlock00181=true := by decide +kernel
#print axioms block_00181
theorem block_00182 : blockCheck caseLookup 11648 Case2292.rowBlock00182=true := by decide +kernel
#print axioms block_00182
theorem block_00183 : blockCheck caseLookup 11712 Case2292.rowBlock00183=true := by decide +kernel
#print axioms block_00183
theorem block_00184 : blockCheck caseLookup 11776 Case2292.rowBlock00184=true := by decide +kernel
#print axioms block_00184
theorem block_00185 : blockCheck caseLookup 11840 Case2292.rowBlock00185=true := by decide +kernel
#print axioms block_00185
theorem block_00186 : blockCheck caseLookup 11904 Case2292.rowBlock00186=true := by decide +kernel
#print axioms block_00186
theorem block_00187 : blockCheck caseLookup 11968 Case2292.rowBlock00187=true := by decide +kernel
#print axioms block_00187
theorem block_00188 : blockCheck caseLookup 12032 Case2292.rowBlock00188=true := by decide +kernel
#print axioms block_00188
theorem block_00189 : blockCheck caseLookup 12096 Case2292.rowBlock00189=true := by decide +kernel
#print axioms block_00189
theorem block_00190 : blockCheck caseLookup 12160 Case2292.rowBlock00190=true := by decide +kernel
#print axioms block_00190
theorem block_00191 : blockCheck caseLookup 12224 Case2292.rowBlock00191=true := by decide +kernel
#print axioms block_00191
theorem block_00192 : blockCheck caseLookup 12288 Case2292.rowBlock00192=true := by decide +kernel
#print axioms block_00192
theorem block_00193 : blockCheck caseLookup 12352 Case2292.rowBlock00193=true := by decide +kernel
#print axioms block_00193
theorem block_00194 : blockCheck caseLookup 12416 Case2292.rowBlock00194=true := by decide +kernel
#print axioms block_00194
theorem block_00195 : blockCheck caseLookup 12480 Case2292.rowBlock00195=true := by decide +kernel
#print axioms block_00195
theorem block_00196 : blockCheck caseLookup 12544 Case2292.rowBlock00196=true := by decide +kernel
#print axioms block_00196
theorem block_00197 : blockCheck caseLookup 12608 Case2292.rowBlock00197=true := by decide +kernel
#print axioms block_00197
theorem block_00198 : blockCheck caseLookup 12672 Case2292.rowBlock00198=true := by decide +kernel
#print axioms block_00198
theorem block_00199 : blockCheck caseLookup 12736 Case2292.rowBlock00199=true := by decide +kernel
#print axioms block_00199
theorem block_00200 : blockCheck caseLookup 12800 Case2292.rowBlock00200=true := by decide +kernel
#print axioms block_00200
theorem block_00201 : blockCheck caseLookup 12864 Case2292.rowBlock00201=true := by decide +kernel
#print axioms block_00201
theorem block_00202 : blockCheck caseLookup 12928 Case2292.rowBlock00202=true := by decide +kernel
#print axioms block_00202
theorem block_00203 : blockCheck caseLookup 12992 Case2292.rowBlock00203=true := by decide +kernel
#print axioms block_00203
theorem block_00204 : blockCheck caseLookup 13056 Case2292.rowBlock00204=true := by decide +kernel
#print axioms block_00204
theorem block_00205 : blockCheck caseLookup 13120 Case2292.rowBlock00205=true := by decide +kernel
#print axioms block_00205
theorem block_00206 : blockCheck caseLookup 13184 Case2292.rowBlock00206=true := by decide +kernel
#print axioms block_00206
theorem block_00207 : blockCheck caseLookup 13248 Case2292.rowBlock00207=true := by decide +kernel
#print axioms block_00207
theorem block_00208 : blockCheck caseLookup 13312 Case2292.rowBlock00208=true := by decide +kernel
#print axioms block_00208
theorem block_00209 : blockCheck caseLookup 13376 Case2292.rowBlock00209=true := by decide +kernel
#print axioms block_00209
theorem block_00210 : blockCheck caseLookup 13440 Case2292.rowBlock00210=true := by decide +kernel
#print axioms block_00210
theorem block_00211 : blockCheck caseLookup 13504 Case2292.rowBlock00211=true := by decide +kernel
#print axioms block_00211
theorem block_00212 : blockCheck caseLookup 13568 Case2292.rowBlock00212=true := by decide +kernel
#print axioms block_00212
theorem block_00213 : blockCheck caseLookup 13632 Case2292.rowBlock00213=true := by decide +kernel
#print axioms block_00213
theorem block_00214 : blockCheck caseLookup 13696 Case2292.rowBlock00214=true := by decide +kernel
#print axioms block_00214
theorem block_00215 : blockCheck caseLookup 13760 Case2292.rowBlock00215=true := by decide +kernel
#print axioms block_00215
theorem block_00216 : blockCheck caseLookup 13824 Case2292.rowBlock00216=true := by decide +kernel
#print axioms block_00216
theorem block_00217 : blockCheck caseLookup 13888 Case2292.rowBlock00217=true := by decide +kernel
#print axioms block_00217
theorem block_00218 : blockCheck caseLookup 13952 Case2292.rowBlock00218=true := by decide +kernel
#print axioms block_00218
theorem block_00219 : blockCheck caseLookup 14016 Case2292.rowBlock00219=true := by decide +kernel
#print axioms block_00219
theorem block_00220 : blockCheck caseLookup 14080 Case2292.rowBlock00220=true := by decide +kernel
#print axioms block_00220
theorem block_00221 : blockCheck caseLookup 14144 Case2292.rowBlock00221=true := by decide +kernel
#print axioms block_00221
theorem block_00222 : blockCheck caseLookup 14208 Case2292.rowBlock00222=true := by decide +kernel
#print axioms block_00222
theorem block_00223 : blockCheck caseLookup 14272 Case2292.rowBlock00223=true := by decide +kernel
#print axioms block_00223
theorem block_00224 : blockCheck caseLookup 14336 Case2292.rowBlock00224=true := by decide +kernel
#print axioms block_00224
theorem block_00225 : blockCheck caseLookup 14400 Case2292.rowBlock00225=true := by decide +kernel
#print axioms block_00225
theorem block_00226 : blockCheck caseLookup 14464 Case2292.rowBlock00226=true := by decide +kernel
#print axioms block_00226
theorem block_00227 : blockCheck caseLookup 14528 Case2292.rowBlock00227=true := by decide +kernel
#print axioms block_00227
theorem block_00228 : blockCheck caseLookup 14592 Case2292.rowBlock00228=true := by decide +kernel
#print axioms block_00228
theorem block_00229 : blockCheck caseLookup 14656 Case2292.rowBlock00229=true := by decide +kernel
#print axioms block_00229
theorem block_00230 : blockCheck caseLookup 14720 Case2292.rowBlock00230=true := by decide +kernel
#print axioms block_00230
theorem block_00231 : blockCheck caseLookup 14784 Case2292.rowBlock00231=true := by decide +kernel
#print axioms block_00231
theorem block_00232 : blockCheck caseLookup 14848 Case2292.rowBlock00232=true := by decide +kernel
#print axioms block_00232
theorem block_00233 : blockCheck caseLookup 14912 Case2292.rowBlock00233=true := by decide +kernel
#print axioms block_00233
theorem block_00234 : blockCheck caseLookup 14976 Case2292.rowBlock00234=true := by decide +kernel
#print axioms block_00234
theorem block_00235 : blockCheck caseLookup 15040 Case2292.rowBlock00235=true := by decide +kernel
#print axioms block_00235
theorem block_00236 : blockCheck caseLookup 15104 Case2292.rowBlock00236=true := by decide +kernel
#print axioms block_00236
theorem block_00237 : blockCheck caseLookup 15168 Case2292.rowBlock00237=true := by decide +kernel
#print axioms block_00237
theorem block_00238 : blockCheck caseLookup 15232 Case2292.rowBlock00238=true := by decide +kernel
#print axioms block_00238
theorem block_00239 : blockCheck caseLookup 15296 Case2292.rowBlock00239=true := by decide +kernel
#print axioms block_00239
theorem block_00240 : blockCheck caseLookup 15360 Case2292.rowBlock00240=true := by decide +kernel
#print axioms block_00240
theorem block_00241 : blockCheck caseLookup 15424 Case2292.rowBlock00241=true := by decide +kernel
#print axioms block_00241
theorem block_00242 : blockCheck caseLookup 15488 Case2292.rowBlock00242=true := by decide +kernel
#print axioms block_00242
theorem block_00243 : blockCheck caseLookup 15552 Case2292.rowBlock00243=true := by decide +kernel
#print axioms block_00243
theorem block_00244 : blockCheck caseLookup 15616 Case2292.rowBlock00244=true := by decide +kernel
#print axioms block_00244
theorem block_00245 : blockCheck caseLookup 15680 Case2292.rowBlock00245=true := by decide +kernel
#print axioms block_00245
theorem block_00246 : blockCheck caseLookup 15744 Case2292.rowBlock00246=true := by decide +kernel
#print axioms block_00246
theorem block_00247 : blockCheck caseLookup 15808 Case2292.rowBlock00247=true := by decide +kernel
#print axioms block_00247
theorem block_00248 : blockCheck caseLookup 15872 Case2292.rowBlock00248=true := by decide +kernel
#print axioms block_00248
theorem block_00249 : blockCheck caseLookup 15936 Case2292.rowBlock00249=true := by decide +kernel
#print axioms block_00249
theorem block_00250 : blockCheck caseLookup 16000 Case2292.rowBlock00250=true := by decide +kernel
#print axioms block_00250
theorem block_00251 : blockCheck caseLookup 16064 Case2292.rowBlock00251=true := by decide +kernel
#print axioms block_00251
theorem block_00252 : blockCheck caseLookup 16128 Case2292.rowBlock00252=true := by decide +kernel
#print axioms block_00252
theorem block_00253 : blockCheck caseLookup 16192 Case2292.rowBlock00253=true := by decide +kernel
#print axioms block_00253
theorem block_00254 : blockCheck caseLookup 16256 Case2292.rowBlock00254=true := by decide +kernel
#print axioms block_00254
theorem block_00255 : blockCheck caseLookup 16320 Case2292.rowBlock00255=true := by decide +kernel
#print axioms block_00255
theorem block_00256 : blockCheck caseLookup 16384 Case2292.rowBlock00256=true := by decide +kernel
#print axioms block_00256
theorem block_00257 : blockCheck caseLookup 16448 Case2292.rowBlock00257=true := by decide +kernel
#print axioms block_00257
theorem block_00258 : blockCheck caseLookup 16512 Case2292.rowBlock00258=true := by decide +kernel
#print axioms block_00258
theorem block_00259 : blockCheck caseLookup 16576 Case2292.rowBlock00259=true := by decide +kernel
#print axioms block_00259
theorem block_00260 : blockCheck caseLookup 16640 Case2292.rowBlock00260=true := by decide +kernel
#print axioms block_00260
theorem block_00261 : blockCheck caseLookup 16704 Case2292.rowBlock00261=true := by decide +kernel
#print axioms block_00261
theorem block_00262 : blockCheck caseLookup 16768 Case2292.rowBlock00262=true := by decide +kernel
#print axioms block_00262
theorem block_00263 : blockCheck caseLookup 16832 Case2292.rowBlock00263=true := by decide +kernel
#print axioms block_00263
theorem block_00264 : blockCheck caseLookup 16896 Case2292.rowBlock00264=true := by decide +kernel
#print axioms block_00264
theorem block_00265 : blockCheck caseLookup 16960 Case2292.rowBlock00265=true := by decide +kernel
#print axioms block_00265
theorem block_00266 : blockCheck caseLookup 17024 Case2292.rowBlock00266=true := by decide +kernel
#print axioms block_00266
theorem block_00267 : blockCheck caseLookup 17088 Case2292.rowBlock00267=true := by decide +kernel
#print axioms block_00267
theorem block_00268 : blockCheck caseLookup 17152 Case2292.rowBlock00268=true := by decide +kernel
#print axioms block_00268
theorem block_00269 : blockCheck caseLookup 17216 Case2292.rowBlock00269=true := by decide +kernel
#print axioms block_00269
theorem block_00270 : blockCheck caseLookup 17280 Case2292.rowBlock00270=true := by decide +kernel
#print axioms block_00270
theorem block_00271 : blockCheck caseLookup 17344 Case2292.rowBlock00271=true := by decide +kernel
#print axioms block_00271
theorem block_00272 : blockCheck caseLookup 17408 Case2292.rowBlock00272=true := by decide +kernel
#print axioms block_00272
theorem block_00273 : blockCheck caseLookup 17472 Case2292.rowBlock00273=true := by decide +kernel
#print axioms block_00273
theorem block_00274 : blockCheck caseLookup 17536 Case2292.rowBlock00274=true := by decide +kernel
#print axioms block_00274
theorem block_00275 : blockCheck caseLookup 17600 Case2292.rowBlock00275=true := by decide +kernel
#print axioms block_00275
theorem block_00276 : blockCheck caseLookup 17664 Case2292.rowBlock00276=true := by decide +kernel
#print axioms block_00276
theorem block_00277 : blockCheck caseLookup 17728 Case2292.rowBlock00277=true := by decide +kernel
#print axioms block_00277
theorem block_00278 : blockCheck caseLookup 17792 Case2292.rowBlock00278=true := by decide +kernel
#print axioms block_00278
theorem block_00279 : blockCheck caseLookup 17856 Case2292.rowBlock00279=true := by decide +kernel
#print axioms block_00279
theorem block_00280 : blockCheck caseLookup 17920 Case2292.rowBlock00280=true := by decide +kernel
#print axioms block_00280
theorem block_00281 : blockCheck caseLookup 17984 Case2292.rowBlock00281=true := by decide +kernel
#print axioms block_00281
theorem block_00282 : blockCheck caseLookup 18048 Case2292.rowBlock00282=true := by decide +kernel
#print axioms block_00282
theorem block_00283 : blockCheck caseLookup 18112 Case2292.rowBlock00283=true := by decide +kernel
#print axioms block_00283
theorem block_00284 : blockCheck caseLookup 18176 Case2292.rowBlock00284=true := by decide +kernel
#print axioms block_00284
theorem block_00285 : blockCheck caseLookup 18240 Case2292.rowBlock00285=true := by decide +kernel
#print axioms block_00285
theorem block_00286 : blockCheck caseLookup 18304 Case2292.rowBlock00286=true := by decide +kernel
#print axioms block_00286
theorem block_00287 : blockCheck caseLookup 18368 Case2292.rowBlock00287=true := by decide +kernel
#print axioms block_00287
theorem block_00288 : blockCheck caseLookup 18432 Case2292.rowBlock00288=true := by decide +kernel
#print axioms block_00288
theorem block_00289 : blockCheck caseLookup 18496 Case2292.rowBlock00289=true := by decide +kernel
#print axioms block_00289
theorem block_00290 : blockCheck caseLookup 18560 Case2292.rowBlock00290=true := by decide +kernel
#print axioms block_00290
theorem block_00291 : blockCheck caseLookup 18624 Case2292.rowBlock00291=true := by decide +kernel
#print axioms block_00291
theorem block_00292 : blockCheck caseLookup 18688 Case2292.rowBlock00292=true := by decide +kernel
#print axioms block_00292
theorem block_00293 : blockCheck caseLookup 18752 Case2292.rowBlock00293=true := by decide +kernel
#print axioms block_00293
theorem block_00294 : blockCheck caseLookup 18816 Case2292.rowBlock00294=true := by decide +kernel
#print axioms block_00294
theorem block_00295 : blockCheck caseLookup 18880 Case2292.rowBlock00295=true := by decide +kernel
#print axioms block_00295
theorem block_00296 : blockCheck caseLookup 18944 Case2292.rowBlock00296=true := by decide +kernel
#print axioms block_00296
theorem block_00297 : blockCheck caseLookup 19008 Case2292.rowBlock00297=true := by decide +kernel
#print axioms block_00297
theorem block_00298 : blockCheck caseLookup 19072 Case2292.rowBlock00298=true := by decide +kernel
#print axioms block_00298
theorem block_00299 : blockCheck caseLookup 19136 Case2292.rowBlock00299=true := by decide +kernel
#print axioms block_00299
theorem block_00300 : blockCheck caseLookup 19200 Case2292.rowBlock00300=true := by decide +kernel
#print axioms block_00300
theorem block_00301 : blockCheck caseLookup 19264 Case2292.rowBlock00301=true := by decide +kernel
#print axioms block_00301
theorem block_00302 : blockCheck caseLookup 19328 Case2292.rowBlock00302=true := by decide +kernel
#print axioms block_00302
theorem block_00303 : blockCheck caseLookup 19392 Case2292.rowBlock00303=true := by decide +kernel
#print axioms block_00303
theorem block_00304 : blockCheck caseLookup 19456 Case2292.rowBlock00304=true := by decide +kernel
#print axioms block_00304
theorem block_00305 : blockCheck caseLookup 19520 Case2292.rowBlock00305=true := by decide +kernel
#print axioms block_00305
theorem block_00306 : blockCheck caseLookup 19584 Case2292.rowBlock00306=true := by decide +kernel
#print axioms block_00306
theorem block_00307 : blockCheck caseLookup 19648 Case2292.rowBlock00307=true := by decide +kernel
#print axioms block_00307
theorem block_00308 : blockCheck caseLookup 19712 Case2292.rowBlock00308=true := by decide +kernel
#print axioms block_00308
theorem block_00309 : blockCheck caseLookup 19776 Case2292.rowBlock00309=true := by decide +kernel
#print axioms block_00309
theorem block_00310 : blockCheck caseLookup 19840 Case2292.rowBlock00310=true := by decide +kernel
#print axioms block_00310
theorem block_00311 : blockCheck caseLookup 19904 Case2292.rowBlock00311=true := by decide +kernel
#print axioms block_00311
theorem block_00312 : blockCheck caseLookup 19968 Case2292.rowBlock00312=true := by decide +kernel
#print axioms block_00312
theorem block_00313 : blockCheck caseLookup 20032 Case2292.rowBlock00313=true := by decide +kernel
#print axioms block_00313
theorem block_00314 : blockCheck caseLookup 20096 Case2292.rowBlock00314=true := by decide +kernel
#print axioms block_00314
theorem block_00315 : blockCheck caseLookup 20160 Case2292.rowBlock00315=true := by decide +kernel
#print axioms block_00315
theorem block_00316 : blockCheck caseLookup 20224 Case2292.rowBlock00316=true := by decide +kernel
#print axioms block_00316
theorem block_00317 : blockCheck caseLookup 20288 Case2292.rowBlock00317=true := by decide +kernel
#print axioms block_00317
theorem block_00318 : blockCheck caseLookup 20352 Case2292.rowBlock00318=true := by decide +kernel
#print axioms block_00318
theorem block_00319 : blockCheck caseLookup 20416 Case2292.rowBlock00319=true := by decide +kernel
#print axioms block_00319
theorem block_00320 : blockCheck caseLookup 20480 Case2292.rowBlock00320=true := by decide +kernel
#print axioms block_00320
theorem block_00321 : blockCheck caseLookup 20544 Case2292.rowBlock00321=true := by decide +kernel
#print axioms block_00321
theorem block_00322 : blockCheck caseLookup 20608 Case2292.rowBlock00322=true := by decide +kernel
#print axioms block_00322
theorem block_00323 : blockCheck caseLookup 20672 Case2292.rowBlock00323=true := by decide +kernel
#print axioms block_00323
theorem block_00324 : blockCheck caseLookup 20736 Case2292.rowBlock00324=true := by decide +kernel
#print axioms block_00324
theorem block_00325 : blockCheck caseLookup 20800 Case2292.rowBlock00325=true := by decide +kernel
#print axioms block_00325
theorem block_00326 : blockCheck caseLookup 20864 Case2292.rowBlock00326=true := by decide +kernel
#print axioms block_00326
theorem block_00327 : blockCheck caseLookup 20928 Case2292.rowBlock00327=true := by decide +kernel
#print axioms block_00327
theorem block_00328 : blockCheck caseLookup 20992 Case2292.rowBlock00328=true := by decide +kernel
#print axioms block_00328
theorem block_00329 : blockCheck caseLookup 21056 Case2292.rowBlock00329=true := by decide +kernel
#print axioms block_00329
theorem block_00330 : blockCheck caseLookup 21120 Case2292.rowBlock00330=true := by decide +kernel
#print axioms block_00330
theorem block_00331 : blockCheck caseLookup 21184 Case2292.rowBlock00331=true := by decide +kernel
#print axioms block_00331
theorem block_00332 : blockCheck caseLookup 21248 Case2292.rowBlock00332=true := by decide +kernel
#print axioms block_00332
theorem block_00333 : blockCheck caseLookup 21312 Case2292.rowBlock00333=true := by decide +kernel
#print axioms block_00333
theorem block_00334 : blockCheck caseLookup 21376 Case2292.rowBlock00334=true := by decide +kernel
#print axioms block_00334
theorem block_00335 : blockCheck caseLookup 21440 Case2292.rowBlock00335=true := by decide +kernel
#print axioms block_00335
theorem block_00336 : blockCheck caseLookup 21504 Case2292.rowBlock00336=true := by decide +kernel
#print axioms block_00336
theorem block_00337 : blockCheck caseLookup 21568 Case2292.rowBlock00337=true := by decide +kernel
#print axioms block_00337
theorem block_00338 : blockCheck caseLookup 21632 Case2292.rowBlock00338=true := by decide +kernel
#print axioms block_00338
theorem block_00339 : blockCheck caseLookup 21696 Case2292.rowBlock00339=true := by decide +kernel
#print axioms block_00339
theorem block_00340 : blockCheck caseLookup 21760 Case2292.rowBlock00340=true := by decide +kernel
#print axioms block_00340
theorem block_00341 : blockCheck caseLookup 21824 Case2292.rowBlock00341=true := by decide +kernel
#print axioms block_00341
theorem block_00342 : blockCheck caseLookup 21888 Case2292.rowBlock00342=true := by decide +kernel
#print axioms block_00342
theorem block_00343 : blockCheck caseLookup 21952 Case2292.rowBlock00343=true := by decide +kernel
#print axioms block_00343
theorem block_00344 : blockCheck caseLookup 22016 Case2292.rowBlock00344=true := by decide +kernel
#print axioms block_00344
theorem block_00345 : blockCheck caseLookup 22080 Case2292.rowBlock00345=true := by decide +kernel
#print axioms block_00345
theorem block_00346 : blockCheck caseLookup 22144 Case2292.rowBlock00346=true := by decide +kernel
#print axioms block_00346
theorem block_00347 : blockCheck caseLookup 22208 Case2292.rowBlock00347=true := by decide +kernel
#print axioms block_00347
theorem block_00348 : blockCheck caseLookup 22272 Case2292.rowBlock00348=true := by decide +kernel
#print axioms block_00348
theorem block_00349 : blockCheck caseLookup 22336 Case2292.rowBlock00349=true := by decide +kernel
#print axioms block_00349
theorem block_00350 : blockCheck caseLookup 22400 Case2292.rowBlock00350=true := by decide +kernel
#print axioms block_00350
theorem block_00351 : blockCheck caseLookup 22464 Case2292.rowBlock00351=true := by decide +kernel
#print axioms block_00351
theorem block_00352 : blockCheck caseLookup 22528 Case2292.rowBlock00352=true := by decide +kernel
#print axioms block_00352
theorem block_00353 : blockCheck caseLookup 22592 Case2292.rowBlock00353=true := by decide +kernel
#print axioms block_00353
theorem block_00354 : blockCheck caseLookup 22656 Case2292.rowBlock00354=true := by decide +kernel
#print axioms block_00354
theorem block_00355 : blockCheck caseLookup 22720 Case2292.rowBlock00355=true := by decide +kernel
#print axioms block_00355
theorem block_00356 : blockCheck caseLookup 22784 Case2292.rowBlock00356=true := by decide +kernel
#print axioms block_00356
theorem block_00357 : blockCheck caseLookup 22848 Case2292.rowBlock00357=true := by decide +kernel
#print axioms block_00357
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2292.rowBlock b)=true := by
  change b<358 at hb
  by_cases h179 : b<179
  ·
    by_cases h89 : b<89
    ·
      by_cases h44 : b<44
      ·
        by_cases h22 : b<22
        ·
          by_cases h11 : b<11
          ·
            by_cases h5 : b<5
            ·
              by_cases h2 : b<2
              ·
                by_cases h1 : b<1
                ·
                  have he : b=0 := by omega
                  subst b
                  change blockCheck caseLookup (64*0) Case2292.rowBlock00000=true
                  exact block_00000
                ·
                  have he : b=1 := by omega
                  subst b
                  change blockCheck caseLookup (64*1) Case2292.rowBlock00001=true
                  exact block_00001
              ·
                by_cases h3 : b<3
                ·
                  have he : b=2 := by omega
                  subst b
                  change blockCheck caseLookup (64*2) Case2292.rowBlock00002=true
                  exact block_00002
                ·
                  by_cases h4 : b<4
                  ·
                    have he : b=3 := by omega
                    subst b
                    change blockCheck caseLookup (64*3) Case2292.rowBlock00003=true
                    exact block_00003
                  ·
                    have he : b=4 := by omega
                    subst b
                    change blockCheck caseLookup (64*4) Case2292.rowBlock00004=true
                    exact block_00004
            ·
              by_cases h8 : b<8
              ·
                by_cases h6 : b<6
                ·
                  have he : b=5 := by omega
                  subst b
                  change blockCheck caseLookup (64*5) Case2292.rowBlock00005=true
                  exact block_00005
                ·
                  by_cases h7 : b<7
                  ·
                    have he : b=6 := by omega
                    subst b
                    change blockCheck caseLookup (64*6) Case2292.rowBlock00006=true
                    exact block_00006
                  ·
                    have he : b=7 := by omega
                    subst b
                    change blockCheck caseLookup (64*7) Case2292.rowBlock00007=true
                    exact block_00007
              ·
                by_cases h9 : b<9
                ·
                  have he : b=8 := by omega
                  subst b
                  change blockCheck caseLookup (64*8) Case2292.rowBlock00008=true
                  exact block_00008
                ·
                  by_cases h10 : b<10
                  ·
                    have he : b=9 := by omega
                    subst b
                    change blockCheck caseLookup (64*9) Case2292.rowBlock00009=true
                    exact block_00009
                  ·
                    have he : b=10 := by omega
                    subst b
                    change blockCheck caseLookup (64*10) Case2292.rowBlock00010=true
                    exact block_00010
          ·
            by_cases h16 : b<16
            ·
              by_cases h13 : b<13
              ·
                by_cases h12 : b<12
                ·
                  have he : b=11 := by omega
                  subst b
                  change blockCheck caseLookup (64*11) Case2292.rowBlock00011=true
                  exact block_00011
                ·
                  have he : b=12 := by omega
                  subst b
                  change blockCheck caseLookup (64*12) Case2292.rowBlock00012=true
                  exact block_00012
              ·
                by_cases h14 : b<14
                ·
                  have he : b=13 := by omega
                  subst b
                  change blockCheck caseLookup (64*13) Case2292.rowBlock00013=true
                  exact block_00013
                ·
                  by_cases h15 : b<15
                  ·
                    have he : b=14 := by omega
                    subst b
                    change blockCheck caseLookup (64*14) Case2292.rowBlock00014=true
                    exact block_00014
                  ·
                    have he : b=15 := by omega
                    subst b
                    change blockCheck caseLookup (64*15) Case2292.rowBlock00015=true
                    exact block_00015
            ·
              by_cases h19 : b<19
              ·
                by_cases h17 : b<17
                ·
                  have he : b=16 := by omega
                  subst b
                  change blockCheck caseLookup (64*16) Case2292.rowBlock00016=true
                  exact block_00016
                ·
                  by_cases h18 : b<18
                  ·
                    have he : b=17 := by omega
                    subst b
                    change blockCheck caseLookup (64*17) Case2292.rowBlock00017=true
                    exact block_00017
                  ·
                    have he : b=18 := by omega
                    subst b
                    change blockCheck caseLookup (64*18) Case2292.rowBlock00018=true
                    exact block_00018
              ·
                by_cases h20 : b<20
                ·
                  have he : b=19 := by omega
                  subst b
                  change blockCheck caseLookup (64*19) Case2292.rowBlock00019=true
                  exact block_00019
                ·
                  by_cases h21 : b<21
                  ·
                    have he : b=20 := by omega
                    subst b
                    change blockCheck caseLookup (64*20) Case2292.rowBlock00020=true
                    exact block_00020
                  ·
                    have he : b=21 := by omega
                    subst b
                    change blockCheck caseLookup (64*21) Case2292.rowBlock00021=true
                    exact block_00021
        ·
          by_cases h33 : b<33
          ·
            by_cases h27 : b<27
            ·
              by_cases h24 : b<24
              ·
                by_cases h23 : b<23
                ·
                  have he : b=22 := by omega
                  subst b
                  change blockCheck caseLookup (64*22) Case2292.rowBlock00022=true
                  exact block_00022
                ·
                  have he : b=23 := by omega
                  subst b
                  change blockCheck caseLookup (64*23) Case2292.rowBlock00023=true
                  exact block_00023
              ·
                by_cases h25 : b<25
                ·
                  have he : b=24 := by omega
                  subst b
                  change blockCheck caseLookup (64*24) Case2292.rowBlock00024=true
                  exact block_00024
                ·
                  by_cases h26 : b<26
                  ·
                    have he : b=25 := by omega
                    subst b
                    change blockCheck caseLookup (64*25) Case2292.rowBlock00025=true
                    exact block_00025
                  ·
                    have he : b=26 := by omega
                    subst b
                    change blockCheck caseLookup (64*26) Case2292.rowBlock00026=true
                    exact block_00026
            ·
              by_cases h30 : b<30
              ·
                by_cases h28 : b<28
                ·
                  have he : b=27 := by omega
                  subst b
                  change blockCheck caseLookup (64*27) Case2292.rowBlock00027=true
                  exact block_00027
                ·
                  by_cases h29 : b<29
                  ·
                    have he : b=28 := by omega
                    subst b
                    change blockCheck caseLookup (64*28) Case2292.rowBlock00028=true
                    exact block_00028
                  ·
                    have he : b=29 := by omega
                    subst b
                    change blockCheck caseLookup (64*29) Case2292.rowBlock00029=true
                    exact block_00029
              ·
                by_cases h31 : b<31
                ·
                  have he : b=30 := by omega
                  subst b
                  change blockCheck caseLookup (64*30) Case2292.rowBlock00030=true
                  exact block_00030
                ·
                  by_cases h32 : b<32
                  ·
                    have he : b=31 := by omega
                    subst b
                    change blockCheck caseLookup (64*31) Case2292.rowBlock00031=true
                    exact block_00031
                  ·
                    have he : b=32 := by omega
                    subst b
                    change blockCheck caseLookup (64*32) Case2292.rowBlock00032=true
                    exact block_00032
          ·
            by_cases h38 : b<38
            ·
              by_cases h35 : b<35
              ·
                by_cases h34 : b<34
                ·
                  have he : b=33 := by omega
                  subst b
                  change blockCheck caseLookup (64*33) Case2292.rowBlock00033=true
                  exact block_00033
                ·
                  have he : b=34 := by omega
                  subst b
                  change blockCheck caseLookup (64*34) Case2292.rowBlock00034=true
                  exact block_00034
              ·
                by_cases h36 : b<36
                ·
                  have he : b=35 := by omega
                  subst b
                  change blockCheck caseLookup (64*35) Case2292.rowBlock00035=true
                  exact block_00035
                ·
                  by_cases h37 : b<37
                  ·
                    have he : b=36 := by omega
                    subst b
                    change blockCheck caseLookup (64*36) Case2292.rowBlock00036=true
                    exact block_00036
                  ·
                    have he : b=37 := by omega
                    subst b
                    change blockCheck caseLookup (64*37) Case2292.rowBlock00037=true
                    exact block_00037
            ·
              by_cases h41 : b<41
              ·
                by_cases h39 : b<39
                ·
                  have he : b=38 := by omega
                  subst b
                  change blockCheck caseLookup (64*38) Case2292.rowBlock00038=true
                  exact block_00038
                ·
                  by_cases h40 : b<40
                  ·
                    have he : b=39 := by omega
                    subst b
                    change blockCheck caseLookup (64*39) Case2292.rowBlock00039=true
                    exact block_00039
                  ·
                    have he : b=40 := by omega
                    subst b
                    change blockCheck caseLookup (64*40) Case2292.rowBlock00040=true
                    exact block_00040
              ·
                by_cases h42 : b<42
                ·
                  have he : b=41 := by omega
                  subst b
                  change blockCheck caseLookup (64*41) Case2292.rowBlock00041=true
                  exact block_00041
                ·
                  by_cases h43 : b<43
                  ·
                    have he : b=42 := by omega
                    subst b
                    change blockCheck caseLookup (64*42) Case2292.rowBlock00042=true
                    exact block_00042
                  ·
                    have he : b=43 := by omega
                    subst b
                    change blockCheck caseLookup (64*43) Case2292.rowBlock00043=true
                    exact block_00043
      ·
        by_cases h66 : b<66
        ·
          by_cases h55 : b<55
          ·
            by_cases h49 : b<49
            ·
              by_cases h46 : b<46
              ·
                by_cases h45 : b<45
                ·
                  have he : b=44 := by omega
                  subst b
                  change blockCheck caseLookup (64*44) Case2292.rowBlock00044=true
                  exact block_00044
                ·
                  have he : b=45 := by omega
                  subst b
                  change blockCheck caseLookup (64*45) Case2292.rowBlock00045=true
                  exact block_00045
              ·
                by_cases h47 : b<47
                ·
                  have he : b=46 := by omega
                  subst b
                  change blockCheck caseLookup (64*46) Case2292.rowBlock00046=true
                  exact block_00046
                ·
                  by_cases h48 : b<48
                  ·
                    have he : b=47 := by omega
                    subst b
                    change blockCheck caseLookup (64*47) Case2292.rowBlock00047=true
                    exact block_00047
                  ·
                    have he : b=48 := by omega
                    subst b
                    change blockCheck caseLookup (64*48) Case2292.rowBlock00048=true
                    exact block_00048
            ·
              by_cases h52 : b<52
              ·
                by_cases h50 : b<50
                ·
                  have he : b=49 := by omega
                  subst b
                  change blockCheck caseLookup (64*49) Case2292.rowBlock00049=true
                  exact block_00049
                ·
                  by_cases h51 : b<51
                  ·
                    have he : b=50 := by omega
                    subst b
                    change blockCheck caseLookup (64*50) Case2292.rowBlock00050=true
                    exact block_00050
                  ·
                    have he : b=51 := by omega
                    subst b
                    change blockCheck caseLookup (64*51) Case2292.rowBlock00051=true
                    exact block_00051
              ·
                by_cases h53 : b<53
                ·
                  have he : b=52 := by omega
                  subst b
                  change blockCheck caseLookup (64*52) Case2292.rowBlock00052=true
                  exact block_00052
                ·
                  by_cases h54 : b<54
                  ·
                    have he : b=53 := by omega
                    subst b
                    change blockCheck caseLookup (64*53) Case2292.rowBlock00053=true
                    exact block_00053
                  ·
                    have he : b=54 := by omega
                    subst b
                    change blockCheck caseLookup (64*54) Case2292.rowBlock00054=true
                    exact block_00054
          ·
            by_cases h60 : b<60
            ·
              by_cases h57 : b<57
              ·
                by_cases h56 : b<56
                ·
                  have he : b=55 := by omega
                  subst b
                  change blockCheck caseLookup (64*55) Case2292.rowBlock00055=true
                  exact block_00055
                ·
                  have he : b=56 := by omega
                  subst b
                  change blockCheck caseLookup (64*56) Case2292.rowBlock00056=true
                  exact block_00056
              ·
                by_cases h58 : b<58
                ·
                  have he : b=57 := by omega
                  subst b
                  change blockCheck caseLookup (64*57) Case2292.rowBlock00057=true
                  exact block_00057
                ·
                  by_cases h59 : b<59
                  ·
                    have he : b=58 := by omega
                    subst b
                    change blockCheck caseLookup (64*58) Case2292.rowBlock00058=true
                    exact block_00058
                  ·
                    have he : b=59 := by omega
                    subst b
                    change blockCheck caseLookup (64*59) Case2292.rowBlock00059=true
                    exact block_00059
            ·
              by_cases h63 : b<63
              ·
                by_cases h61 : b<61
                ·
                  have he : b=60 := by omega
                  subst b
                  change blockCheck caseLookup (64*60) Case2292.rowBlock00060=true
                  exact block_00060
                ·
                  by_cases h62 : b<62
                  ·
                    have he : b=61 := by omega
                    subst b
                    change blockCheck caseLookup (64*61) Case2292.rowBlock00061=true
                    exact block_00061
                  ·
                    have he : b=62 := by omega
                    subst b
                    change blockCheck caseLookup (64*62) Case2292.rowBlock00062=true
                    exact block_00062
              ·
                by_cases h64 : b<64
                ·
                  have he : b=63 := by omega
                  subst b
                  change blockCheck caseLookup (64*63) Case2292.rowBlock00063=true
                  exact block_00063
                ·
                  by_cases h65 : b<65
                  ·
                    have he : b=64 := by omega
                    subst b
                    change blockCheck caseLookup (64*64) Case2292.rowBlock00064=true
                    exact block_00064
                  ·
                    have he : b=65 := by omega
                    subst b
                    change blockCheck caseLookup (64*65) Case2292.rowBlock00065=true
                    exact block_00065
        ·
          by_cases h77 : b<77
          ·
            by_cases h71 : b<71
            ·
              by_cases h68 : b<68
              ·
                by_cases h67 : b<67
                ·
                  have he : b=66 := by omega
                  subst b
                  change blockCheck caseLookup (64*66) Case2292.rowBlock00066=true
                  exact block_00066
                ·
                  have he : b=67 := by omega
                  subst b
                  change blockCheck caseLookup (64*67) Case2292.rowBlock00067=true
                  exact block_00067
              ·
                by_cases h69 : b<69
                ·
                  have he : b=68 := by omega
                  subst b
                  change blockCheck caseLookup (64*68) Case2292.rowBlock00068=true
                  exact block_00068
                ·
                  by_cases h70 : b<70
                  ·
                    have he : b=69 := by omega
                    subst b
                    change blockCheck caseLookup (64*69) Case2292.rowBlock00069=true
                    exact block_00069
                  ·
                    have he : b=70 := by omega
                    subst b
                    change blockCheck caseLookup (64*70) Case2292.rowBlock00070=true
                    exact block_00070
            ·
              by_cases h74 : b<74
              ·
                by_cases h72 : b<72
                ·
                  have he : b=71 := by omega
                  subst b
                  change blockCheck caseLookup (64*71) Case2292.rowBlock00071=true
                  exact block_00071
                ·
                  by_cases h73 : b<73
                  ·
                    have he : b=72 := by omega
                    subst b
                    change blockCheck caseLookup (64*72) Case2292.rowBlock00072=true
                    exact block_00072
                  ·
                    have he : b=73 := by omega
                    subst b
                    change blockCheck caseLookup (64*73) Case2292.rowBlock00073=true
                    exact block_00073
              ·
                by_cases h75 : b<75
                ·
                  have he : b=74 := by omega
                  subst b
                  change blockCheck caseLookup (64*74) Case2292.rowBlock00074=true
                  exact block_00074
                ·
                  by_cases h76 : b<76
                  ·
                    have he : b=75 := by omega
                    subst b
                    change blockCheck caseLookup (64*75) Case2292.rowBlock00075=true
                    exact block_00075
                  ·
                    have he : b=76 := by omega
                    subst b
                    change blockCheck caseLookup (64*76) Case2292.rowBlock00076=true
                    exact block_00076
          ·
            by_cases h83 : b<83
            ·
              by_cases h80 : b<80
              ·
                by_cases h78 : b<78
                ·
                  have he : b=77 := by omega
                  subst b
                  change blockCheck caseLookup (64*77) Case2292.rowBlock00077=true
                  exact block_00077
                ·
                  by_cases h79 : b<79
                  ·
                    have he : b=78 := by omega
                    subst b
                    change blockCheck caseLookup (64*78) Case2292.rowBlock00078=true
                    exact block_00078
                  ·
                    have he : b=79 := by omega
                    subst b
                    change blockCheck caseLookup (64*79) Case2292.rowBlock00079=true
                    exact block_00079
              ·
                by_cases h81 : b<81
                ·
                  have he : b=80 := by omega
                  subst b
                  change blockCheck caseLookup (64*80) Case2292.rowBlock00080=true
                  exact block_00080
                ·
                  by_cases h82 : b<82
                  ·
                    have he : b=81 := by omega
                    subst b
                    change blockCheck caseLookup (64*81) Case2292.rowBlock00081=true
                    exact block_00081
                  ·
                    have he : b=82 := by omega
                    subst b
                    change blockCheck caseLookup (64*82) Case2292.rowBlock00082=true
                    exact block_00082
            ·
              by_cases h86 : b<86
              ·
                by_cases h84 : b<84
                ·
                  have he : b=83 := by omega
                  subst b
                  change blockCheck caseLookup (64*83) Case2292.rowBlock00083=true
                  exact block_00083
                ·
                  by_cases h85 : b<85
                  ·
                    have he : b=84 := by omega
                    subst b
                    change blockCheck caseLookup (64*84) Case2292.rowBlock00084=true
                    exact block_00084
                  ·
                    have he : b=85 := by omega
                    subst b
                    change blockCheck caseLookup (64*85) Case2292.rowBlock00085=true
                    exact block_00085
              ·
                by_cases h87 : b<87
                ·
                  have he : b=86 := by omega
                  subst b
                  change blockCheck caseLookup (64*86) Case2292.rowBlock00086=true
                  exact block_00086
                ·
                  by_cases h88 : b<88
                  ·
                    have he : b=87 := by omega
                    subst b
                    change blockCheck caseLookup (64*87) Case2292.rowBlock00087=true
                    exact block_00087
                  ·
                    have he : b=88 := by omega
                    subst b
                    change blockCheck caseLookup (64*88) Case2292.rowBlock00088=true
                    exact block_00088
    ·
      by_cases h134 : b<134
      ·
        by_cases h111 : b<111
        ·
          by_cases h100 : b<100
          ·
            by_cases h94 : b<94
            ·
              by_cases h91 : b<91
              ·
                by_cases h90 : b<90
                ·
                  have he : b=89 := by omega
                  subst b
                  change blockCheck caseLookup (64*89) Case2292.rowBlock00089=true
                  exact block_00089
                ·
                  have he : b=90 := by omega
                  subst b
                  change blockCheck caseLookup (64*90) Case2292.rowBlock00090=true
                  exact block_00090
              ·
                by_cases h92 : b<92
                ·
                  have he : b=91 := by omega
                  subst b
                  change blockCheck caseLookup (64*91) Case2292.rowBlock00091=true
                  exact block_00091
                ·
                  by_cases h93 : b<93
                  ·
                    have he : b=92 := by omega
                    subst b
                    change blockCheck caseLookup (64*92) Case2292.rowBlock00092=true
                    exact block_00092
                  ·
                    have he : b=93 := by omega
                    subst b
                    change blockCheck caseLookup (64*93) Case2292.rowBlock00093=true
                    exact block_00093
            ·
              by_cases h97 : b<97
              ·
                by_cases h95 : b<95
                ·
                  have he : b=94 := by omega
                  subst b
                  change blockCheck caseLookup (64*94) Case2292.rowBlock00094=true
                  exact block_00094
                ·
                  by_cases h96 : b<96
                  ·
                    have he : b=95 := by omega
                    subst b
                    change blockCheck caseLookup (64*95) Case2292.rowBlock00095=true
                    exact block_00095
                  ·
                    have he : b=96 := by omega
                    subst b
                    change blockCheck caseLookup (64*96) Case2292.rowBlock00096=true
                    exact block_00096
              ·
                by_cases h98 : b<98
                ·
                  have he : b=97 := by omega
                  subst b
                  change blockCheck caseLookup (64*97) Case2292.rowBlock00097=true
                  exact block_00097
                ·
                  by_cases h99 : b<99
                  ·
                    have he : b=98 := by omega
                    subst b
                    change blockCheck caseLookup (64*98) Case2292.rowBlock00098=true
                    exact block_00098
                  ·
                    have he : b=99 := by omega
                    subst b
                    change blockCheck caseLookup (64*99) Case2292.rowBlock00099=true
                    exact block_00099
          ·
            by_cases h105 : b<105
            ·
              by_cases h102 : b<102
              ·
                by_cases h101 : b<101
                ·
                  have he : b=100 := by omega
                  subst b
                  change blockCheck caseLookup (64*100) Case2292.rowBlock00100=true
                  exact block_00100
                ·
                  have he : b=101 := by omega
                  subst b
                  change blockCheck caseLookup (64*101) Case2292.rowBlock00101=true
                  exact block_00101
              ·
                by_cases h103 : b<103
                ·
                  have he : b=102 := by omega
                  subst b
                  change blockCheck caseLookup (64*102) Case2292.rowBlock00102=true
                  exact block_00102
                ·
                  by_cases h104 : b<104
                  ·
                    have he : b=103 := by omega
                    subst b
                    change blockCheck caseLookup (64*103) Case2292.rowBlock00103=true
                    exact block_00103
                  ·
                    have he : b=104 := by omega
                    subst b
                    change blockCheck caseLookup (64*104) Case2292.rowBlock00104=true
                    exact block_00104
            ·
              by_cases h108 : b<108
              ·
                by_cases h106 : b<106
                ·
                  have he : b=105 := by omega
                  subst b
                  change blockCheck caseLookup (64*105) Case2292.rowBlock00105=true
                  exact block_00105
                ·
                  by_cases h107 : b<107
                  ·
                    have he : b=106 := by omega
                    subst b
                    change blockCheck caseLookup (64*106) Case2292.rowBlock00106=true
                    exact block_00106
                  ·
                    have he : b=107 := by omega
                    subst b
                    change blockCheck caseLookup (64*107) Case2292.rowBlock00107=true
                    exact block_00107
              ·
                by_cases h109 : b<109
                ·
                  have he : b=108 := by omega
                  subst b
                  change blockCheck caseLookup (64*108) Case2292.rowBlock00108=true
                  exact block_00108
                ·
                  by_cases h110 : b<110
                  ·
                    have he : b=109 := by omega
                    subst b
                    change blockCheck caseLookup (64*109) Case2292.rowBlock00109=true
                    exact block_00109
                  ·
                    have he : b=110 := by omega
                    subst b
                    change blockCheck caseLookup (64*110) Case2292.rowBlock00110=true
                    exact block_00110
        ·
          by_cases h122 : b<122
          ·
            by_cases h116 : b<116
            ·
              by_cases h113 : b<113
              ·
                by_cases h112 : b<112
                ·
                  have he : b=111 := by omega
                  subst b
                  change blockCheck caseLookup (64*111) Case2292.rowBlock00111=true
                  exact block_00111
                ·
                  have he : b=112 := by omega
                  subst b
                  change blockCheck caseLookup (64*112) Case2292.rowBlock00112=true
                  exact block_00112
              ·
                by_cases h114 : b<114
                ·
                  have he : b=113 := by omega
                  subst b
                  change blockCheck caseLookup (64*113) Case2292.rowBlock00113=true
                  exact block_00113
                ·
                  by_cases h115 : b<115
                  ·
                    have he : b=114 := by omega
                    subst b
                    change blockCheck caseLookup (64*114) Case2292.rowBlock00114=true
                    exact block_00114
                  ·
                    have he : b=115 := by omega
                    subst b
                    change blockCheck caseLookup (64*115) Case2292.rowBlock00115=true
                    exact block_00115
            ·
              by_cases h119 : b<119
              ·
                by_cases h117 : b<117
                ·
                  have he : b=116 := by omega
                  subst b
                  change blockCheck caseLookup (64*116) Case2292.rowBlock00116=true
                  exact block_00116
                ·
                  by_cases h118 : b<118
                  ·
                    have he : b=117 := by omega
                    subst b
                    change blockCheck caseLookup (64*117) Case2292.rowBlock00117=true
                    exact block_00117
                  ·
                    have he : b=118 := by omega
                    subst b
                    change blockCheck caseLookup (64*118) Case2292.rowBlock00118=true
                    exact block_00118
              ·
                by_cases h120 : b<120
                ·
                  have he : b=119 := by omega
                  subst b
                  change blockCheck caseLookup (64*119) Case2292.rowBlock00119=true
                  exact block_00119
                ·
                  by_cases h121 : b<121
                  ·
                    have he : b=120 := by omega
                    subst b
                    change blockCheck caseLookup (64*120) Case2292.rowBlock00120=true
                    exact block_00120
                  ·
                    have he : b=121 := by omega
                    subst b
                    change blockCheck caseLookup (64*121) Case2292.rowBlock00121=true
                    exact block_00121
          ·
            by_cases h128 : b<128
            ·
              by_cases h125 : b<125
              ·
                by_cases h123 : b<123
                ·
                  have he : b=122 := by omega
                  subst b
                  change blockCheck caseLookup (64*122) Case2292.rowBlock00122=true
                  exact block_00122
                ·
                  by_cases h124 : b<124
                  ·
                    have he : b=123 := by omega
                    subst b
                    change blockCheck caseLookup (64*123) Case2292.rowBlock00123=true
                    exact block_00123
                  ·
                    have he : b=124 := by omega
                    subst b
                    change blockCheck caseLookup (64*124) Case2292.rowBlock00124=true
                    exact block_00124
              ·
                by_cases h126 : b<126
                ·
                  have he : b=125 := by omega
                  subst b
                  change blockCheck caseLookup (64*125) Case2292.rowBlock00125=true
                  exact block_00125
                ·
                  by_cases h127 : b<127
                  ·
                    have he : b=126 := by omega
                    subst b
                    change blockCheck caseLookup (64*126) Case2292.rowBlock00126=true
                    exact block_00126
                  ·
                    have he : b=127 := by omega
                    subst b
                    change blockCheck caseLookup (64*127) Case2292.rowBlock00127=true
                    exact block_00127
            ·
              by_cases h131 : b<131
              ·
                by_cases h129 : b<129
                ·
                  have he : b=128 := by omega
                  subst b
                  change blockCheck caseLookup (64*128) Case2292.rowBlock00128=true
                  exact block_00128
                ·
                  by_cases h130 : b<130
                  ·
                    have he : b=129 := by omega
                    subst b
                    change blockCheck caseLookup (64*129) Case2292.rowBlock00129=true
                    exact block_00129
                  ·
                    have he : b=130 := by omega
                    subst b
                    change blockCheck caseLookup (64*130) Case2292.rowBlock00130=true
                    exact block_00130
              ·
                by_cases h132 : b<132
                ·
                  have he : b=131 := by omega
                  subst b
                  change blockCheck caseLookup (64*131) Case2292.rowBlock00131=true
                  exact block_00131
                ·
                  by_cases h133 : b<133
                  ·
                    have he : b=132 := by omega
                    subst b
                    change blockCheck caseLookup (64*132) Case2292.rowBlock00132=true
                    exact block_00132
                  ·
                    have he : b=133 := by omega
                    subst b
                    change blockCheck caseLookup (64*133) Case2292.rowBlock00133=true
                    exact block_00133
      ·
        by_cases h156 : b<156
        ·
          by_cases h145 : b<145
          ·
            by_cases h139 : b<139
            ·
              by_cases h136 : b<136
              ·
                by_cases h135 : b<135
                ·
                  have he : b=134 := by omega
                  subst b
                  change blockCheck caseLookup (64*134) Case2292.rowBlock00134=true
                  exact block_00134
                ·
                  have he : b=135 := by omega
                  subst b
                  change blockCheck caseLookup (64*135) Case2292.rowBlock00135=true
                  exact block_00135
              ·
                by_cases h137 : b<137
                ·
                  have he : b=136 := by omega
                  subst b
                  change blockCheck caseLookup (64*136) Case2292.rowBlock00136=true
                  exact block_00136
                ·
                  by_cases h138 : b<138
                  ·
                    have he : b=137 := by omega
                    subst b
                    change blockCheck caseLookup (64*137) Case2292.rowBlock00137=true
                    exact block_00137
                  ·
                    have he : b=138 := by omega
                    subst b
                    change blockCheck caseLookup (64*138) Case2292.rowBlock00138=true
                    exact block_00138
            ·
              by_cases h142 : b<142
              ·
                by_cases h140 : b<140
                ·
                  have he : b=139 := by omega
                  subst b
                  change blockCheck caseLookup (64*139) Case2292.rowBlock00139=true
                  exact block_00139
                ·
                  by_cases h141 : b<141
                  ·
                    have he : b=140 := by omega
                    subst b
                    change blockCheck caseLookup (64*140) Case2292.rowBlock00140=true
                    exact block_00140
                  ·
                    have he : b=141 := by omega
                    subst b
                    change blockCheck caseLookup (64*141) Case2292.rowBlock00141=true
                    exact block_00141
              ·
                by_cases h143 : b<143
                ·
                  have he : b=142 := by omega
                  subst b
                  change blockCheck caseLookup (64*142) Case2292.rowBlock00142=true
                  exact block_00142
                ·
                  by_cases h144 : b<144
                  ·
                    have he : b=143 := by omega
                    subst b
                    change blockCheck caseLookup (64*143) Case2292.rowBlock00143=true
                    exact block_00143
                  ·
                    have he : b=144 := by omega
                    subst b
                    change blockCheck caseLookup (64*144) Case2292.rowBlock00144=true
                    exact block_00144
          ·
            by_cases h150 : b<150
            ·
              by_cases h147 : b<147
              ·
                by_cases h146 : b<146
                ·
                  have he : b=145 := by omega
                  subst b
                  change blockCheck caseLookup (64*145) Case2292.rowBlock00145=true
                  exact block_00145
                ·
                  have he : b=146 := by omega
                  subst b
                  change blockCheck caseLookup (64*146) Case2292.rowBlock00146=true
                  exact block_00146
              ·
                by_cases h148 : b<148
                ·
                  have he : b=147 := by omega
                  subst b
                  change blockCheck caseLookup (64*147) Case2292.rowBlock00147=true
                  exact block_00147
                ·
                  by_cases h149 : b<149
                  ·
                    have he : b=148 := by omega
                    subst b
                    change blockCheck caseLookup (64*148) Case2292.rowBlock00148=true
                    exact block_00148
                  ·
                    have he : b=149 := by omega
                    subst b
                    change blockCheck caseLookup (64*149) Case2292.rowBlock00149=true
                    exact block_00149
            ·
              by_cases h153 : b<153
              ·
                by_cases h151 : b<151
                ·
                  have he : b=150 := by omega
                  subst b
                  change blockCheck caseLookup (64*150) Case2292.rowBlock00150=true
                  exact block_00150
                ·
                  by_cases h152 : b<152
                  ·
                    have he : b=151 := by omega
                    subst b
                    change blockCheck caseLookup (64*151) Case2292.rowBlock00151=true
                    exact block_00151
                  ·
                    have he : b=152 := by omega
                    subst b
                    change blockCheck caseLookup (64*152) Case2292.rowBlock00152=true
                    exact block_00152
              ·
                by_cases h154 : b<154
                ·
                  have he : b=153 := by omega
                  subst b
                  change blockCheck caseLookup (64*153) Case2292.rowBlock00153=true
                  exact block_00153
                ·
                  by_cases h155 : b<155
                  ·
                    have he : b=154 := by omega
                    subst b
                    change blockCheck caseLookup (64*154) Case2292.rowBlock00154=true
                    exact block_00154
                  ·
                    have he : b=155 := by omega
                    subst b
                    change blockCheck caseLookup (64*155) Case2292.rowBlock00155=true
                    exact block_00155
        ·
          by_cases h167 : b<167
          ·
            by_cases h161 : b<161
            ·
              by_cases h158 : b<158
              ·
                by_cases h157 : b<157
                ·
                  have he : b=156 := by omega
                  subst b
                  change blockCheck caseLookup (64*156) Case2292.rowBlock00156=true
                  exact block_00156
                ·
                  have he : b=157 := by omega
                  subst b
                  change blockCheck caseLookup (64*157) Case2292.rowBlock00157=true
                  exact block_00157
              ·
                by_cases h159 : b<159
                ·
                  have he : b=158 := by omega
                  subst b
                  change blockCheck caseLookup (64*158) Case2292.rowBlock00158=true
                  exact block_00158
                ·
                  by_cases h160 : b<160
                  ·
                    have he : b=159 := by omega
                    subst b
                    change blockCheck caseLookup (64*159) Case2292.rowBlock00159=true
                    exact block_00159
                  ·
                    have he : b=160 := by omega
                    subst b
                    change blockCheck caseLookup (64*160) Case2292.rowBlock00160=true
                    exact block_00160
            ·
              by_cases h164 : b<164
              ·
                by_cases h162 : b<162
                ·
                  have he : b=161 := by omega
                  subst b
                  change blockCheck caseLookup (64*161) Case2292.rowBlock00161=true
                  exact block_00161
                ·
                  by_cases h163 : b<163
                  ·
                    have he : b=162 := by omega
                    subst b
                    change blockCheck caseLookup (64*162) Case2292.rowBlock00162=true
                    exact block_00162
                  ·
                    have he : b=163 := by omega
                    subst b
                    change blockCheck caseLookup (64*163) Case2292.rowBlock00163=true
                    exact block_00163
              ·
                by_cases h165 : b<165
                ·
                  have he : b=164 := by omega
                  subst b
                  change blockCheck caseLookup (64*164) Case2292.rowBlock00164=true
                  exact block_00164
                ·
                  by_cases h166 : b<166
                  ·
                    have he : b=165 := by omega
                    subst b
                    change blockCheck caseLookup (64*165) Case2292.rowBlock00165=true
                    exact block_00165
                  ·
                    have he : b=166 := by omega
                    subst b
                    change blockCheck caseLookup (64*166) Case2292.rowBlock00166=true
                    exact block_00166
          ·
            by_cases h173 : b<173
            ·
              by_cases h170 : b<170
              ·
                by_cases h168 : b<168
                ·
                  have he : b=167 := by omega
                  subst b
                  change blockCheck caseLookup (64*167) Case2292.rowBlock00167=true
                  exact block_00167
                ·
                  by_cases h169 : b<169
                  ·
                    have he : b=168 := by omega
                    subst b
                    change blockCheck caseLookup (64*168) Case2292.rowBlock00168=true
                    exact block_00168
                  ·
                    have he : b=169 := by omega
                    subst b
                    change blockCheck caseLookup (64*169) Case2292.rowBlock00169=true
                    exact block_00169
              ·
                by_cases h171 : b<171
                ·
                  have he : b=170 := by omega
                  subst b
                  change blockCheck caseLookup (64*170) Case2292.rowBlock00170=true
                  exact block_00170
                ·
                  by_cases h172 : b<172
                  ·
                    have he : b=171 := by omega
                    subst b
                    change blockCheck caseLookup (64*171) Case2292.rowBlock00171=true
                    exact block_00171
                  ·
                    have he : b=172 := by omega
                    subst b
                    change blockCheck caseLookup (64*172) Case2292.rowBlock00172=true
                    exact block_00172
            ·
              by_cases h176 : b<176
              ·
                by_cases h174 : b<174
                ·
                  have he : b=173 := by omega
                  subst b
                  change blockCheck caseLookup (64*173) Case2292.rowBlock00173=true
                  exact block_00173
                ·
                  by_cases h175 : b<175
                  ·
                    have he : b=174 := by omega
                    subst b
                    change blockCheck caseLookup (64*174) Case2292.rowBlock00174=true
                    exact block_00174
                  ·
                    have he : b=175 := by omega
                    subst b
                    change blockCheck caseLookup (64*175) Case2292.rowBlock00175=true
                    exact block_00175
              ·
                by_cases h177 : b<177
                ·
                  have he : b=176 := by omega
                  subst b
                  change blockCheck caseLookup (64*176) Case2292.rowBlock00176=true
                  exact block_00176
                ·
                  by_cases h178 : b<178
                  ·
                    have he : b=177 := by omega
                    subst b
                    change blockCheck caseLookup (64*177) Case2292.rowBlock00177=true
                    exact block_00177
                  ·
                    have he : b=178 := by omega
                    subst b
                    change blockCheck caseLookup (64*178) Case2292.rowBlock00178=true
                    exact block_00178
  ·
    by_cases h268 : b<268
    ·
      by_cases h223 : b<223
      ·
        by_cases h201 : b<201
        ·
          by_cases h190 : b<190
          ·
            by_cases h184 : b<184
            ·
              by_cases h181 : b<181
              ·
                by_cases h180 : b<180
                ·
                  have he : b=179 := by omega
                  subst b
                  change blockCheck caseLookup (64*179) Case2292.rowBlock00179=true
                  exact block_00179
                ·
                  have he : b=180 := by omega
                  subst b
                  change blockCheck caseLookup (64*180) Case2292.rowBlock00180=true
                  exact block_00180
              ·
                by_cases h182 : b<182
                ·
                  have he : b=181 := by omega
                  subst b
                  change blockCheck caseLookup (64*181) Case2292.rowBlock00181=true
                  exact block_00181
                ·
                  by_cases h183 : b<183
                  ·
                    have he : b=182 := by omega
                    subst b
                    change blockCheck caseLookup (64*182) Case2292.rowBlock00182=true
                    exact block_00182
                  ·
                    have he : b=183 := by omega
                    subst b
                    change blockCheck caseLookup (64*183) Case2292.rowBlock00183=true
                    exact block_00183
            ·
              by_cases h187 : b<187
              ·
                by_cases h185 : b<185
                ·
                  have he : b=184 := by omega
                  subst b
                  change blockCheck caseLookup (64*184) Case2292.rowBlock00184=true
                  exact block_00184
                ·
                  by_cases h186 : b<186
                  ·
                    have he : b=185 := by omega
                    subst b
                    change blockCheck caseLookup (64*185) Case2292.rowBlock00185=true
                    exact block_00185
                  ·
                    have he : b=186 := by omega
                    subst b
                    change blockCheck caseLookup (64*186) Case2292.rowBlock00186=true
                    exact block_00186
              ·
                by_cases h188 : b<188
                ·
                  have he : b=187 := by omega
                  subst b
                  change blockCheck caseLookup (64*187) Case2292.rowBlock00187=true
                  exact block_00187
                ·
                  by_cases h189 : b<189
                  ·
                    have he : b=188 := by omega
                    subst b
                    change blockCheck caseLookup (64*188) Case2292.rowBlock00188=true
                    exact block_00188
                  ·
                    have he : b=189 := by omega
                    subst b
                    change blockCheck caseLookup (64*189) Case2292.rowBlock00189=true
                    exact block_00189
          ·
            by_cases h195 : b<195
            ·
              by_cases h192 : b<192
              ·
                by_cases h191 : b<191
                ·
                  have he : b=190 := by omega
                  subst b
                  change blockCheck caseLookup (64*190) Case2292.rowBlock00190=true
                  exact block_00190
                ·
                  have he : b=191 := by omega
                  subst b
                  change blockCheck caseLookup (64*191) Case2292.rowBlock00191=true
                  exact block_00191
              ·
                by_cases h193 : b<193
                ·
                  have he : b=192 := by omega
                  subst b
                  change blockCheck caseLookup (64*192) Case2292.rowBlock00192=true
                  exact block_00192
                ·
                  by_cases h194 : b<194
                  ·
                    have he : b=193 := by omega
                    subst b
                    change blockCheck caseLookup (64*193) Case2292.rowBlock00193=true
                    exact block_00193
                  ·
                    have he : b=194 := by omega
                    subst b
                    change blockCheck caseLookup (64*194) Case2292.rowBlock00194=true
                    exact block_00194
            ·
              by_cases h198 : b<198
              ·
                by_cases h196 : b<196
                ·
                  have he : b=195 := by omega
                  subst b
                  change blockCheck caseLookup (64*195) Case2292.rowBlock00195=true
                  exact block_00195
                ·
                  by_cases h197 : b<197
                  ·
                    have he : b=196 := by omega
                    subst b
                    change blockCheck caseLookup (64*196) Case2292.rowBlock00196=true
                    exact block_00196
                  ·
                    have he : b=197 := by omega
                    subst b
                    change blockCheck caseLookup (64*197) Case2292.rowBlock00197=true
                    exact block_00197
              ·
                by_cases h199 : b<199
                ·
                  have he : b=198 := by omega
                  subst b
                  change blockCheck caseLookup (64*198) Case2292.rowBlock00198=true
                  exact block_00198
                ·
                  by_cases h200 : b<200
                  ·
                    have he : b=199 := by omega
                    subst b
                    change blockCheck caseLookup (64*199) Case2292.rowBlock00199=true
                    exact block_00199
                  ·
                    have he : b=200 := by omega
                    subst b
                    change blockCheck caseLookup (64*200) Case2292.rowBlock00200=true
                    exact block_00200
        ·
          by_cases h212 : b<212
          ·
            by_cases h206 : b<206
            ·
              by_cases h203 : b<203
              ·
                by_cases h202 : b<202
                ·
                  have he : b=201 := by omega
                  subst b
                  change blockCheck caseLookup (64*201) Case2292.rowBlock00201=true
                  exact block_00201
                ·
                  have he : b=202 := by omega
                  subst b
                  change blockCheck caseLookup (64*202) Case2292.rowBlock00202=true
                  exact block_00202
              ·
                by_cases h204 : b<204
                ·
                  have he : b=203 := by omega
                  subst b
                  change blockCheck caseLookup (64*203) Case2292.rowBlock00203=true
                  exact block_00203
                ·
                  by_cases h205 : b<205
                  ·
                    have he : b=204 := by omega
                    subst b
                    change blockCheck caseLookup (64*204) Case2292.rowBlock00204=true
                    exact block_00204
                  ·
                    have he : b=205 := by omega
                    subst b
                    change blockCheck caseLookup (64*205) Case2292.rowBlock00205=true
                    exact block_00205
            ·
              by_cases h209 : b<209
              ·
                by_cases h207 : b<207
                ·
                  have he : b=206 := by omega
                  subst b
                  change blockCheck caseLookup (64*206) Case2292.rowBlock00206=true
                  exact block_00206
                ·
                  by_cases h208 : b<208
                  ·
                    have he : b=207 := by omega
                    subst b
                    change blockCheck caseLookup (64*207) Case2292.rowBlock00207=true
                    exact block_00207
                  ·
                    have he : b=208 := by omega
                    subst b
                    change blockCheck caseLookup (64*208) Case2292.rowBlock00208=true
                    exact block_00208
              ·
                by_cases h210 : b<210
                ·
                  have he : b=209 := by omega
                  subst b
                  change blockCheck caseLookup (64*209) Case2292.rowBlock00209=true
                  exact block_00209
                ·
                  by_cases h211 : b<211
                  ·
                    have he : b=210 := by omega
                    subst b
                    change blockCheck caseLookup (64*210) Case2292.rowBlock00210=true
                    exact block_00210
                  ·
                    have he : b=211 := by omega
                    subst b
                    change blockCheck caseLookup (64*211) Case2292.rowBlock00211=true
                    exact block_00211
          ·
            by_cases h217 : b<217
            ·
              by_cases h214 : b<214
              ·
                by_cases h213 : b<213
                ·
                  have he : b=212 := by omega
                  subst b
                  change blockCheck caseLookup (64*212) Case2292.rowBlock00212=true
                  exact block_00212
                ·
                  have he : b=213 := by omega
                  subst b
                  change blockCheck caseLookup (64*213) Case2292.rowBlock00213=true
                  exact block_00213
              ·
                by_cases h215 : b<215
                ·
                  have he : b=214 := by omega
                  subst b
                  change blockCheck caseLookup (64*214) Case2292.rowBlock00214=true
                  exact block_00214
                ·
                  by_cases h216 : b<216
                  ·
                    have he : b=215 := by omega
                    subst b
                    change blockCheck caseLookup (64*215) Case2292.rowBlock00215=true
                    exact block_00215
                  ·
                    have he : b=216 := by omega
                    subst b
                    change blockCheck caseLookup (64*216) Case2292.rowBlock00216=true
                    exact block_00216
            ·
              by_cases h220 : b<220
              ·
                by_cases h218 : b<218
                ·
                  have he : b=217 := by omega
                  subst b
                  change blockCheck caseLookup (64*217) Case2292.rowBlock00217=true
                  exact block_00217
                ·
                  by_cases h219 : b<219
                  ·
                    have he : b=218 := by omega
                    subst b
                    change blockCheck caseLookup (64*218) Case2292.rowBlock00218=true
                    exact block_00218
                  ·
                    have he : b=219 := by omega
                    subst b
                    change blockCheck caseLookup (64*219) Case2292.rowBlock00219=true
                    exact block_00219
              ·
                by_cases h221 : b<221
                ·
                  have he : b=220 := by omega
                  subst b
                  change blockCheck caseLookup (64*220) Case2292.rowBlock00220=true
                  exact block_00220
                ·
                  by_cases h222 : b<222
                  ·
                    have he : b=221 := by omega
                    subst b
                    change blockCheck caseLookup (64*221) Case2292.rowBlock00221=true
                    exact block_00221
                  ·
                    have he : b=222 := by omega
                    subst b
                    change blockCheck caseLookup (64*222) Case2292.rowBlock00222=true
                    exact block_00222
      ·
        by_cases h245 : b<245
        ·
          by_cases h234 : b<234
          ·
            by_cases h228 : b<228
            ·
              by_cases h225 : b<225
              ·
                by_cases h224 : b<224
                ·
                  have he : b=223 := by omega
                  subst b
                  change blockCheck caseLookup (64*223) Case2292.rowBlock00223=true
                  exact block_00223
                ·
                  have he : b=224 := by omega
                  subst b
                  change blockCheck caseLookup (64*224) Case2292.rowBlock00224=true
                  exact block_00224
              ·
                by_cases h226 : b<226
                ·
                  have he : b=225 := by omega
                  subst b
                  change blockCheck caseLookup (64*225) Case2292.rowBlock00225=true
                  exact block_00225
                ·
                  by_cases h227 : b<227
                  ·
                    have he : b=226 := by omega
                    subst b
                    change blockCheck caseLookup (64*226) Case2292.rowBlock00226=true
                    exact block_00226
                  ·
                    have he : b=227 := by omega
                    subst b
                    change blockCheck caseLookup (64*227) Case2292.rowBlock00227=true
                    exact block_00227
            ·
              by_cases h231 : b<231
              ·
                by_cases h229 : b<229
                ·
                  have he : b=228 := by omega
                  subst b
                  change blockCheck caseLookup (64*228) Case2292.rowBlock00228=true
                  exact block_00228
                ·
                  by_cases h230 : b<230
                  ·
                    have he : b=229 := by omega
                    subst b
                    change blockCheck caseLookup (64*229) Case2292.rowBlock00229=true
                    exact block_00229
                  ·
                    have he : b=230 := by omega
                    subst b
                    change blockCheck caseLookup (64*230) Case2292.rowBlock00230=true
                    exact block_00230
              ·
                by_cases h232 : b<232
                ·
                  have he : b=231 := by omega
                  subst b
                  change blockCheck caseLookup (64*231) Case2292.rowBlock00231=true
                  exact block_00231
                ·
                  by_cases h233 : b<233
                  ·
                    have he : b=232 := by omega
                    subst b
                    change blockCheck caseLookup (64*232) Case2292.rowBlock00232=true
                    exact block_00232
                  ·
                    have he : b=233 := by omega
                    subst b
                    change blockCheck caseLookup (64*233) Case2292.rowBlock00233=true
                    exact block_00233
          ·
            by_cases h239 : b<239
            ·
              by_cases h236 : b<236
              ·
                by_cases h235 : b<235
                ·
                  have he : b=234 := by omega
                  subst b
                  change blockCheck caseLookup (64*234) Case2292.rowBlock00234=true
                  exact block_00234
                ·
                  have he : b=235 := by omega
                  subst b
                  change blockCheck caseLookup (64*235) Case2292.rowBlock00235=true
                  exact block_00235
              ·
                by_cases h237 : b<237
                ·
                  have he : b=236 := by omega
                  subst b
                  change blockCheck caseLookup (64*236) Case2292.rowBlock00236=true
                  exact block_00236
                ·
                  by_cases h238 : b<238
                  ·
                    have he : b=237 := by omega
                    subst b
                    change blockCheck caseLookup (64*237) Case2292.rowBlock00237=true
                    exact block_00237
                  ·
                    have he : b=238 := by omega
                    subst b
                    change blockCheck caseLookup (64*238) Case2292.rowBlock00238=true
                    exact block_00238
            ·
              by_cases h242 : b<242
              ·
                by_cases h240 : b<240
                ·
                  have he : b=239 := by omega
                  subst b
                  change blockCheck caseLookup (64*239) Case2292.rowBlock00239=true
                  exact block_00239
                ·
                  by_cases h241 : b<241
                  ·
                    have he : b=240 := by omega
                    subst b
                    change blockCheck caseLookup (64*240) Case2292.rowBlock00240=true
                    exact block_00240
                  ·
                    have he : b=241 := by omega
                    subst b
                    change blockCheck caseLookup (64*241) Case2292.rowBlock00241=true
                    exact block_00241
              ·
                by_cases h243 : b<243
                ·
                  have he : b=242 := by omega
                  subst b
                  change blockCheck caseLookup (64*242) Case2292.rowBlock00242=true
                  exact block_00242
                ·
                  by_cases h244 : b<244
                  ·
                    have he : b=243 := by omega
                    subst b
                    change blockCheck caseLookup (64*243) Case2292.rowBlock00243=true
                    exact block_00243
                  ·
                    have he : b=244 := by omega
                    subst b
                    change blockCheck caseLookup (64*244) Case2292.rowBlock00244=true
                    exact block_00244
        ·
          by_cases h256 : b<256
          ·
            by_cases h250 : b<250
            ·
              by_cases h247 : b<247
              ·
                by_cases h246 : b<246
                ·
                  have he : b=245 := by omega
                  subst b
                  change blockCheck caseLookup (64*245) Case2292.rowBlock00245=true
                  exact block_00245
                ·
                  have he : b=246 := by omega
                  subst b
                  change blockCheck caseLookup (64*246) Case2292.rowBlock00246=true
                  exact block_00246
              ·
                by_cases h248 : b<248
                ·
                  have he : b=247 := by omega
                  subst b
                  change blockCheck caseLookup (64*247) Case2292.rowBlock00247=true
                  exact block_00247
                ·
                  by_cases h249 : b<249
                  ·
                    have he : b=248 := by omega
                    subst b
                    change blockCheck caseLookup (64*248) Case2292.rowBlock00248=true
                    exact block_00248
                  ·
                    have he : b=249 := by omega
                    subst b
                    change blockCheck caseLookup (64*249) Case2292.rowBlock00249=true
                    exact block_00249
            ·
              by_cases h253 : b<253
              ·
                by_cases h251 : b<251
                ·
                  have he : b=250 := by omega
                  subst b
                  change blockCheck caseLookup (64*250) Case2292.rowBlock00250=true
                  exact block_00250
                ·
                  by_cases h252 : b<252
                  ·
                    have he : b=251 := by omega
                    subst b
                    change blockCheck caseLookup (64*251) Case2292.rowBlock00251=true
                    exact block_00251
                  ·
                    have he : b=252 := by omega
                    subst b
                    change blockCheck caseLookup (64*252) Case2292.rowBlock00252=true
                    exact block_00252
              ·
                by_cases h254 : b<254
                ·
                  have he : b=253 := by omega
                  subst b
                  change blockCheck caseLookup (64*253) Case2292.rowBlock00253=true
                  exact block_00253
                ·
                  by_cases h255 : b<255
                  ·
                    have he : b=254 := by omega
                    subst b
                    change blockCheck caseLookup (64*254) Case2292.rowBlock00254=true
                    exact block_00254
                  ·
                    have he : b=255 := by omega
                    subst b
                    change blockCheck caseLookup (64*255) Case2292.rowBlock00255=true
                    exact block_00255
          ·
            by_cases h262 : b<262
            ·
              by_cases h259 : b<259
              ·
                by_cases h257 : b<257
                ·
                  have he : b=256 := by omega
                  subst b
                  change blockCheck caseLookup (64*256) Case2292.rowBlock00256=true
                  exact block_00256
                ·
                  by_cases h258 : b<258
                  ·
                    have he : b=257 := by omega
                    subst b
                    change blockCheck caseLookup (64*257) Case2292.rowBlock00257=true
                    exact block_00257
                  ·
                    have he : b=258 := by omega
                    subst b
                    change blockCheck caseLookup (64*258) Case2292.rowBlock00258=true
                    exact block_00258
              ·
                by_cases h260 : b<260
                ·
                  have he : b=259 := by omega
                  subst b
                  change blockCheck caseLookup (64*259) Case2292.rowBlock00259=true
                  exact block_00259
                ·
                  by_cases h261 : b<261
                  ·
                    have he : b=260 := by omega
                    subst b
                    change blockCheck caseLookup (64*260) Case2292.rowBlock00260=true
                    exact block_00260
                  ·
                    have he : b=261 := by omega
                    subst b
                    change blockCheck caseLookup (64*261) Case2292.rowBlock00261=true
                    exact block_00261
            ·
              by_cases h265 : b<265
              ·
                by_cases h263 : b<263
                ·
                  have he : b=262 := by omega
                  subst b
                  change blockCheck caseLookup (64*262) Case2292.rowBlock00262=true
                  exact block_00262
                ·
                  by_cases h264 : b<264
                  ·
                    have he : b=263 := by omega
                    subst b
                    change blockCheck caseLookup (64*263) Case2292.rowBlock00263=true
                    exact block_00263
                  ·
                    have he : b=264 := by omega
                    subst b
                    change blockCheck caseLookup (64*264) Case2292.rowBlock00264=true
                    exact block_00264
              ·
                by_cases h266 : b<266
                ·
                  have he : b=265 := by omega
                  subst b
                  change blockCheck caseLookup (64*265) Case2292.rowBlock00265=true
                  exact block_00265
                ·
                  by_cases h267 : b<267
                  ·
                    have he : b=266 := by omega
                    subst b
                    change blockCheck caseLookup (64*266) Case2292.rowBlock00266=true
                    exact block_00266
                  ·
                    have he : b=267 := by omega
                    subst b
                    change blockCheck caseLookup (64*267) Case2292.rowBlock00267=true
                    exact block_00267
    ·
      by_cases h313 : b<313
      ·
        by_cases h290 : b<290
        ·
          by_cases h279 : b<279
          ·
            by_cases h273 : b<273
            ·
              by_cases h270 : b<270
              ·
                by_cases h269 : b<269
                ·
                  have he : b=268 := by omega
                  subst b
                  change blockCheck caseLookup (64*268) Case2292.rowBlock00268=true
                  exact block_00268
                ·
                  have he : b=269 := by omega
                  subst b
                  change blockCheck caseLookup (64*269) Case2292.rowBlock00269=true
                  exact block_00269
              ·
                by_cases h271 : b<271
                ·
                  have he : b=270 := by omega
                  subst b
                  change blockCheck caseLookup (64*270) Case2292.rowBlock00270=true
                  exact block_00270
                ·
                  by_cases h272 : b<272
                  ·
                    have he : b=271 := by omega
                    subst b
                    change blockCheck caseLookup (64*271) Case2292.rowBlock00271=true
                    exact block_00271
                  ·
                    have he : b=272 := by omega
                    subst b
                    change blockCheck caseLookup (64*272) Case2292.rowBlock00272=true
                    exact block_00272
            ·
              by_cases h276 : b<276
              ·
                by_cases h274 : b<274
                ·
                  have he : b=273 := by omega
                  subst b
                  change blockCheck caseLookup (64*273) Case2292.rowBlock00273=true
                  exact block_00273
                ·
                  by_cases h275 : b<275
                  ·
                    have he : b=274 := by omega
                    subst b
                    change blockCheck caseLookup (64*274) Case2292.rowBlock00274=true
                    exact block_00274
                  ·
                    have he : b=275 := by omega
                    subst b
                    change blockCheck caseLookup (64*275) Case2292.rowBlock00275=true
                    exact block_00275
              ·
                by_cases h277 : b<277
                ·
                  have he : b=276 := by omega
                  subst b
                  change blockCheck caseLookup (64*276) Case2292.rowBlock00276=true
                  exact block_00276
                ·
                  by_cases h278 : b<278
                  ·
                    have he : b=277 := by omega
                    subst b
                    change blockCheck caseLookup (64*277) Case2292.rowBlock00277=true
                    exact block_00277
                  ·
                    have he : b=278 := by omega
                    subst b
                    change blockCheck caseLookup (64*278) Case2292.rowBlock00278=true
                    exact block_00278
          ·
            by_cases h284 : b<284
            ·
              by_cases h281 : b<281
              ·
                by_cases h280 : b<280
                ·
                  have he : b=279 := by omega
                  subst b
                  change blockCheck caseLookup (64*279) Case2292.rowBlock00279=true
                  exact block_00279
                ·
                  have he : b=280 := by omega
                  subst b
                  change blockCheck caseLookup (64*280) Case2292.rowBlock00280=true
                  exact block_00280
              ·
                by_cases h282 : b<282
                ·
                  have he : b=281 := by omega
                  subst b
                  change blockCheck caseLookup (64*281) Case2292.rowBlock00281=true
                  exact block_00281
                ·
                  by_cases h283 : b<283
                  ·
                    have he : b=282 := by omega
                    subst b
                    change blockCheck caseLookup (64*282) Case2292.rowBlock00282=true
                    exact block_00282
                  ·
                    have he : b=283 := by omega
                    subst b
                    change blockCheck caseLookup (64*283) Case2292.rowBlock00283=true
                    exact block_00283
            ·
              by_cases h287 : b<287
              ·
                by_cases h285 : b<285
                ·
                  have he : b=284 := by omega
                  subst b
                  change blockCheck caseLookup (64*284) Case2292.rowBlock00284=true
                  exact block_00284
                ·
                  by_cases h286 : b<286
                  ·
                    have he : b=285 := by omega
                    subst b
                    change blockCheck caseLookup (64*285) Case2292.rowBlock00285=true
                    exact block_00285
                  ·
                    have he : b=286 := by omega
                    subst b
                    change blockCheck caseLookup (64*286) Case2292.rowBlock00286=true
                    exact block_00286
              ·
                by_cases h288 : b<288
                ·
                  have he : b=287 := by omega
                  subst b
                  change blockCheck caseLookup (64*287) Case2292.rowBlock00287=true
                  exact block_00287
                ·
                  by_cases h289 : b<289
                  ·
                    have he : b=288 := by omega
                    subst b
                    change blockCheck caseLookup (64*288) Case2292.rowBlock00288=true
                    exact block_00288
                  ·
                    have he : b=289 := by omega
                    subst b
                    change blockCheck caseLookup (64*289) Case2292.rowBlock00289=true
                    exact block_00289
        ·
          by_cases h301 : b<301
          ·
            by_cases h295 : b<295
            ·
              by_cases h292 : b<292
              ·
                by_cases h291 : b<291
                ·
                  have he : b=290 := by omega
                  subst b
                  change blockCheck caseLookup (64*290) Case2292.rowBlock00290=true
                  exact block_00290
                ·
                  have he : b=291 := by omega
                  subst b
                  change blockCheck caseLookup (64*291) Case2292.rowBlock00291=true
                  exact block_00291
              ·
                by_cases h293 : b<293
                ·
                  have he : b=292 := by omega
                  subst b
                  change blockCheck caseLookup (64*292) Case2292.rowBlock00292=true
                  exact block_00292
                ·
                  by_cases h294 : b<294
                  ·
                    have he : b=293 := by omega
                    subst b
                    change blockCheck caseLookup (64*293) Case2292.rowBlock00293=true
                    exact block_00293
                  ·
                    have he : b=294 := by omega
                    subst b
                    change blockCheck caseLookup (64*294) Case2292.rowBlock00294=true
                    exact block_00294
            ·
              by_cases h298 : b<298
              ·
                by_cases h296 : b<296
                ·
                  have he : b=295 := by omega
                  subst b
                  change blockCheck caseLookup (64*295) Case2292.rowBlock00295=true
                  exact block_00295
                ·
                  by_cases h297 : b<297
                  ·
                    have he : b=296 := by omega
                    subst b
                    change blockCheck caseLookup (64*296) Case2292.rowBlock00296=true
                    exact block_00296
                  ·
                    have he : b=297 := by omega
                    subst b
                    change blockCheck caseLookup (64*297) Case2292.rowBlock00297=true
                    exact block_00297
              ·
                by_cases h299 : b<299
                ·
                  have he : b=298 := by omega
                  subst b
                  change blockCheck caseLookup (64*298) Case2292.rowBlock00298=true
                  exact block_00298
                ·
                  by_cases h300 : b<300
                  ·
                    have he : b=299 := by omega
                    subst b
                    change blockCheck caseLookup (64*299) Case2292.rowBlock00299=true
                    exact block_00299
                  ·
                    have he : b=300 := by omega
                    subst b
                    change blockCheck caseLookup (64*300) Case2292.rowBlock00300=true
                    exact block_00300
          ·
            by_cases h307 : b<307
            ·
              by_cases h304 : b<304
              ·
                by_cases h302 : b<302
                ·
                  have he : b=301 := by omega
                  subst b
                  change blockCheck caseLookup (64*301) Case2292.rowBlock00301=true
                  exact block_00301
                ·
                  by_cases h303 : b<303
                  ·
                    have he : b=302 := by omega
                    subst b
                    change blockCheck caseLookup (64*302) Case2292.rowBlock00302=true
                    exact block_00302
                  ·
                    have he : b=303 := by omega
                    subst b
                    change blockCheck caseLookup (64*303) Case2292.rowBlock00303=true
                    exact block_00303
              ·
                by_cases h305 : b<305
                ·
                  have he : b=304 := by omega
                  subst b
                  change blockCheck caseLookup (64*304) Case2292.rowBlock00304=true
                  exact block_00304
                ·
                  by_cases h306 : b<306
                  ·
                    have he : b=305 := by omega
                    subst b
                    change blockCheck caseLookup (64*305) Case2292.rowBlock00305=true
                    exact block_00305
                  ·
                    have he : b=306 := by omega
                    subst b
                    change blockCheck caseLookup (64*306) Case2292.rowBlock00306=true
                    exact block_00306
            ·
              by_cases h310 : b<310
              ·
                by_cases h308 : b<308
                ·
                  have he : b=307 := by omega
                  subst b
                  change blockCheck caseLookup (64*307) Case2292.rowBlock00307=true
                  exact block_00307
                ·
                  by_cases h309 : b<309
                  ·
                    have he : b=308 := by omega
                    subst b
                    change blockCheck caseLookup (64*308) Case2292.rowBlock00308=true
                    exact block_00308
                  ·
                    have he : b=309 := by omega
                    subst b
                    change blockCheck caseLookup (64*309) Case2292.rowBlock00309=true
                    exact block_00309
              ·
                by_cases h311 : b<311
                ·
                  have he : b=310 := by omega
                  subst b
                  change blockCheck caseLookup (64*310) Case2292.rowBlock00310=true
                  exact block_00310
                ·
                  by_cases h312 : b<312
                  ·
                    have he : b=311 := by omega
                    subst b
                    change blockCheck caseLookup (64*311) Case2292.rowBlock00311=true
                    exact block_00311
                  ·
                    have he : b=312 := by omega
                    subst b
                    change blockCheck caseLookup (64*312) Case2292.rowBlock00312=true
                    exact block_00312
      ·
        by_cases h335 : b<335
        ·
          by_cases h324 : b<324
          ·
            by_cases h318 : b<318
            ·
              by_cases h315 : b<315
              ·
                by_cases h314 : b<314
                ·
                  have he : b=313 := by omega
                  subst b
                  change blockCheck caseLookup (64*313) Case2292.rowBlock00313=true
                  exact block_00313
                ·
                  have he : b=314 := by omega
                  subst b
                  change blockCheck caseLookup (64*314) Case2292.rowBlock00314=true
                  exact block_00314
              ·
                by_cases h316 : b<316
                ·
                  have he : b=315 := by omega
                  subst b
                  change blockCheck caseLookup (64*315) Case2292.rowBlock00315=true
                  exact block_00315
                ·
                  by_cases h317 : b<317
                  ·
                    have he : b=316 := by omega
                    subst b
                    change blockCheck caseLookup (64*316) Case2292.rowBlock00316=true
                    exact block_00316
                  ·
                    have he : b=317 := by omega
                    subst b
                    change blockCheck caseLookup (64*317) Case2292.rowBlock00317=true
                    exact block_00317
            ·
              by_cases h321 : b<321
              ·
                by_cases h319 : b<319
                ·
                  have he : b=318 := by omega
                  subst b
                  change blockCheck caseLookup (64*318) Case2292.rowBlock00318=true
                  exact block_00318
                ·
                  by_cases h320 : b<320
                  ·
                    have he : b=319 := by omega
                    subst b
                    change blockCheck caseLookup (64*319) Case2292.rowBlock00319=true
                    exact block_00319
                  ·
                    have he : b=320 := by omega
                    subst b
                    change blockCheck caseLookup (64*320) Case2292.rowBlock00320=true
                    exact block_00320
              ·
                by_cases h322 : b<322
                ·
                  have he : b=321 := by omega
                  subst b
                  change blockCheck caseLookup (64*321) Case2292.rowBlock00321=true
                  exact block_00321
                ·
                  by_cases h323 : b<323
                  ·
                    have he : b=322 := by omega
                    subst b
                    change blockCheck caseLookup (64*322) Case2292.rowBlock00322=true
                    exact block_00322
                  ·
                    have he : b=323 := by omega
                    subst b
                    change blockCheck caseLookup (64*323) Case2292.rowBlock00323=true
                    exact block_00323
          ·
            by_cases h329 : b<329
            ·
              by_cases h326 : b<326
              ·
                by_cases h325 : b<325
                ·
                  have he : b=324 := by omega
                  subst b
                  change blockCheck caseLookup (64*324) Case2292.rowBlock00324=true
                  exact block_00324
                ·
                  have he : b=325 := by omega
                  subst b
                  change blockCheck caseLookup (64*325) Case2292.rowBlock00325=true
                  exact block_00325
              ·
                by_cases h327 : b<327
                ·
                  have he : b=326 := by omega
                  subst b
                  change blockCheck caseLookup (64*326) Case2292.rowBlock00326=true
                  exact block_00326
                ·
                  by_cases h328 : b<328
                  ·
                    have he : b=327 := by omega
                    subst b
                    change blockCheck caseLookup (64*327) Case2292.rowBlock00327=true
                    exact block_00327
                  ·
                    have he : b=328 := by omega
                    subst b
                    change blockCheck caseLookup (64*328) Case2292.rowBlock00328=true
                    exact block_00328
            ·
              by_cases h332 : b<332
              ·
                by_cases h330 : b<330
                ·
                  have he : b=329 := by omega
                  subst b
                  change blockCheck caseLookup (64*329) Case2292.rowBlock00329=true
                  exact block_00329
                ·
                  by_cases h331 : b<331
                  ·
                    have he : b=330 := by omega
                    subst b
                    change blockCheck caseLookup (64*330) Case2292.rowBlock00330=true
                    exact block_00330
                  ·
                    have he : b=331 := by omega
                    subst b
                    change blockCheck caseLookup (64*331) Case2292.rowBlock00331=true
                    exact block_00331
              ·
                by_cases h333 : b<333
                ·
                  have he : b=332 := by omega
                  subst b
                  change blockCheck caseLookup (64*332) Case2292.rowBlock00332=true
                  exact block_00332
                ·
                  by_cases h334 : b<334
                  ·
                    have he : b=333 := by omega
                    subst b
                    change blockCheck caseLookup (64*333) Case2292.rowBlock00333=true
                    exact block_00333
                  ·
                    have he : b=334 := by omega
                    subst b
                    change blockCheck caseLookup (64*334) Case2292.rowBlock00334=true
                    exact block_00334
        ·
          by_cases h346 : b<346
          ·
            by_cases h340 : b<340
            ·
              by_cases h337 : b<337
              ·
                by_cases h336 : b<336
                ·
                  have he : b=335 := by omega
                  subst b
                  change blockCheck caseLookup (64*335) Case2292.rowBlock00335=true
                  exact block_00335
                ·
                  have he : b=336 := by omega
                  subst b
                  change blockCheck caseLookup (64*336) Case2292.rowBlock00336=true
                  exact block_00336
              ·
                by_cases h338 : b<338
                ·
                  have he : b=337 := by omega
                  subst b
                  change blockCheck caseLookup (64*337) Case2292.rowBlock00337=true
                  exact block_00337
                ·
                  by_cases h339 : b<339
                  ·
                    have he : b=338 := by omega
                    subst b
                    change blockCheck caseLookup (64*338) Case2292.rowBlock00338=true
                    exact block_00338
                  ·
                    have he : b=339 := by omega
                    subst b
                    change blockCheck caseLookup (64*339) Case2292.rowBlock00339=true
                    exact block_00339
            ·
              by_cases h343 : b<343
              ·
                by_cases h341 : b<341
                ·
                  have he : b=340 := by omega
                  subst b
                  change blockCheck caseLookup (64*340) Case2292.rowBlock00340=true
                  exact block_00340
                ·
                  by_cases h342 : b<342
                  ·
                    have he : b=341 := by omega
                    subst b
                    change blockCheck caseLookup (64*341) Case2292.rowBlock00341=true
                    exact block_00341
                  ·
                    have he : b=342 := by omega
                    subst b
                    change blockCheck caseLookup (64*342) Case2292.rowBlock00342=true
                    exact block_00342
              ·
                by_cases h344 : b<344
                ·
                  have he : b=343 := by omega
                  subst b
                  change blockCheck caseLookup (64*343) Case2292.rowBlock00343=true
                  exact block_00343
                ·
                  by_cases h345 : b<345
                  ·
                    have he : b=344 := by omega
                    subst b
                    change blockCheck caseLookup (64*344) Case2292.rowBlock00344=true
                    exact block_00344
                  ·
                    have he : b=345 := by omega
                    subst b
                    change blockCheck caseLookup (64*345) Case2292.rowBlock00345=true
                    exact block_00345
          ·
            by_cases h352 : b<352
            ·
              by_cases h349 : b<349
              ·
                by_cases h347 : b<347
                ·
                  have he : b=346 := by omega
                  subst b
                  change blockCheck caseLookup (64*346) Case2292.rowBlock00346=true
                  exact block_00346
                ·
                  by_cases h348 : b<348
                  ·
                    have he : b=347 := by omega
                    subst b
                    change blockCheck caseLookup (64*347) Case2292.rowBlock00347=true
                    exact block_00347
                  ·
                    have he : b=348 := by omega
                    subst b
                    change blockCheck caseLookup (64*348) Case2292.rowBlock00348=true
                    exact block_00348
              ·
                by_cases h350 : b<350
                ·
                  have he : b=349 := by omega
                  subst b
                  change blockCheck caseLookup (64*349) Case2292.rowBlock00349=true
                  exact block_00349
                ·
                  by_cases h351 : b<351
                  ·
                    have he : b=350 := by omega
                    subst b
                    change blockCheck caseLookup (64*350) Case2292.rowBlock00350=true
                    exact block_00350
                  ·
                    have he : b=351 := by omega
                    subst b
                    change blockCheck caseLookup (64*351) Case2292.rowBlock00351=true
                    exact block_00351
            ·
              by_cases h355 : b<355
              ·
                by_cases h353 : b<353
                ·
                  have he : b=352 := by omega
                  subst b
                  change blockCheck caseLookup (64*352) Case2292.rowBlock00352=true
                  exact block_00352
                ·
                  by_cases h354 : b<354
                  ·
                    have he : b=353 := by omega
                    subst b
                    change blockCheck caseLookup (64*353) Case2292.rowBlock00353=true
                    exact block_00353
                  ·
                    have he : b=354 := by omega
                    subst b
                    change blockCheck caseLookup (64*354) Case2292.rowBlock00354=true
                    exact block_00354
              ·
                by_cases h356 : b<356
                ·
                  have he : b=355 := by omega
                  subst b
                  change blockCheck caseLookup (64*355) Case2292.rowBlock00355=true
                  exact block_00355
                ·
                  by_cases h357 : b<357
                  ·
                    have he : b=356 := by omega
                    subst b
                    change blockCheck caseLookup (64*356) Case2292.rowBlock00356=true
                    exact block_00356
                  ·
                    have he : b=357 := by omega
                    subst b
                    change blockCheck caseLookup (64*357) Case2292.rowBlock00357=true
                    exact block_00357
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2292.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2292.nodeCount Case2292.getRow Case2292.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2292.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2292.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2292.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2292
namespace TanukiP62.OutputGraphBranchCover.SplitCase2293
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2293.nodeCount Case2293.getRow Case2293.getWeight
theorem root_bound : Case2293.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2293.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2293.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2293.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2293.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2293.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2293.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2293.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2293.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2293.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case2293.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case2293.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case2293.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case2293.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case2293.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case2293.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case2293.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case2293.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case2293.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case2293.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case2293.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case2293.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case2293.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case2293.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case2293.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case2293.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case2293.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case2293.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case2293.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case2293.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case2293.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case2293.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case2293.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case2293.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case2293.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case2293.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case2293.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem block_00031 : blockCheck caseLookup 1984 Case2293.rowBlock00031=true := by decide +kernel
#print axioms block_00031
theorem block_00032 : blockCheck caseLookup 2048 Case2293.rowBlock00032=true := by decide +kernel
#print axioms block_00032
theorem block_00033 : blockCheck caseLookup 2112 Case2293.rowBlock00033=true := by decide +kernel
#print axioms block_00033
theorem block_00034 : blockCheck caseLookup 2176 Case2293.rowBlock00034=true := by decide +kernel
#print axioms block_00034
theorem block_00035 : blockCheck caseLookup 2240 Case2293.rowBlock00035=true := by decide +kernel
#print axioms block_00035
theorem block_00036 : blockCheck caseLookup 2304 Case2293.rowBlock00036=true := by decide +kernel
#print axioms block_00036
theorem block_00037 : blockCheck caseLookup 2368 Case2293.rowBlock00037=true := by decide +kernel
#print axioms block_00037
theorem block_00038 : blockCheck caseLookup 2432 Case2293.rowBlock00038=true := by decide +kernel
#print axioms block_00038
theorem block_00039 : blockCheck caseLookup 2496 Case2293.rowBlock00039=true := by decide +kernel
#print axioms block_00039
theorem block_00040 : blockCheck caseLookup 2560 Case2293.rowBlock00040=true := by decide +kernel
#print axioms block_00040
theorem block_00041 : blockCheck caseLookup 2624 Case2293.rowBlock00041=true := by decide +kernel
#print axioms block_00041
theorem block_00042 : blockCheck caseLookup 2688 Case2293.rowBlock00042=true := by decide +kernel
#print axioms block_00042
theorem block_00043 : blockCheck caseLookup 2752 Case2293.rowBlock00043=true := by decide +kernel
#print axioms block_00043
theorem block_00044 : blockCheck caseLookup 2816 Case2293.rowBlock00044=true := by decide +kernel
#print axioms block_00044
theorem block_00045 : blockCheck caseLookup 2880 Case2293.rowBlock00045=true := by decide +kernel
#print axioms block_00045
theorem block_00046 : blockCheck caseLookup 2944 Case2293.rowBlock00046=true := by decide +kernel
#print axioms block_00046
theorem block_00047 : blockCheck caseLookup 3008 Case2293.rowBlock00047=true := by decide +kernel
#print axioms block_00047
theorem block_00048 : blockCheck caseLookup 3072 Case2293.rowBlock00048=true := by decide +kernel
#print axioms block_00048
theorem block_00049 : blockCheck caseLookup 3136 Case2293.rowBlock00049=true := by decide +kernel
#print axioms block_00049
theorem block_00050 : blockCheck caseLookup 3200 Case2293.rowBlock00050=true := by decide +kernel
#print axioms block_00050
theorem block_00051 : blockCheck caseLookup 3264 Case2293.rowBlock00051=true := by decide +kernel
#print axioms block_00051
theorem block_00052 : blockCheck caseLookup 3328 Case2293.rowBlock00052=true := by decide +kernel
#print axioms block_00052
theorem block_00053 : blockCheck caseLookup 3392 Case2293.rowBlock00053=true := by decide +kernel
#print axioms block_00053
theorem block_00054 : blockCheck caseLookup 3456 Case2293.rowBlock00054=true := by decide +kernel
#print axioms block_00054
theorem block_00055 : blockCheck caseLookup 3520 Case2293.rowBlock00055=true := by decide +kernel
#print axioms block_00055
theorem block_00056 : blockCheck caseLookup 3584 Case2293.rowBlock00056=true := by decide +kernel
#print axioms block_00056
theorem block_00057 : blockCheck caseLookup 3648 Case2293.rowBlock00057=true := by decide +kernel
#print axioms block_00057
theorem block_00058 : blockCheck caseLookup 3712 Case2293.rowBlock00058=true := by decide +kernel
#print axioms block_00058
theorem block_00059 : blockCheck caseLookup 3776 Case2293.rowBlock00059=true := by decide +kernel
#print axioms block_00059
theorem block_00060 : blockCheck caseLookup 3840 Case2293.rowBlock00060=true := by decide +kernel
#print axioms block_00060
theorem block_00061 : blockCheck caseLookup 3904 Case2293.rowBlock00061=true := by decide +kernel
#print axioms block_00061
theorem block_00062 : blockCheck caseLookup 3968 Case2293.rowBlock00062=true := by decide +kernel
#print axioms block_00062
theorem block_00063 : blockCheck caseLookup 4032 Case2293.rowBlock00063=true := by decide +kernel
#print axioms block_00063
theorem block_00064 : blockCheck caseLookup 4096 Case2293.rowBlock00064=true := by decide +kernel
#print axioms block_00064
theorem block_00065 : blockCheck caseLookup 4160 Case2293.rowBlock00065=true := by decide +kernel
#print axioms block_00065
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2293.rowBlock b)=true := by
  change b<66 at hb
  by_cases h33 : b<33
  ·
    by_cases h16 : b<16
    ·
      by_cases h8 : b<8
      ·
        by_cases h4 : b<4
        ·
          by_cases h2 : b<2
          ·
            by_cases h1 : b<1
            ·
              have he : b=0 := by omega
              subst b
              change blockCheck caseLookup (64*0) Case2293.rowBlock00000=true
              exact block_00000
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck caseLookup (64*1) Case2293.rowBlock00001=true
              exact block_00001
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck caseLookup (64*2) Case2293.rowBlock00002=true
              exact block_00002
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck caseLookup (64*3) Case2293.rowBlock00003=true
              exact block_00003
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck caseLookup (64*4) Case2293.rowBlock00004=true
              exact block_00004
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck caseLookup (64*5) Case2293.rowBlock00005=true
              exact block_00005
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck caseLookup (64*6) Case2293.rowBlock00006=true
              exact block_00006
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck caseLookup (64*7) Case2293.rowBlock00007=true
              exact block_00007
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck caseLookup (64*8) Case2293.rowBlock00008=true
              exact block_00008
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck caseLookup (64*9) Case2293.rowBlock00009=true
              exact block_00009
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck caseLookup (64*10) Case2293.rowBlock00010=true
              exact block_00010
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck caseLookup (64*11) Case2293.rowBlock00011=true
              exact block_00011
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck caseLookup (64*12) Case2293.rowBlock00012=true
              exact block_00012
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck caseLookup (64*13) Case2293.rowBlock00013=true
              exact block_00013
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck caseLookup (64*14) Case2293.rowBlock00014=true
              exact block_00014
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck caseLookup (64*15) Case2293.rowBlock00015=true
              exact block_00015
    ·
      by_cases h24 : b<24
      ·
        by_cases h20 : b<20
        ·
          by_cases h18 : b<18
          ·
            by_cases h17 : b<17
            ·
              have he : b=16 := by omega
              subst b
              change blockCheck caseLookup (64*16) Case2293.rowBlock00016=true
              exact block_00016
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck caseLookup (64*17) Case2293.rowBlock00017=true
              exact block_00017
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck caseLookup (64*18) Case2293.rowBlock00018=true
              exact block_00018
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck caseLookup (64*19) Case2293.rowBlock00019=true
              exact block_00019
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck caseLookup (64*20) Case2293.rowBlock00020=true
              exact block_00020
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck caseLookup (64*21) Case2293.rowBlock00021=true
              exact block_00021
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck caseLookup (64*22) Case2293.rowBlock00022=true
              exact block_00022
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck caseLookup (64*23) Case2293.rowBlock00023=true
              exact block_00023
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck caseLookup (64*24) Case2293.rowBlock00024=true
              exact block_00024
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck caseLookup (64*25) Case2293.rowBlock00025=true
              exact block_00025
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck caseLookup (64*26) Case2293.rowBlock00026=true
              exact block_00026
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck caseLookup (64*27) Case2293.rowBlock00027=true
              exact block_00027
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck caseLookup (64*28) Case2293.rowBlock00028=true
              exact block_00028
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck caseLookup (64*29) Case2293.rowBlock00029=true
              exact block_00029
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck caseLookup (64*30) Case2293.rowBlock00030=true
              exact block_00030
            ·
              by_cases h32 : b<32
              ·
                have he : b=31 := by omega
                subst b
                change blockCheck caseLookup (64*31) Case2293.rowBlock00031=true
                exact block_00031
              ·
                have he : b=32 := by omega
                subst b
                change blockCheck caseLookup (64*32) Case2293.rowBlock00032=true
                exact block_00032
  ·
    by_cases h49 : b<49
    ·
      by_cases h41 : b<41
      ·
        by_cases h37 : b<37
        ·
          by_cases h35 : b<35
          ·
            by_cases h34 : b<34
            ·
              have he : b=33 := by omega
              subst b
              change blockCheck caseLookup (64*33) Case2293.rowBlock00033=true
              exact block_00033
            ·
              have he : b=34 := by omega
              subst b
              change blockCheck caseLookup (64*34) Case2293.rowBlock00034=true
              exact block_00034
          ·
            by_cases h36 : b<36
            ·
              have he : b=35 := by omega
              subst b
              change blockCheck caseLookup (64*35) Case2293.rowBlock00035=true
              exact block_00035
            ·
              have he : b=36 := by omega
              subst b
              change blockCheck caseLookup (64*36) Case2293.rowBlock00036=true
              exact block_00036
        ·
          by_cases h39 : b<39
          ·
            by_cases h38 : b<38
            ·
              have he : b=37 := by omega
              subst b
              change blockCheck caseLookup (64*37) Case2293.rowBlock00037=true
              exact block_00037
            ·
              have he : b=38 := by omega
              subst b
              change blockCheck caseLookup (64*38) Case2293.rowBlock00038=true
              exact block_00038
          ·
            by_cases h40 : b<40
            ·
              have he : b=39 := by omega
              subst b
              change blockCheck caseLookup (64*39) Case2293.rowBlock00039=true
              exact block_00039
            ·
              have he : b=40 := by omega
              subst b
              change blockCheck caseLookup (64*40) Case2293.rowBlock00040=true
              exact block_00040
      ·
        by_cases h45 : b<45
        ·
          by_cases h43 : b<43
          ·
            by_cases h42 : b<42
            ·
              have he : b=41 := by omega
              subst b
              change blockCheck caseLookup (64*41) Case2293.rowBlock00041=true
              exact block_00041
            ·
              have he : b=42 := by omega
              subst b
              change blockCheck caseLookup (64*42) Case2293.rowBlock00042=true
              exact block_00042
          ·
            by_cases h44 : b<44
            ·
              have he : b=43 := by omega
              subst b
              change blockCheck caseLookup (64*43) Case2293.rowBlock00043=true
              exact block_00043
            ·
              have he : b=44 := by omega
              subst b
              change blockCheck caseLookup (64*44) Case2293.rowBlock00044=true
              exact block_00044
        ·
          by_cases h47 : b<47
          ·
            by_cases h46 : b<46
            ·
              have he : b=45 := by omega
              subst b
              change blockCheck caseLookup (64*45) Case2293.rowBlock00045=true
              exact block_00045
            ·
              have he : b=46 := by omega
              subst b
              change blockCheck caseLookup (64*46) Case2293.rowBlock00046=true
              exact block_00046
          ·
            by_cases h48 : b<48
            ·
              have he : b=47 := by omega
              subst b
              change blockCheck caseLookup (64*47) Case2293.rowBlock00047=true
              exact block_00047
            ·
              have he : b=48 := by omega
              subst b
              change blockCheck caseLookup (64*48) Case2293.rowBlock00048=true
              exact block_00048
    ·
      by_cases h57 : b<57
      ·
        by_cases h53 : b<53
        ·
          by_cases h51 : b<51
          ·
            by_cases h50 : b<50
            ·
              have he : b=49 := by omega
              subst b
              change blockCheck caseLookup (64*49) Case2293.rowBlock00049=true
              exact block_00049
            ·
              have he : b=50 := by omega
              subst b
              change blockCheck caseLookup (64*50) Case2293.rowBlock00050=true
              exact block_00050
          ·
            by_cases h52 : b<52
            ·
              have he : b=51 := by omega
              subst b
              change blockCheck caseLookup (64*51) Case2293.rowBlock00051=true
              exact block_00051
            ·
              have he : b=52 := by omega
              subst b
              change blockCheck caseLookup (64*52) Case2293.rowBlock00052=true
              exact block_00052
        ·
          by_cases h55 : b<55
          ·
            by_cases h54 : b<54
            ·
              have he : b=53 := by omega
              subst b
              change blockCheck caseLookup (64*53) Case2293.rowBlock00053=true
              exact block_00053
            ·
              have he : b=54 := by omega
              subst b
              change blockCheck caseLookup (64*54) Case2293.rowBlock00054=true
              exact block_00054
          ·
            by_cases h56 : b<56
            ·
              have he : b=55 := by omega
              subst b
              change blockCheck caseLookup (64*55) Case2293.rowBlock00055=true
              exact block_00055
            ·
              have he : b=56 := by omega
              subst b
              change blockCheck caseLookup (64*56) Case2293.rowBlock00056=true
              exact block_00056
      ·
        by_cases h61 : b<61
        ·
          by_cases h59 : b<59
          ·
            by_cases h58 : b<58
            ·
              have he : b=57 := by omega
              subst b
              change blockCheck caseLookup (64*57) Case2293.rowBlock00057=true
              exact block_00057
            ·
              have he : b=58 := by omega
              subst b
              change blockCheck caseLookup (64*58) Case2293.rowBlock00058=true
              exact block_00058
          ·
            by_cases h60 : b<60
            ·
              have he : b=59 := by omega
              subst b
              change blockCheck caseLookup (64*59) Case2293.rowBlock00059=true
              exact block_00059
            ·
              have he : b=60 := by omega
              subst b
              change blockCheck caseLookup (64*60) Case2293.rowBlock00060=true
              exact block_00060
        ·
          by_cases h63 : b<63
          ·
            by_cases h62 : b<62
            ·
              have he : b=61 := by omega
              subst b
              change blockCheck caseLookup (64*61) Case2293.rowBlock00061=true
              exact block_00061
            ·
              have he : b=62 := by omega
              subst b
              change blockCheck caseLookup (64*62) Case2293.rowBlock00062=true
              exact block_00062
          ·
            by_cases h64 : b<64
            ·
              have he : b=63 := by omega
              subst b
              change blockCheck caseLookup (64*63) Case2293.rowBlock00063=true
              exact block_00063
            ·
              by_cases h65 : b<65
              ·
                have he : b=64 := by omega
                subst b
                change blockCheck caseLookup (64*64) Case2293.rowBlock00064=true
                exact block_00064
              ·
                have he : b=65 := by omega
                subst b
                change blockCheck caseLookup (64*65) Case2293.rowBlock00065=true
                exact block_00065
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2293.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2293.nodeCount Case2293.getRow Case2293.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2293.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2293.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2293.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2293
namespace TanukiP62.OutputGraphBranchCover.SplitCase2294
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2294.nodeCount Case2294.getRow Case2294.getWeight
theorem root_bound : Case2294.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2294.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2294.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2294.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2294.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2294.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2294.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2294.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2294.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2294.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case2294.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case2294.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case2294.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case2294.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case2294.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case2294.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case2294.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case2294.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case2294.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case2294.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case2294.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case2294.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case2294.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case2294.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case2294.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case2294.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case2294.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case2294.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case2294.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case2294.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case2294.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case2294.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case2294.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case2294.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case2294.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case2294.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case2294.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem block_00031 : blockCheck caseLookup 1984 Case2294.rowBlock00031=true := by decide +kernel
#print axioms block_00031
theorem block_00032 : blockCheck caseLookup 2048 Case2294.rowBlock00032=true := by decide +kernel
#print axioms block_00032
theorem block_00033 : blockCheck caseLookup 2112 Case2294.rowBlock00033=true := by decide +kernel
#print axioms block_00033
theorem block_00034 : blockCheck caseLookup 2176 Case2294.rowBlock00034=true := by decide +kernel
#print axioms block_00034
theorem block_00035 : blockCheck caseLookup 2240 Case2294.rowBlock00035=true := by decide +kernel
#print axioms block_00035
theorem block_00036 : blockCheck caseLookup 2304 Case2294.rowBlock00036=true := by decide +kernel
#print axioms block_00036
theorem block_00037 : blockCheck caseLookup 2368 Case2294.rowBlock00037=true := by decide +kernel
#print axioms block_00037
theorem block_00038 : blockCheck caseLookup 2432 Case2294.rowBlock00038=true := by decide +kernel
#print axioms block_00038
theorem block_00039 : blockCheck caseLookup 2496 Case2294.rowBlock00039=true := by decide +kernel
#print axioms block_00039
theorem block_00040 : blockCheck caseLookup 2560 Case2294.rowBlock00040=true := by decide +kernel
#print axioms block_00040
theorem block_00041 : blockCheck caseLookup 2624 Case2294.rowBlock00041=true := by decide +kernel
#print axioms block_00041
theorem block_00042 : blockCheck caseLookup 2688 Case2294.rowBlock00042=true := by decide +kernel
#print axioms block_00042
theorem block_00043 : blockCheck caseLookup 2752 Case2294.rowBlock00043=true := by decide +kernel
#print axioms block_00043
theorem block_00044 : blockCheck caseLookup 2816 Case2294.rowBlock00044=true := by decide +kernel
#print axioms block_00044
theorem block_00045 : blockCheck caseLookup 2880 Case2294.rowBlock00045=true := by decide +kernel
#print axioms block_00045
theorem block_00046 : blockCheck caseLookup 2944 Case2294.rowBlock00046=true := by decide +kernel
#print axioms block_00046
theorem block_00047 : blockCheck caseLookup 3008 Case2294.rowBlock00047=true := by decide +kernel
#print axioms block_00047
theorem block_00048 : blockCheck caseLookup 3072 Case2294.rowBlock00048=true := by decide +kernel
#print axioms block_00048
theorem block_00049 : blockCheck caseLookup 3136 Case2294.rowBlock00049=true := by decide +kernel
#print axioms block_00049
theorem block_00050 : blockCheck caseLookup 3200 Case2294.rowBlock00050=true := by decide +kernel
#print axioms block_00050
theorem block_00051 : blockCheck caseLookup 3264 Case2294.rowBlock00051=true := by decide +kernel
#print axioms block_00051
theorem block_00052 : blockCheck caseLookup 3328 Case2294.rowBlock00052=true := by decide +kernel
#print axioms block_00052
theorem block_00053 : blockCheck caseLookup 3392 Case2294.rowBlock00053=true := by decide +kernel
#print axioms block_00053
theorem block_00054 : blockCheck caseLookup 3456 Case2294.rowBlock00054=true := by decide +kernel
#print axioms block_00054
theorem block_00055 : blockCheck caseLookup 3520 Case2294.rowBlock00055=true := by decide +kernel
#print axioms block_00055
theorem block_00056 : blockCheck caseLookup 3584 Case2294.rowBlock00056=true := by decide +kernel
#print axioms block_00056
theorem block_00057 : blockCheck caseLookup 3648 Case2294.rowBlock00057=true := by decide +kernel
#print axioms block_00057
theorem block_00058 : blockCheck caseLookup 3712 Case2294.rowBlock00058=true := by decide +kernel
#print axioms block_00058
theorem block_00059 : blockCheck caseLookup 3776 Case2294.rowBlock00059=true := by decide +kernel
#print axioms block_00059
theorem block_00060 : blockCheck caseLookup 3840 Case2294.rowBlock00060=true := by decide +kernel
#print axioms block_00060
theorem block_00061 : blockCheck caseLookup 3904 Case2294.rowBlock00061=true := by decide +kernel
#print axioms block_00061
theorem block_00062 : blockCheck caseLookup 3968 Case2294.rowBlock00062=true := by decide +kernel
#print axioms block_00062
theorem block_00063 : blockCheck caseLookup 4032 Case2294.rowBlock00063=true := by decide +kernel
#print axioms block_00063
theorem block_00064 : blockCheck caseLookup 4096 Case2294.rowBlock00064=true := by decide +kernel
#print axioms block_00064
theorem block_00065 : blockCheck caseLookup 4160 Case2294.rowBlock00065=true := by decide +kernel
#print axioms block_00065
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2294.rowBlock b)=true := by
  change b<66 at hb
  by_cases h33 : b<33
  ·
    by_cases h16 : b<16
    ·
      by_cases h8 : b<8
      ·
        by_cases h4 : b<4
        ·
          by_cases h2 : b<2
          ·
            by_cases h1 : b<1
            ·
              have he : b=0 := by omega
              subst b
              change blockCheck caseLookup (64*0) Case2294.rowBlock00000=true
              exact block_00000
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck caseLookup (64*1) Case2294.rowBlock00001=true
              exact block_00001
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck caseLookup (64*2) Case2294.rowBlock00002=true
              exact block_00002
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck caseLookup (64*3) Case2294.rowBlock00003=true
              exact block_00003
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck caseLookup (64*4) Case2294.rowBlock00004=true
              exact block_00004
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck caseLookup (64*5) Case2294.rowBlock00005=true
              exact block_00005
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck caseLookup (64*6) Case2294.rowBlock00006=true
              exact block_00006
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck caseLookup (64*7) Case2294.rowBlock00007=true
              exact block_00007
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck caseLookup (64*8) Case2294.rowBlock00008=true
              exact block_00008
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck caseLookup (64*9) Case2294.rowBlock00009=true
              exact block_00009
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck caseLookup (64*10) Case2294.rowBlock00010=true
              exact block_00010
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck caseLookup (64*11) Case2294.rowBlock00011=true
              exact block_00011
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck caseLookup (64*12) Case2294.rowBlock00012=true
              exact block_00012
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck caseLookup (64*13) Case2294.rowBlock00013=true
              exact block_00013
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck caseLookup (64*14) Case2294.rowBlock00014=true
              exact block_00014
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck caseLookup (64*15) Case2294.rowBlock00015=true
              exact block_00015
    ·
      by_cases h24 : b<24
      ·
        by_cases h20 : b<20
        ·
          by_cases h18 : b<18
          ·
            by_cases h17 : b<17
            ·
              have he : b=16 := by omega
              subst b
              change blockCheck caseLookup (64*16) Case2294.rowBlock00016=true
              exact block_00016
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck caseLookup (64*17) Case2294.rowBlock00017=true
              exact block_00017
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck caseLookup (64*18) Case2294.rowBlock00018=true
              exact block_00018
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck caseLookup (64*19) Case2294.rowBlock00019=true
              exact block_00019
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck caseLookup (64*20) Case2294.rowBlock00020=true
              exact block_00020
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck caseLookup (64*21) Case2294.rowBlock00021=true
              exact block_00021
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck caseLookup (64*22) Case2294.rowBlock00022=true
              exact block_00022
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck caseLookup (64*23) Case2294.rowBlock00023=true
              exact block_00023
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck caseLookup (64*24) Case2294.rowBlock00024=true
              exact block_00024
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck caseLookup (64*25) Case2294.rowBlock00025=true
              exact block_00025
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck caseLookup (64*26) Case2294.rowBlock00026=true
              exact block_00026
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck caseLookup (64*27) Case2294.rowBlock00027=true
              exact block_00027
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck caseLookup (64*28) Case2294.rowBlock00028=true
              exact block_00028
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck caseLookup (64*29) Case2294.rowBlock00029=true
              exact block_00029
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck caseLookup (64*30) Case2294.rowBlock00030=true
              exact block_00030
            ·
              by_cases h32 : b<32
              ·
                have he : b=31 := by omega
                subst b
                change blockCheck caseLookup (64*31) Case2294.rowBlock00031=true
                exact block_00031
              ·
                have he : b=32 := by omega
                subst b
                change blockCheck caseLookup (64*32) Case2294.rowBlock00032=true
                exact block_00032
  ·
    by_cases h49 : b<49
    ·
      by_cases h41 : b<41
      ·
        by_cases h37 : b<37
        ·
          by_cases h35 : b<35
          ·
            by_cases h34 : b<34
            ·
              have he : b=33 := by omega
              subst b
              change blockCheck caseLookup (64*33) Case2294.rowBlock00033=true
              exact block_00033
            ·
              have he : b=34 := by omega
              subst b
              change blockCheck caseLookup (64*34) Case2294.rowBlock00034=true
              exact block_00034
          ·
            by_cases h36 : b<36
            ·
              have he : b=35 := by omega
              subst b
              change blockCheck caseLookup (64*35) Case2294.rowBlock00035=true
              exact block_00035
            ·
              have he : b=36 := by omega
              subst b
              change blockCheck caseLookup (64*36) Case2294.rowBlock00036=true
              exact block_00036
        ·
          by_cases h39 : b<39
          ·
            by_cases h38 : b<38
            ·
              have he : b=37 := by omega
              subst b
              change blockCheck caseLookup (64*37) Case2294.rowBlock00037=true
              exact block_00037
            ·
              have he : b=38 := by omega
              subst b
              change blockCheck caseLookup (64*38) Case2294.rowBlock00038=true
              exact block_00038
          ·
            by_cases h40 : b<40
            ·
              have he : b=39 := by omega
              subst b
              change blockCheck caseLookup (64*39) Case2294.rowBlock00039=true
              exact block_00039
            ·
              have he : b=40 := by omega
              subst b
              change blockCheck caseLookup (64*40) Case2294.rowBlock00040=true
              exact block_00040
      ·
        by_cases h45 : b<45
        ·
          by_cases h43 : b<43
          ·
            by_cases h42 : b<42
            ·
              have he : b=41 := by omega
              subst b
              change blockCheck caseLookup (64*41) Case2294.rowBlock00041=true
              exact block_00041
            ·
              have he : b=42 := by omega
              subst b
              change blockCheck caseLookup (64*42) Case2294.rowBlock00042=true
              exact block_00042
          ·
            by_cases h44 : b<44
            ·
              have he : b=43 := by omega
              subst b
              change blockCheck caseLookup (64*43) Case2294.rowBlock00043=true
              exact block_00043
            ·
              have he : b=44 := by omega
              subst b
              change blockCheck caseLookup (64*44) Case2294.rowBlock00044=true
              exact block_00044
        ·
          by_cases h47 : b<47
          ·
            by_cases h46 : b<46
            ·
              have he : b=45 := by omega
              subst b
              change blockCheck caseLookup (64*45) Case2294.rowBlock00045=true
              exact block_00045
            ·
              have he : b=46 := by omega
              subst b
              change blockCheck caseLookup (64*46) Case2294.rowBlock00046=true
              exact block_00046
          ·
            by_cases h48 : b<48
            ·
              have he : b=47 := by omega
              subst b
              change blockCheck caseLookup (64*47) Case2294.rowBlock00047=true
              exact block_00047
            ·
              have he : b=48 := by omega
              subst b
              change blockCheck caseLookup (64*48) Case2294.rowBlock00048=true
              exact block_00048
    ·
      by_cases h57 : b<57
      ·
        by_cases h53 : b<53
        ·
          by_cases h51 : b<51
          ·
            by_cases h50 : b<50
            ·
              have he : b=49 := by omega
              subst b
              change blockCheck caseLookup (64*49) Case2294.rowBlock00049=true
              exact block_00049
            ·
              have he : b=50 := by omega
              subst b
              change blockCheck caseLookup (64*50) Case2294.rowBlock00050=true
              exact block_00050
          ·
            by_cases h52 : b<52
            ·
              have he : b=51 := by omega
              subst b
              change blockCheck caseLookup (64*51) Case2294.rowBlock00051=true
              exact block_00051
            ·
              have he : b=52 := by omega
              subst b
              change blockCheck caseLookup (64*52) Case2294.rowBlock00052=true
              exact block_00052
        ·
          by_cases h55 : b<55
          ·
            by_cases h54 : b<54
            ·
              have he : b=53 := by omega
              subst b
              change blockCheck caseLookup (64*53) Case2294.rowBlock00053=true
              exact block_00053
            ·
              have he : b=54 := by omega
              subst b
              change blockCheck caseLookup (64*54) Case2294.rowBlock00054=true
              exact block_00054
          ·
            by_cases h56 : b<56
            ·
              have he : b=55 := by omega
              subst b
              change blockCheck caseLookup (64*55) Case2294.rowBlock00055=true
              exact block_00055
            ·
              have he : b=56 := by omega
              subst b
              change blockCheck caseLookup (64*56) Case2294.rowBlock00056=true
              exact block_00056
      ·
        by_cases h61 : b<61
        ·
          by_cases h59 : b<59
          ·
            by_cases h58 : b<58
            ·
              have he : b=57 := by omega
              subst b
              change blockCheck caseLookup (64*57) Case2294.rowBlock00057=true
              exact block_00057
            ·
              have he : b=58 := by omega
              subst b
              change blockCheck caseLookup (64*58) Case2294.rowBlock00058=true
              exact block_00058
          ·
            by_cases h60 : b<60
            ·
              have he : b=59 := by omega
              subst b
              change blockCheck caseLookup (64*59) Case2294.rowBlock00059=true
              exact block_00059
            ·
              have he : b=60 := by omega
              subst b
              change blockCheck caseLookup (64*60) Case2294.rowBlock00060=true
              exact block_00060
        ·
          by_cases h63 : b<63
          ·
            by_cases h62 : b<62
            ·
              have he : b=61 := by omega
              subst b
              change blockCheck caseLookup (64*61) Case2294.rowBlock00061=true
              exact block_00061
            ·
              have he : b=62 := by omega
              subst b
              change blockCheck caseLookup (64*62) Case2294.rowBlock00062=true
              exact block_00062
          ·
            by_cases h64 : b<64
            ·
              have he : b=63 := by omega
              subst b
              change blockCheck caseLookup (64*63) Case2294.rowBlock00063=true
              exact block_00063
            ·
              by_cases h65 : b<65
              ·
                have he : b=64 := by omega
                subst b
                change blockCheck caseLookup (64*64) Case2294.rowBlock00064=true
                exact block_00064
              ·
                have he : b=65 := by omega
                subst b
                change blockCheck caseLookup (64*65) Case2294.rowBlock00065=true
                exact block_00065
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2294.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2294.nodeCount Case2294.getRow Case2294.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2294.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2294.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2294.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2294
namespace TanukiP62.OutputGraphBranchCover.SplitCase2295
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2295.nodeCount Case2295.getRow Case2295.getWeight
theorem root_bound : Case2295.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2295.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2295.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2295.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2295.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2295.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2295.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2295.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2295.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2295.rowBlock b)=true := by
  change b<3 at hb
  by_cases h1 : b<1
  ·
    have he : b=0 := by omega
    subst b
    change blockCheck caseLookup (64*0) Case2295.rowBlock00000=true
    exact block_00000
  ·
    by_cases h2 : b<2
    ·
      have he : b=1 := by omega
      subst b
      change blockCheck caseLookup (64*1) Case2295.rowBlock00001=true
      exact block_00001
    ·
      have he : b=2 := by omega
      subst b
      change blockCheck caseLookup (64*2) Case2295.rowBlock00002=true
      exact block_00002
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2295.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2295.nodeCount Case2295.getRow Case2295.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2295.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2295.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2295.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2295
end
