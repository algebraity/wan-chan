import P_6_2.output_graph_branch_cover_verification.CaseExclusion
import P_6_2.output_graph_branch_cover_verification.Case2072
import P_6_2.output_graph_branch_cover_verification.Case2072WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2073
import P_6_2.output_graph_branch_cover_verification.Case2073WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2074
import P_6_2.output_graph_branch_cover_verification.Case2074WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2075
import P_6_2.output_graph_branch_cover_verification.Case2075WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2076
import P_6_2.output_graph_branch_cover_verification.Case2076WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2077
import P_6_2.output_graph_branch_cover_verification.Case2077WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2078
import P_6_2.output_graph_branch_cover_verification.Case2078WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2079
import P_6_2.output_graph_branch_cover_verification.Case2079WeightBinding
open TanukiP62.BooleanField TanukiP62.DistinctOutputProfile TanukiP62.OutputGraphSymmetry
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace TanukiP62.OutputGraphBranchCover.SplitCase2072
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2072.nodeCount Case2072.getRow Case2072.getWeight
theorem root_bound : Case2072.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2072.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2072.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2072.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2072.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2072.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2072.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2072.rowBlock b)=true := by
  change b<1 at hb
  have he : b=0 := by omega
  subst b
  change blockCheck caseLookup (64*0) Case2072.rowBlock00000=true
  exact block_00000
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2072.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2072.nodeCount Case2072.getRow Case2072.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2072.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2072.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2072.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2072
namespace TanukiP62.OutputGraphBranchCover.SplitCase2073
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2073.nodeCount Case2073.getRow Case2073.getWeight
theorem root_bound : Case2073.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2073.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2073.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2073.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2073.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2073.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2073.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2073.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2073.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2073.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case2073.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case2073.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case2073.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case2073.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case2073.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case2073.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case2073.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case2073.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case2073.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case2073.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case2073.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case2073.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case2073.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case2073.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case2073.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case2073.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case2073.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case2073.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case2073.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case2073.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case2073.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case2073.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case2073.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case2073.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case2073.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case2073.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case2073.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem block_00031 : blockCheck caseLookup 1984 Case2073.rowBlock00031=true := by decide +kernel
#print axioms block_00031
theorem block_00032 : blockCheck caseLookup 2048 Case2073.rowBlock00032=true := by decide +kernel
#print axioms block_00032
theorem block_00033 : blockCheck caseLookup 2112 Case2073.rowBlock00033=true := by decide +kernel
#print axioms block_00033
theorem block_00034 : blockCheck caseLookup 2176 Case2073.rowBlock00034=true := by decide +kernel
#print axioms block_00034
theorem block_00035 : blockCheck caseLookup 2240 Case2073.rowBlock00035=true := by decide +kernel
#print axioms block_00035
theorem block_00036 : blockCheck caseLookup 2304 Case2073.rowBlock00036=true := by decide +kernel
#print axioms block_00036
theorem block_00037 : blockCheck caseLookup 2368 Case2073.rowBlock00037=true := by decide +kernel
#print axioms block_00037
theorem block_00038 : blockCheck caseLookup 2432 Case2073.rowBlock00038=true := by decide +kernel
#print axioms block_00038
theorem block_00039 : blockCheck caseLookup 2496 Case2073.rowBlock00039=true := by decide +kernel
#print axioms block_00039
theorem block_00040 : blockCheck caseLookup 2560 Case2073.rowBlock00040=true := by decide +kernel
#print axioms block_00040
theorem block_00041 : blockCheck caseLookup 2624 Case2073.rowBlock00041=true := by decide +kernel
#print axioms block_00041
theorem block_00042 : blockCheck caseLookup 2688 Case2073.rowBlock00042=true := by decide +kernel
#print axioms block_00042
theorem block_00043 : blockCheck caseLookup 2752 Case2073.rowBlock00043=true := by decide +kernel
#print axioms block_00043
theorem block_00044 : blockCheck caseLookup 2816 Case2073.rowBlock00044=true := by decide +kernel
#print axioms block_00044
theorem block_00045 : blockCheck caseLookup 2880 Case2073.rowBlock00045=true := by decide +kernel
#print axioms block_00045
theorem block_00046 : blockCheck caseLookup 2944 Case2073.rowBlock00046=true := by decide +kernel
#print axioms block_00046
theorem block_00047 : blockCheck caseLookup 3008 Case2073.rowBlock00047=true := by decide +kernel
#print axioms block_00047
theorem block_00048 : blockCheck caseLookup 3072 Case2073.rowBlock00048=true := by decide +kernel
#print axioms block_00048
theorem block_00049 : blockCheck caseLookup 3136 Case2073.rowBlock00049=true := by decide +kernel
#print axioms block_00049
theorem block_00050 : blockCheck caseLookup 3200 Case2073.rowBlock00050=true := by decide +kernel
#print axioms block_00050
theorem block_00051 : blockCheck caseLookup 3264 Case2073.rowBlock00051=true := by decide +kernel
#print axioms block_00051
theorem block_00052 : blockCheck caseLookup 3328 Case2073.rowBlock00052=true := by decide +kernel
#print axioms block_00052
theorem block_00053 : blockCheck caseLookup 3392 Case2073.rowBlock00053=true := by decide +kernel
#print axioms block_00053
theorem block_00054 : blockCheck caseLookup 3456 Case2073.rowBlock00054=true := by decide +kernel
#print axioms block_00054
theorem block_00055 : blockCheck caseLookup 3520 Case2073.rowBlock00055=true := by decide +kernel
#print axioms block_00055
theorem block_00056 : blockCheck caseLookup 3584 Case2073.rowBlock00056=true := by decide +kernel
#print axioms block_00056
theorem block_00057 : blockCheck caseLookup 3648 Case2073.rowBlock00057=true := by decide +kernel
#print axioms block_00057
theorem block_00058 : blockCheck caseLookup 3712 Case2073.rowBlock00058=true := by decide +kernel
#print axioms block_00058
theorem block_00059 : blockCheck caseLookup 3776 Case2073.rowBlock00059=true := by decide +kernel
#print axioms block_00059
theorem block_00060 : blockCheck caseLookup 3840 Case2073.rowBlock00060=true := by decide +kernel
#print axioms block_00060
theorem block_00061 : blockCheck caseLookup 3904 Case2073.rowBlock00061=true := by decide +kernel
#print axioms block_00061
theorem block_00062 : blockCheck caseLookup 3968 Case2073.rowBlock00062=true := by decide +kernel
#print axioms block_00062
theorem block_00063 : blockCheck caseLookup 4032 Case2073.rowBlock00063=true := by decide +kernel
#print axioms block_00063
theorem block_00064 : blockCheck caseLookup 4096 Case2073.rowBlock00064=true := by decide +kernel
#print axioms block_00064
theorem block_00065 : blockCheck caseLookup 4160 Case2073.rowBlock00065=true := by decide +kernel
#print axioms block_00065
theorem block_00066 : blockCheck caseLookup 4224 Case2073.rowBlock00066=true := by decide +kernel
#print axioms block_00066
theorem block_00067 : blockCheck caseLookup 4288 Case2073.rowBlock00067=true := by decide +kernel
#print axioms block_00067
theorem block_00068 : blockCheck caseLookup 4352 Case2073.rowBlock00068=true := by decide +kernel
#print axioms block_00068
theorem block_00069 : blockCheck caseLookup 4416 Case2073.rowBlock00069=true := by decide +kernel
#print axioms block_00069
theorem block_00070 : blockCheck caseLookup 4480 Case2073.rowBlock00070=true := by decide +kernel
#print axioms block_00070
theorem block_00071 : blockCheck caseLookup 4544 Case2073.rowBlock00071=true := by decide +kernel
#print axioms block_00071
theorem block_00072 : blockCheck caseLookup 4608 Case2073.rowBlock00072=true := by decide +kernel
#print axioms block_00072
theorem block_00073 : blockCheck caseLookup 4672 Case2073.rowBlock00073=true := by decide +kernel
#print axioms block_00073
theorem block_00074 : blockCheck caseLookup 4736 Case2073.rowBlock00074=true := by decide +kernel
#print axioms block_00074
theorem block_00075 : blockCheck caseLookup 4800 Case2073.rowBlock00075=true := by decide +kernel
#print axioms block_00075
theorem block_00076 : blockCheck caseLookup 4864 Case2073.rowBlock00076=true := by decide +kernel
#print axioms block_00076
theorem block_00077 : blockCheck caseLookup 4928 Case2073.rowBlock00077=true := by decide +kernel
#print axioms block_00077
theorem block_00078 : blockCheck caseLookup 4992 Case2073.rowBlock00078=true := by decide +kernel
#print axioms block_00078
theorem block_00079 : blockCheck caseLookup 5056 Case2073.rowBlock00079=true := by decide +kernel
#print axioms block_00079
theorem block_00080 : blockCheck caseLookup 5120 Case2073.rowBlock00080=true := by decide +kernel
#print axioms block_00080
theorem block_00081 : blockCheck caseLookup 5184 Case2073.rowBlock00081=true := by decide +kernel
#print axioms block_00081
theorem block_00082 : blockCheck caseLookup 5248 Case2073.rowBlock00082=true := by decide +kernel
#print axioms block_00082
theorem block_00083 : blockCheck caseLookup 5312 Case2073.rowBlock00083=true := by decide +kernel
#print axioms block_00083
theorem block_00084 : blockCheck caseLookup 5376 Case2073.rowBlock00084=true := by decide +kernel
#print axioms block_00084
theorem block_00085 : blockCheck caseLookup 5440 Case2073.rowBlock00085=true := by decide +kernel
#print axioms block_00085
theorem block_00086 : blockCheck caseLookup 5504 Case2073.rowBlock00086=true := by decide +kernel
#print axioms block_00086
theorem block_00087 : blockCheck caseLookup 5568 Case2073.rowBlock00087=true := by decide +kernel
#print axioms block_00087
theorem block_00088 : blockCheck caseLookup 5632 Case2073.rowBlock00088=true := by decide +kernel
#print axioms block_00088
theorem block_00089 : blockCheck caseLookup 5696 Case2073.rowBlock00089=true := by decide +kernel
#print axioms block_00089
theorem block_00090 : blockCheck caseLookup 5760 Case2073.rowBlock00090=true := by decide +kernel
#print axioms block_00090
theorem block_00091 : blockCheck caseLookup 5824 Case2073.rowBlock00091=true := by decide +kernel
#print axioms block_00091
theorem block_00092 : blockCheck caseLookup 5888 Case2073.rowBlock00092=true := by decide +kernel
#print axioms block_00092
theorem block_00093 : blockCheck caseLookup 5952 Case2073.rowBlock00093=true := by decide +kernel
#print axioms block_00093
theorem block_00094 : blockCheck caseLookup 6016 Case2073.rowBlock00094=true := by decide +kernel
#print axioms block_00094
theorem block_00095 : blockCheck caseLookup 6080 Case2073.rowBlock00095=true := by decide +kernel
#print axioms block_00095
theorem block_00096 : blockCheck caseLookup 6144 Case2073.rowBlock00096=true := by decide +kernel
#print axioms block_00096
theorem block_00097 : blockCheck caseLookup 6208 Case2073.rowBlock00097=true := by decide +kernel
#print axioms block_00097
theorem block_00098 : blockCheck caseLookup 6272 Case2073.rowBlock00098=true := by decide +kernel
#print axioms block_00098
theorem block_00099 : blockCheck caseLookup 6336 Case2073.rowBlock00099=true := by decide +kernel
#print axioms block_00099
theorem block_00100 : blockCheck caseLookup 6400 Case2073.rowBlock00100=true := by decide +kernel
#print axioms block_00100
theorem block_00101 : blockCheck caseLookup 6464 Case2073.rowBlock00101=true := by decide +kernel
#print axioms block_00101
theorem block_00102 : blockCheck caseLookup 6528 Case2073.rowBlock00102=true := by decide +kernel
#print axioms block_00102
theorem block_00103 : blockCheck caseLookup 6592 Case2073.rowBlock00103=true := by decide +kernel
#print axioms block_00103
theorem block_00104 : blockCheck caseLookup 6656 Case2073.rowBlock00104=true := by decide +kernel
#print axioms block_00104
theorem block_00105 : blockCheck caseLookup 6720 Case2073.rowBlock00105=true := by decide +kernel
#print axioms block_00105
theorem block_00106 : blockCheck caseLookup 6784 Case2073.rowBlock00106=true := by decide +kernel
#print axioms block_00106
theorem block_00107 : blockCheck caseLookup 6848 Case2073.rowBlock00107=true := by decide +kernel
#print axioms block_00107
theorem block_00108 : blockCheck caseLookup 6912 Case2073.rowBlock00108=true := by decide +kernel
#print axioms block_00108
theorem block_00109 : blockCheck caseLookup 6976 Case2073.rowBlock00109=true := by decide +kernel
#print axioms block_00109
theorem block_00110 : blockCheck caseLookup 7040 Case2073.rowBlock00110=true := by decide +kernel
#print axioms block_00110
theorem block_00111 : blockCheck caseLookup 7104 Case2073.rowBlock00111=true := by decide +kernel
#print axioms block_00111
theorem block_00112 : blockCheck caseLookup 7168 Case2073.rowBlock00112=true := by decide +kernel
#print axioms block_00112
theorem block_00113 : blockCheck caseLookup 7232 Case2073.rowBlock00113=true := by decide +kernel
#print axioms block_00113
theorem block_00114 : blockCheck caseLookup 7296 Case2073.rowBlock00114=true := by decide +kernel
#print axioms block_00114
theorem block_00115 : blockCheck caseLookup 7360 Case2073.rowBlock00115=true := by decide +kernel
#print axioms block_00115
theorem block_00116 : blockCheck caseLookup 7424 Case2073.rowBlock00116=true := by decide +kernel
#print axioms block_00116
theorem block_00117 : blockCheck caseLookup 7488 Case2073.rowBlock00117=true := by decide +kernel
#print axioms block_00117
theorem block_00118 : blockCheck caseLookup 7552 Case2073.rowBlock00118=true := by decide +kernel
#print axioms block_00118
theorem block_00119 : blockCheck caseLookup 7616 Case2073.rowBlock00119=true := by decide +kernel
#print axioms block_00119
theorem block_00120 : blockCheck caseLookup 7680 Case2073.rowBlock00120=true := by decide +kernel
#print axioms block_00120
theorem block_00121 : blockCheck caseLookup 7744 Case2073.rowBlock00121=true := by decide +kernel
#print axioms block_00121
theorem block_00122 : blockCheck caseLookup 7808 Case2073.rowBlock00122=true := by decide +kernel
#print axioms block_00122
theorem block_00123 : blockCheck caseLookup 7872 Case2073.rowBlock00123=true := by decide +kernel
#print axioms block_00123
theorem block_00124 : blockCheck caseLookup 7936 Case2073.rowBlock00124=true := by decide +kernel
#print axioms block_00124
theorem block_00125 : blockCheck caseLookup 8000 Case2073.rowBlock00125=true := by decide +kernel
#print axioms block_00125
theorem block_00126 : blockCheck caseLookup 8064 Case2073.rowBlock00126=true := by decide +kernel
#print axioms block_00126
theorem block_00127 : blockCheck caseLookup 8128 Case2073.rowBlock00127=true := by decide +kernel
#print axioms block_00127
theorem block_00128 : blockCheck caseLookup 8192 Case2073.rowBlock00128=true := by decide +kernel
#print axioms block_00128
theorem block_00129 : blockCheck caseLookup 8256 Case2073.rowBlock00129=true := by decide +kernel
#print axioms block_00129
theorem block_00130 : blockCheck caseLookup 8320 Case2073.rowBlock00130=true := by decide +kernel
#print axioms block_00130
theorem block_00131 : blockCheck caseLookup 8384 Case2073.rowBlock00131=true := by decide +kernel
#print axioms block_00131
theorem block_00132 : blockCheck caseLookup 8448 Case2073.rowBlock00132=true := by decide +kernel
#print axioms block_00132
theorem block_00133 : blockCheck caseLookup 8512 Case2073.rowBlock00133=true := by decide +kernel
#print axioms block_00133
theorem block_00134 : blockCheck caseLookup 8576 Case2073.rowBlock00134=true := by decide +kernel
#print axioms block_00134
theorem block_00135 : blockCheck caseLookup 8640 Case2073.rowBlock00135=true := by decide +kernel
#print axioms block_00135
theorem block_00136 : blockCheck caseLookup 8704 Case2073.rowBlock00136=true := by decide +kernel
#print axioms block_00136
theorem block_00137 : blockCheck caseLookup 8768 Case2073.rowBlock00137=true := by decide +kernel
#print axioms block_00137
theorem block_00138 : blockCheck caseLookup 8832 Case2073.rowBlock00138=true := by decide +kernel
#print axioms block_00138
theorem block_00139 : blockCheck caseLookup 8896 Case2073.rowBlock00139=true := by decide +kernel
#print axioms block_00139
theorem block_00140 : blockCheck caseLookup 8960 Case2073.rowBlock00140=true := by decide +kernel
#print axioms block_00140
theorem block_00141 : blockCheck caseLookup 9024 Case2073.rowBlock00141=true := by decide +kernel
#print axioms block_00141
theorem block_00142 : blockCheck caseLookup 9088 Case2073.rowBlock00142=true := by decide +kernel
#print axioms block_00142
theorem block_00143 : blockCheck caseLookup 9152 Case2073.rowBlock00143=true := by decide +kernel
#print axioms block_00143
theorem block_00144 : blockCheck caseLookup 9216 Case2073.rowBlock00144=true := by decide +kernel
#print axioms block_00144
theorem block_00145 : blockCheck caseLookup 9280 Case2073.rowBlock00145=true := by decide +kernel
#print axioms block_00145
theorem block_00146 : blockCheck caseLookup 9344 Case2073.rowBlock00146=true := by decide +kernel
#print axioms block_00146
theorem block_00147 : blockCheck caseLookup 9408 Case2073.rowBlock00147=true := by decide +kernel
#print axioms block_00147
theorem block_00148 : blockCheck caseLookup 9472 Case2073.rowBlock00148=true := by decide +kernel
#print axioms block_00148
theorem block_00149 : blockCheck caseLookup 9536 Case2073.rowBlock00149=true := by decide +kernel
#print axioms block_00149
theorem block_00150 : blockCheck caseLookup 9600 Case2073.rowBlock00150=true := by decide +kernel
#print axioms block_00150
theorem block_00151 : blockCheck caseLookup 9664 Case2073.rowBlock00151=true := by decide +kernel
#print axioms block_00151
theorem block_00152 : blockCheck caseLookup 9728 Case2073.rowBlock00152=true := by decide +kernel
#print axioms block_00152
theorem block_00153 : blockCheck caseLookup 9792 Case2073.rowBlock00153=true := by decide +kernel
#print axioms block_00153
theorem block_00154 : blockCheck caseLookup 9856 Case2073.rowBlock00154=true := by decide +kernel
#print axioms block_00154
theorem block_00155 : blockCheck caseLookup 9920 Case2073.rowBlock00155=true := by decide +kernel
#print axioms block_00155
theorem block_00156 : blockCheck caseLookup 9984 Case2073.rowBlock00156=true := by decide +kernel
#print axioms block_00156
theorem block_00157 : blockCheck caseLookup 10048 Case2073.rowBlock00157=true := by decide +kernel
#print axioms block_00157
theorem block_00158 : blockCheck caseLookup 10112 Case2073.rowBlock00158=true := by decide +kernel
#print axioms block_00158
theorem block_00159 : blockCheck caseLookup 10176 Case2073.rowBlock00159=true := by decide +kernel
#print axioms block_00159
theorem block_00160 : blockCheck caseLookup 10240 Case2073.rowBlock00160=true := by decide +kernel
#print axioms block_00160
theorem block_00161 : blockCheck caseLookup 10304 Case2073.rowBlock00161=true := by decide +kernel
#print axioms block_00161
theorem block_00162 : blockCheck caseLookup 10368 Case2073.rowBlock00162=true := by decide +kernel
#print axioms block_00162
theorem block_00163 : blockCheck caseLookup 10432 Case2073.rowBlock00163=true := by decide +kernel
#print axioms block_00163
theorem block_00164 : blockCheck caseLookup 10496 Case2073.rowBlock00164=true := by decide +kernel
#print axioms block_00164
theorem block_00165 : blockCheck caseLookup 10560 Case2073.rowBlock00165=true := by decide +kernel
#print axioms block_00165
theorem block_00166 : blockCheck caseLookup 10624 Case2073.rowBlock00166=true := by decide +kernel
#print axioms block_00166
theorem block_00167 : blockCheck caseLookup 10688 Case2073.rowBlock00167=true := by decide +kernel
#print axioms block_00167
theorem block_00168 : blockCheck caseLookup 10752 Case2073.rowBlock00168=true := by decide +kernel
#print axioms block_00168
theorem block_00169 : blockCheck caseLookup 10816 Case2073.rowBlock00169=true := by decide +kernel
#print axioms block_00169
theorem block_00170 : blockCheck caseLookup 10880 Case2073.rowBlock00170=true := by decide +kernel
#print axioms block_00170
theorem block_00171 : blockCheck caseLookup 10944 Case2073.rowBlock00171=true := by decide +kernel
#print axioms block_00171
theorem block_00172 : blockCheck caseLookup 11008 Case2073.rowBlock00172=true := by decide +kernel
#print axioms block_00172
theorem block_00173 : blockCheck caseLookup 11072 Case2073.rowBlock00173=true := by decide +kernel
#print axioms block_00173
theorem block_00174 : blockCheck caseLookup 11136 Case2073.rowBlock00174=true := by decide +kernel
#print axioms block_00174
theorem block_00175 : blockCheck caseLookup 11200 Case2073.rowBlock00175=true := by decide +kernel
#print axioms block_00175
theorem block_00176 : blockCheck caseLookup 11264 Case2073.rowBlock00176=true := by decide +kernel
#print axioms block_00176
theorem block_00177 : blockCheck caseLookup 11328 Case2073.rowBlock00177=true := by decide +kernel
#print axioms block_00177
theorem block_00178 : blockCheck caseLookup 11392 Case2073.rowBlock00178=true := by decide +kernel
#print axioms block_00178
theorem block_00179 : blockCheck caseLookup 11456 Case2073.rowBlock00179=true := by decide +kernel
#print axioms block_00179
theorem block_00180 : blockCheck caseLookup 11520 Case2073.rowBlock00180=true := by decide +kernel
#print axioms block_00180
theorem block_00181 : blockCheck caseLookup 11584 Case2073.rowBlock00181=true := by decide +kernel
#print axioms block_00181
theorem block_00182 : blockCheck caseLookup 11648 Case2073.rowBlock00182=true := by decide +kernel
#print axioms block_00182
theorem block_00183 : blockCheck caseLookup 11712 Case2073.rowBlock00183=true := by decide +kernel
#print axioms block_00183
theorem block_00184 : blockCheck caseLookup 11776 Case2073.rowBlock00184=true := by decide +kernel
#print axioms block_00184
theorem block_00185 : blockCheck caseLookup 11840 Case2073.rowBlock00185=true := by decide +kernel
#print axioms block_00185
theorem block_00186 : blockCheck caseLookup 11904 Case2073.rowBlock00186=true := by decide +kernel
#print axioms block_00186
theorem block_00187 : blockCheck caseLookup 11968 Case2073.rowBlock00187=true := by decide +kernel
#print axioms block_00187
theorem block_00188 : blockCheck caseLookup 12032 Case2073.rowBlock00188=true := by decide +kernel
#print axioms block_00188
theorem block_00189 : blockCheck caseLookup 12096 Case2073.rowBlock00189=true := by decide +kernel
#print axioms block_00189
theorem block_00190 : blockCheck caseLookup 12160 Case2073.rowBlock00190=true := by decide +kernel
#print axioms block_00190
theorem block_00191 : blockCheck caseLookup 12224 Case2073.rowBlock00191=true := by decide +kernel
#print axioms block_00191
theorem block_00192 : blockCheck caseLookup 12288 Case2073.rowBlock00192=true := by decide +kernel
#print axioms block_00192
theorem block_00193 : blockCheck caseLookup 12352 Case2073.rowBlock00193=true := by decide +kernel
#print axioms block_00193
theorem block_00194 : blockCheck caseLookup 12416 Case2073.rowBlock00194=true := by decide +kernel
#print axioms block_00194
theorem block_00195 : blockCheck caseLookup 12480 Case2073.rowBlock00195=true := by decide +kernel
#print axioms block_00195
theorem block_00196 : blockCheck caseLookup 12544 Case2073.rowBlock00196=true := by decide +kernel
#print axioms block_00196
theorem block_00197 : blockCheck caseLookup 12608 Case2073.rowBlock00197=true := by decide +kernel
#print axioms block_00197
theorem block_00198 : blockCheck caseLookup 12672 Case2073.rowBlock00198=true := by decide +kernel
#print axioms block_00198
theorem block_00199 : blockCheck caseLookup 12736 Case2073.rowBlock00199=true := by decide +kernel
#print axioms block_00199
theorem block_00200 : blockCheck caseLookup 12800 Case2073.rowBlock00200=true := by decide +kernel
#print axioms block_00200
theorem block_00201 : blockCheck caseLookup 12864 Case2073.rowBlock00201=true := by decide +kernel
#print axioms block_00201
theorem block_00202 : blockCheck caseLookup 12928 Case2073.rowBlock00202=true := by decide +kernel
#print axioms block_00202
theorem block_00203 : blockCheck caseLookup 12992 Case2073.rowBlock00203=true := by decide +kernel
#print axioms block_00203
theorem block_00204 : blockCheck caseLookup 13056 Case2073.rowBlock00204=true := by decide +kernel
#print axioms block_00204
theorem block_00205 : blockCheck caseLookup 13120 Case2073.rowBlock00205=true := by decide +kernel
#print axioms block_00205
theorem block_00206 : blockCheck caseLookup 13184 Case2073.rowBlock00206=true := by decide +kernel
#print axioms block_00206
theorem block_00207 : blockCheck caseLookup 13248 Case2073.rowBlock00207=true := by decide +kernel
#print axioms block_00207
theorem block_00208 : blockCheck caseLookup 13312 Case2073.rowBlock00208=true := by decide +kernel
#print axioms block_00208
theorem block_00209 : blockCheck caseLookup 13376 Case2073.rowBlock00209=true := by decide +kernel
#print axioms block_00209
theorem block_00210 : blockCheck caseLookup 13440 Case2073.rowBlock00210=true := by decide +kernel
#print axioms block_00210
theorem block_00211 : blockCheck caseLookup 13504 Case2073.rowBlock00211=true := by decide +kernel
#print axioms block_00211
theorem block_00212 : blockCheck caseLookup 13568 Case2073.rowBlock00212=true := by decide +kernel
#print axioms block_00212
theorem block_00213 : blockCheck caseLookup 13632 Case2073.rowBlock00213=true := by decide +kernel
#print axioms block_00213
theorem block_00214 : blockCheck caseLookup 13696 Case2073.rowBlock00214=true := by decide +kernel
#print axioms block_00214
theorem block_00215 : blockCheck caseLookup 13760 Case2073.rowBlock00215=true := by decide +kernel
#print axioms block_00215
theorem block_00216 : blockCheck caseLookup 13824 Case2073.rowBlock00216=true := by decide +kernel
#print axioms block_00216
theorem block_00217 : blockCheck caseLookup 13888 Case2073.rowBlock00217=true := by decide +kernel
#print axioms block_00217
theorem block_00218 : blockCheck caseLookup 13952 Case2073.rowBlock00218=true := by decide +kernel
#print axioms block_00218
theorem block_00219 : blockCheck caseLookup 14016 Case2073.rowBlock00219=true := by decide +kernel
#print axioms block_00219
theorem block_00220 : blockCheck caseLookup 14080 Case2073.rowBlock00220=true := by decide +kernel
#print axioms block_00220
theorem block_00221 : blockCheck caseLookup 14144 Case2073.rowBlock00221=true := by decide +kernel
#print axioms block_00221
theorem block_00222 : blockCheck caseLookup 14208 Case2073.rowBlock00222=true := by decide +kernel
#print axioms block_00222
theorem block_00223 : blockCheck caseLookup 14272 Case2073.rowBlock00223=true := by decide +kernel
#print axioms block_00223
theorem block_00224 : blockCheck caseLookup 14336 Case2073.rowBlock00224=true := by decide +kernel
#print axioms block_00224
theorem block_00225 : blockCheck caseLookup 14400 Case2073.rowBlock00225=true := by decide +kernel
#print axioms block_00225
theorem block_00226 : blockCheck caseLookup 14464 Case2073.rowBlock00226=true := by decide +kernel
#print axioms block_00226
theorem block_00227 : blockCheck caseLookup 14528 Case2073.rowBlock00227=true := by decide +kernel
#print axioms block_00227
theorem block_00228 : blockCheck caseLookup 14592 Case2073.rowBlock00228=true := by decide +kernel
#print axioms block_00228
theorem block_00229 : blockCheck caseLookup 14656 Case2073.rowBlock00229=true := by decide +kernel
#print axioms block_00229
theorem block_00230 : blockCheck caseLookup 14720 Case2073.rowBlock00230=true := by decide +kernel
#print axioms block_00230
theorem block_00231 : blockCheck caseLookup 14784 Case2073.rowBlock00231=true := by decide +kernel
#print axioms block_00231
theorem block_00232 : blockCheck caseLookup 14848 Case2073.rowBlock00232=true := by decide +kernel
#print axioms block_00232
theorem block_00233 : blockCheck caseLookup 14912 Case2073.rowBlock00233=true := by decide +kernel
#print axioms block_00233
theorem block_00234 : blockCheck caseLookup 14976 Case2073.rowBlock00234=true := by decide +kernel
#print axioms block_00234
theorem block_00235 : blockCheck caseLookup 15040 Case2073.rowBlock00235=true := by decide +kernel
#print axioms block_00235
theorem block_00236 : blockCheck caseLookup 15104 Case2073.rowBlock00236=true := by decide +kernel
#print axioms block_00236
theorem block_00237 : blockCheck caseLookup 15168 Case2073.rowBlock00237=true := by decide +kernel
#print axioms block_00237
theorem block_00238 : blockCheck caseLookup 15232 Case2073.rowBlock00238=true := by decide +kernel
#print axioms block_00238
theorem block_00239 : blockCheck caseLookup 15296 Case2073.rowBlock00239=true := by decide +kernel
#print axioms block_00239
theorem block_00240 : blockCheck caseLookup 15360 Case2073.rowBlock00240=true := by decide +kernel
#print axioms block_00240
theorem block_00241 : blockCheck caseLookup 15424 Case2073.rowBlock00241=true := by decide +kernel
#print axioms block_00241
theorem block_00242 : blockCheck caseLookup 15488 Case2073.rowBlock00242=true := by decide +kernel
#print axioms block_00242
theorem block_00243 : blockCheck caseLookup 15552 Case2073.rowBlock00243=true := by decide +kernel
#print axioms block_00243
theorem block_00244 : blockCheck caseLookup 15616 Case2073.rowBlock00244=true := by decide +kernel
#print axioms block_00244
theorem block_00245 : blockCheck caseLookup 15680 Case2073.rowBlock00245=true := by decide +kernel
#print axioms block_00245
theorem block_00246 : blockCheck caseLookup 15744 Case2073.rowBlock00246=true := by decide +kernel
#print axioms block_00246
theorem block_00247 : blockCheck caseLookup 15808 Case2073.rowBlock00247=true := by decide +kernel
#print axioms block_00247
theorem block_00248 : blockCheck caseLookup 15872 Case2073.rowBlock00248=true := by decide +kernel
#print axioms block_00248
theorem block_00249 : blockCheck caseLookup 15936 Case2073.rowBlock00249=true := by decide +kernel
#print axioms block_00249
theorem block_00250 : blockCheck caseLookup 16000 Case2073.rowBlock00250=true := by decide +kernel
#print axioms block_00250
theorem block_00251 : blockCheck caseLookup 16064 Case2073.rowBlock00251=true := by decide +kernel
#print axioms block_00251
theorem block_00252 : blockCheck caseLookup 16128 Case2073.rowBlock00252=true := by decide +kernel
#print axioms block_00252
theorem block_00253 : blockCheck caseLookup 16192 Case2073.rowBlock00253=true := by decide +kernel
#print axioms block_00253
theorem block_00254 : blockCheck caseLookup 16256 Case2073.rowBlock00254=true := by decide +kernel
#print axioms block_00254
theorem block_00255 : blockCheck caseLookup 16320 Case2073.rowBlock00255=true := by decide +kernel
#print axioms block_00255
theorem block_00256 : blockCheck caseLookup 16384 Case2073.rowBlock00256=true := by decide +kernel
#print axioms block_00256
theorem block_00257 : blockCheck caseLookup 16448 Case2073.rowBlock00257=true := by decide +kernel
#print axioms block_00257
theorem block_00258 : blockCheck caseLookup 16512 Case2073.rowBlock00258=true := by decide +kernel
#print axioms block_00258
theorem block_00259 : blockCheck caseLookup 16576 Case2073.rowBlock00259=true := by decide +kernel
#print axioms block_00259
theorem block_00260 : blockCheck caseLookup 16640 Case2073.rowBlock00260=true := by decide +kernel
#print axioms block_00260
theorem block_00261 : blockCheck caseLookup 16704 Case2073.rowBlock00261=true := by decide +kernel
#print axioms block_00261
theorem block_00262 : blockCheck caseLookup 16768 Case2073.rowBlock00262=true := by decide +kernel
#print axioms block_00262
theorem block_00263 : blockCheck caseLookup 16832 Case2073.rowBlock00263=true := by decide +kernel
#print axioms block_00263
theorem block_00264 : blockCheck caseLookup 16896 Case2073.rowBlock00264=true := by decide +kernel
#print axioms block_00264
theorem block_00265 : blockCheck caseLookup 16960 Case2073.rowBlock00265=true := by decide +kernel
#print axioms block_00265
theorem block_00266 : blockCheck caseLookup 17024 Case2073.rowBlock00266=true := by decide +kernel
#print axioms block_00266
theorem block_00267 : blockCheck caseLookup 17088 Case2073.rowBlock00267=true := by decide +kernel
#print axioms block_00267
theorem block_00268 : blockCheck caseLookup 17152 Case2073.rowBlock00268=true := by decide +kernel
#print axioms block_00268
theorem block_00269 : blockCheck caseLookup 17216 Case2073.rowBlock00269=true := by decide +kernel
#print axioms block_00269
theorem block_00270 : blockCheck caseLookup 17280 Case2073.rowBlock00270=true := by decide +kernel
#print axioms block_00270
theorem block_00271 : blockCheck caseLookup 17344 Case2073.rowBlock00271=true := by decide +kernel
#print axioms block_00271
theorem block_00272 : blockCheck caseLookup 17408 Case2073.rowBlock00272=true := by decide +kernel
#print axioms block_00272
theorem block_00273 : blockCheck caseLookup 17472 Case2073.rowBlock00273=true := by decide +kernel
#print axioms block_00273
theorem block_00274 : blockCheck caseLookup 17536 Case2073.rowBlock00274=true := by decide +kernel
#print axioms block_00274
theorem block_00275 : blockCheck caseLookup 17600 Case2073.rowBlock00275=true := by decide +kernel
#print axioms block_00275
theorem block_00276 : blockCheck caseLookup 17664 Case2073.rowBlock00276=true := by decide +kernel
#print axioms block_00276
theorem block_00277 : blockCheck caseLookup 17728 Case2073.rowBlock00277=true := by decide +kernel
#print axioms block_00277
theorem block_00278 : blockCheck caseLookup 17792 Case2073.rowBlock00278=true := by decide +kernel
#print axioms block_00278
theorem block_00279 : blockCheck caseLookup 17856 Case2073.rowBlock00279=true := by decide +kernel
#print axioms block_00279
theorem block_00280 : blockCheck caseLookup 17920 Case2073.rowBlock00280=true := by decide +kernel
#print axioms block_00280
theorem block_00281 : blockCheck caseLookup 17984 Case2073.rowBlock00281=true := by decide +kernel
#print axioms block_00281
theorem block_00282 : blockCheck caseLookup 18048 Case2073.rowBlock00282=true := by decide +kernel
#print axioms block_00282
theorem block_00283 : blockCheck caseLookup 18112 Case2073.rowBlock00283=true := by decide +kernel
#print axioms block_00283
theorem block_00284 : blockCheck caseLookup 18176 Case2073.rowBlock00284=true := by decide +kernel
#print axioms block_00284
theorem block_00285 : blockCheck caseLookup 18240 Case2073.rowBlock00285=true := by decide +kernel
#print axioms block_00285
theorem block_00286 : blockCheck caseLookup 18304 Case2073.rowBlock00286=true := by decide +kernel
#print axioms block_00286
theorem block_00287 : blockCheck caseLookup 18368 Case2073.rowBlock00287=true := by decide +kernel
#print axioms block_00287
theorem block_00288 : blockCheck caseLookup 18432 Case2073.rowBlock00288=true := by decide +kernel
#print axioms block_00288
theorem block_00289 : blockCheck caseLookup 18496 Case2073.rowBlock00289=true := by decide +kernel
#print axioms block_00289
theorem block_00290 : blockCheck caseLookup 18560 Case2073.rowBlock00290=true := by decide +kernel
#print axioms block_00290
theorem block_00291 : blockCheck caseLookup 18624 Case2073.rowBlock00291=true := by decide +kernel
#print axioms block_00291
theorem block_00292 : blockCheck caseLookup 18688 Case2073.rowBlock00292=true := by decide +kernel
#print axioms block_00292
theorem block_00293 : blockCheck caseLookup 18752 Case2073.rowBlock00293=true := by decide +kernel
#print axioms block_00293
theorem block_00294 : blockCheck caseLookup 18816 Case2073.rowBlock00294=true := by decide +kernel
#print axioms block_00294
theorem block_00295 : blockCheck caseLookup 18880 Case2073.rowBlock00295=true := by decide +kernel
#print axioms block_00295
theorem block_00296 : blockCheck caseLookup 18944 Case2073.rowBlock00296=true := by decide +kernel
#print axioms block_00296
theorem block_00297 : blockCheck caseLookup 19008 Case2073.rowBlock00297=true := by decide +kernel
#print axioms block_00297
theorem block_00298 : blockCheck caseLookup 19072 Case2073.rowBlock00298=true := by decide +kernel
#print axioms block_00298
theorem block_00299 : blockCheck caseLookup 19136 Case2073.rowBlock00299=true := by decide +kernel
#print axioms block_00299
theorem block_00300 : blockCheck caseLookup 19200 Case2073.rowBlock00300=true := by decide +kernel
#print axioms block_00300
theorem block_00301 : blockCheck caseLookup 19264 Case2073.rowBlock00301=true := by decide +kernel
#print axioms block_00301
theorem block_00302 : blockCheck caseLookup 19328 Case2073.rowBlock00302=true := by decide +kernel
#print axioms block_00302
theorem block_00303 : blockCheck caseLookup 19392 Case2073.rowBlock00303=true := by decide +kernel
#print axioms block_00303
theorem block_00304 : blockCheck caseLookup 19456 Case2073.rowBlock00304=true := by decide +kernel
#print axioms block_00304
theorem block_00305 : blockCheck caseLookup 19520 Case2073.rowBlock00305=true := by decide +kernel
#print axioms block_00305
theorem block_00306 : blockCheck caseLookup 19584 Case2073.rowBlock00306=true := by decide +kernel
#print axioms block_00306
theorem block_00307 : blockCheck caseLookup 19648 Case2073.rowBlock00307=true := by decide +kernel
#print axioms block_00307
theorem block_00308 : blockCheck caseLookup 19712 Case2073.rowBlock00308=true := by decide +kernel
#print axioms block_00308
theorem block_00309 : blockCheck caseLookup 19776 Case2073.rowBlock00309=true := by decide +kernel
#print axioms block_00309
theorem block_00310 : blockCheck caseLookup 19840 Case2073.rowBlock00310=true := by decide +kernel
#print axioms block_00310
theorem block_00311 : blockCheck caseLookup 19904 Case2073.rowBlock00311=true := by decide +kernel
#print axioms block_00311
theorem block_00312 : blockCheck caseLookup 19968 Case2073.rowBlock00312=true := by decide +kernel
#print axioms block_00312
theorem block_00313 : blockCheck caseLookup 20032 Case2073.rowBlock00313=true := by decide +kernel
#print axioms block_00313
theorem block_00314 : blockCheck caseLookup 20096 Case2073.rowBlock00314=true := by decide +kernel
#print axioms block_00314
theorem block_00315 : blockCheck caseLookup 20160 Case2073.rowBlock00315=true := by decide +kernel
#print axioms block_00315
theorem block_00316 : blockCheck caseLookup 20224 Case2073.rowBlock00316=true := by decide +kernel
#print axioms block_00316
theorem block_00317 : blockCheck caseLookup 20288 Case2073.rowBlock00317=true := by decide +kernel
#print axioms block_00317
theorem block_00318 : blockCheck caseLookup 20352 Case2073.rowBlock00318=true := by decide +kernel
#print axioms block_00318
theorem block_00319 : blockCheck caseLookup 20416 Case2073.rowBlock00319=true := by decide +kernel
#print axioms block_00319
theorem block_00320 : blockCheck caseLookup 20480 Case2073.rowBlock00320=true := by decide +kernel
#print axioms block_00320
theorem block_00321 : blockCheck caseLookup 20544 Case2073.rowBlock00321=true := by decide +kernel
#print axioms block_00321
theorem block_00322 : blockCheck caseLookup 20608 Case2073.rowBlock00322=true := by decide +kernel
#print axioms block_00322
theorem block_00323 : blockCheck caseLookup 20672 Case2073.rowBlock00323=true := by decide +kernel
#print axioms block_00323
theorem block_00324 : blockCheck caseLookup 20736 Case2073.rowBlock00324=true := by decide +kernel
#print axioms block_00324
theorem block_00325 : blockCheck caseLookup 20800 Case2073.rowBlock00325=true := by decide +kernel
#print axioms block_00325
theorem block_00326 : blockCheck caseLookup 20864 Case2073.rowBlock00326=true := by decide +kernel
#print axioms block_00326
theorem block_00327 : blockCheck caseLookup 20928 Case2073.rowBlock00327=true := by decide +kernel
#print axioms block_00327
theorem block_00328 : blockCheck caseLookup 20992 Case2073.rowBlock00328=true := by decide +kernel
#print axioms block_00328
theorem block_00329 : blockCheck caseLookup 21056 Case2073.rowBlock00329=true := by decide +kernel
#print axioms block_00329
theorem block_00330 : blockCheck caseLookup 21120 Case2073.rowBlock00330=true := by decide +kernel
#print axioms block_00330
theorem block_00331 : blockCheck caseLookup 21184 Case2073.rowBlock00331=true := by decide +kernel
#print axioms block_00331
theorem block_00332 : blockCheck caseLookup 21248 Case2073.rowBlock00332=true := by decide +kernel
#print axioms block_00332
theorem block_00333 : blockCheck caseLookup 21312 Case2073.rowBlock00333=true := by decide +kernel
#print axioms block_00333
theorem block_00334 : blockCheck caseLookup 21376 Case2073.rowBlock00334=true := by decide +kernel
#print axioms block_00334
theorem block_00335 : blockCheck caseLookup 21440 Case2073.rowBlock00335=true := by decide +kernel
#print axioms block_00335
theorem block_00336 : blockCheck caseLookup 21504 Case2073.rowBlock00336=true := by decide +kernel
#print axioms block_00336
theorem block_00337 : blockCheck caseLookup 21568 Case2073.rowBlock00337=true := by decide +kernel
#print axioms block_00337
theorem block_00338 : blockCheck caseLookup 21632 Case2073.rowBlock00338=true := by decide +kernel
#print axioms block_00338
theorem block_00339 : blockCheck caseLookup 21696 Case2073.rowBlock00339=true := by decide +kernel
#print axioms block_00339
theorem block_00340 : blockCheck caseLookup 21760 Case2073.rowBlock00340=true := by decide +kernel
#print axioms block_00340
theorem block_00341 : blockCheck caseLookup 21824 Case2073.rowBlock00341=true := by decide +kernel
#print axioms block_00341
theorem block_00342 : blockCheck caseLookup 21888 Case2073.rowBlock00342=true := by decide +kernel
#print axioms block_00342
theorem block_00343 : blockCheck caseLookup 21952 Case2073.rowBlock00343=true := by decide +kernel
#print axioms block_00343
theorem block_00344 : blockCheck caseLookup 22016 Case2073.rowBlock00344=true := by decide +kernel
#print axioms block_00344
theorem block_00345 : blockCheck caseLookup 22080 Case2073.rowBlock00345=true := by decide +kernel
#print axioms block_00345
theorem block_00346 : blockCheck caseLookup 22144 Case2073.rowBlock00346=true := by decide +kernel
#print axioms block_00346
theorem block_00347 : blockCheck caseLookup 22208 Case2073.rowBlock00347=true := by decide +kernel
#print axioms block_00347
theorem block_00348 : blockCheck caseLookup 22272 Case2073.rowBlock00348=true := by decide +kernel
#print axioms block_00348
theorem block_00349 : blockCheck caseLookup 22336 Case2073.rowBlock00349=true := by decide +kernel
#print axioms block_00349
theorem block_00350 : blockCheck caseLookup 22400 Case2073.rowBlock00350=true := by decide +kernel
#print axioms block_00350
theorem block_00351 : blockCheck caseLookup 22464 Case2073.rowBlock00351=true := by decide +kernel
#print axioms block_00351
theorem block_00352 : blockCheck caseLookup 22528 Case2073.rowBlock00352=true := by decide +kernel
#print axioms block_00352
theorem block_00353 : blockCheck caseLookup 22592 Case2073.rowBlock00353=true := by decide +kernel
#print axioms block_00353
theorem block_00354 : blockCheck caseLookup 22656 Case2073.rowBlock00354=true := by decide +kernel
#print axioms block_00354
theorem block_00355 : blockCheck caseLookup 22720 Case2073.rowBlock00355=true := by decide +kernel
#print axioms block_00355
theorem block_00356 : blockCheck caseLookup 22784 Case2073.rowBlock00356=true := by decide +kernel
#print axioms block_00356
theorem block_00357 : blockCheck caseLookup 22848 Case2073.rowBlock00357=true := by decide +kernel
#print axioms block_00357
theorem block_00358 : blockCheck caseLookup 22912 Case2073.rowBlock00358=true := by decide +kernel
#print axioms block_00358
theorem block_00359 : blockCheck caseLookup 22976 Case2073.rowBlock00359=true := by decide +kernel
#print axioms block_00359
theorem block_00360 : blockCheck caseLookup 23040 Case2073.rowBlock00360=true := by decide +kernel
#print axioms block_00360
theorem block_00361 : blockCheck caseLookup 23104 Case2073.rowBlock00361=true := by decide +kernel
#print axioms block_00361
theorem block_00362 : blockCheck caseLookup 23168 Case2073.rowBlock00362=true := by decide +kernel
#print axioms block_00362
theorem block_00363 : blockCheck caseLookup 23232 Case2073.rowBlock00363=true := by decide +kernel
#print axioms block_00363
theorem block_00364 : blockCheck caseLookup 23296 Case2073.rowBlock00364=true := by decide +kernel
#print axioms block_00364
theorem block_00365 : blockCheck caseLookup 23360 Case2073.rowBlock00365=true := by decide +kernel
#print axioms block_00365
theorem block_00366 : blockCheck caseLookup 23424 Case2073.rowBlock00366=true := by decide +kernel
#print axioms block_00366
theorem block_00367 : blockCheck caseLookup 23488 Case2073.rowBlock00367=true := by decide +kernel
#print axioms block_00367
theorem block_00368 : blockCheck caseLookup 23552 Case2073.rowBlock00368=true := by decide +kernel
#print axioms block_00368
theorem block_00369 : blockCheck caseLookup 23616 Case2073.rowBlock00369=true := by decide +kernel
#print axioms block_00369
theorem block_00370 : blockCheck caseLookup 23680 Case2073.rowBlock00370=true := by decide +kernel
#print axioms block_00370
theorem block_00371 : blockCheck caseLookup 23744 Case2073.rowBlock00371=true := by decide +kernel
#print axioms block_00371
theorem block_00372 : blockCheck caseLookup 23808 Case2073.rowBlock00372=true := by decide +kernel
#print axioms block_00372
theorem block_00373 : blockCheck caseLookup 23872 Case2073.rowBlock00373=true := by decide +kernel
#print axioms block_00373
theorem block_00374 : blockCheck caseLookup 23936 Case2073.rowBlock00374=true := by decide +kernel
#print axioms block_00374
theorem block_00375 : blockCheck caseLookup 24000 Case2073.rowBlock00375=true := by decide +kernel
#print axioms block_00375
theorem block_00376 : blockCheck caseLookup 24064 Case2073.rowBlock00376=true := by decide +kernel
#print axioms block_00376
theorem block_00377 : blockCheck caseLookup 24128 Case2073.rowBlock00377=true := by decide +kernel
#print axioms block_00377
theorem block_00378 : blockCheck caseLookup 24192 Case2073.rowBlock00378=true := by decide +kernel
#print axioms block_00378
theorem block_00379 : blockCheck caseLookup 24256 Case2073.rowBlock00379=true := by decide +kernel
#print axioms block_00379
theorem block_00380 : blockCheck caseLookup 24320 Case2073.rowBlock00380=true := by decide +kernel
#print axioms block_00380
theorem block_00381 : blockCheck caseLookup 24384 Case2073.rowBlock00381=true := by decide +kernel
#print axioms block_00381
theorem block_00382 : blockCheck caseLookup 24448 Case2073.rowBlock00382=true := by decide +kernel
#print axioms block_00382
theorem block_00383 : blockCheck caseLookup 24512 Case2073.rowBlock00383=true := by decide +kernel
#print axioms block_00383
theorem block_00384 : blockCheck caseLookup 24576 Case2073.rowBlock00384=true := by decide +kernel
#print axioms block_00384
theorem block_00385 : blockCheck caseLookup 24640 Case2073.rowBlock00385=true := by decide +kernel
#print axioms block_00385
theorem block_00386 : blockCheck caseLookup 24704 Case2073.rowBlock00386=true := by decide +kernel
#print axioms block_00386
theorem block_00387 : blockCheck caseLookup 24768 Case2073.rowBlock00387=true := by decide +kernel
#print axioms block_00387
theorem block_00388 : blockCheck caseLookup 24832 Case2073.rowBlock00388=true := by decide +kernel
#print axioms block_00388
theorem block_00389 : blockCheck caseLookup 24896 Case2073.rowBlock00389=true := by decide +kernel
#print axioms block_00389
theorem block_00390 : blockCheck caseLookup 24960 Case2073.rowBlock00390=true := by decide +kernel
#print axioms block_00390
theorem block_00391 : blockCheck caseLookup 25024 Case2073.rowBlock00391=true := by decide +kernel
#print axioms block_00391
theorem block_00392 : blockCheck caseLookup 25088 Case2073.rowBlock00392=true := by decide +kernel
#print axioms block_00392
theorem block_00393 : blockCheck caseLookup 25152 Case2073.rowBlock00393=true := by decide +kernel
#print axioms block_00393
theorem block_00394 : blockCheck caseLookup 25216 Case2073.rowBlock00394=true := by decide +kernel
#print axioms block_00394
theorem block_00395 : blockCheck caseLookup 25280 Case2073.rowBlock00395=true := by decide +kernel
#print axioms block_00395
theorem block_00396 : blockCheck caseLookup 25344 Case2073.rowBlock00396=true := by decide +kernel
#print axioms block_00396
theorem block_00397 : blockCheck caseLookup 25408 Case2073.rowBlock00397=true := by decide +kernel
#print axioms block_00397
theorem block_00398 : blockCheck caseLookup 25472 Case2073.rowBlock00398=true := by decide +kernel
#print axioms block_00398
theorem block_00399 : blockCheck caseLookup 25536 Case2073.rowBlock00399=true := by decide +kernel
#print axioms block_00399
theorem block_00400 : blockCheck caseLookup 25600 Case2073.rowBlock00400=true := by decide +kernel
#print axioms block_00400
theorem block_00401 : blockCheck caseLookup 25664 Case2073.rowBlock00401=true := by decide +kernel
#print axioms block_00401
theorem block_00402 : blockCheck caseLookup 25728 Case2073.rowBlock00402=true := by decide +kernel
#print axioms block_00402
theorem block_00403 : blockCheck caseLookup 25792 Case2073.rowBlock00403=true := by decide +kernel
#print axioms block_00403
theorem block_00404 : blockCheck caseLookup 25856 Case2073.rowBlock00404=true := by decide +kernel
#print axioms block_00404
theorem block_00405 : blockCheck caseLookup 25920 Case2073.rowBlock00405=true := by decide +kernel
#print axioms block_00405
theorem block_00406 : blockCheck caseLookup 25984 Case2073.rowBlock00406=true := by decide +kernel
#print axioms block_00406
theorem block_00407 : blockCheck caseLookup 26048 Case2073.rowBlock00407=true := by decide +kernel
#print axioms block_00407
theorem block_00408 : blockCheck caseLookup 26112 Case2073.rowBlock00408=true := by decide +kernel
#print axioms block_00408
theorem block_00409 : blockCheck caseLookup 26176 Case2073.rowBlock00409=true := by decide +kernel
#print axioms block_00409
theorem block_00410 : blockCheck caseLookup 26240 Case2073.rowBlock00410=true := by decide +kernel
#print axioms block_00410
theorem block_00411 : blockCheck caseLookup 26304 Case2073.rowBlock00411=true := by decide +kernel
#print axioms block_00411
theorem block_00412 : blockCheck caseLookup 26368 Case2073.rowBlock00412=true := by decide +kernel
#print axioms block_00412
theorem block_00413 : blockCheck caseLookup 26432 Case2073.rowBlock00413=true := by decide +kernel
#print axioms block_00413
theorem block_00414 : blockCheck caseLookup 26496 Case2073.rowBlock00414=true := by decide +kernel
#print axioms block_00414
theorem block_00415 : blockCheck caseLookup 26560 Case2073.rowBlock00415=true := by decide +kernel
#print axioms block_00415
theorem block_00416 : blockCheck caseLookup 26624 Case2073.rowBlock00416=true := by decide +kernel
#print axioms block_00416
theorem block_00417 : blockCheck caseLookup 26688 Case2073.rowBlock00417=true := by decide +kernel
#print axioms block_00417
theorem block_00418 : blockCheck caseLookup 26752 Case2073.rowBlock00418=true := by decide +kernel
#print axioms block_00418
theorem block_00419 : blockCheck caseLookup 26816 Case2073.rowBlock00419=true := by decide +kernel
#print axioms block_00419
theorem block_00420 : blockCheck caseLookup 26880 Case2073.rowBlock00420=true := by decide +kernel
#print axioms block_00420
theorem block_00421 : blockCheck caseLookup 26944 Case2073.rowBlock00421=true := by decide +kernel
#print axioms block_00421
theorem block_00422 : blockCheck caseLookup 27008 Case2073.rowBlock00422=true := by decide +kernel
#print axioms block_00422
theorem block_00423 : blockCheck caseLookup 27072 Case2073.rowBlock00423=true := by decide +kernel
#print axioms block_00423
theorem block_00424 : blockCheck caseLookup 27136 Case2073.rowBlock00424=true := by decide +kernel
#print axioms block_00424
theorem block_00425 : blockCheck caseLookup 27200 Case2073.rowBlock00425=true := by decide +kernel
#print axioms block_00425
theorem block_00426 : blockCheck caseLookup 27264 Case2073.rowBlock00426=true := by decide +kernel
#print axioms block_00426
theorem block_00427 : blockCheck caseLookup 27328 Case2073.rowBlock00427=true := by decide +kernel
#print axioms block_00427
theorem block_00428 : blockCheck caseLookup 27392 Case2073.rowBlock00428=true := by decide +kernel
#print axioms block_00428
theorem block_00429 : blockCheck caseLookup 27456 Case2073.rowBlock00429=true := by decide +kernel
#print axioms block_00429
theorem block_00430 : blockCheck caseLookup 27520 Case2073.rowBlock00430=true := by decide +kernel
#print axioms block_00430
theorem block_00431 : blockCheck caseLookup 27584 Case2073.rowBlock00431=true := by decide +kernel
#print axioms block_00431
theorem block_00432 : blockCheck caseLookup 27648 Case2073.rowBlock00432=true := by decide +kernel
#print axioms block_00432
theorem block_00433 : blockCheck caseLookup 27712 Case2073.rowBlock00433=true := by decide +kernel
#print axioms block_00433
theorem block_00434 : blockCheck caseLookup 27776 Case2073.rowBlock00434=true := by decide +kernel
#print axioms block_00434
theorem block_00435 : blockCheck caseLookup 27840 Case2073.rowBlock00435=true := by decide +kernel
#print axioms block_00435
theorem block_00436 : blockCheck caseLookup 27904 Case2073.rowBlock00436=true := by decide +kernel
#print axioms block_00436
theorem block_00437 : blockCheck caseLookup 27968 Case2073.rowBlock00437=true := by decide +kernel
#print axioms block_00437
theorem block_00438 : blockCheck caseLookup 28032 Case2073.rowBlock00438=true := by decide +kernel
#print axioms block_00438
theorem block_00439 : blockCheck caseLookup 28096 Case2073.rowBlock00439=true := by decide +kernel
#print axioms block_00439
theorem block_00440 : blockCheck caseLookup 28160 Case2073.rowBlock00440=true := by decide +kernel
#print axioms block_00440
theorem block_00441 : blockCheck caseLookup 28224 Case2073.rowBlock00441=true := by decide +kernel
#print axioms block_00441
theorem block_00442 : blockCheck caseLookup 28288 Case2073.rowBlock00442=true := by decide +kernel
#print axioms block_00442
theorem block_00443 : blockCheck caseLookup 28352 Case2073.rowBlock00443=true := by decide +kernel
#print axioms block_00443
theorem block_00444 : blockCheck caseLookup 28416 Case2073.rowBlock00444=true := by decide +kernel
#print axioms block_00444
theorem block_00445 : blockCheck caseLookup 28480 Case2073.rowBlock00445=true := by decide +kernel
#print axioms block_00445
theorem block_00446 : blockCheck caseLookup 28544 Case2073.rowBlock00446=true := by decide +kernel
#print axioms block_00446
theorem block_00447 : blockCheck caseLookup 28608 Case2073.rowBlock00447=true := by decide +kernel
#print axioms block_00447
theorem block_00448 : blockCheck caseLookup 28672 Case2073.rowBlock00448=true := by decide +kernel
#print axioms block_00448
theorem block_00449 : blockCheck caseLookup 28736 Case2073.rowBlock00449=true := by decide +kernel
#print axioms block_00449
theorem block_00450 : blockCheck caseLookup 28800 Case2073.rowBlock00450=true := by decide +kernel
#print axioms block_00450
theorem block_00451 : blockCheck caseLookup 28864 Case2073.rowBlock00451=true := by decide +kernel
#print axioms block_00451
theorem block_00452 : blockCheck caseLookup 28928 Case2073.rowBlock00452=true := by decide +kernel
#print axioms block_00452
theorem block_00453 : blockCheck caseLookup 28992 Case2073.rowBlock00453=true := by decide +kernel
#print axioms block_00453
theorem block_00454 : blockCheck caseLookup 29056 Case2073.rowBlock00454=true := by decide +kernel
#print axioms block_00454
theorem block_00455 : blockCheck caseLookup 29120 Case2073.rowBlock00455=true := by decide +kernel
#print axioms block_00455
theorem block_00456 : blockCheck caseLookup 29184 Case2073.rowBlock00456=true := by decide +kernel
#print axioms block_00456
theorem block_00457 : blockCheck caseLookup 29248 Case2073.rowBlock00457=true := by decide +kernel
#print axioms block_00457
theorem block_00458 : blockCheck caseLookup 29312 Case2073.rowBlock00458=true := by decide +kernel
#print axioms block_00458
theorem block_00459 : blockCheck caseLookup 29376 Case2073.rowBlock00459=true := by decide +kernel
#print axioms block_00459
theorem block_00460 : blockCheck caseLookup 29440 Case2073.rowBlock00460=true := by decide +kernel
#print axioms block_00460
theorem block_00461 : blockCheck caseLookup 29504 Case2073.rowBlock00461=true := by decide +kernel
#print axioms block_00461
theorem block_00462 : blockCheck caseLookup 29568 Case2073.rowBlock00462=true := by decide +kernel
#print axioms block_00462
theorem block_00463 : blockCheck caseLookup 29632 Case2073.rowBlock00463=true := by decide +kernel
#print axioms block_00463
theorem block_00464 : blockCheck caseLookup 29696 Case2073.rowBlock00464=true := by decide +kernel
#print axioms block_00464
theorem block_00465 : blockCheck caseLookup 29760 Case2073.rowBlock00465=true := by decide +kernel
#print axioms block_00465
theorem block_00466 : blockCheck caseLookup 29824 Case2073.rowBlock00466=true := by decide +kernel
#print axioms block_00466
theorem block_00467 : blockCheck caseLookup 29888 Case2073.rowBlock00467=true := by decide +kernel
#print axioms block_00467
theorem block_00468 : blockCheck caseLookup 29952 Case2073.rowBlock00468=true := by decide +kernel
#print axioms block_00468
theorem block_00469 : blockCheck caseLookup 30016 Case2073.rowBlock00469=true := by decide +kernel
#print axioms block_00469
theorem block_00470 : blockCheck caseLookup 30080 Case2073.rowBlock00470=true := by decide +kernel
#print axioms block_00470
theorem block_00471 : blockCheck caseLookup 30144 Case2073.rowBlock00471=true := by decide +kernel
#print axioms block_00471
theorem block_00472 : blockCheck caseLookup 30208 Case2073.rowBlock00472=true := by decide +kernel
#print axioms block_00472
theorem block_00473 : blockCheck caseLookup 30272 Case2073.rowBlock00473=true := by decide +kernel
#print axioms block_00473
theorem block_00474 : blockCheck caseLookup 30336 Case2073.rowBlock00474=true := by decide +kernel
#print axioms block_00474
theorem block_00475 : blockCheck caseLookup 30400 Case2073.rowBlock00475=true := by decide +kernel
#print axioms block_00475
theorem block_00476 : blockCheck caseLookup 30464 Case2073.rowBlock00476=true := by decide +kernel
#print axioms block_00476
theorem block_00477 : blockCheck caseLookup 30528 Case2073.rowBlock00477=true := by decide +kernel
#print axioms block_00477
theorem block_00478 : blockCheck caseLookup 30592 Case2073.rowBlock00478=true := by decide +kernel
#print axioms block_00478
theorem block_00479 : blockCheck caseLookup 30656 Case2073.rowBlock00479=true := by decide +kernel
#print axioms block_00479
theorem block_00480 : blockCheck caseLookup 30720 Case2073.rowBlock00480=true := by decide +kernel
#print axioms block_00480
theorem block_00481 : blockCheck caseLookup 30784 Case2073.rowBlock00481=true := by decide +kernel
#print axioms block_00481
theorem block_00482 : blockCheck caseLookup 30848 Case2073.rowBlock00482=true := by decide +kernel
#print axioms block_00482
theorem block_00483 : blockCheck caseLookup 30912 Case2073.rowBlock00483=true := by decide +kernel
#print axioms block_00483
theorem block_00484 : blockCheck caseLookup 30976 Case2073.rowBlock00484=true := by decide +kernel
#print axioms block_00484
theorem block_00485 : blockCheck caseLookup 31040 Case2073.rowBlock00485=true := by decide +kernel
#print axioms block_00485
theorem block_00486 : blockCheck caseLookup 31104 Case2073.rowBlock00486=true := by decide +kernel
#print axioms block_00486
theorem block_00487 : blockCheck caseLookup 31168 Case2073.rowBlock00487=true := by decide +kernel
#print axioms block_00487
theorem block_00488 : blockCheck caseLookup 31232 Case2073.rowBlock00488=true := by decide +kernel
#print axioms block_00488
theorem block_00489 : blockCheck caseLookup 31296 Case2073.rowBlock00489=true := by decide +kernel
#print axioms block_00489
theorem block_00490 : blockCheck caseLookup 31360 Case2073.rowBlock00490=true := by decide +kernel
#print axioms block_00490
theorem block_00491 : blockCheck caseLookup 31424 Case2073.rowBlock00491=true := by decide +kernel
#print axioms block_00491
theorem block_00492 : blockCheck caseLookup 31488 Case2073.rowBlock00492=true := by decide +kernel
#print axioms block_00492
theorem block_00493 : blockCheck caseLookup 31552 Case2073.rowBlock00493=true := by decide +kernel
#print axioms block_00493
theorem block_00494 : blockCheck caseLookup 31616 Case2073.rowBlock00494=true := by decide +kernel
#print axioms block_00494
theorem block_00495 : blockCheck caseLookup 31680 Case2073.rowBlock00495=true := by decide +kernel
#print axioms block_00495
theorem block_00496 : blockCheck caseLookup 31744 Case2073.rowBlock00496=true := by decide +kernel
#print axioms block_00496
theorem block_00497 : blockCheck caseLookup 31808 Case2073.rowBlock00497=true := by decide +kernel
#print axioms block_00497
theorem block_00498 : blockCheck caseLookup 31872 Case2073.rowBlock00498=true := by decide +kernel
#print axioms block_00498
theorem block_00499 : blockCheck caseLookup 31936 Case2073.rowBlock00499=true := by decide +kernel
#print axioms block_00499
theorem block_00500 : blockCheck caseLookup 32000 Case2073.rowBlock00500=true := by decide +kernel
#print axioms block_00500
theorem block_00501 : blockCheck caseLookup 32064 Case2073.rowBlock00501=true := by decide +kernel
#print axioms block_00501
theorem block_00502 : blockCheck caseLookup 32128 Case2073.rowBlock00502=true := by decide +kernel
#print axioms block_00502
theorem block_00503 : blockCheck caseLookup 32192 Case2073.rowBlock00503=true := by decide +kernel
#print axioms block_00503
theorem block_00504 : blockCheck caseLookup 32256 Case2073.rowBlock00504=true := by decide +kernel
#print axioms block_00504
theorem block_00505 : blockCheck caseLookup 32320 Case2073.rowBlock00505=true := by decide +kernel
#print axioms block_00505
theorem block_00506 : blockCheck caseLookup 32384 Case2073.rowBlock00506=true := by decide +kernel
#print axioms block_00506
theorem block_00507 : blockCheck caseLookup 32448 Case2073.rowBlock00507=true := by decide +kernel
#print axioms block_00507
theorem block_00508 : blockCheck caseLookup 32512 Case2073.rowBlock00508=true := by decide +kernel
#print axioms block_00508
theorem block_00509 : blockCheck caseLookup 32576 Case2073.rowBlock00509=true := by decide +kernel
#print axioms block_00509
theorem block_00510 : blockCheck caseLookup 32640 Case2073.rowBlock00510=true := by decide +kernel
#print axioms block_00510
theorem block_00511 : blockCheck caseLookup 32704 Case2073.rowBlock00511=true := by decide +kernel
#print axioms block_00511
theorem block_00512 : blockCheck caseLookup 32768 Case2073.rowBlock00512=true := by decide +kernel
#print axioms block_00512
theorem block_00513 : blockCheck caseLookup 32832 Case2073.rowBlock00513=true := by decide +kernel
#print axioms block_00513
theorem block_00514 : blockCheck caseLookup 32896 Case2073.rowBlock00514=true := by decide +kernel
#print axioms block_00514
theorem block_00515 : blockCheck caseLookup 32960 Case2073.rowBlock00515=true := by decide +kernel
#print axioms block_00515
theorem block_00516 : blockCheck caseLookup 33024 Case2073.rowBlock00516=true := by decide +kernel
#print axioms block_00516
theorem block_00517 : blockCheck caseLookup 33088 Case2073.rowBlock00517=true := by decide +kernel
#print axioms block_00517
theorem block_00518 : blockCheck caseLookup 33152 Case2073.rowBlock00518=true := by decide +kernel
#print axioms block_00518
theorem block_00519 : blockCheck caseLookup 33216 Case2073.rowBlock00519=true := by decide +kernel
#print axioms block_00519
theorem block_00520 : blockCheck caseLookup 33280 Case2073.rowBlock00520=true := by decide +kernel
#print axioms block_00520
theorem block_00521 : blockCheck caseLookup 33344 Case2073.rowBlock00521=true := by decide +kernel
#print axioms block_00521
theorem block_00522 : blockCheck caseLookup 33408 Case2073.rowBlock00522=true := by decide +kernel
#print axioms block_00522
theorem block_00523 : blockCheck caseLookup 33472 Case2073.rowBlock00523=true := by decide +kernel
#print axioms block_00523
theorem block_00524 : blockCheck caseLookup 33536 Case2073.rowBlock00524=true := by decide +kernel
#print axioms block_00524
theorem block_00525 : blockCheck caseLookup 33600 Case2073.rowBlock00525=true := by decide +kernel
#print axioms block_00525
theorem block_00526 : blockCheck caseLookup 33664 Case2073.rowBlock00526=true := by decide +kernel
#print axioms block_00526
theorem block_00527 : blockCheck caseLookup 33728 Case2073.rowBlock00527=true := by decide +kernel
#print axioms block_00527
theorem block_00528 : blockCheck caseLookup 33792 Case2073.rowBlock00528=true := by decide +kernel
#print axioms block_00528
theorem block_00529 : blockCheck caseLookup 33856 Case2073.rowBlock00529=true := by decide +kernel
#print axioms block_00529
theorem block_00530 : blockCheck caseLookup 33920 Case2073.rowBlock00530=true := by decide +kernel
#print axioms block_00530
theorem block_00531 : blockCheck caseLookup 33984 Case2073.rowBlock00531=true := by decide +kernel
#print axioms block_00531
theorem block_00532 : blockCheck caseLookup 34048 Case2073.rowBlock00532=true := by decide +kernel
#print axioms block_00532
theorem block_00533 : blockCheck caseLookup 34112 Case2073.rowBlock00533=true := by decide +kernel
#print axioms block_00533
theorem block_00534 : blockCheck caseLookup 34176 Case2073.rowBlock00534=true := by decide +kernel
#print axioms block_00534
theorem block_00535 : blockCheck caseLookup 34240 Case2073.rowBlock00535=true := by decide +kernel
#print axioms block_00535
theorem block_00536 : blockCheck caseLookup 34304 Case2073.rowBlock00536=true := by decide +kernel
#print axioms block_00536
theorem block_00537 : blockCheck caseLookup 34368 Case2073.rowBlock00537=true := by decide +kernel
#print axioms block_00537
theorem block_00538 : blockCheck caseLookup 34432 Case2073.rowBlock00538=true := by decide +kernel
#print axioms block_00538
theorem block_00539 : blockCheck caseLookup 34496 Case2073.rowBlock00539=true := by decide +kernel
#print axioms block_00539
theorem block_00540 : blockCheck caseLookup 34560 Case2073.rowBlock00540=true := by decide +kernel
#print axioms block_00540
theorem block_00541 : blockCheck caseLookup 34624 Case2073.rowBlock00541=true := by decide +kernel
#print axioms block_00541
theorem block_00542 : blockCheck caseLookup 34688 Case2073.rowBlock00542=true := by decide +kernel
#print axioms block_00542
theorem block_00543 : blockCheck caseLookup 34752 Case2073.rowBlock00543=true := by decide +kernel
#print axioms block_00543
theorem block_00544 : blockCheck caseLookup 34816 Case2073.rowBlock00544=true := by decide +kernel
#print axioms block_00544
theorem block_00545 : blockCheck caseLookup 34880 Case2073.rowBlock00545=true := by decide +kernel
#print axioms block_00545
theorem block_00546 : blockCheck caseLookup 34944 Case2073.rowBlock00546=true := by decide +kernel
#print axioms block_00546
theorem block_00547 : blockCheck caseLookup 35008 Case2073.rowBlock00547=true := by decide +kernel
#print axioms block_00547
theorem block_00548 : blockCheck caseLookup 35072 Case2073.rowBlock00548=true := by decide +kernel
#print axioms block_00548
theorem block_00549 : blockCheck caseLookup 35136 Case2073.rowBlock00549=true := by decide +kernel
#print axioms block_00549
theorem block_00550 : blockCheck caseLookup 35200 Case2073.rowBlock00550=true := by decide +kernel
#print axioms block_00550
theorem block_00551 : blockCheck caseLookup 35264 Case2073.rowBlock00551=true := by decide +kernel
#print axioms block_00551
theorem block_00552 : blockCheck caseLookup 35328 Case2073.rowBlock00552=true := by decide +kernel
#print axioms block_00552
theorem block_00553 : blockCheck caseLookup 35392 Case2073.rowBlock00553=true := by decide +kernel
#print axioms block_00553
theorem block_00554 : blockCheck caseLookup 35456 Case2073.rowBlock00554=true := by decide +kernel
#print axioms block_00554
theorem block_00555 : blockCheck caseLookup 35520 Case2073.rowBlock00555=true := by decide +kernel
#print axioms block_00555
theorem block_00556 : blockCheck caseLookup 35584 Case2073.rowBlock00556=true := by decide +kernel
#print axioms block_00556
theorem block_00557 : blockCheck caseLookup 35648 Case2073.rowBlock00557=true := by decide +kernel
#print axioms block_00557
theorem block_00558 : blockCheck caseLookup 35712 Case2073.rowBlock00558=true := by decide +kernel
#print axioms block_00558
theorem block_00559 : blockCheck caseLookup 35776 Case2073.rowBlock00559=true := by decide +kernel
#print axioms block_00559
theorem block_00560 : blockCheck caseLookup 35840 Case2073.rowBlock00560=true := by decide +kernel
#print axioms block_00560
theorem block_00561 : blockCheck caseLookup 35904 Case2073.rowBlock00561=true := by decide +kernel
#print axioms block_00561
theorem block_00562 : blockCheck caseLookup 35968 Case2073.rowBlock00562=true := by decide +kernel
#print axioms block_00562
theorem block_00563 : blockCheck caseLookup 36032 Case2073.rowBlock00563=true := by decide +kernel
#print axioms block_00563
theorem block_00564 : blockCheck caseLookup 36096 Case2073.rowBlock00564=true := by decide +kernel
#print axioms block_00564
theorem block_00565 : blockCheck caseLookup 36160 Case2073.rowBlock00565=true := by decide +kernel
#print axioms block_00565
theorem block_00566 : blockCheck caseLookup 36224 Case2073.rowBlock00566=true := by decide +kernel
#print axioms block_00566
theorem block_00567 : blockCheck caseLookup 36288 Case2073.rowBlock00567=true := by decide +kernel
#print axioms block_00567
theorem block_00568 : blockCheck caseLookup 36352 Case2073.rowBlock00568=true := by decide +kernel
#print axioms block_00568
theorem block_00569 : blockCheck caseLookup 36416 Case2073.rowBlock00569=true := by decide +kernel
#print axioms block_00569
theorem block_00570 : blockCheck caseLookup 36480 Case2073.rowBlock00570=true := by decide +kernel
#print axioms block_00570
theorem block_00571 : blockCheck caseLookup 36544 Case2073.rowBlock00571=true := by decide +kernel
#print axioms block_00571
theorem block_00572 : blockCheck caseLookup 36608 Case2073.rowBlock00572=true := by decide +kernel
#print axioms block_00572
theorem block_00573 : blockCheck caseLookup 36672 Case2073.rowBlock00573=true := by decide +kernel
#print axioms block_00573
theorem block_00574 : blockCheck caseLookup 36736 Case2073.rowBlock00574=true := by decide +kernel
#print axioms block_00574
theorem block_00575 : blockCheck caseLookup 36800 Case2073.rowBlock00575=true := by decide +kernel
#print axioms block_00575
theorem block_00576 : blockCheck caseLookup 36864 Case2073.rowBlock00576=true := by decide +kernel
#print axioms block_00576
theorem block_00577 : blockCheck caseLookup 36928 Case2073.rowBlock00577=true := by decide +kernel
#print axioms block_00577
theorem block_00578 : blockCheck caseLookup 36992 Case2073.rowBlock00578=true := by decide +kernel
#print axioms block_00578
theorem block_00579 : blockCheck caseLookup 37056 Case2073.rowBlock00579=true := by decide +kernel
#print axioms block_00579
theorem block_00580 : blockCheck caseLookup 37120 Case2073.rowBlock00580=true := by decide +kernel
#print axioms block_00580
theorem block_00581 : blockCheck caseLookup 37184 Case2073.rowBlock00581=true := by decide +kernel
#print axioms block_00581
theorem block_00582 : blockCheck caseLookup 37248 Case2073.rowBlock00582=true := by decide +kernel
#print axioms block_00582
theorem block_00583 : blockCheck caseLookup 37312 Case2073.rowBlock00583=true := by decide +kernel
#print axioms block_00583
theorem block_00584 : blockCheck caseLookup 37376 Case2073.rowBlock00584=true := by decide +kernel
#print axioms block_00584
theorem block_00585 : blockCheck caseLookup 37440 Case2073.rowBlock00585=true := by decide +kernel
#print axioms block_00585
theorem block_00586 : blockCheck caseLookup 37504 Case2073.rowBlock00586=true := by decide +kernel
#print axioms block_00586
theorem block_00587 : blockCheck caseLookup 37568 Case2073.rowBlock00587=true := by decide +kernel
#print axioms block_00587
theorem block_00588 : blockCheck caseLookup 37632 Case2073.rowBlock00588=true := by decide +kernel
#print axioms block_00588
theorem block_00589 : blockCheck caseLookup 37696 Case2073.rowBlock00589=true := by decide +kernel
#print axioms block_00589
theorem block_00590 : blockCheck caseLookup 37760 Case2073.rowBlock00590=true := by decide +kernel
#print axioms block_00590
theorem block_00591 : blockCheck caseLookup 37824 Case2073.rowBlock00591=true := by decide +kernel
#print axioms block_00591
theorem block_00592 : blockCheck caseLookup 37888 Case2073.rowBlock00592=true := by decide +kernel
#print axioms block_00592
theorem block_00593 : blockCheck caseLookup 37952 Case2073.rowBlock00593=true := by decide +kernel
#print axioms block_00593
theorem block_00594 : blockCheck caseLookup 38016 Case2073.rowBlock00594=true := by decide +kernel
#print axioms block_00594
theorem block_00595 : blockCheck caseLookup 38080 Case2073.rowBlock00595=true := by decide +kernel
#print axioms block_00595
theorem block_00596 : blockCheck caseLookup 38144 Case2073.rowBlock00596=true := by decide +kernel
#print axioms block_00596
theorem block_00597 : blockCheck caseLookup 38208 Case2073.rowBlock00597=true := by decide +kernel
#print axioms block_00597
theorem block_00598 : blockCheck caseLookup 38272 Case2073.rowBlock00598=true := by decide +kernel
#print axioms block_00598
theorem block_00599 : blockCheck caseLookup 38336 Case2073.rowBlock00599=true := by decide +kernel
#print axioms block_00599
theorem block_00600 : blockCheck caseLookup 38400 Case2073.rowBlock00600=true := by decide +kernel
#print axioms block_00600
theorem block_00601 : blockCheck caseLookup 38464 Case2073.rowBlock00601=true := by decide +kernel
#print axioms block_00601
theorem block_00602 : blockCheck caseLookup 38528 Case2073.rowBlock00602=true := by decide +kernel
#print axioms block_00602
theorem block_00603 : blockCheck caseLookup 38592 Case2073.rowBlock00603=true := by decide +kernel
#print axioms block_00603
theorem block_00604 : blockCheck caseLookup 38656 Case2073.rowBlock00604=true := by decide +kernel
#print axioms block_00604
theorem block_00605 : blockCheck caseLookup 38720 Case2073.rowBlock00605=true := by decide +kernel
#print axioms block_00605
theorem block_00606 : blockCheck caseLookup 38784 Case2073.rowBlock00606=true := by decide +kernel
#print axioms block_00606
theorem block_00607 : blockCheck caseLookup 38848 Case2073.rowBlock00607=true := by decide +kernel
#print axioms block_00607
theorem block_00608 : blockCheck caseLookup 38912 Case2073.rowBlock00608=true := by decide +kernel
#print axioms block_00608
theorem block_00609 : blockCheck caseLookup 38976 Case2073.rowBlock00609=true := by decide +kernel
#print axioms block_00609
theorem block_00610 : blockCheck caseLookup 39040 Case2073.rowBlock00610=true := by decide +kernel
#print axioms block_00610
theorem block_00611 : blockCheck caseLookup 39104 Case2073.rowBlock00611=true := by decide +kernel
#print axioms block_00611
theorem block_00612 : blockCheck caseLookup 39168 Case2073.rowBlock00612=true := by decide +kernel
#print axioms block_00612
theorem block_00613 : blockCheck caseLookup 39232 Case2073.rowBlock00613=true := by decide +kernel
#print axioms block_00613
theorem block_00614 : blockCheck caseLookup 39296 Case2073.rowBlock00614=true := by decide +kernel
#print axioms block_00614
theorem block_00615 : blockCheck caseLookup 39360 Case2073.rowBlock00615=true := by decide +kernel
#print axioms block_00615
theorem block_00616 : blockCheck caseLookup 39424 Case2073.rowBlock00616=true := by decide +kernel
#print axioms block_00616
theorem block_00617 : blockCheck caseLookup 39488 Case2073.rowBlock00617=true := by decide +kernel
#print axioms block_00617
theorem block_00618 : blockCheck caseLookup 39552 Case2073.rowBlock00618=true := by decide +kernel
#print axioms block_00618
theorem block_00619 : blockCheck caseLookup 39616 Case2073.rowBlock00619=true := by decide +kernel
#print axioms block_00619
theorem block_00620 : blockCheck caseLookup 39680 Case2073.rowBlock00620=true := by decide +kernel
#print axioms block_00620
theorem block_00621 : blockCheck caseLookup 39744 Case2073.rowBlock00621=true := by decide +kernel
#print axioms block_00621
theorem block_00622 : blockCheck caseLookup 39808 Case2073.rowBlock00622=true := by decide +kernel
#print axioms block_00622
theorem block_00623 : blockCheck caseLookup 39872 Case2073.rowBlock00623=true := by decide +kernel
#print axioms block_00623
theorem block_00624 : blockCheck caseLookup 39936 Case2073.rowBlock00624=true := by decide +kernel
#print axioms block_00624
theorem block_00625 : blockCheck caseLookup 40000 Case2073.rowBlock00625=true := by decide +kernel
#print axioms block_00625
theorem block_00626 : blockCheck caseLookup 40064 Case2073.rowBlock00626=true := by decide +kernel
#print axioms block_00626
theorem block_00627 : blockCheck caseLookup 40128 Case2073.rowBlock00627=true := by decide +kernel
#print axioms block_00627
theorem block_00628 : blockCheck caseLookup 40192 Case2073.rowBlock00628=true := by decide +kernel
#print axioms block_00628
theorem block_00629 : blockCheck caseLookup 40256 Case2073.rowBlock00629=true := by decide +kernel
#print axioms block_00629
theorem block_00630 : blockCheck caseLookup 40320 Case2073.rowBlock00630=true := by decide +kernel
#print axioms block_00630
theorem block_00631 : blockCheck caseLookup 40384 Case2073.rowBlock00631=true := by decide +kernel
#print axioms block_00631
theorem block_00632 : blockCheck caseLookup 40448 Case2073.rowBlock00632=true := by decide +kernel
#print axioms block_00632
theorem block_00633 : blockCheck caseLookup 40512 Case2073.rowBlock00633=true := by decide +kernel
#print axioms block_00633
theorem block_00634 : blockCheck caseLookup 40576 Case2073.rowBlock00634=true := by decide +kernel
#print axioms block_00634
theorem block_00635 : blockCheck caseLookup 40640 Case2073.rowBlock00635=true := by decide +kernel
#print axioms block_00635
theorem block_00636 : blockCheck caseLookup 40704 Case2073.rowBlock00636=true := by decide +kernel
#print axioms block_00636
theorem block_00637 : blockCheck caseLookup 40768 Case2073.rowBlock00637=true := by decide +kernel
#print axioms block_00637
theorem block_00638 : blockCheck caseLookup 40832 Case2073.rowBlock00638=true := by decide +kernel
#print axioms block_00638
theorem block_00639 : blockCheck caseLookup 40896 Case2073.rowBlock00639=true := by decide +kernel
#print axioms block_00639
theorem block_00640 : blockCheck caseLookup 40960 Case2073.rowBlock00640=true := by decide +kernel
#print axioms block_00640
theorem block_00641 : blockCheck caseLookup 41024 Case2073.rowBlock00641=true := by decide +kernel
#print axioms block_00641
theorem block_00642 : blockCheck caseLookup 41088 Case2073.rowBlock00642=true := by decide +kernel
#print axioms block_00642
theorem block_00643 : blockCheck caseLookup 41152 Case2073.rowBlock00643=true := by decide +kernel
#print axioms block_00643
theorem block_00644 : blockCheck caseLookup 41216 Case2073.rowBlock00644=true := by decide +kernel
#print axioms block_00644
theorem block_00645 : blockCheck caseLookup 41280 Case2073.rowBlock00645=true := by decide +kernel
#print axioms block_00645
theorem block_00646 : blockCheck caseLookup 41344 Case2073.rowBlock00646=true := by decide +kernel
#print axioms block_00646
theorem block_00647 : blockCheck caseLookup 41408 Case2073.rowBlock00647=true := by decide +kernel
#print axioms block_00647
theorem block_00648 : blockCheck caseLookup 41472 Case2073.rowBlock00648=true := by decide +kernel
#print axioms block_00648
theorem block_00649 : blockCheck caseLookup 41536 Case2073.rowBlock00649=true := by decide +kernel
#print axioms block_00649
theorem block_00650 : blockCheck caseLookup 41600 Case2073.rowBlock00650=true := by decide +kernel
#print axioms block_00650
theorem block_00651 : blockCheck caseLookup 41664 Case2073.rowBlock00651=true := by decide +kernel
#print axioms block_00651
theorem block_00652 : blockCheck caseLookup 41728 Case2073.rowBlock00652=true := by decide +kernel
#print axioms block_00652
theorem block_00653 : blockCheck caseLookup 41792 Case2073.rowBlock00653=true := by decide +kernel
#print axioms block_00653
theorem block_00654 : blockCheck caseLookup 41856 Case2073.rowBlock00654=true := by decide +kernel
#print axioms block_00654
theorem block_00655 : blockCheck caseLookup 41920 Case2073.rowBlock00655=true := by decide +kernel
#print axioms block_00655
theorem block_00656 : blockCheck caseLookup 41984 Case2073.rowBlock00656=true := by decide +kernel
#print axioms block_00656
theorem block_00657 : blockCheck caseLookup 42048 Case2073.rowBlock00657=true := by decide +kernel
#print axioms block_00657
theorem block_00658 : blockCheck caseLookup 42112 Case2073.rowBlock00658=true := by decide +kernel
#print axioms block_00658
theorem block_00659 : blockCheck caseLookup 42176 Case2073.rowBlock00659=true := by decide +kernel
#print axioms block_00659
theorem block_00660 : blockCheck caseLookup 42240 Case2073.rowBlock00660=true := by decide +kernel
#print axioms block_00660
theorem block_00661 : blockCheck caseLookup 42304 Case2073.rowBlock00661=true := by decide +kernel
#print axioms block_00661
theorem block_00662 : blockCheck caseLookup 42368 Case2073.rowBlock00662=true := by decide +kernel
#print axioms block_00662
theorem block_00663 : blockCheck caseLookup 42432 Case2073.rowBlock00663=true := by decide +kernel
#print axioms block_00663
theorem block_00664 : blockCheck caseLookup 42496 Case2073.rowBlock00664=true := by decide +kernel
#print axioms block_00664
theorem block_00665 : blockCheck caseLookup 42560 Case2073.rowBlock00665=true := by decide +kernel
#print axioms block_00665
theorem block_00666 : blockCheck caseLookup 42624 Case2073.rowBlock00666=true := by decide +kernel
#print axioms block_00666
theorem block_00667 : blockCheck caseLookup 42688 Case2073.rowBlock00667=true := by decide +kernel
#print axioms block_00667
theorem block_00668 : blockCheck caseLookup 42752 Case2073.rowBlock00668=true := by decide +kernel
#print axioms block_00668
theorem block_00669 : blockCheck caseLookup 42816 Case2073.rowBlock00669=true := by decide +kernel
#print axioms block_00669
theorem block_00670 : blockCheck caseLookup 42880 Case2073.rowBlock00670=true := by decide +kernel
#print axioms block_00670
theorem block_00671 : blockCheck caseLookup 42944 Case2073.rowBlock00671=true := by decide +kernel
#print axioms block_00671
theorem block_00672 : blockCheck caseLookup 43008 Case2073.rowBlock00672=true := by decide +kernel
#print axioms block_00672
theorem block_00673 : blockCheck caseLookup 43072 Case2073.rowBlock00673=true := by decide +kernel
#print axioms block_00673
theorem block_00674 : blockCheck caseLookup 43136 Case2073.rowBlock00674=true := by decide +kernel
#print axioms block_00674
theorem block_00675 : blockCheck caseLookup 43200 Case2073.rowBlock00675=true := by decide +kernel
#print axioms block_00675
theorem block_00676 : blockCheck caseLookup 43264 Case2073.rowBlock00676=true := by decide +kernel
#print axioms block_00676
theorem block_00677 : blockCheck caseLookup 43328 Case2073.rowBlock00677=true := by decide +kernel
#print axioms block_00677
theorem block_00678 : blockCheck caseLookup 43392 Case2073.rowBlock00678=true := by decide +kernel
#print axioms block_00678
theorem block_00679 : blockCheck caseLookup 43456 Case2073.rowBlock00679=true := by decide +kernel
#print axioms block_00679
theorem block_00680 : blockCheck caseLookup 43520 Case2073.rowBlock00680=true := by decide +kernel
#print axioms block_00680
theorem block_00681 : blockCheck caseLookup 43584 Case2073.rowBlock00681=true := by decide +kernel
#print axioms block_00681
theorem block_00682 : blockCheck caseLookup 43648 Case2073.rowBlock00682=true := by decide +kernel
#print axioms block_00682
theorem block_00683 : blockCheck caseLookup 43712 Case2073.rowBlock00683=true := by decide +kernel
#print axioms block_00683
theorem block_00684 : blockCheck caseLookup 43776 Case2073.rowBlock00684=true := by decide +kernel
#print axioms block_00684
theorem block_00685 : blockCheck caseLookup 43840 Case2073.rowBlock00685=true := by decide +kernel
#print axioms block_00685
theorem block_00686 : blockCheck caseLookup 43904 Case2073.rowBlock00686=true := by decide +kernel
#print axioms block_00686
theorem block_00687 : blockCheck caseLookup 43968 Case2073.rowBlock00687=true := by decide +kernel
#print axioms block_00687
theorem block_00688 : blockCheck caseLookup 44032 Case2073.rowBlock00688=true := by decide +kernel
#print axioms block_00688
theorem block_00689 : blockCheck caseLookup 44096 Case2073.rowBlock00689=true := by decide +kernel
#print axioms block_00689
theorem block_00690 : blockCheck caseLookup 44160 Case2073.rowBlock00690=true := by decide +kernel
#print axioms block_00690
theorem block_00691 : blockCheck caseLookup 44224 Case2073.rowBlock00691=true := by decide +kernel
#print axioms block_00691
theorem block_00692 : blockCheck caseLookup 44288 Case2073.rowBlock00692=true := by decide +kernel
#print axioms block_00692
theorem block_00693 : blockCheck caseLookup 44352 Case2073.rowBlock00693=true := by decide +kernel
#print axioms block_00693
theorem block_00694 : blockCheck caseLookup 44416 Case2073.rowBlock00694=true := by decide +kernel
#print axioms block_00694
theorem block_00695 : blockCheck caseLookup 44480 Case2073.rowBlock00695=true := by decide +kernel
#print axioms block_00695
theorem block_00696 : blockCheck caseLookup 44544 Case2073.rowBlock00696=true := by decide +kernel
#print axioms block_00696
theorem block_00697 : blockCheck caseLookup 44608 Case2073.rowBlock00697=true := by decide +kernel
#print axioms block_00697
theorem block_00698 : blockCheck caseLookup 44672 Case2073.rowBlock00698=true := by decide +kernel
#print axioms block_00698
theorem block_00699 : blockCheck caseLookup 44736 Case2073.rowBlock00699=true := by decide +kernel
#print axioms block_00699
theorem block_00700 : blockCheck caseLookup 44800 Case2073.rowBlock00700=true := by decide +kernel
#print axioms block_00700
theorem block_00701 : blockCheck caseLookup 44864 Case2073.rowBlock00701=true := by decide +kernel
#print axioms block_00701
theorem block_00702 : blockCheck caseLookup 44928 Case2073.rowBlock00702=true := by decide +kernel
#print axioms block_00702
theorem block_00703 : blockCheck caseLookup 44992 Case2073.rowBlock00703=true := by decide +kernel
#print axioms block_00703
theorem block_00704 : blockCheck caseLookup 45056 Case2073.rowBlock00704=true := by decide +kernel
#print axioms block_00704
theorem block_00705 : blockCheck caseLookup 45120 Case2073.rowBlock00705=true := by decide +kernel
#print axioms block_00705
theorem block_00706 : blockCheck caseLookup 45184 Case2073.rowBlock00706=true := by decide +kernel
#print axioms block_00706
theorem block_00707 : blockCheck caseLookup 45248 Case2073.rowBlock00707=true := by decide +kernel
#print axioms block_00707
theorem block_00708 : blockCheck caseLookup 45312 Case2073.rowBlock00708=true := by decide +kernel
#print axioms block_00708
theorem block_00709 : blockCheck caseLookup 45376 Case2073.rowBlock00709=true := by decide +kernel
#print axioms block_00709
theorem block_00710 : blockCheck caseLookup 45440 Case2073.rowBlock00710=true := by decide +kernel
#print axioms block_00710
theorem block_00711 : blockCheck caseLookup 45504 Case2073.rowBlock00711=true := by decide +kernel
#print axioms block_00711
theorem block_00712 : blockCheck caseLookup 45568 Case2073.rowBlock00712=true := by decide +kernel
#print axioms block_00712
theorem block_00713 : blockCheck caseLookup 45632 Case2073.rowBlock00713=true := by decide +kernel
#print axioms block_00713
theorem block_00714 : blockCheck caseLookup 45696 Case2073.rowBlock00714=true := by decide +kernel
#print axioms block_00714
theorem block_00715 : blockCheck caseLookup 45760 Case2073.rowBlock00715=true := by decide +kernel
#print axioms block_00715
theorem block_00716 : blockCheck caseLookup 45824 Case2073.rowBlock00716=true := by decide +kernel
#print axioms block_00716
theorem block_00717 : blockCheck caseLookup 45888 Case2073.rowBlock00717=true := by decide +kernel
#print axioms block_00717
theorem block_00718 : blockCheck caseLookup 45952 Case2073.rowBlock00718=true := by decide +kernel
#print axioms block_00718
theorem block_00719 : blockCheck caseLookup 46016 Case2073.rowBlock00719=true := by decide +kernel
#print axioms block_00719
theorem block_00720 : blockCheck caseLookup 46080 Case2073.rowBlock00720=true := by decide +kernel
#print axioms block_00720
theorem block_00721 : blockCheck caseLookup 46144 Case2073.rowBlock00721=true := by decide +kernel
#print axioms block_00721
theorem block_00722 : blockCheck caseLookup 46208 Case2073.rowBlock00722=true := by decide +kernel
#print axioms block_00722
theorem block_00723 : blockCheck caseLookup 46272 Case2073.rowBlock00723=true := by decide +kernel
#print axioms block_00723
theorem block_00724 : blockCheck caseLookup 46336 Case2073.rowBlock00724=true := by decide +kernel
#print axioms block_00724
theorem block_00725 : blockCheck caseLookup 46400 Case2073.rowBlock00725=true := by decide +kernel
#print axioms block_00725
theorem block_00726 : blockCheck caseLookup 46464 Case2073.rowBlock00726=true := by decide +kernel
#print axioms block_00726
theorem block_00727 : blockCheck caseLookup 46528 Case2073.rowBlock00727=true := by decide +kernel
#print axioms block_00727
theorem block_00728 : blockCheck caseLookup 46592 Case2073.rowBlock00728=true := by decide +kernel
#print axioms block_00728
theorem block_00729 : blockCheck caseLookup 46656 Case2073.rowBlock00729=true := by decide +kernel
#print axioms block_00729
theorem block_00730 : blockCheck caseLookup 46720 Case2073.rowBlock00730=true := by decide +kernel
#print axioms block_00730
theorem block_00731 : blockCheck caseLookup 46784 Case2073.rowBlock00731=true := by decide +kernel
#print axioms block_00731
theorem block_00732 : blockCheck caseLookup 46848 Case2073.rowBlock00732=true := by decide +kernel
#print axioms block_00732
theorem block_00733 : blockCheck caseLookup 46912 Case2073.rowBlock00733=true := by decide +kernel
#print axioms block_00733
theorem block_00734 : blockCheck caseLookup 46976 Case2073.rowBlock00734=true := by decide +kernel
#print axioms block_00734
theorem block_00735 : blockCheck caseLookup 47040 Case2073.rowBlock00735=true := by decide +kernel
#print axioms block_00735
theorem block_00736 : blockCheck caseLookup 47104 Case2073.rowBlock00736=true := by decide +kernel
#print axioms block_00736
theorem block_00737 : blockCheck caseLookup 47168 Case2073.rowBlock00737=true := by decide +kernel
#print axioms block_00737
theorem block_00738 : blockCheck caseLookup 47232 Case2073.rowBlock00738=true := by decide +kernel
#print axioms block_00738
theorem block_00739 : blockCheck caseLookup 47296 Case2073.rowBlock00739=true := by decide +kernel
#print axioms block_00739
theorem block_00740 : blockCheck caseLookup 47360 Case2073.rowBlock00740=true := by decide +kernel
#print axioms block_00740
theorem block_00741 : blockCheck caseLookup 47424 Case2073.rowBlock00741=true := by decide +kernel
#print axioms block_00741
theorem block_00742 : blockCheck caseLookup 47488 Case2073.rowBlock00742=true := by decide +kernel
#print axioms block_00742
theorem block_00743 : blockCheck caseLookup 47552 Case2073.rowBlock00743=true := by decide +kernel
#print axioms block_00743
theorem block_00744 : blockCheck caseLookup 47616 Case2073.rowBlock00744=true := by decide +kernel
#print axioms block_00744
theorem block_00745 : blockCheck caseLookup 47680 Case2073.rowBlock00745=true := by decide +kernel
#print axioms block_00745
theorem block_00746 : blockCheck caseLookup 47744 Case2073.rowBlock00746=true := by decide +kernel
#print axioms block_00746
theorem block_00747 : blockCheck caseLookup 47808 Case2073.rowBlock00747=true := by decide +kernel
#print axioms block_00747
theorem block_00748 : blockCheck caseLookup 47872 Case2073.rowBlock00748=true := by decide +kernel
#print axioms block_00748
theorem block_00749 : blockCheck caseLookup 47936 Case2073.rowBlock00749=true := by decide +kernel
#print axioms block_00749
theorem block_00750 : blockCheck caseLookup 48000 Case2073.rowBlock00750=true := by decide +kernel
#print axioms block_00750
theorem block_00751 : blockCheck caseLookup 48064 Case2073.rowBlock00751=true := by decide +kernel
#print axioms block_00751
theorem block_00752 : blockCheck caseLookup 48128 Case2073.rowBlock00752=true := by decide +kernel
#print axioms block_00752
theorem block_00753 : blockCheck caseLookup 48192 Case2073.rowBlock00753=true := by decide +kernel
#print axioms block_00753
theorem block_00754 : blockCheck caseLookup 48256 Case2073.rowBlock00754=true := by decide +kernel
#print axioms block_00754
theorem block_00755 : blockCheck caseLookup 48320 Case2073.rowBlock00755=true := by decide +kernel
#print axioms block_00755
theorem block_00756 : blockCheck caseLookup 48384 Case2073.rowBlock00756=true := by decide +kernel
#print axioms block_00756
theorem block_00757 : blockCheck caseLookup 48448 Case2073.rowBlock00757=true := by decide +kernel
#print axioms block_00757
theorem block_00758 : blockCheck caseLookup 48512 Case2073.rowBlock00758=true := by decide +kernel
#print axioms block_00758
theorem block_00759 : blockCheck caseLookup 48576 Case2073.rowBlock00759=true := by decide +kernel
#print axioms block_00759
theorem block_00760 : blockCheck caseLookup 48640 Case2073.rowBlock00760=true := by decide +kernel
#print axioms block_00760
theorem block_00761 : blockCheck caseLookup 48704 Case2073.rowBlock00761=true := by decide +kernel
#print axioms block_00761
theorem block_00762 : blockCheck caseLookup 48768 Case2073.rowBlock00762=true := by decide +kernel
#print axioms block_00762
theorem block_00763 : blockCheck caseLookup 48832 Case2073.rowBlock00763=true := by decide +kernel
#print axioms block_00763
theorem block_00764 : blockCheck caseLookup 48896 Case2073.rowBlock00764=true := by decide +kernel
#print axioms block_00764
theorem block_00765 : blockCheck caseLookup 48960 Case2073.rowBlock00765=true := by decide +kernel
#print axioms block_00765
theorem block_00766 : blockCheck caseLookup 49024 Case2073.rowBlock00766=true := by decide +kernel
#print axioms block_00766
theorem block_00767 : blockCheck caseLookup 49088 Case2073.rowBlock00767=true := by decide +kernel
#print axioms block_00767
theorem block_00768 : blockCheck caseLookup 49152 Case2073.rowBlock00768=true := by decide +kernel
#print axioms block_00768
theorem block_00769 : blockCheck caseLookup 49216 Case2073.rowBlock00769=true := by decide +kernel
#print axioms block_00769
theorem block_00770 : blockCheck caseLookup 49280 Case2073.rowBlock00770=true := by decide +kernel
#print axioms block_00770
theorem block_00771 : blockCheck caseLookup 49344 Case2073.rowBlock00771=true := by decide +kernel
#print axioms block_00771
theorem block_00772 : blockCheck caseLookup 49408 Case2073.rowBlock00772=true := by decide +kernel
#print axioms block_00772
theorem block_00773 : blockCheck caseLookup 49472 Case2073.rowBlock00773=true := by decide +kernel
#print axioms block_00773
theorem block_00774 : blockCheck caseLookup 49536 Case2073.rowBlock00774=true := by decide +kernel
#print axioms block_00774
theorem block_00775 : blockCheck caseLookup 49600 Case2073.rowBlock00775=true := by decide +kernel
#print axioms block_00775
theorem block_00776 : blockCheck caseLookup 49664 Case2073.rowBlock00776=true := by decide +kernel
#print axioms block_00776
theorem block_00777 : blockCheck caseLookup 49728 Case2073.rowBlock00777=true := by decide +kernel
#print axioms block_00777
theorem block_00778 : blockCheck caseLookup 49792 Case2073.rowBlock00778=true := by decide +kernel
#print axioms block_00778
theorem block_00779 : blockCheck caseLookup 49856 Case2073.rowBlock00779=true := by decide +kernel
#print axioms block_00779
theorem block_00780 : blockCheck caseLookup 49920 Case2073.rowBlock00780=true := by decide +kernel
#print axioms block_00780
theorem block_00781 : blockCheck caseLookup 49984 Case2073.rowBlock00781=true := by decide +kernel
#print axioms block_00781
theorem block_00782 : blockCheck caseLookup 50048 Case2073.rowBlock00782=true := by decide +kernel
#print axioms block_00782
theorem block_00783 : blockCheck caseLookup 50112 Case2073.rowBlock00783=true := by decide +kernel
#print axioms block_00783
theorem block_00784 : blockCheck caseLookup 50176 Case2073.rowBlock00784=true := by decide +kernel
#print axioms block_00784
theorem block_00785 : blockCheck caseLookup 50240 Case2073.rowBlock00785=true := by decide +kernel
#print axioms block_00785
theorem block_00786 : blockCheck caseLookup 50304 Case2073.rowBlock00786=true := by decide +kernel
#print axioms block_00786
theorem block_00787 : blockCheck caseLookup 50368 Case2073.rowBlock00787=true := by decide +kernel
#print axioms block_00787
theorem block_00788 : blockCheck caseLookup 50432 Case2073.rowBlock00788=true := by decide +kernel
#print axioms block_00788
theorem block_00789 : blockCheck caseLookup 50496 Case2073.rowBlock00789=true := by decide +kernel
#print axioms block_00789
theorem block_00790 : blockCheck caseLookup 50560 Case2073.rowBlock00790=true := by decide +kernel
#print axioms block_00790
theorem block_00791 : blockCheck caseLookup 50624 Case2073.rowBlock00791=true := by decide +kernel
#print axioms block_00791
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2073.rowBlock b)=true := by
  change b<792 at hb
  by_cases h396 : b<396
  ·
    by_cases h198 : b<198
    ·
      by_cases h99 : b<99
      ·
        by_cases h49 : b<49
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
                    change blockCheck caseLookup (64*0) Case2073.rowBlock00000=true
                    exact block_00000
                  ·
                    by_cases h2 : b<2
                    ·
                      have he : b=1 := by omega
                      subst b
                      change blockCheck caseLookup (64*1) Case2073.rowBlock00001=true
                      exact block_00001
                    ·
                      have he : b=2 := by omega
                      subst b
                      change blockCheck caseLookup (64*2) Case2073.rowBlock00002=true
                      exact block_00002
                ·
                  by_cases h4 : b<4
                  ·
                    have he : b=3 := by omega
                    subst b
                    change blockCheck caseLookup (64*3) Case2073.rowBlock00003=true
                    exact block_00003
                  ·
                    by_cases h5 : b<5
                    ·
                      have he : b=4 := by omega
                      subst b
                      change blockCheck caseLookup (64*4) Case2073.rowBlock00004=true
                      exact block_00004
                    ·
                      have he : b=5 := by omega
                      subst b
                      change blockCheck caseLookup (64*5) Case2073.rowBlock00005=true
                      exact block_00005
              ·
                by_cases h9 : b<9
                ·
                  by_cases h7 : b<7
                  ·
                    have he : b=6 := by omega
                    subst b
                    change blockCheck caseLookup (64*6) Case2073.rowBlock00006=true
                    exact block_00006
                  ·
                    by_cases h8 : b<8
                    ·
                      have he : b=7 := by omega
                      subst b
                      change blockCheck caseLookup (64*7) Case2073.rowBlock00007=true
                      exact block_00007
                    ·
                      have he : b=8 := by omega
                      subst b
                      change blockCheck caseLookup (64*8) Case2073.rowBlock00008=true
                      exact block_00008
                ·
                  by_cases h10 : b<10
                  ·
                    have he : b=9 := by omega
                    subst b
                    change blockCheck caseLookup (64*9) Case2073.rowBlock00009=true
                    exact block_00009
                  ·
                    by_cases h11 : b<11
                    ·
                      have he : b=10 := by omega
                      subst b
                      change blockCheck caseLookup (64*10) Case2073.rowBlock00010=true
                      exact block_00010
                    ·
                      have he : b=11 := by omega
                      subst b
                      change blockCheck caseLookup (64*11) Case2073.rowBlock00011=true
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
                    change blockCheck caseLookup (64*12) Case2073.rowBlock00012=true
                    exact block_00012
                  ·
                    by_cases h14 : b<14
                    ·
                      have he : b=13 := by omega
                      subst b
                      change blockCheck caseLookup (64*13) Case2073.rowBlock00013=true
                      exact block_00013
                    ·
                      have he : b=14 := by omega
                      subst b
                      change blockCheck caseLookup (64*14) Case2073.rowBlock00014=true
                      exact block_00014
                ·
                  by_cases h16 : b<16
                  ·
                    have he : b=15 := by omega
                    subst b
                    change blockCheck caseLookup (64*15) Case2073.rowBlock00015=true
                    exact block_00015
                  ·
                    by_cases h17 : b<17
                    ·
                      have he : b=16 := by omega
                      subst b
                      change blockCheck caseLookup (64*16) Case2073.rowBlock00016=true
                      exact block_00016
                    ·
                      have he : b=17 := by omega
                      subst b
                      change blockCheck caseLookup (64*17) Case2073.rowBlock00017=true
                      exact block_00017
              ·
                by_cases h21 : b<21
                ·
                  by_cases h19 : b<19
                  ·
                    have he : b=18 := by omega
                    subst b
                    change blockCheck caseLookup (64*18) Case2073.rowBlock00018=true
                    exact block_00018
                  ·
                    by_cases h20 : b<20
                    ·
                      have he : b=19 := by omega
                      subst b
                      change blockCheck caseLookup (64*19) Case2073.rowBlock00019=true
                      exact block_00019
                    ·
                      have he : b=20 := by omega
                      subst b
                      change blockCheck caseLookup (64*20) Case2073.rowBlock00020=true
                      exact block_00020
                ·
                  by_cases h22 : b<22
                  ·
                    have he : b=21 := by omega
                    subst b
                    change blockCheck caseLookup (64*21) Case2073.rowBlock00021=true
                    exact block_00021
                  ·
                    by_cases h23 : b<23
                    ·
                      have he : b=22 := by omega
                      subst b
                      change blockCheck caseLookup (64*22) Case2073.rowBlock00022=true
                      exact block_00022
                    ·
                      have he : b=23 := by omega
                      subst b
                      change blockCheck caseLookup (64*23) Case2073.rowBlock00023=true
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
                    change blockCheck caseLookup (64*24) Case2073.rowBlock00024=true
                    exact block_00024
                  ·
                    by_cases h26 : b<26
                    ·
                      have he : b=25 := by omega
                      subst b
                      change blockCheck caseLookup (64*25) Case2073.rowBlock00025=true
                      exact block_00025
                    ·
                      have he : b=26 := by omega
                      subst b
                      change blockCheck caseLookup (64*26) Case2073.rowBlock00026=true
                      exact block_00026
                ·
                  by_cases h28 : b<28
                  ·
                    have he : b=27 := by omega
                    subst b
                    change blockCheck caseLookup (64*27) Case2073.rowBlock00027=true
                    exact block_00027
                  ·
                    by_cases h29 : b<29
                    ·
                      have he : b=28 := by omega
                      subst b
                      change blockCheck caseLookup (64*28) Case2073.rowBlock00028=true
                      exact block_00028
                    ·
                      have he : b=29 := by omega
                      subst b
                      change blockCheck caseLookup (64*29) Case2073.rowBlock00029=true
                      exact block_00029
              ·
                by_cases h33 : b<33
                ·
                  by_cases h31 : b<31
                  ·
                    have he : b=30 := by omega
                    subst b
                    change blockCheck caseLookup (64*30) Case2073.rowBlock00030=true
                    exact block_00030
                  ·
                    by_cases h32 : b<32
                    ·
                      have he : b=31 := by omega
                      subst b
                      change blockCheck caseLookup (64*31) Case2073.rowBlock00031=true
                      exact block_00031
                    ·
                      have he : b=32 := by omega
                      subst b
                      change blockCheck caseLookup (64*32) Case2073.rowBlock00032=true
                      exact block_00032
                ·
                  by_cases h34 : b<34
                  ·
                    have he : b=33 := by omega
                    subst b
                    change blockCheck caseLookup (64*33) Case2073.rowBlock00033=true
                    exact block_00033
                  ·
                    by_cases h35 : b<35
                    ·
                      have he : b=34 := by omega
                      subst b
                      change blockCheck caseLookup (64*34) Case2073.rowBlock00034=true
                      exact block_00034
                    ·
                      have he : b=35 := by omega
                      subst b
                      change blockCheck caseLookup (64*35) Case2073.rowBlock00035=true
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
                    change blockCheck caseLookup (64*36) Case2073.rowBlock00036=true
                    exact block_00036
                  ·
                    by_cases h38 : b<38
                    ·
                      have he : b=37 := by omega
                      subst b
                      change blockCheck caseLookup (64*37) Case2073.rowBlock00037=true
                      exact block_00037
                    ·
                      have he : b=38 := by omega
                      subst b
                      change blockCheck caseLookup (64*38) Case2073.rowBlock00038=true
                      exact block_00038
                ·
                  by_cases h40 : b<40
                  ·
                    have he : b=39 := by omega
                    subst b
                    change blockCheck caseLookup (64*39) Case2073.rowBlock00039=true
                    exact block_00039
                  ·
                    by_cases h41 : b<41
                    ·
                      have he : b=40 := by omega
                      subst b
                      change blockCheck caseLookup (64*40) Case2073.rowBlock00040=true
                      exact block_00040
                    ·
                      have he : b=41 := by omega
                      subst b
                      change blockCheck caseLookup (64*41) Case2073.rowBlock00041=true
                      exact block_00041
              ·
                by_cases h45 : b<45
                ·
                  by_cases h43 : b<43
                  ·
                    have he : b=42 := by omega
                    subst b
                    change blockCheck caseLookup (64*42) Case2073.rowBlock00042=true
                    exact block_00042
                  ·
                    by_cases h44 : b<44
                    ·
                      have he : b=43 := by omega
                      subst b
                      change blockCheck caseLookup (64*43) Case2073.rowBlock00043=true
                      exact block_00043
                    ·
                      have he : b=44 := by omega
                      subst b
                      change blockCheck caseLookup (64*44) Case2073.rowBlock00044=true
                      exact block_00044
                ·
                  by_cases h47 : b<47
                  ·
                    by_cases h46 : b<46
                    ·
                      have he : b=45 := by omega
                      subst b
                      change blockCheck caseLookup (64*45) Case2073.rowBlock00045=true
                      exact block_00045
                    ·
                      have he : b=46 := by omega
                      subst b
                      change blockCheck caseLookup (64*46) Case2073.rowBlock00046=true
                      exact block_00046
                  ·
                    by_cases h48 : b<48
                    ·
                      have he : b=47 := by omega
                      subst b
                      change blockCheck caseLookup (64*47) Case2073.rowBlock00047=true
                      exact block_00047
                    ·
                      have he : b=48 := by omega
                      subst b
                      change blockCheck caseLookup (64*48) Case2073.rowBlock00048=true
                      exact block_00048
        ·
          by_cases h74 : b<74
          ·
            by_cases h61 : b<61
            ·
              by_cases h55 : b<55
              ·
                by_cases h52 : b<52
                ·
                  by_cases h50 : b<50
                  ·
                    have he : b=49 := by omega
                    subst b
                    change blockCheck caseLookup (64*49) Case2073.rowBlock00049=true
                    exact block_00049
                  ·
                    by_cases h51 : b<51
                    ·
                      have he : b=50 := by omega
                      subst b
                      change blockCheck caseLookup (64*50) Case2073.rowBlock00050=true
                      exact block_00050
                    ·
                      have he : b=51 := by omega
                      subst b
                      change blockCheck caseLookup (64*51) Case2073.rowBlock00051=true
                      exact block_00051
                ·
                  by_cases h53 : b<53
                  ·
                    have he : b=52 := by omega
                    subst b
                    change blockCheck caseLookup (64*52) Case2073.rowBlock00052=true
                    exact block_00052
                  ·
                    by_cases h54 : b<54
                    ·
                      have he : b=53 := by omega
                      subst b
                      change blockCheck caseLookup (64*53) Case2073.rowBlock00053=true
                      exact block_00053
                    ·
                      have he : b=54 := by omega
                      subst b
                      change blockCheck caseLookup (64*54) Case2073.rowBlock00054=true
                      exact block_00054
              ·
                by_cases h58 : b<58
                ·
                  by_cases h56 : b<56
                  ·
                    have he : b=55 := by omega
                    subst b
                    change blockCheck caseLookup (64*55) Case2073.rowBlock00055=true
                    exact block_00055
                  ·
                    by_cases h57 : b<57
                    ·
                      have he : b=56 := by omega
                      subst b
                      change blockCheck caseLookup (64*56) Case2073.rowBlock00056=true
                      exact block_00056
                    ·
                      have he : b=57 := by omega
                      subst b
                      change blockCheck caseLookup (64*57) Case2073.rowBlock00057=true
                      exact block_00057
                ·
                  by_cases h59 : b<59
                  ·
                    have he : b=58 := by omega
                    subst b
                    change blockCheck caseLookup (64*58) Case2073.rowBlock00058=true
                    exact block_00058
                  ·
                    by_cases h60 : b<60
                    ·
                      have he : b=59 := by omega
                      subst b
                      change blockCheck caseLookup (64*59) Case2073.rowBlock00059=true
                      exact block_00059
                    ·
                      have he : b=60 := by omega
                      subst b
                      change blockCheck caseLookup (64*60) Case2073.rowBlock00060=true
                      exact block_00060
            ·
              by_cases h67 : b<67
              ·
                by_cases h64 : b<64
                ·
                  by_cases h62 : b<62
                  ·
                    have he : b=61 := by omega
                    subst b
                    change blockCheck caseLookup (64*61) Case2073.rowBlock00061=true
                    exact block_00061
                  ·
                    by_cases h63 : b<63
                    ·
                      have he : b=62 := by omega
                      subst b
                      change blockCheck caseLookup (64*62) Case2073.rowBlock00062=true
                      exact block_00062
                    ·
                      have he : b=63 := by omega
                      subst b
                      change blockCheck caseLookup (64*63) Case2073.rowBlock00063=true
                      exact block_00063
                ·
                  by_cases h65 : b<65
                  ·
                    have he : b=64 := by omega
                    subst b
                    change blockCheck caseLookup (64*64) Case2073.rowBlock00064=true
                    exact block_00064
                  ·
                    by_cases h66 : b<66
                    ·
                      have he : b=65 := by omega
                      subst b
                      change blockCheck caseLookup (64*65) Case2073.rowBlock00065=true
                      exact block_00065
                    ·
                      have he : b=66 := by omega
                      subst b
                      change blockCheck caseLookup (64*66) Case2073.rowBlock00066=true
                      exact block_00066
              ·
                by_cases h70 : b<70
                ·
                  by_cases h68 : b<68
                  ·
                    have he : b=67 := by omega
                    subst b
                    change blockCheck caseLookup (64*67) Case2073.rowBlock00067=true
                    exact block_00067
                  ·
                    by_cases h69 : b<69
                    ·
                      have he : b=68 := by omega
                      subst b
                      change blockCheck caseLookup (64*68) Case2073.rowBlock00068=true
                      exact block_00068
                    ·
                      have he : b=69 := by omega
                      subst b
                      change blockCheck caseLookup (64*69) Case2073.rowBlock00069=true
                      exact block_00069
                ·
                  by_cases h72 : b<72
                  ·
                    by_cases h71 : b<71
                    ·
                      have he : b=70 := by omega
                      subst b
                      change blockCheck caseLookup (64*70) Case2073.rowBlock00070=true
                      exact block_00070
                    ·
                      have he : b=71 := by omega
                      subst b
                      change blockCheck caseLookup (64*71) Case2073.rowBlock00071=true
                      exact block_00071
                  ·
                    by_cases h73 : b<73
                    ·
                      have he : b=72 := by omega
                      subst b
                      change blockCheck caseLookup (64*72) Case2073.rowBlock00072=true
                      exact block_00072
                    ·
                      have he : b=73 := by omega
                      subst b
                      change blockCheck caseLookup (64*73) Case2073.rowBlock00073=true
                      exact block_00073
          ·
            by_cases h86 : b<86
            ·
              by_cases h80 : b<80
              ·
                by_cases h77 : b<77
                ·
                  by_cases h75 : b<75
                  ·
                    have he : b=74 := by omega
                    subst b
                    change blockCheck caseLookup (64*74) Case2073.rowBlock00074=true
                    exact block_00074
                  ·
                    by_cases h76 : b<76
                    ·
                      have he : b=75 := by omega
                      subst b
                      change blockCheck caseLookup (64*75) Case2073.rowBlock00075=true
                      exact block_00075
                    ·
                      have he : b=76 := by omega
                      subst b
                      change blockCheck caseLookup (64*76) Case2073.rowBlock00076=true
                      exact block_00076
                ·
                  by_cases h78 : b<78
                  ·
                    have he : b=77 := by omega
                    subst b
                    change blockCheck caseLookup (64*77) Case2073.rowBlock00077=true
                    exact block_00077
                  ·
                    by_cases h79 : b<79
                    ·
                      have he : b=78 := by omega
                      subst b
                      change blockCheck caseLookup (64*78) Case2073.rowBlock00078=true
                      exact block_00078
                    ·
                      have he : b=79 := by omega
                      subst b
                      change blockCheck caseLookup (64*79) Case2073.rowBlock00079=true
                      exact block_00079
              ·
                by_cases h83 : b<83
                ·
                  by_cases h81 : b<81
                  ·
                    have he : b=80 := by omega
                    subst b
                    change blockCheck caseLookup (64*80) Case2073.rowBlock00080=true
                    exact block_00080
                  ·
                    by_cases h82 : b<82
                    ·
                      have he : b=81 := by omega
                      subst b
                      change blockCheck caseLookup (64*81) Case2073.rowBlock00081=true
                      exact block_00081
                    ·
                      have he : b=82 := by omega
                      subst b
                      change blockCheck caseLookup (64*82) Case2073.rowBlock00082=true
                      exact block_00082
                ·
                  by_cases h84 : b<84
                  ·
                    have he : b=83 := by omega
                    subst b
                    change blockCheck caseLookup (64*83) Case2073.rowBlock00083=true
                    exact block_00083
                  ·
                    by_cases h85 : b<85
                    ·
                      have he : b=84 := by omega
                      subst b
                      change blockCheck caseLookup (64*84) Case2073.rowBlock00084=true
                      exact block_00084
                    ·
                      have he : b=85 := by omega
                      subst b
                      change blockCheck caseLookup (64*85) Case2073.rowBlock00085=true
                      exact block_00085
            ·
              by_cases h92 : b<92
              ·
                by_cases h89 : b<89
                ·
                  by_cases h87 : b<87
                  ·
                    have he : b=86 := by omega
                    subst b
                    change blockCheck caseLookup (64*86) Case2073.rowBlock00086=true
                    exact block_00086
                  ·
                    by_cases h88 : b<88
                    ·
                      have he : b=87 := by omega
                      subst b
                      change blockCheck caseLookup (64*87) Case2073.rowBlock00087=true
                      exact block_00087
                    ·
                      have he : b=88 := by omega
                      subst b
                      change blockCheck caseLookup (64*88) Case2073.rowBlock00088=true
                      exact block_00088
                ·
                  by_cases h90 : b<90
                  ·
                    have he : b=89 := by omega
                    subst b
                    change blockCheck caseLookup (64*89) Case2073.rowBlock00089=true
                    exact block_00089
                  ·
                    by_cases h91 : b<91
                    ·
                      have he : b=90 := by omega
                      subst b
                      change blockCheck caseLookup (64*90) Case2073.rowBlock00090=true
                      exact block_00090
                    ·
                      have he : b=91 := by omega
                      subst b
                      change blockCheck caseLookup (64*91) Case2073.rowBlock00091=true
                      exact block_00091
              ·
                by_cases h95 : b<95
                ·
                  by_cases h93 : b<93
                  ·
                    have he : b=92 := by omega
                    subst b
                    change blockCheck caseLookup (64*92) Case2073.rowBlock00092=true
                    exact block_00092
                  ·
                    by_cases h94 : b<94
                    ·
                      have he : b=93 := by omega
                      subst b
                      change blockCheck caseLookup (64*93) Case2073.rowBlock00093=true
                      exact block_00093
                    ·
                      have he : b=94 := by omega
                      subst b
                      change blockCheck caseLookup (64*94) Case2073.rowBlock00094=true
                      exact block_00094
                ·
                  by_cases h97 : b<97
                  ·
                    by_cases h96 : b<96
                    ·
                      have he : b=95 := by omega
                      subst b
                      change blockCheck caseLookup (64*95) Case2073.rowBlock00095=true
                      exact block_00095
                    ·
                      have he : b=96 := by omega
                      subst b
                      change blockCheck caseLookup (64*96) Case2073.rowBlock00096=true
                      exact block_00096
                  ·
                    by_cases h98 : b<98
                    ·
                      have he : b=97 := by omega
                      subst b
                      change blockCheck caseLookup (64*97) Case2073.rowBlock00097=true
                      exact block_00097
                    ·
                      have he : b=98 := by omega
                      subst b
                      change blockCheck caseLookup (64*98) Case2073.rowBlock00098=true
                      exact block_00098
      ·
        by_cases h148 : b<148
        ·
          by_cases h123 : b<123
          ·
            by_cases h111 : b<111
            ·
              by_cases h105 : b<105
              ·
                by_cases h102 : b<102
                ·
                  by_cases h100 : b<100
                  ·
                    have he : b=99 := by omega
                    subst b
                    change blockCheck caseLookup (64*99) Case2073.rowBlock00099=true
                    exact block_00099
                  ·
                    by_cases h101 : b<101
                    ·
                      have he : b=100 := by omega
                      subst b
                      change blockCheck caseLookup (64*100) Case2073.rowBlock00100=true
                      exact block_00100
                    ·
                      have he : b=101 := by omega
                      subst b
                      change blockCheck caseLookup (64*101) Case2073.rowBlock00101=true
                      exact block_00101
                ·
                  by_cases h103 : b<103
                  ·
                    have he : b=102 := by omega
                    subst b
                    change blockCheck caseLookup (64*102) Case2073.rowBlock00102=true
                    exact block_00102
                  ·
                    by_cases h104 : b<104
                    ·
                      have he : b=103 := by omega
                      subst b
                      change blockCheck caseLookup (64*103) Case2073.rowBlock00103=true
                      exact block_00103
                    ·
                      have he : b=104 := by omega
                      subst b
                      change blockCheck caseLookup (64*104) Case2073.rowBlock00104=true
                      exact block_00104
              ·
                by_cases h108 : b<108
                ·
                  by_cases h106 : b<106
                  ·
                    have he : b=105 := by omega
                    subst b
                    change blockCheck caseLookup (64*105) Case2073.rowBlock00105=true
                    exact block_00105
                  ·
                    by_cases h107 : b<107
                    ·
                      have he : b=106 := by omega
                      subst b
                      change blockCheck caseLookup (64*106) Case2073.rowBlock00106=true
                      exact block_00106
                    ·
                      have he : b=107 := by omega
                      subst b
                      change blockCheck caseLookup (64*107) Case2073.rowBlock00107=true
                      exact block_00107
                ·
                  by_cases h109 : b<109
                  ·
                    have he : b=108 := by omega
                    subst b
                    change blockCheck caseLookup (64*108) Case2073.rowBlock00108=true
                    exact block_00108
                  ·
                    by_cases h110 : b<110
                    ·
                      have he : b=109 := by omega
                      subst b
                      change blockCheck caseLookup (64*109) Case2073.rowBlock00109=true
                      exact block_00109
                    ·
                      have he : b=110 := by omega
                      subst b
                      change blockCheck caseLookup (64*110) Case2073.rowBlock00110=true
                      exact block_00110
            ·
              by_cases h117 : b<117
              ·
                by_cases h114 : b<114
                ·
                  by_cases h112 : b<112
                  ·
                    have he : b=111 := by omega
                    subst b
                    change blockCheck caseLookup (64*111) Case2073.rowBlock00111=true
                    exact block_00111
                  ·
                    by_cases h113 : b<113
                    ·
                      have he : b=112 := by omega
                      subst b
                      change blockCheck caseLookup (64*112) Case2073.rowBlock00112=true
                      exact block_00112
                    ·
                      have he : b=113 := by omega
                      subst b
                      change blockCheck caseLookup (64*113) Case2073.rowBlock00113=true
                      exact block_00113
                ·
                  by_cases h115 : b<115
                  ·
                    have he : b=114 := by omega
                    subst b
                    change blockCheck caseLookup (64*114) Case2073.rowBlock00114=true
                    exact block_00114
                  ·
                    by_cases h116 : b<116
                    ·
                      have he : b=115 := by omega
                      subst b
                      change blockCheck caseLookup (64*115) Case2073.rowBlock00115=true
                      exact block_00115
                    ·
                      have he : b=116 := by omega
                      subst b
                      change blockCheck caseLookup (64*116) Case2073.rowBlock00116=true
                      exact block_00116
              ·
                by_cases h120 : b<120
                ·
                  by_cases h118 : b<118
                  ·
                    have he : b=117 := by omega
                    subst b
                    change blockCheck caseLookup (64*117) Case2073.rowBlock00117=true
                    exact block_00117
                  ·
                    by_cases h119 : b<119
                    ·
                      have he : b=118 := by omega
                      subst b
                      change blockCheck caseLookup (64*118) Case2073.rowBlock00118=true
                      exact block_00118
                    ·
                      have he : b=119 := by omega
                      subst b
                      change blockCheck caseLookup (64*119) Case2073.rowBlock00119=true
                      exact block_00119
                ·
                  by_cases h121 : b<121
                  ·
                    have he : b=120 := by omega
                    subst b
                    change blockCheck caseLookup (64*120) Case2073.rowBlock00120=true
                    exact block_00120
                  ·
                    by_cases h122 : b<122
                    ·
                      have he : b=121 := by omega
                      subst b
                      change blockCheck caseLookup (64*121) Case2073.rowBlock00121=true
                      exact block_00121
                    ·
                      have he : b=122 := by omega
                      subst b
                      change blockCheck caseLookup (64*122) Case2073.rowBlock00122=true
                      exact block_00122
          ·
            by_cases h135 : b<135
            ·
              by_cases h129 : b<129
              ·
                by_cases h126 : b<126
                ·
                  by_cases h124 : b<124
                  ·
                    have he : b=123 := by omega
                    subst b
                    change blockCheck caseLookup (64*123) Case2073.rowBlock00123=true
                    exact block_00123
                  ·
                    by_cases h125 : b<125
                    ·
                      have he : b=124 := by omega
                      subst b
                      change blockCheck caseLookup (64*124) Case2073.rowBlock00124=true
                      exact block_00124
                    ·
                      have he : b=125 := by omega
                      subst b
                      change blockCheck caseLookup (64*125) Case2073.rowBlock00125=true
                      exact block_00125
                ·
                  by_cases h127 : b<127
                  ·
                    have he : b=126 := by omega
                    subst b
                    change blockCheck caseLookup (64*126) Case2073.rowBlock00126=true
                    exact block_00126
                  ·
                    by_cases h128 : b<128
                    ·
                      have he : b=127 := by omega
                      subst b
                      change blockCheck caseLookup (64*127) Case2073.rowBlock00127=true
                      exact block_00127
                    ·
                      have he : b=128 := by omega
                      subst b
                      change blockCheck caseLookup (64*128) Case2073.rowBlock00128=true
                      exact block_00128
              ·
                by_cases h132 : b<132
                ·
                  by_cases h130 : b<130
                  ·
                    have he : b=129 := by omega
                    subst b
                    change blockCheck caseLookup (64*129) Case2073.rowBlock00129=true
                    exact block_00129
                  ·
                    by_cases h131 : b<131
                    ·
                      have he : b=130 := by omega
                      subst b
                      change blockCheck caseLookup (64*130) Case2073.rowBlock00130=true
                      exact block_00130
                    ·
                      have he : b=131 := by omega
                      subst b
                      change blockCheck caseLookup (64*131) Case2073.rowBlock00131=true
                      exact block_00131
                ·
                  by_cases h133 : b<133
                  ·
                    have he : b=132 := by omega
                    subst b
                    change blockCheck caseLookup (64*132) Case2073.rowBlock00132=true
                    exact block_00132
                  ·
                    by_cases h134 : b<134
                    ·
                      have he : b=133 := by omega
                      subst b
                      change blockCheck caseLookup (64*133) Case2073.rowBlock00133=true
                      exact block_00133
                    ·
                      have he : b=134 := by omega
                      subst b
                      change blockCheck caseLookup (64*134) Case2073.rowBlock00134=true
                      exact block_00134
            ·
              by_cases h141 : b<141
              ·
                by_cases h138 : b<138
                ·
                  by_cases h136 : b<136
                  ·
                    have he : b=135 := by omega
                    subst b
                    change blockCheck caseLookup (64*135) Case2073.rowBlock00135=true
                    exact block_00135
                  ·
                    by_cases h137 : b<137
                    ·
                      have he : b=136 := by omega
                      subst b
                      change blockCheck caseLookup (64*136) Case2073.rowBlock00136=true
                      exact block_00136
                    ·
                      have he : b=137 := by omega
                      subst b
                      change blockCheck caseLookup (64*137) Case2073.rowBlock00137=true
                      exact block_00137
                ·
                  by_cases h139 : b<139
                  ·
                    have he : b=138 := by omega
                    subst b
                    change blockCheck caseLookup (64*138) Case2073.rowBlock00138=true
                    exact block_00138
                  ·
                    by_cases h140 : b<140
                    ·
                      have he : b=139 := by omega
                      subst b
                      change blockCheck caseLookup (64*139) Case2073.rowBlock00139=true
                      exact block_00139
                    ·
                      have he : b=140 := by omega
                      subst b
                      change blockCheck caseLookup (64*140) Case2073.rowBlock00140=true
                      exact block_00140
              ·
                by_cases h144 : b<144
                ·
                  by_cases h142 : b<142
                  ·
                    have he : b=141 := by omega
                    subst b
                    change blockCheck caseLookup (64*141) Case2073.rowBlock00141=true
                    exact block_00141
                  ·
                    by_cases h143 : b<143
                    ·
                      have he : b=142 := by omega
                      subst b
                      change blockCheck caseLookup (64*142) Case2073.rowBlock00142=true
                      exact block_00142
                    ·
                      have he : b=143 := by omega
                      subst b
                      change blockCheck caseLookup (64*143) Case2073.rowBlock00143=true
                      exact block_00143
                ·
                  by_cases h146 : b<146
                  ·
                    by_cases h145 : b<145
                    ·
                      have he : b=144 := by omega
                      subst b
                      change blockCheck caseLookup (64*144) Case2073.rowBlock00144=true
                      exact block_00144
                    ·
                      have he : b=145 := by omega
                      subst b
                      change blockCheck caseLookup (64*145) Case2073.rowBlock00145=true
                      exact block_00145
                  ·
                    by_cases h147 : b<147
                    ·
                      have he : b=146 := by omega
                      subst b
                      change blockCheck caseLookup (64*146) Case2073.rowBlock00146=true
                      exact block_00146
                    ·
                      have he : b=147 := by omega
                      subst b
                      change blockCheck caseLookup (64*147) Case2073.rowBlock00147=true
                      exact block_00147
        ·
          by_cases h173 : b<173
          ·
            by_cases h160 : b<160
            ·
              by_cases h154 : b<154
              ·
                by_cases h151 : b<151
                ·
                  by_cases h149 : b<149
                  ·
                    have he : b=148 := by omega
                    subst b
                    change blockCheck caseLookup (64*148) Case2073.rowBlock00148=true
                    exact block_00148
                  ·
                    by_cases h150 : b<150
                    ·
                      have he : b=149 := by omega
                      subst b
                      change blockCheck caseLookup (64*149) Case2073.rowBlock00149=true
                      exact block_00149
                    ·
                      have he : b=150 := by omega
                      subst b
                      change blockCheck caseLookup (64*150) Case2073.rowBlock00150=true
                      exact block_00150
                ·
                  by_cases h152 : b<152
                  ·
                    have he : b=151 := by omega
                    subst b
                    change blockCheck caseLookup (64*151) Case2073.rowBlock00151=true
                    exact block_00151
                  ·
                    by_cases h153 : b<153
                    ·
                      have he : b=152 := by omega
                      subst b
                      change blockCheck caseLookup (64*152) Case2073.rowBlock00152=true
                      exact block_00152
                    ·
                      have he : b=153 := by omega
                      subst b
                      change blockCheck caseLookup (64*153) Case2073.rowBlock00153=true
                      exact block_00153
              ·
                by_cases h157 : b<157
                ·
                  by_cases h155 : b<155
                  ·
                    have he : b=154 := by omega
                    subst b
                    change blockCheck caseLookup (64*154) Case2073.rowBlock00154=true
                    exact block_00154
                  ·
                    by_cases h156 : b<156
                    ·
                      have he : b=155 := by omega
                      subst b
                      change blockCheck caseLookup (64*155) Case2073.rowBlock00155=true
                      exact block_00155
                    ·
                      have he : b=156 := by omega
                      subst b
                      change blockCheck caseLookup (64*156) Case2073.rowBlock00156=true
                      exact block_00156
                ·
                  by_cases h158 : b<158
                  ·
                    have he : b=157 := by omega
                    subst b
                    change blockCheck caseLookup (64*157) Case2073.rowBlock00157=true
                    exact block_00157
                  ·
                    by_cases h159 : b<159
                    ·
                      have he : b=158 := by omega
                      subst b
                      change blockCheck caseLookup (64*158) Case2073.rowBlock00158=true
                      exact block_00158
                    ·
                      have he : b=159 := by omega
                      subst b
                      change blockCheck caseLookup (64*159) Case2073.rowBlock00159=true
                      exact block_00159
            ·
              by_cases h166 : b<166
              ·
                by_cases h163 : b<163
                ·
                  by_cases h161 : b<161
                  ·
                    have he : b=160 := by omega
                    subst b
                    change blockCheck caseLookup (64*160) Case2073.rowBlock00160=true
                    exact block_00160
                  ·
                    by_cases h162 : b<162
                    ·
                      have he : b=161 := by omega
                      subst b
                      change blockCheck caseLookup (64*161) Case2073.rowBlock00161=true
                      exact block_00161
                    ·
                      have he : b=162 := by omega
                      subst b
                      change blockCheck caseLookup (64*162) Case2073.rowBlock00162=true
                      exact block_00162
                ·
                  by_cases h164 : b<164
                  ·
                    have he : b=163 := by omega
                    subst b
                    change blockCheck caseLookup (64*163) Case2073.rowBlock00163=true
                    exact block_00163
                  ·
                    by_cases h165 : b<165
                    ·
                      have he : b=164 := by omega
                      subst b
                      change blockCheck caseLookup (64*164) Case2073.rowBlock00164=true
                      exact block_00164
                    ·
                      have he : b=165 := by omega
                      subst b
                      change blockCheck caseLookup (64*165) Case2073.rowBlock00165=true
                      exact block_00165
              ·
                by_cases h169 : b<169
                ·
                  by_cases h167 : b<167
                  ·
                    have he : b=166 := by omega
                    subst b
                    change blockCheck caseLookup (64*166) Case2073.rowBlock00166=true
                    exact block_00166
                  ·
                    by_cases h168 : b<168
                    ·
                      have he : b=167 := by omega
                      subst b
                      change blockCheck caseLookup (64*167) Case2073.rowBlock00167=true
                      exact block_00167
                    ·
                      have he : b=168 := by omega
                      subst b
                      change blockCheck caseLookup (64*168) Case2073.rowBlock00168=true
                      exact block_00168
                ·
                  by_cases h171 : b<171
                  ·
                    by_cases h170 : b<170
                    ·
                      have he : b=169 := by omega
                      subst b
                      change blockCheck caseLookup (64*169) Case2073.rowBlock00169=true
                      exact block_00169
                    ·
                      have he : b=170 := by omega
                      subst b
                      change blockCheck caseLookup (64*170) Case2073.rowBlock00170=true
                      exact block_00170
                  ·
                    by_cases h172 : b<172
                    ·
                      have he : b=171 := by omega
                      subst b
                      change blockCheck caseLookup (64*171) Case2073.rowBlock00171=true
                      exact block_00171
                    ·
                      have he : b=172 := by omega
                      subst b
                      change blockCheck caseLookup (64*172) Case2073.rowBlock00172=true
                      exact block_00172
          ·
            by_cases h185 : b<185
            ·
              by_cases h179 : b<179
              ·
                by_cases h176 : b<176
                ·
                  by_cases h174 : b<174
                  ·
                    have he : b=173 := by omega
                    subst b
                    change blockCheck caseLookup (64*173) Case2073.rowBlock00173=true
                    exact block_00173
                  ·
                    by_cases h175 : b<175
                    ·
                      have he : b=174 := by omega
                      subst b
                      change blockCheck caseLookup (64*174) Case2073.rowBlock00174=true
                      exact block_00174
                    ·
                      have he : b=175 := by omega
                      subst b
                      change blockCheck caseLookup (64*175) Case2073.rowBlock00175=true
                      exact block_00175
                ·
                  by_cases h177 : b<177
                  ·
                    have he : b=176 := by omega
                    subst b
                    change blockCheck caseLookup (64*176) Case2073.rowBlock00176=true
                    exact block_00176
                  ·
                    by_cases h178 : b<178
                    ·
                      have he : b=177 := by omega
                      subst b
                      change blockCheck caseLookup (64*177) Case2073.rowBlock00177=true
                      exact block_00177
                    ·
                      have he : b=178 := by omega
                      subst b
                      change blockCheck caseLookup (64*178) Case2073.rowBlock00178=true
                      exact block_00178
              ·
                by_cases h182 : b<182
                ·
                  by_cases h180 : b<180
                  ·
                    have he : b=179 := by omega
                    subst b
                    change blockCheck caseLookup (64*179) Case2073.rowBlock00179=true
                    exact block_00179
                  ·
                    by_cases h181 : b<181
                    ·
                      have he : b=180 := by omega
                      subst b
                      change blockCheck caseLookup (64*180) Case2073.rowBlock00180=true
                      exact block_00180
                    ·
                      have he : b=181 := by omega
                      subst b
                      change blockCheck caseLookup (64*181) Case2073.rowBlock00181=true
                      exact block_00181
                ·
                  by_cases h183 : b<183
                  ·
                    have he : b=182 := by omega
                    subst b
                    change blockCheck caseLookup (64*182) Case2073.rowBlock00182=true
                    exact block_00182
                  ·
                    by_cases h184 : b<184
                    ·
                      have he : b=183 := by omega
                      subst b
                      change blockCheck caseLookup (64*183) Case2073.rowBlock00183=true
                      exact block_00183
                    ·
                      have he : b=184 := by omega
                      subst b
                      change blockCheck caseLookup (64*184) Case2073.rowBlock00184=true
                      exact block_00184
            ·
              by_cases h191 : b<191
              ·
                by_cases h188 : b<188
                ·
                  by_cases h186 : b<186
                  ·
                    have he : b=185 := by omega
                    subst b
                    change blockCheck caseLookup (64*185) Case2073.rowBlock00185=true
                    exact block_00185
                  ·
                    by_cases h187 : b<187
                    ·
                      have he : b=186 := by omega
                      subst b
                      change blockCheck caseLookup (64*186) Case2073.rowBlock00186=true
                      exact block_00186
                    ·
                      have he : b=187 := by omega
                      subst b
                      change blockCheck caseLookup (64*187) Case2073.rowBlock00187=true
                      exact block_00187
                ·
                  by_cases h189 : b<189
                  ·
                    have he : b=188 := by omega
                    subst b
                    change blockCheck caseLookup (64*188) Case2073.rowBlock00188=true
                    exact block_00188
                  ·
                    by_cases h190 : b<190
                    ·
                      have he : b=189 := by omega
                      subst b
                      change blockCheck caseLookup (64*189) Case2073.rowBlock00189=true
                      exact block_00189
                    ·
                      have he : b=190 := by omega
                      subst b
                      change blockCheck caseLookup (64*190) Case2073.rowBlock00190=true
                      exact block_00190
              ·
                by_cases h194 : b<194
                ·
                  by_cases h192 : b<192
                  ·
                    have he : b=191 := by omega
                    subst b
                    change blockCheck caseLookup (64*191) Case2073.rowBlock00191=true
                    exact block_00191
                  ·
                    by_cases h193 : b<193
                    ·
                      have he : b=192 := by omega
                      subst b
                      change blockCheck caseLookup (64*192) Case2073.rowBlock00192=true
                      exact block_00192
                    ·
                      have he : b=193 := by omega
                      subst b
                      change blockCheck caseLookup (64*193) Case2073.rowBlock00193=true
                      exact block_00193
                ·
                  by_cases h196 : b<196
                  ·
                    by_cases h195 : b<195
                    ·
                      have he : b=194 := by omega
                      subst b
                      change blockCheck caseLookup (64*194) Case2073.rowBlock00194=true
                      exact block_00194
                    ·
                      have he : b=195 := by omega
                      subst b
                      change blockCheck caseLookup (64*195) Case2073.rowBlock00195=true
                      exact block_00195
                  ·
                    by_cases h197 : b<197
                    ·
                      have he : b=196 := by omega
                      subst b
                      change blockCheck caseLookup (64*196) Case2073.rowBlock00196=true
                      exact block_00196
                    ·
                      have he : b=197 := by omega
                      subst b
                      change blockCheck caseLookup (64*197) Case2073.rowBlock00197=true
                      exact block_00197
    ·
      by_cases h297 : b<297
      ·
        by_cases h247 : b<247
        ·
          by_cases h222 : b<222
          ·
            by_cases h210 : b<210
            ·
              by_cases h204 : b<204
              ·
                by_cases h201 : b<201
                ·
                  by_cases h199 : b<199
                  ·
                    have he : b=198 := by omega
                    subst b
                    change blockCheck caseLookup (64*198) Case2073.rowBlock00198=true
                    exact block_00198
                  ·
                    by_cases h200 : b<200
                    ·
                      have he : b=199 := by omega
                      subst b
                      change blockCheck caseLookup (64*199) Case2073.rowBlock00199=true
                      exact block_00199
                    ·
                      have he : b=200 := by omega
                      subst b
                      change blockCheck caseLookup (64*200) Case2073.rowBlock00200=true
                      exact block_00200
                ·
                  by_cases h202 : b<202
                  ·
                    have he : b=201 := by omega
                    subst b
                    change blockCheck caseLookup (64*201) Case2073.rowBlock00201=true
                    exact block_00201
                  ·
                    by_cases h203 : b<203
                    ·
                      have he : b=202 := by omega
                      subst b
                      change blockCheck caseLookup (64*202) Case2073.rowBlock00202=true
                      exact block_00202
                    ·
                      have he : b=203 := by omega
                      subst b
                      change blockCheck caseLookup (64*203) Case2073.rowBlock00203=true
                      exact block_00203
              ·
                by_cases h207 : b<207
                ·
                  by_cases h205 : b<205
                  ·
                    have he : b=204 := by omega
                    subst b
                    change blockCheck caseLookup (64*204) Case2073.rowBlock00204=true
                    exact block_00204
                  ·
                    by_cases h206 : b<206
                    ·
                      have he : b=205 := by omega
                      subst b
                      change blockCheck caseLookup (64*205) Case2073.rowBlock00205=true
                      exact block_00205
                    ·
                      have he : b=206 := by omega
                      subst b
                      change blockCheck caseLookup (64*206) Case2073.rowBlock00206=true
                      exact block_00206
                ·
                  by_cases h208 : b<208
                  ·
                    have he : b=207 := by omega
                    subst b
                    change blockCheck caseLookup (64*207) Case2073.rowBlock00207=true
                    exact block_00207
                  ·
                    by_cases h209 : b<209
                    ·
                      have he : b=208 := by omega
                      subst b
                      change blockCheck caseLookup (64*208) Case2073.rowBlock00208=true
                      exact block_00208
                    ·
                      have he : b=209 := by omega
                      subst b
                      change blockCheck caseLookup (64*209) Case2073.rowBlock00209=true
                      exact block_00209
            ·
              by_cases h216 : b<216
              ·
                by_cases h213 : b<213
                ·
                  by_cases h211 : b<211
                  ·
                    have he : b=210 := by omega
                    subst b
                    change blockCheck caseLookup (64*210) Case2073.rowBlock00210=true
                    exact block_00210
                  ·
                    by_cases h212 : b<212
                    ·
                      have he : b=211 := by omega
                      subst b
                      change blockCheck caseLookup (64*211) Case2073.rowBlock00211=true
                      exact block_00211
                    ·
                      have he : b=212 := by omega
                      subst b
                      change blockCheck caseLookup (64*212) Case2073.rowBlock00212=true
                      exact block_00212
                ·
                  by_cases h214 : b<214
                  ·
                    have he : b=213 := by omega
                    subst b
                    change blockCheck caseLookup (64*213) Case2073.rowBlock00213=true
                    exact block_00213
                  ·
                    by_cases h215 : b<215
                    ·
                      have he : b=214 := by omega
                      subst b
                      change blockCheck caseLookup (64*214) Case2073.rowBlock00214=true
                      exact block_00214
                    ·
                      have he : b=215 := by omega
                      subst b
                      change blockCheck caseLookup (64*215) Case2073.rowBlock00215=true
                      exact block_00215
              ·
                by_cases h219 : b<219
                ·
                  by_cases h217 : b<217
                  ·
                    have he : b=216 := by omega
                    subst b
                    change blockCheck caseLookup (64*216) Case2073.rowBlock00216=true
                    exact block_00216
                  ·
                    by_cases h218 : b<218
                    ·
                      have he : b=217 := by omega
                      subst b
                      change blockCheck caseLookup (64*217) Case2073.rowBlock00217=true
                      exact block_00217
                    ·
                      have he : b=218 := by omega
                      subst b
                      change blockCheck caseLookup (64*218) Case2073.rowBlock00218=true
                      exact block_00218
                ·
                  by_cases h220 : b<220
                  ·
                    have he : b=219 := by omega
                    subst b
                    change blockCheck caseLookup (64*219) Case2073.rowBlock00219=true
                    exact block_00219
                  ·
                    by_cases h221 : b<221
                    ·
                      have he : b=220 := by omega
                      subst b
                      change blockCheck caseLookup (64*220) Case2073.rowBlock00220=true
                      exact block_00220
                    ·
                      have he : b=221 := by omega
                      subst b
                      change blockCheck caseLookup (64*221) Case2073.rowBlock00221=true
                      exact block_00221
          ·
            by_cases h234 : b<234
            ·
              by_cases h228 : b<228
              ·
                by_cases h225 : b<225
                ·
                  by_cases h223 : b<223
                  ·
                    have he : b=222 := by omega
                    subst b
                    change blockCheck caseLookup (64*222) Case2073.rowBlock00222=true
                    exact block_00222
                  ·
                    by_cases h224 : b<224
                    ·
                      have he : b=223 := by omega
                      subst b
                      change blockCheck caseLookup (64*223) Case2073.rowBlock00223=true
                      exact block_00223
                    ·
                      have he : b=224 := by omega
                      subst b
                      change blockCheck caseLookup (64*224) Case2073.rowBlock00224=true
                      exact block_00224
                ·
                  by_cases h226 : b<226
                  ·
                    have he : b=225 := by omega
                    subst b
                    change blockCheck caseLookup (64*225) Case2073.rowBlock00225=true
                    exact block_00225
                  ·
                    by_cases h227 : b<227
                    ·
                      have he : b=226 := by omega
                      subst b
                      change blockCheck caseLookup (64*226) Case2073.rowBlock00226=true
                      exact block_00226
                    ·
                      have he : b=227 := by omega
                      subst b
                      change blockCheck caseLookup (64*227) Case2073.rowBlock00227=true
                      exact block_00227
              ·
                by_cases h231 : b<231
                ·
                  by_cases h229 : b<229
                  ·
                    have he : b=228 := by omega
                    subst b
                    change blockCheck caseLookup (64*228) Case2073.rowBlock00228=true
                    exact block_00228
                  ·
                    by_cases h230 : b<230
                    ·
                      have he : b=229 := by omega
                      subst b
                      change blockCheck caseLookup (64*229) Case2073.rowBlock00229=true
                      exact block_00229
                    ·
                      have he : b=230 := by omega
                      subst b
                      change blockCheck caseLookup (64*230) Case2073.rowBlock00230=true
                      exact block_00230
                ·
                  by_cases h232 : b<232
                  ·
                    have he : b=231 := by omega
                    subst b
                    change blockCheck caseLookup (64*231) Case2073.rowBlock00231=true
                    exact block_00231
                  ·
                    by_cases h233 : b<233
                    ·
                      have he : b=232 := by omega
                      subst b
                      change blockCheck caseLookup (64*232) Case2073.rowBlock00232=true
                      exact block_00232
                    ·
                      have he : b=233 := by omega
                      subst b
                      change blockCheck caseLookup (64*233) Case2073.rowBlock00233=true
                      exact block_00233
            ·
              by_cases h240 : b<240
              ·
                by_cases h237 : b<237
                ·
                  by_cases h235 : b<235
                  ·
                    have he : b=234 := by omega
                    subst b
                    change blockCheck caseLookup (64*234) Case2073.rowBlock00234=true
                    exact block_00234
                  ·
                    by_cases h236 : b<236
                    ·
                      have he : b=235 := by omega
                      subst b
                      change blockCheck caseLookup (64*235) Case2073.rowBlock00235=true
                      exact block_00235
                    ·
                      have he : b=236 := by omega
                      subst b
                      change blockCheck caseLookup (64*236) Case2073.rowBlock00236=true
                      exact block_00236
                ·
                  by_cases h238 : b<238
                  ·
                    have he : b=237 := by omega
                    subst b
                    change blockCheck caseLookup (64*237) Case2073.rowBlock00237=true
                    exact block_00237
                  ·
                    by_cases h239 : b<239
                    ·
                      have he : b=238 := by omega
                      subst b
                      change blockCheck caseLookup (64*238) Case2073.rowBlock00238=true
                      exact block_00238
                    ·
                      have he : b=239 := by omega
                      subst b
                      change blockCheck caseLookup (64*239) Case2073.rowBlock00239=true
                      exact block_00239
              ·
                by_cases h243 : b<243
                ·
                  by_cases h241 : b<241
                  ·
                    have he : b=240 := by omega
                    subst b
                    change blockCheck caseLookup (64*240) Case2073.rowBlock00240=true
                    exact block_00240
                  ·
                    by_cases h242 : b<242
                    ·
                      have he : b=241 := by omega
                      subst b
                      change blockCheck caseLookup (64*241) Case2073.rowBlock00241=true
                      exact block_00241
                    ·
                      have he : b=242 := by omega
                      subst b
                      change blockCheck caseLookup (64*242) Case2073.rowBlock00242=true
                      exact block_00242
                ·
                  by_cases h245 : b<245
                  ·
                    by_cases h244 : b<244
                    ·
                      have he : b=243 := by omega
                      subst b
                      change blockCheck caseLookup (64*243) Case2073.rowBlock00243=true
                      exact block_00243
                    ·
                      have he : b=244 := by omega
                      subst b
                      change blockCheck caseLookup (64*244) Case2073.rowBlock00244=true
                      exact block_00244
                  ·
                    by_cases h246 : b<246
                    ·
                      have he : b=245 := by omega
                      subst b
                      change blockCheck caseLookup (64*245) Case2073.rowBlock00245=true
                      exact block_00245
                    ·
                      have he : b=246 := by omega
                      subst b
                      change blockCheck caseLookup (64*246) Case2073.rowBlock00246=true
                      exact block_00246
        ·
          by_cases h272 : b<272
          ·
            by_cases h259 : b<259
            ·
              by_cases h253 : b<253
              ·
                by_cases h250 : b<250
                ·
                  by_cases h248 : b<248
                  ·
                    have he : b=247 := by omega
                    subst b
                    change blockCheck caseLookup (64*247) Case2073.rowBlock00247=true
                    exact block_00247
                  ·
                    by_cases h249 : b<249
                    ·
                      have he : b=248 := by omega
                      subst b
                      change blockCheck caseLookup (64*248) Case2073.rowBlock00248=true
                      exact block_00248
                    ·
                      have he : b=249 := by omega
                      subst b
                      change blockCheck caseLookup (64*249) Case2073.rowBlock00249=true
                      exact block_00249
                ·
                  by_cases h251 : b<251
                  ·
                    have he : b=250 := by omega
                    subst b
                    change blockCheck caseLookup (64*250) Case2073.rowBlock00250=true
                    exact block_00250
                  ·
                    by_cases h252 : b<252
                    ·
                      have he : b=251 := by omega
                      subst b
                      change blockCheck caseLookup (64*251) Case2073.rowBlock00251=true
                      exact block_00251
                    ·
                      have he : b=252 := by omega
                      subst b
                      change blockCheck caseLookup (64*252) Case2073.rowBlock00252=true
                      exact block_00252
              ·
                by_cases h256 : b<256
                ·
                  by_cases h254 : b<254
                  ·
                    have he : b=253 := by omega
                    subst b
                    change blockCheck caseLookup (64*253) Case2073.rowBlock00253=true
                    exact block_00253
                  ·
                    by_cases h255 : b<255
                    ·
                      have he : b=254 := by omega
                      subst b
                      change blockCheck caseLookup (64*254) Case2073.rowBlock00254=true
                      exact block_00254
                    ·
                      have he : b=255 := by omega
                      subst b
                      change blockCheck caseLookup (64*255) Case2073.rowBlock00255=true
                      exact block_00255
                ·
                  by_cases h257 : b<257
                  ·
                    have he : b=256 := by omega
                    subst b
                    change blockCheck caseLookup (64*256) Case2073.rowBlock00256=true
                    exact block_00256
                  ·
                    by_cases h258 : b<258
                    ·
                      have he : b=257 := by omega
                      subst b
                      change blockCheck caseLookup (64*257) Case2073.rowBlock00257=true
                      exact block_00257
                    ·
                      have he : b=258 := by omega
                      subst b
                      change blockCheck caseLookup (64*258) Case2073.rowBlock00258=true
                      exact block_00258
            ·
              by_cases h265 : b<265
              ·
                by_cases h262 : b<262
                ·
                  by_cases h260 : b<260
                  ·
                    have he : b=259 := by omega
                    subst b
                    change blockCheck caseLookup (64*259) Case2073.rowBlock00259=true
                    exact block_00259
                  ·
                    by_cases h261 : b<261
                    ·
                      have he : b=260 := by omega
                      subst b
                      change blockCheck caseLookup (64*260) Case2073.rowBlock00260=true
                      exact block_00260
                    ·
                      have he : b=261 := by omega
                      subst b
                      change blockCheck caseLookup (64*261) Case2073.rowBlock00261=true
                      exact block_00261
                ·
                  by_cases h263 : b<263
                  ·
                    have he : b=262 := by omega
                    subst b
                    change blockCheck caseLookup (64*262) Case2073.rowBlock00262=true
                    exact block_00262
                  ·
                    by_cases h264 : b<264
                    ·
                      have he : b=263 := by omega
                      subst b
                      change blockCheck caseLookup (64*263) Case2073.rowBlock00263=true
                      exact block_00263
                    ·
                      have he : b=264 := by omega
                      subst b
                      change blockCheck caseLookup (64*264) Case2073.rowBlock00264=true
                      exact block_00264
              ·
                by_cases h268 : b<268
                ·
                  by_cases h266 : b<266
                  ·
                    have he : b=265 := by omega
                    subst b
                    change blockCheck caseLookup (64*265) Case2073.rowBlock00265=true
                    exact block_00265
                  ·
                    by_cases h267 : b<267
                    ·
                      have he : b=266 := by omega
                      subst b
                      change blockCheck caseLookup (64*266) Case2073.rowBlock00266=true
                      exact block_00266
                    ·
                      have he : b=267 := by omega
                      subst b
                      change blockCheck caseLookup (64*267) Case2073.rowBlock00267=true
                      exact block_00267
                ·
                  by_cases h270 : b<270
                  ·
                    by_cases h269 : b<269
                    ·
                      have he : b=268 := by omega
                      subst b
                      change blockCheck caseLookup (64*268) Case2073.rowBlock00268=true
                      exact block_00268
                    ·
                      have he : b=269 := by omega
                      subst b
                      change blockCheck caseLookup (64*269) Case2073.rowBlock00269=true
                      exact block_00269
                  ·
                    by_cases h271 : b<271
                    ·
                      have he : b=270 := by omega
                      subst b
                      change blockCheck caseLookup (64*270) Case2073.rowBlock00270=true
                      exact block_00270
                    ·
                      have he : b=271 := by omega
                      subst b
                      change blockCheck caseLookup (64*271) Case2073.rowBlock00271=true
                      exact block_00271
          ·
            by_cases h284 : b<284
            ·
              by_cases h278 : b<278
              ·
                by_cases h275 : b<275
                ·
                  by_cases h273 : b<273
                  ·
                    have he : b=272 := by omega
                    subst b
                    change blockCheck caseLookup (64*272) Case2073.rowBlock00272=true
                    exact block_00272
                  ·
                    by_cases h274 : b<274
                    ·
                      have he : b=273 := by omega
                      subst b
                      change blockCheck caseLookup (64*273) Case2073.rowBlock00273=true
                      exact block_00273
                    ·
                      have he : b=274 := by omega
                      subst b
                      change blockCheck caseLookup (64*274) Case2073.rowBlock00274=true
                      exact block_00274
                ·
                  by_cases h276 : b<276
                  ·
                    have he : b=275 := by omega
                    subst b
                    change blockCheck caseLookup (64*275) Case2073.rowBlock00275=true
                    exact block_00275
                  ·
                    by_cases h277 : b<277
                    ·
                      have he : b=276 := by omega
                      subst b
                      change blockCheck caseLookup (64*276) Case2073.rowBlock00276=true
                      exact block_00276
                    ·
                      have he : b=277 := by omega
                      subst b
                      change blockCheck caseLookup (64*277) Case2073.rowBlock00277=true
                      exact block_00277
              ·
                by_cases h281 : b<281
                ·
                  by_cases h279 : b<279
                  ·
                    have he : b=278 := by omega
                    subst b
                    change blockCheck caseLookup (64*278) Case2073.rowBlock00278=true
                    exact block_00278
                  ·
                    by_cases h280 : b<280
                    ·
                      have he : b=279 := by omega
                      subst b
                      change blockCheck caseLookup (64*279) Case2073.rowBlock00279=true
                      exact block_00279
                    ·
                      have he : b=280 := by omega
                      subst b
                      change blockCheck caseLookup (64*280) Case2073.rowBlock00280=true
                      exact block_00280
                ·
                  by_cases h282 : b<282
                  ·
                    have he : b=281 := by omega
                    subst b
                    change blockCheck caseLookup (64*281) Case2073.rowBlock00281=true
                    exact block_00281
                  ·
                    by_cases h283 : b<283
                    ·
                      have he : b=282 := by omega
                      subst b
                      change blockCheck caseLookup (64*282) Case2073.rowBlock00282=true
                      exact block_00282
                    ·
                      have he : b=283 := by omega
                      subst b
                      change blockCheck caseLookup (64*283) Case2073.rowBlock00283=true
                      exact block_00283
            ·
              by_cases h290 : b<290
              ·
                by_cases h287 : b<287
                ·
                  by_cases h285 : b<285
                  ·
                    have he : b=284 := by omega
                    subst b
                    change blockCheck caseLookup (64*284) Case2073.rowBlock00284=true
                    exact block_00284
                  ·
                    by_cases h286 : b<286
                    ·
                      have he : b=285 := by omega
                      subst b
                      change blockCheck caseLookup (64*285) Case2073.rowBlock00285=true
                      exact block_00285
                    ·
                      have he : b=286 := by omega
                      subst b
                      change blockCheck caseLookup (64*286) Case2073.rowBlock00286=true
                      exact block_00286
                ·
                  by_cases h288 : b<288
                  ·
                    have he : b=287 := by omega
                    subst b
                    change blockCheck caseLookup (64*287) Case2073.rowBlock00287=true
                    exact block_00287
                  ·
                    by_cases h289 : b<289
                    ·
                      have he : b=288 := by omega
                      subst b
                      change blockCheck caseLookup (64*288) Case2073.rowBlock00288=true
                      exact block_00288
                    ·
                      have he : b=289 := by omega
                      subst b
                      change blockCheck caseLookup (64*289) Case2073.rowBlock00289=true
                      exact block_00289
              ·
                by_cases h293 : b<293
                ·
                  by_cases h291 : b<291
                  ·
                    have he : b=290 := by omega
                    subst b
                    change blockCheck caseLookup (64*290) Case2073.rowBlock00290=true
                    exact block_00290
                  ·
                    by_cases h292 : b<292
                    ·
                      have he : b=291 := by omega
                      subst b
                      change blockCheck caseLookup (64*291) Case2073.rowBlock00291=true
                      exact block_00291
                    ·
                      have he : b=292 := by omega
                      subst b
                      change blockCheck caseLookup (64*292) Case2073.rowBlock00292=true
                      exact block_00292
                ·
                  by_cases h295 : b<295
                  ·
                    by_cases h294 : b<294
                    ·
                      have he : b=293 := by omega
                      subst b
                      change blockCheck caseLookup (64*293) Case2073.rowBlock00293=true
                      exact block_00293
                    ·
                      have he : b=294 := by omega
                      subst b
                      change blockCheck caseLookup (64*294) Case2073.rowBlock00294=true
                      exact block_00294
                  ·
                    by_cases h296 : b<296
                    ·
                      have he : b=295 := by omega
                      subst b
                      change blockCheck caseLookup (64*295) Case2073.rowBlock00295=true
                      exact block_00295
                    ·
                      have he : b=296 := by omega
                      subst b
                      change blockCheck caseLookup (64*296) Case2073.rowBlock00296=true
                      exact block_00296
      ·
        by_cases h346 : b<346
        ·
          by_cases h321 : b<321
          ·
            by_cases h309 : b<309
            ·
              by_cases h303 : b<303
              ·
                by_cases h300 : b<300
                ·
                  by_cases h298 : b<298
                  ·
                    have he : b=297 := by omega
                    subst b
                    change blockCheck caseLookup (64*297) Case2073.rowBlock00297=true
                    exact block_00297
                  ·
                    by_cases h299 : b<299
                    ·
                      have he : b=298 := by omega
                      subst b
                      change blockCheck caseLookup (64*298) Case2073.rowBlock00298=true
                      exact block_00298
                    ·
                      have he : b=299 := by omega
                      subst b
                      change blockCheck caseLookup (64*299) Case2073.rowBlock00299=true
                      exact block_00299
                ·
                  by_cases h301 : b<301
                  ·
                    have he : b=300 := by omega
                    subst b
                    change blockCheck caseLookup (64*300) Case2073.rowBlock00300=true
                    exact block_00300
                  ·
                    by_cases h302 : b<302
                    ·
                      have he : b=301 := by omega
                      subst b
                      change blockCheck caseLookup (64*301) Case2073.rowBlock00301=true
                      exact block_00301
                    ·
                      have he : b=302 := by omega
                      subst b
                      change blockCheck caseLookup (64*302) Case2073.rowBlock00302=true
                      exact block_00302
              ·
                by_cases h306 : b<306
                ·
                  by_cases h304 : b<304
                  ·
                    have he : b=303 := by omega
                    subst b
                    change blockCheck caseLookup (64*303) Case2073.rowBlock00303=true
                    exact block_00303
                  ·
                    by_cases h305 : b<305
                    ·
                      have he : b=304 := by omega
                      subst b
                      change blockCheck caseLookup (64*304) Case2073.rowBlock00304=true
                      exact block_00304
                    ·
                      have he : b=305 := by omega
                      subst b
                      change blockCheck caseLookup (64*305) Case2073.rowBlock00305=true
                      exact block_00305
                ·
                  by_cases h307 : b<307
                  ·
                    have he : b=306 := by omega
                    subst b
                    change blockCheck caseLookup (64*306) Case2073.rowBlock00306=true
                    exact block_00306
                  ·
                    by_cases h308 : b<308
                    ·
                      have he : b=307 := by omega
                      subst b
                      change blockCheck caseLookup (64*307) Case2073.rowBlock00307=true
                      exact block_00307
                    ·
                      have he : b=308 := by omega
                      subst b
                      change blockCheck caseLookup (64*308) Case2073.rowBlock00308=true
                      exact block_00308
            ·
              by_cases h315 : b<315
              ·
                by_cases h312 : b<312
                ·
                  by_cases h310 : b<310
                  ·
                    have he : b=309 := by omega
                    subst b
                    change blockCheck caseLookup (64*309) Case2073.rowBlock00309=true
                    exact block_00309
                  ·
                    by_cases h311 : b<311
                    ·
                      have he : b=310 := by omega
                      subst b
                      change blockCheck caseLookup (64*310) Case2073.rowBlock00310=true
                      exact block_00310
                    ·
                      have he : b=311 := by omega
                      subst b
                      change blockCheck caseLookup (64*311) Case2073.rowBlock00311=true
                      exact block_00311
                ·
                  by_cases h313 : b<313
                  ·
                    have he : b=312 := by omega
                    subst b
                    change blockCheck caseLookup (64*312) Case2073.rowBlock00312=true
                    exact block_00312
                  ·
                    by_cases h314 : b<314
                    ·
                      have he : b=313 := by omega
                      subst b
                      change blockCheck caseLookup (64*313) Case2073.rowBlock00313=true
                      exact block_00313
                    ·
                      have he : b=314 := by omega
                      subst b
                      change blockCheck caseLookup (64*314) Case2073.rowBlock00314=true
                      exact block_00314
              ·
                by_cases h318 : b<318
                ·
                  by_cases h316 : b<316
                  ·
                    have he : b=315 := by omega
                    subst b
                    change blockCheck caseLookup (64*315) Case2073.rowBlock00315=true
                    exact block_00315
                  ·
                    by_cases h317 : b<317
                    ·
                      have he : b=316 := by omega
                      subst b
                      change blockCheck caseLookup (64*316) Case2073.rowBlock00316=true
                      exact block_00316
                    ·
                      have he : b=317 := by omega
                      subst b
                      change blockCheck caseLookup (64*317) Case2073.rowBlock00317=true
                      exact block_00317
                ·
                  by_cases h319 : b<319
                  ·
                    have he : b=318 := by omega
                    subst b
                    change blockCheck caseLookup (64*318) Case2073.rowBlock00318=true
                    exact block_00318
                  ·
                    by_cases h320 : b<320
                    ·
                      have he : b=319 := by omega
                      subst b
                      change blockCheck caseLookup (64*319) Case2073.rowBlock00319=true
                      exact block_00319
                    ·
                      have he : b=320 := by omega
                      subst b
                      change blockCheck caseLookup (64*320) Case2073.rowBlock00320=true
                      exact block_00320
          ·
            by_cases h333 : b<333
            ·
              by_cases h327 : b<327
              ·
                by_cases h324 : b<324
                ·
                  by_cases h322 : b<322
                  ·
                    have he : b=321 := by omega
                    subst b
                    change blockCheck caseLookup (64*321) Case2073.rowBlock00321=true
                    exact block_00321
                  ·
                    by_cases h323 : b<323
                    ·
                      have he : b=322 := by omega
                      subst b
                      change blockCheck caseLookup (64*322) Case2073.rowBlock00322=true
                      exact block_00322
                    ·
                      have he : b=323 := by omega
                      subst b
                      change blockCheck caseLookup (64*323) Case2073.rowBlock00323=true
                      exact block_00323
                ·
                  by_cases h325 : b<325
                  ·
                    have he : b=324 := by omega
                    subst b
                    change blockCheck caseLookup (64*324) Case2073.rowBlock00324=true
                    exact block_00324
                  ·
                    by_cases h326 : b<326
                    ·
                      have he : b=325 := by omega
                      subst b
                      change blockCheck caseLookup (64*325) Case2073.rowBlock00325=true
                      exact block_00325
                    ·
                      have he : b=326 := by omega
                      subst b
                      change blockCheck caseLookup (64*326) Case2073.rowBlock00326=true
                      exact block_00326
              ·
                by_cases h330 : b<330
                ·
                  by_cases h328 : b<328
                  ·
                    have he : b=327 := by omega
                    subst b
                    change blockCheck caseLookup (64*327) Case2073.rowBlock00327=true
                    exact block_00327
                  ·
                    by_cases h329 : b<329
                    ·
                      have he : b=328 := by omega
                      subst b
                      change blockCheck caseLookup (64*328) Case2073.rowBlock00328=true
                      exact block_00328
                    ·
                      have he : b=329 := by omega
                      subst b
                      change blockCheck caseLookup (64*329) Case2073.rowBlock00329=true
                      exact block_00329
                ·
                  by_cases h331 : b<331
                  ·
                    have he : b=330 := by omega
                    subst b
                    change blockCheck caseLookup (64*330) Case2073.rowBlock00330=true
                    exact block_00330
                  ·
                    by_cases h332 : b<332
                    ·
                      have he : b=331 := by omega
                      subst b
                      change blockCheck caseLookup (64*331) Case2073.rowBlock00331=true
                      exact block_00331
                    ·
                      have he : b=332 := by omega
                      subst b
                      change blockCheck caseLookup (64*332) Case2073.rowBlock00332=true
                      exact block_00332
            ·
              by_cases h339 : b<339
              ·
                by_cases h336 : b<336
                ·
                  by_cases h334 : b<334
                  ·
                    have he : b=333 := by omega
                    subst b
                    change blockCheck caseLookup (64*333) Case2073.rowBlock00333=true
                    exact block_00333
                  ·
                    by_cases h335 : b<335
                    ·
                      have he : b=334 := by omega
                      subst b
                      change blockCheck caseLookup (64*334) Case2073.rowBlock00334=true
                      exact block_00334
                    ·
                      have he : b=335 := by omega
                      subst b
                      change blockCheck caseLookup (64*335) Case2073.rowBlock00335=true
                      exact block_00335
                ·
                  by_cases h337 : b<337
                  ·
                    have he : b=336 := by omega
                    subst b
                    change blockCheck caseLookup (64*336) Case2073.rowBlock00336=true
                    exact block_00336
                  ·
                    by_cases h338 : b<338
                    ·
                      have he : b=337 := by omega
                      subst b
                      change blockCheck caseLookup (64*337) Case2073.rowBlock00337=true
                      exact block_00337
                    ·
                      have he : b=338 := by omega
                      subst b
                      change blockCheck caseLookup (64*338) Case2073.rowBlock00338=true
                      exact block_00338
              ·
                by_cases h342 : b<342
                ·
                  by_cases h340 : b<340
                  ·
                    have he : b=339 := by omega
                    subst b
                    change blockCheck caseLookup (64*339) Case2073.rowBlock00339=true
                    exact block_00339
                  ·
                    by_cases h341 : b<341
                    ·
                      have he : b=340 := by omega
                      subst b
                      change blockCheck caseLookup (64*340) Case2073.rowBlock00340=true
                      exact block_00340
                    ·
                      have he : b=341 := by omega
                      subst b
                      change blockCheck caseLookup (64*341) Case2073.rowBlock00341=true
                      exact block_00341
                ·
                  by_cases h344 : b<344
                  ·
                    by_cases h343 : b<343
                    ·
                      have he : b=342 := by omega
                      subst b
                      change blockCheck caseLookup (64*342) Case2073.rowBlock00342=true
                      exact block_00342
                    ·
                      have he : b=343 := by omega
                      subst b
                      change blockCheck caseLookup (64*343) Case2073.rowBlock00343=true
                      exact block_00343
                  ·
                    by_cases h345 : b<345
                    ·
                      have he : b=344 := by omega
                      subst b
                      change blockCheck caseLookup (64*344) Case2073.rowBlock00344=true
                      exact block_00344
                    ·
                      have he : b=345 := by omega
                      subst b
                      change blockCheck caseLookup (64*345) Case2073.rowBlock00345=true
                      exact block_00345
        ·
          by_cases h371 : b<371
          ·
            by_cases h358 : b<358
            ·
              by_cases h352 : b<352
              ·
                by_cases h349 : b<349
                ·
                  by_cases h347 : b<347
                  ·
                    have he : b=346 := by omega
                    subst b
                    change blockCheck caseLookup (64*346) Case2073.rowBlock00346=true
                    exact block_00346
                  ·
                    by_cases h348 : b<348
                    ·
                      have he : b=347 := by omega
                      subst b
                      change blockCheck caseLookup (64*347) Case2073.rowBlock00347=true
                      exact block_00347
                    ·
                      have he : b=348 := by omega
                      subst b
                      change blockCheck caseLookup (64*348) Case2073.rowBlock00348=true
                      exact block_00348
                ·
                  by_cases h350 : b<350
                  ·
                    have he : b=349 := by omega
                    subst b
                    change blockCheck caseLookup (64*349) Case2073.rowBlock00349=true
                    exact block_00349
                  ·
                    by_cases h351 : b<351
                    ·
                      have he : b=350 := by omega
                      subst b
                      change blockCheck caseLookup (64*350) Case2073.rowBlock00350=true
                      exact block_00350
                    ·
                      have he : b=351 := by omega
                      subst b
                      change blockCheck caseLookup (64*351) Case2073.rowBlock00351=true
                      exact block_00351
              ·
                by_cases h355 : b<355
                ·
                  by_cases h353 : b<353
                  ·
                    have he : b=352 := by omega
                    subst b
                    change blockCheck caseLookup (64*352) Case2073.rowBlock00352=true
                    exact block_00352
                  ·
                    by_cases h354 : b<354
                    ·
                      have he : b=353 := by omega
                      subst b
                      change blockCheck caseLookup (64*353) Case2073.rowBlock00353=true
                      exact block_00353
                    ·
                      have he : b=354 := by omega
                      subst b
                      change blockCheck caseLookup (64*354) Case2073.rowBlock00354=true
                      exact block_00354
                ·
                  by_cases h356 : b<356
                  ·
                    have he : b=355 := by omega
                    subst b
                    change blockCheck caseLookup (64*355) Case2073.rowBlock00355=true
                    exact block_00355
                  ·
                    by_cases h357 : b<357
                    ·
                      have he : b=356 := by omega
                      subst b
                      change blockCheck caseLookup (64*356) Case2073.rowBlock00356=true
                      exact block_00356
                    ·
                      have he : b=357 := by omega
                      subst b
                      change blockCheck caseLookup (64*357) Case2073.rowBlock00357=true
                      exact block_00357
            ·
              by_cases h364 : b<364
              ·
                by_cases h361 : b<361
                ·
                  by_cases h359 : b<359
                  ·
                    have he : b=358 := by omega
                    subst b
                    change blockCheck caseLookup (64*358) Case2073.rowBlock00358=true
                    exact block_00358
                  ·
                    by_cases h360 : b<360
                    ·
                      have he : b=359 := by omega
                      subst b
                      change blockCheck caseLookup (64*359) Case2073.rowBlock00359=true
                      exact block_00359
                    ·
                      have he : b=360 := by omega
                      subst b
                      change blockCheck caseLookup (64*360) Case2073.rowBlock00360=true
                      exact block_00360
                ·
                  by_cases h362 : b<362
                  ·
                    have he : b=361 := by omega
                    subst b
                    change blockCheck caseLookup (64*361) Case2073.rowBlock00361=true
                    exact block_00361
                  ·
                    by_cases h363 : b<363
                    ·
                      have he : b=362 := by omega
                      subst b
                      change blockCheck caseLookup (64*362) Case2073.rowBlock00362=true
                      exact block_00362
                    ·
                      have he : b=363 := by omega
                      subst b
                      change blockCheck caseLookup (64*363) Case2073.rowBlock00363=true
                      exact block_00363
              ·
                by_cases h367 : b<367
                ·
                  by_cases h365 : b<365
                  ·
                    have he : b=364 := by omega
                    subst b
                    change blockCheck caseLookup (64*364) Case2073.rowBlock00364=true
                    exact block_00364
                  ·
                    by_cases h366 : b<366
                    ·
                      have he : b=365 := by omega
                      subst b
                      change blockCheck caseLookup (64*365) Case2073.rowBlock00365=true
                      exact block_00365
                    ·
                      have he : b=366 := by omega
                      subst b
                      change blockCheck caseLookup (64*366) Case2073.rowBlock00366=true
                      exact block_00366
                ·
                  by_cases h369 : b<369
                  ·
                    by_cases h368 : b<368
                    ·
                      have he : b=367 := by omega
                      subst b
                      change blockCheck caseLookup (64*367) Case2073.rowBlock00367=true
                      exact block_00367
                    ·
                      have he : b=368 := by omega
                      subst b
                      change blockCheck caseLookup (64*368) Case2073.rowBlock00368=true
                      exact block_00368
                  ·
                    by_cases h370 : b<370
                    ·
                      have he : b=369 := by omega
                      subst b
                      change blockCheck caseLookup (64*369) Case2073.rowBlock00369=true
                      exact block_00369
                    ·
                      have he : b=370 := by omega
                      subst b
                      change blockCheck caseLookup (64*370) Case2073.rowBlock00370=true
                      exact block_00370
          ·
            by_cases h383 : b<383
            ·
              by_cases h377 : b<377
              ·
                by_cases h374 : b<374
                ·
                  by_cases h372 : b<372
                  ·
                    have he : b=371 := by omega
                    subst b
                    change blockCheck caseLookup (64*371) Case2073.rowBlock00371=true
                    exact block_00371
                  ·
                    by_cases h373 : b<373
                    ·
                      have he : b=372 := by omega
                      subst b
                      change blockCheck caseLookup (64*372) Case2073.rowBlock00372=true
                      exact block_00372
                    ·
                      have he : b=373 := by omega
                      subst b
                      change blockCheck caseLookup (64*373) Case2073.rowBlock00373=true
                      exact block_00373
                ·
                  by_cases h375 : b<375
                  ·
                    have he : b=374 := by omega
                    subst b
                    change blockCheck caseLookup (64*374) Case2073.rowBlock00374=true
                    exact block_00374
                  ·
                    by_cases h376 : b<376
                    ·
                      have he : b=375 := by omega
                      subst b
                      change blockCheck caseLookup (64*375) Case2073.rowBlock00375=true
                      exact block_00375
                    ·
                      have he : b=376 := by omega
                      subst b
                      change blockCheck caseLookup (64*376) Case2073.rowBlock00376=true
                      exact block_00376
              ·
                by_cases h380 : b<380
                ·
                  by_cases h378 : b<378
                  ·
                    have he : b=377 := by omega
                    subst b
                    change blockCheck caseLookup (64*377) Case2073.rowBlock00377=true
                    exact block_00377
                  ·
                    by_cases h379 : b<379
                    ·
                      have he : b=378 := by omega
                      subst b
                      change blockCheck caseLookup (64*378) Case2073.rowBlock00378=true
                      exact block_00378
                    ·
                      have he : b=379 := by omega
                      subst b
                      change blockCheck caseLookup (64*379) Case2073.rowBlock00379=true
                      exact block_00379
                ·
                  by_cases h381 : b<381
                  ·
                    have he : b=380 := by omega
                    subst b
                    change blockCheck caseLookup (64*380) Case2073.rowBlock00380=true
                    exact block_00380
                  ·
                    by_cases h382 : b<382
                    ·
                      have he : b=381 := by omega
                      subst b
                      change blockCheck caseLookup (64*381) Case2073.rowBlock00381=true
                      exact block_00381
                    ·
                      have he : b=382 := by omega
                      subst b
                      change blockCheck caseLookup (64*382) Case2073.rowBlock00382=true
                      exact block_00382
            ·
              by_cases h389 : b<389
              ·
                by_cases h386 : b<386
                ·
                  by_cases h384 : b<384
                  ·
                    have he : b=383 := by omega
                    subst b
                    change blockCheck caseLookup (64*383) Case2073.rowBlock00383=true
                    exact block_00383
                  ·
                    by_cases h385 : b<385
                    ·
                      have he : b=384 := by omega
                      subst b
                      change blockCheck caseLookup (64*384) Case2073.rowBlock00384=true
                      exact block_00384
                    ·
                      have he : b=385 := by omega
                      subst b
                      change blockCheck caseLookup (64*385) Case2073.rowBlock00385=true
                      exact block_00385
                ·
                  by_cases h387 : b<387
                  ·
                    have he : b=386 := by omega
                    subst b
                    change blockCheck caseLookup (64*386) Case2073.rowBlock00386=true
                    exact block_00386
                  ·
                    by_cases h388 : b<388
                    ·
                      have he : b=387 := by omega
                      subst b
                      change blockCheck caseLookup (64*387) Case2073.rowBlock00387=true
                      exact block_00387
                    ·
                      have he : b=388 := by omega
                      subst b
                      change blockCheck caseLookup (64*388) Case2073.rowBlock00388=true
                      exact block_00388
              ·
                by_cases h392 : b<392
                ·
                  by_cases h390 : b<390
                  ·
                    have he : b=389 := by omega
                    subst b
                    change blockCheck caseLookup (64*389) Case2073.rowBlock00389=true
                    exact block_00389
                  ·
                    by_cases h391 : b<391
                    ·
                      have he : b=390 := by omega
                      subst b
                      change blockCheck caseLookup (64*390) Case2073.rowBlock00390=true
                      exact block_00390
                    ·
                      have he : b=391 := by omega
                      subst b
                      change blockCheck caseLookup (64*391) Case2073.rowBlock00391=true
                      exact block_00391
                ·
                  by_cases h394 : b<394
                  ·
                    by_cases h393 : b<393
                    ·
                      have he : b=392 := by omega
                      subst b
                      change blockCheck caseLookup (64*392) Case2073.rowBlock00392=true
                      exact block_00392
                    ·
                      have he : b=393 := by omega
                      subst b
                      change blockCheck caseLookup (64*393) Case2073.rowBlock00393=true
                      exact block_00393
                  ·
                    by_cases h395 : b<395
                    ·
                      have he : b=394 := by omega
                      subst b
                      change blockCheck caseLookup (64*394) Case2073.rowBlock00394=true
                      exact block_00394
                    ·
                      have he : b=395 := by omega
                      subst b
                      change blockCheck caseLookup (64*395) Case2073.rowBlock00395=true
                      exact block_00395
  ·
    by_cases h594 : b<594
    ·
      by_cases h495 : b<495
      ·
        by_cases h445 : b<445
        ·
          by_cases h420 : b<420
          ·
            by_cases h408 : b<408
            ·
              by_cases h402 : b<402
              ·
                by_cases h399 : b<399
                ·
                  by_cases h397 : b<397
                  ·
                    have he : b=396 := by omega
                    subst b
                    change blockCheck caseLookup (64*396) Case2073.rowBlock00396=true
                    exact block_00396
                  ·
                    by_cases h398 : b<398
                    ·
                      have he : b=397 := by omega
                      subst b
                      change blockCheck caseLookup (64*397) Case2073.rowBlock00397=true
                      exact block_00397
                    ·
                      have he : b=398 := by omega
                      subst b
                      change blockCheck caseLookup (64*398) Case2073.rowBlock00398=true
                      exact block_00398
                ·
                  by_cases h400 : b<400
                  ·
                    have he : b=399 := by omega
                    subst b
                    change blockCheck caseLookup (64*399) Case2073.rowBlock00399=true
                    exact block_00399
                  ·
                    by_cases h401 : b<401
                    ·
                      have he : b=400 := by omega
                      subst b
                      change blockCheck caseLookup (64*400) Case2073.rowBlock00400=true
                      exact block_00400
                    ·
                      have he : b=401 := by omega
                      subst b
                      change blockCheck caseLookup (64*401) Case2073.rowBlock00401=true
                      exact block_00401
              ·
                by_cases h405 : b<405
                ·
                  by_cases h403 : b<403
                  ·
                    have he : b=402 := by omega
                    subst b
                    change blockCheck caseLookup (64*402) Case2073.rowBlock00402=true
                    exact block_00402
                  ·
                    by_cases h404 : b<404
                    ·
                      have he : b=403 := by omega
                      subst b
                      change blockCheck caseLookup (64*403) Case2073.rowBlock00403=true
                      exact block_00403
                    ·
                      have he : b=404 := by omega
                      subst b
                      change blockCheck caseLookup (64*404) Case2073.rowBlock00404=true
                      exact block_00404
                ·
                  by_cases h406 : b<406
                  ·
                    have he : b=405 := by omega
                    subst b
                    change blockCheck caseLookup (64*405) Case2073.rowBlock00405=true
                    exact block_00405
                  ·
                    by_cases h407 : b<407
                    ·
                      have he : b=406 := by omega
                      subst b
                      change blockCheck caseLookup (64*406) Case2073.rowBlock00406=true
                      exact block_00406
                    ·
                      have he : b=407 := by omega
                      subst b
                      change blockCheck caseLookup (64*407) Case2073.rowBlock00407=true
                      exact block_00407
            ·
              by_cases h414 : b<414
              ·
                by_cases h411 : b<411
                ·
                  by_cases h409 : b<409
                  ·
                    have he : b=408 := by omega
                    subst b
                    change blockCheck caseLookup (64*408) Case2073.rowBlock00408=true
                    exact block_00408
                  ·
                    by_cases h410 : b<410
                    ·
                      have he : b=409 := by omega
                      subst b
                      change blockCheck caseLookup (64*409) Case2073.rowBlock00409=true
                      exact block_00409
                    ·
                      have he : b=410 := by omega
                      subst b
                      change blockCheck caseLookup (64*410) Case2073.rowBlock00410=true
                      exact block_00410
                ·
                  by_cases h412 : b<412
                  ·
                    have he : b=411 := by omega
                    subst b
                    change blockCheck caseLookup (64*411) Case2073.rowBlock00411=true
                    exact block_00411
                  ·
                    by_cases h413 : b<413
                    ·
                      have he : b=412 := by omega
                      subst b
                      change blockCheck caseLookup (64*412) Case2073.rowBlock00412=true
                      exact block_00412
                    ·
                      have he : b=413 := by omega
                      subst b
                      change blockCheck caseLookup (64*413) Case2073.rowBlock00413=true
                      exact block_00413
              ·
                by_cases h417 : b<417
                ·
                  by_cases h415 : b<415
                  ·
                    have he : b=414 := by omega
                    subst b
                    change blockCheck caseLookup (64*414) Case2073.rowBlock00414=true
                    exact block_00414
                  ·
                    by_cases h416 : b<416
                    ·
                      have he : b=415 := by omega
                      subst b
                      change blockCheck caseLookup (64*415) Case2073.rowBlock00415=true
                      exact block_00415
                    ·
                      have he : b=416 := by omega
                      subst b
                      change blockCheck caseLookup (64*416) Case2073.rowBlock00416=true
                      exact block_00416
                ·
                  by_cases h418 : b<418
                  ·
                    have he : b=417 := by omega
                    subst b
                    change blockCheck caseLookup (64*417) Case2073.rowBlock00417=true
                    exact block_00417
                  ·
                    by_cases h419 : b<419
                    ·
                      have he : b=418 := by omega
                      subst b
                      change blockCheck caseLookup (64*418) Case2073.rowBlock00418=true
                      exact block_00418
                    ·
                      have he : b=419 := by omega
                      subst b
                      change blockCheck caseLookup (64*419) Case2073.rowBlock00419=true
                      exact block_00419
          ·
            by_cases h432 : b<432
            ·
              by_cases h426 : b<426
              ·
                by_cases h423 : b<423
                ·
                  by_cases h421 : b<421
                  ·
                    have he : b=420 := by omega
                    subst b
                    change blockCheck caseLookup (64*420) Case2073.rowBlock00420=true
                    exact block_00420
                  ·
                    by_cases h422 : b<422
                    ·
                      have he : b=421 := by omega
                      subst b
                      change blockCheck caseLookup (64*421) Case2073.rowBlock00421=true
                      exact block_00421
                    ·
                      have he : b=422 := by omega
                      subst b
                      change blockCheck caseLookup (64*422) Case2073.rowBlock00422=true
                      exact block_00422
                ·
                  by_cases h424 : b<424
                  ·
                    have he : b=423 := by omega
                    subst b
                    change blockCheck caseLookup (64*423) Case2073.rowBlock00423=true
                    exact block_00423
                  ·
                    by_cases h425 : b<425
                    ·
                      have he : b=424 := by omega
                      subst b
                      change blockCheck caseLookup (64*424) Case2073.rowBlock00424=true
                      exact block_00424
                    ·
                      have he : b=425 := by omega
                      subst b
                      change blockCheck caseLookup (64*425) Case2073.rowBlock00425=true
                      exact block_00425
              ·
                by_cases h429 : b<429
                ·
                  by_cases h427 : b<427
                  ·
                    have he : b=426 := by omega
                    subst b
                    change blockCheck caseLookup (64*426) Case2073.rowBlock00426=true
                    exact block_00426
                  ·
                    by_cases h428 : b<428
                    ·
                      have he : b=427 := by omega
                      subst b
                      change blockCheck caseLookup (64*427) Case2073.rowBlock00427=true
                      exact block_00427
                    ·
                      have he : b=428 := by omega
                      subst b
                      change blockCheck caseLookup (64*428) Case2073.rowBlock00428=true
                      exact block_00428
                ·
                  by_cases h430 : b<430
                  ·
                    have he : b=429 := by omega
                    subst b
                    change blockCheck caseLookup (64*429) Case2073.rowBlock00429=true
                    exact block_00429
                  ·
                    by_cases h431 : b<431
                    ·
                      have he : b=430 := by omega
                      subst b
                      change blockCheck caseLookup (64*430) Case2073.rowBlock00430=true
                      exact block_00430
                    ·
                      have he : b=431 := by omega
                      subst b
                      change blockCheck caseLookup (64*431) Case2073.rowBlock00431=true
                      exact block_00431
            ·
              by_cases h438 : b<438
              ·
                by_cases h435 : b<435
                ·
                  by_cases h433 : b<433
                  ·
                    have he : b=432 := by omega
                    subst b
                    change blockCheck caseLookup (64*432) Case2073.rowBlock00432=true
                    exact block_00432
                  ·
                    by_cases h434 : b<434
                    ·
                      have he : b=433 := by omega
                      subst b
                      change blockCheck caseLookup (64*433) Case2073.rowBlock00433=true
                      exact block_00433
                    ·
                      have he : b=434 := by omega
                      subst b
                      change blockCheck caseLookup (64*434) Case2073.rowBlock00434=true
                      exact block_00434
                ·
                  by_cases h436 : b<436
                  ·
                    have he : b=435 := by omega
                    subst b
                    change blockCheck caseLookup (64*435) Case2073.rowBlock00435=true
                    exact block_00435
                  ·
                    by_cases h437 : b<437
                    ·
                      have he : b=436 := by omega
                      subst b
                      change blockCheck caseLookup (64*436) Case2073.rowBlock00436=true
                      exact block_00436
                    ·
                      have he : b=437 := by omega
                      subst b
                      change blockCheck caseLookup (64*437) Case2073.rowBlock00437=true
                      exact block_00437
              ·
                by_cases h441 : b<441
                ·
                  by_cases h439 : b<439
                  ·
                    have he : b=438 := by omega
                    subst b
                    change blockCheck caseLookup (64*438) Case2073.rowBlock00438=true
                    exact block_00438
                  ·
                    by_cases h440 : b<440
                    ·
                      have he : b=439 := by omega
                      subst b
                      change blockCheck caseLookup (64*439) Case2073.rowBlock00439=true
                      exact block_00439
                    ·
                      have he : b=440 := by omega
                      subst b
                      change blockCheck caseLookup (64*440) Case2073.rowBlock00440=true
                      exact block_00440
                ·
                  by_cases h443 : b<443
                  ·
                    by_cases h442 : b<442
                    ·
                      have he : b=441 := by omega
                      subst b
                      change blockCheck caseLookup (64*441) Case2073.rowBlock00441=true
                      exact block_00441
                    ·
                      have he : b=442 := by omega
                      subst b
                      change blockCheck caseLookup (64*442) Case2073.rowBlock00442=true
                      exact block_00442
                  ·
                    by_cases h444 : b<444
                    ·
                      have he : b=443 := by omega
                      subst b
                      change blockCheck caseLookup (64*443) Case2073.rowBlock00443=true
                      exact block_00443
                    ·
                      have he : b=444 := by omega
                      subst b
                      change blockCheck caseLookup (64*444) Case2073.rowBlock00444=true
                      exact block_00444
        ·
          by_cases h470 : b<470
          ·
            by_cases h457 : b<457
            ·
              by_cases h451 : b<451
              ·
                by_cases h448 : b<448
                ·
                  by_cases h446 : b<446
                  ·
                    have he : b=445 := by omega
                    subst b
                    change blockCheck caseLookup (64*445) Case2073.rowBlock00445=true
                    exact block_00445
                  ·
                    by_cases h447 : b<447
                    ·
                      have he : b=446 := by omega
                      subst b
                      change blockCheck caseLookup (64*446) Case2073.rowBlock00446=true
                      exact block_00446
                    ·
                      have he : b=447 := by omega
                      subst b
                      change blockCheck caseLookup (64*447) Case2073.rowBlock00447=true
                      exact block_00447
                ·
                  by_cases h449 : b<449
                  ·
                    have he : b=448 := by omega
                    subst b
                    change blockCheck caseLookup (64*448) Case2073.rowBlock00448=true
                    exact block_00448
                  ·
                    by_cases h450 : b<450
                    ·
                      have he : b=449 := by omega
                      subst b
                      change blockCheck caseLookup (64*449) Case2073.rowBlock00449=true
                      exact block_00449
                    ·
                      have he : b=450 := by omega
                      subst b
                      change blockCheck caseLookup (64*450) Case2073.rowBlock00450=true
                      exact block_00450
              ·
                by_cases h454 : b<454
                ·
                  by_cases h452 : b<452
                  ·
                    have he : b=451 := by omega
                    subst b
                    change blockCheck caseLookup (64*451) Case2073.rowBlock00451=true
                    exact block_00451
                  ·
                    by_cases h453 : b<453
                    ·
                      have he : b=452 := by omega
                      subst b
                      change blockCheck caseLookup (64*452) Case2073.rowBlock00452=true
                      exact block_00452
                    ·
                      have he : b=453 := by omega
                      subst b
                      change blockCheck caseLookup (64*453) Case2073.rowBlock00453=true
                      exact block_00453
                ·
                  by_cases h455 : b<455
                  ·
                    have he : b=454 := by omega
                    subst b
                    change blockCheck caseLookup (64*454) Case2073.rowBlock00454=true
                    exact block_00454
                  ·
                    by_cases h456 : b<456
                    ·
                      have he : b=455 := by omega
                      subst b
                      change blockCheck caseLookup (64*455) Case2073.rowBlock00455=true
                      exact block_00455
                    ·
                      have he : b=456 := by omega
                      subst b
                      change blockCheck caseLookup (64*456) Case2073.rowBlock00456=true
                      exact block_00456
            ·
              by_cases h463 : b<463
              ·
                by_cases h460 : b<460
                ·
                  by_cases h458 : b<458
                  ·
                    have he : b=457 := by omega
                    subst b
                    change blockCheck caseLookup (64*457) Case2073.rowBlock00457=true
                    exact block_00457
                  ·
                    by_cases h459 : b<459
                    ·
                      have he : b=458 := by omega
                      subst b
                      change blockCheck caseLookup (64*458) Case2073.rowBlock00458=true
                      exact block_00458
                    ·
                      have he : b=459 := by omega
                      subst b
                      change blockCheck caseLookup (64*459) Case2073.rowBlock00459=true
                      exact block_00459
                ·
                  by_cases h461 : b<461
                  ·
                    have he : b=460 := by omega
                    subst b
                    change blockCheck caseLookup (64*460) Case2073.rowBlock00460=true
                    exact block_00460
                  ·
                    by_cases h462 : b<462
                    ·
                      have he : b=461 := by omega
                      subst b
                      change blockCheck caseLookup (64*461) Case2073.rowBlock00461=true
                      exact block_00461
                    ·
                      have he : b=462 := by omega
                      subst b
                      change blockCheck caseLookup (64*462) Case2073.rowBlock00462=true
                      exact block_00462
              ·
                by_cases h466 : b<466
                ·
                  by_cases h464 : b<464
                  ·
                    have he : b=463 := by omega
                    subst b
                    change blockCheck caseLookup (64*463) Case2073.rowBlock00463=true
                    exact block_00463
                  ·
                    by_cases h465 : b<465
                    ·
                      have he : b=464 := by omega
                      subst b
                      change blockCheck caseLookup (64*464) Case2073.rowBlock00464=true
                      exact block_00464
                    ·
                      have he : b=465 := by omega
                      subst b
                      change blockCheck caseLookup (64*465) Case2073.rowBlock00465=true
                      exact block_00465
                ·
                  by_cases h468 : b<468
                  ·
                    by_cases h467 : b<467
                    ·
                      have he : b=466 := by omega
                      subst b
                      change blockCheck caseLookup (64*466) Case2073.rowBlock00466=true
                      exact block_00466
                    ·
                      have he : b=467 := by omega
                      subst b
                      change blockCheck caseLookup (64*467) Case2073.rowBlock00467=true
                      exact block_00467
                  ·
                    by_cases h469 : b<469
                    ·
                      have he : b=468 := by omega
                      subst b
                      change blockCheck caseLookup (64*468) Case2073.rowBlock00468=true
                      exact block_00468
                    ·
                      have he : b=469 := by omega
                      subst b
                      change blockCheck caseLookup (64*469) Case2073.rowBlock00469=true
                      exact block_00469
          ·
            by_cases h482 : b<482
            ·
              by_cases h476 : b<476
              ·
                by_cases h473 : b<473
                ·
                  by_cases h471 : b<471
                  ·
                    have he : b=470 := by omega
                    subst b
                    change blockCheck caseLookup (64*470) Case2073.rowBlock00470=true
                    exact block_00470
                  ·
                    by_cases h472 : b<472
                    ·
                      have he : b=471 := by omega
                      subst b
                      change blockCheck caseLookup (64*471) Case2073.rowBlock00471=true
                      exact block_00471
                    ·
                      have he : b=472 := by omega
                      subst b
                      change blockCheck caseLookup (64*472) Case2073.rowBlock00472=true
                      exact block_00472
                ·
                  by_cases h474 : b<474
                  ·
                    have he : b=473 := by omega
                    subst b
                    change blockCheck caseLookup (64*473) Case2073.rowBlock00473=true
                    exact block_00473
                  ·
                    by_cases h475 : b<475
                    ·
                      have he : b=474 := by omega
                      subst b
                      change blockCheck caseLookup (64*474) Case2073.rowBlock00474=true
                      exact block_00474
                    ·
                      have he : b=475 := by omega
                      subst b
                      change blockCheck caseLookup (64*475) Case2073.rowBlock00475=true
                      exact block_00475
              ·
                by_cases h479 : b<479
                ·
                  by_cases h477 : b<477
                  ·
                    have he : b=476 := by omega
                    subst b
                    change blockCheck caseLookup (64*476) Case2073.rowBlock00476=true
                    exact block_00476
                  ·
                    by_cases h478 : b<478
                    ·
                      have he : b=477 := by omega
                      subst b
                      change blockCheck caseLookup (64*477) Case2073.rowBlock00477=true
                      exact block_00477
                    ·
                      have he : b=478 := by omega
                      subst b
                      change blockCheck caseLookup (64*478) Case2073.rowBlock00478=true
                      exact block_00478
                ·
                  by_cases h480 : b<480
                  ·
                    have he : b=479 := by omega
                    subst b
                    change blockCheck caseLookup (64*479) Case2073.rowBlock00479=true
                    exact block_00479
                  ·
                    by_cases h481 : b<481
                    ·
                      have he : b=480 := by omega
                      subst b
                      change blockCheck caseLookup (64*480) Case2073.rowBlock00480=true
                      exact block_00480
                    ·
                      have he : b=481 := by omega
                      subst b
                      change blockCheck caseLookup (64*481) Case2073.rowBlock00481=true
                      exact block_00481
            ·
              by_cases h488 : b<488
              ·
                by_cases h485 : b<485
                ·
                  by_cases h483 : b<483
                  ·
                    have he : b=482 := by omega
                    subst b
                    change blockCheck caseLookup (64*482) Case2073.rowBlock00482=true
                    exact block_00482
                  ·
                    by_cases h484 : b<484
                    ·
                      have he : b=483 := by omega
                      subst b
                      change blockCheck caseLookup (64*483) Case2073.rowBlock00483=true
                      exact block_00483
                    ·
                      have he : b=484 := by omega
                      subst b
                      change blockCheck caseLookup (64*484) Case2073.rowBlock00484=true
                      exact block_00484
                ·
                  by_cases h486 : b<486
                  ·
                    have he : b=485 := by omega
                    subst b
                    change blockCheck caseLookup (64*485) Case2073.rowBlock00485=true
                    exact block_00485
                  ·
                    by_cases h487 : b<487
                    ·
                      have he : b=486 := by omega
                      subst b
                      change blockCheck caseLookup (64*486) Case2073.rowBlock00486=true
                      exact block_00486
                    ·
                      have he : b=487 := by omega
                      subst b
                      change blockCheck caseLookup (64*487) Case2073.rowBlock00487=true
                      exact block_00487
              ·
                by_cases h491 : b<491
                ·
                  by_cases h489 : b<489
                  ·
                    have he : b=488 := by omega
                    subst b
                    change blockCheck caseLookup (64*488) Case2073.rowBlock00488=true
                    exact block_00488
                  ·
                    by_cases h490 : b<490
                    ·
                      have he : b=489 := by omega
                      subst b
                      change blockCheck caseLookup (64*489) Case2073.rowBlock00489=true
                      exact block_00489
                    ·
                      have he : b=490 := by omega
                      subst b
                      change blockCheck caseLookup (64*490) Case2073.rowBlock00490=true
                      exact block_00490
                ·
                  by_cases h493 : b<493
                  ·
                    by_cases h492 : b<492
                    ·
                      have he : b=491 := by omega
                      subst b
                      change blockCheck caseLookup (64*491) Case2073.rowBlock00491=true
                      exact block_00491
                    ·
                      have he : b=492 := by omega
                      subst b
                      change blockCheck caseLookup (64*492) Case2073.rowBlock00492=true
                      exact block_00492
                  ·
                    by_cases h494 : b<494
                    ·
                      have he : b=493 := by omega
                      subst b
                      change blockCheck caseLookup (64*493) Case2073.rowBlock00493=true
                      exact block_00493
                    ·
                      have he : b=494 := by omega
                      subst b
                      change blockCheck caseLookup (64*494) Case2073.rowBlock00494=true
                      exact block_00494
      ·
        by_cases h544 : b<544
        ·
          by_cases h519 : b<519
          ·
            by_cases h507 : b<507
            ·
              by_cases h501 : b<501
              ·
                by_cases h498 : b<498
                ·
                  by_cases h496 : b<496
                  ·
                    have he : b=495 := by omega
                    subst b
                    change blockCheck caseLookup (64*495) Case2073.rowBlock00495=true
                    exact block_00495
                  ·
                    by_cases h497 : b<497
                    ·
                      have he : b=496 := by omega
                      subst b
                      change blockCheck caseLookup (64*496) Case2073.rowBlock00496=true
                      exact block_00496
                    ·
                      have he : b=497 := by omega
                      subst b
                      change blockCheck caseLookup (64*497) Case2073.rowBlock00497=true
                      exact block_00497
                ·
                  by_cases h499 : b<499
                  ·
                    have he : b=498 := by omega
                    subst b
                    change blockCheck caseLookup (64*498) Case2073.rowBlock00498=true
                    exact block_00498
                  ·
                    by_cases h500 : b<500
                    ·
                      have he : b=499 := by omega
                      subst b
                      change blockCheck caseLookup (64*499) Case2073.rowBlock00499=true
                      exact block_00499
                    ·
                      have he : b=500 := by omega
                      subst b
                      change blockCheck caseLookup (64*500) Case2073.rowBlock00500=true
                      exact block_00500
              ·
                by_cases h504 : b<504
                ·
                  by_cases h502 : b<502
                  ·
                    have he : b=501 := by omega
                    subst b
                    change blockCheck caseLookup (64*501) Case2073.rowBlock00501=true
                    exact block_00501
                  ·
                    by_cases h503 : b<503
                    ·
                      have he : b=502 := by omega
                      subst b
                      change blockCheck caseLookup (64*502) Case2073.rowBlock00502=true
                      exact block_00502
                    ·
                      have he : b=503 := by omega
                      subst b
                      change blockCheck caseLookup (64*503) Case2073.rowBlock00503=true
                      exact block_00503
                ·
                  by_cases h505 : b<505
                  ·
                    have he : b=504 := by omega
                    subst b
                    change blockCheck caseLookup (64*504) Case2073.rowBlock00504=true
                    exact block_00504
                  ·
                    by_cases h506 : b<506
                    ·
                      have he : b=505 := by omega
                      subst b
                      change blockCheck caseLookup (64*505) Case2073.rowBlock00505=true
                      exact block_00505
                    ·
                      have he : b=506 := by omega
                      subst b
                      change blockCheck caseLookup (64*506) Case2073.rowBlock00506=true
                      exact block_00506
            ·
              by_cases h513 : b<513
              ·
                by_cases h510 : b<510
                ·
                  by_cases h508 : b<508
                  ·
                    have he : b=507 := by omega
                    subst b
                    change blockCheck caseLookup (64*507) Case2073.rowBlock00507=true
                    exact block_00507
                  ·
                    by_cases h509 : b<509
                    ·
                      have he : b=508 := by omega
                      subst b
                      change blockCheck caseLookup (64*508) Case2073.rowBlock00508=true
                      exact block_00508
                    ·
                      have he : b=509 := by omega
                      subst b
                      change blockCheck caseLookup (64*509) Case2073.rowBlock00509=true
                      exact block_00509
                ·
                  by_cases h511 : b<511
                  ·
                    have he : b=510 := by omega
                    subst b
                    change blockCheck caseLookup (64*510) Case2073.rowBlock00510=true
                    exact block_00510
                  ·
                    by_cases h512 : b<512
                    ·
                      have he : b=511 := by omega
                      subst b
                      change blockCheck caseLookup (64*511) Case2073.rowBlock00511=true
                      exact block_00511
                    ·
                      have he : b=512 := by omega
                      subst b
                      change blockCheck caseLookup (64*512) Case2073.rowBlock00512=true
                      exact block_00512
              ·
                by_cases h516 : b<516
                ·
                  by_cases h514 : b<514
                  ·
                    have he : b=513 := by omega
                    subst b
                    change blockCheck caseLookup (64*513) Case2073.rowBlock00513=true
                    exact block_00513
                  ·
                    by_cases h515 : b<515
                    ·
                      have he : b=514 := by omega
                      subst b
                      change blockCheck caseLookup (64*514) Case2073.rowBlock00514=true
                      exact block_00514
                    ·
                      have he : b=515 := by omega
                      subst b
                      change blockCheck caseLookup (64*515) Case2073.rowBlock00515=true
                      exact block_00515
                ·
                  by_cases h517 : b<517
                  ·
                    have he : b=516 := by omega
                    subst b
                    change blockCheck caseLookup (64*516) Case2073.rowBlock00516=true
                    exact block_00516
                  ·
                    by_cases h518 : b<518
                    ·
                      have he : b=517 := by omega
                      subst b
                      change blockCheck caseLookup (64*517) Case2073.rowBlock00517=true
                      exact block_00517
                    ·
                      have he : b=518 := by omega
                      subst b
                      change blockCheck caseLookup (64*518) Case2073.rowBlock00518=true
                      exact block_00518
          ·
            by_cases h531 : b<531
            ·
              by_cases h525 : b<525
              ·
                by_cases h522 : b<522
                ·
                  by_cases h520 : b<520
                  ·
                    have he : b=519 := by omega
                    subst b
                    change blockCheck caseLookup (64*519) Case2073.rowBlock00519=true
                    exact block_00519
                  ·
                    by_cases h521 : b<521
                    ·
                      have he : b=520 := by omega
                      subst b
                      change blockCheck caseLookup (64*520) Case2073.rowBlock00520=true
                      exact block_00520
                    ·
                      have he : b=521 := by omega
                      subst b
                      change blockCheck caseLookup (64*521) Case2073.rowBlock00521=true
                      exact block_00521
                ·
                  by_cases h523 : b<523
                  ·
                    have he : b=522 := by omega
                    subst b
                    change blockCheck caseLookup (64*522) Case2073.rowBlock00522=true
                    exact block_00522
                  ·
                    by_cases h524 : b<524
                    ·
                      have he : b=523 := by omega
                      subst b
                      change blockCheck caseLookup (64*523) Case2073.rowBlock00523=true
                      exact block_00523
                    ·
                      have he : b=524 := by omega
                      subst b
                      change blockCheck caseLookup (64*524) Case2073.rowBlock00524=true
                      exact block_00524
              ·
                by_cases h528 : b<528
                ·
                  by_cases h526 : b<526
                  ·
                    have he : b=525 := by omega
                    subst b
                    change blockCheck caseLookup (64*525) Case2073.rowBlock00525=true
                    exact block_00525
                  ·
                    by_cases h527 : b<527
                    ·
                      have he : b=526 := by omega
                      subst b
                      change blockCheck caseLookup (64*526) Case2073.rowBlock00526=true
                      exact block_00526
                    ·
                      have he : b=527 := by omega
                      subst b
                      change blockCheck caseLookup (64*527) Case2073.rowBlock00527=true
                      exact block_00527
                ·
                  by_cases h529 : b<529
                  ·
                    have he : b=528 := by omega
                    subst b
                    change blockCheck caseLookup (64*528) Case2073.rowBlock00528=true
                    exact block_00528
                  ·
                    by_cases h530 : b<530
                    ·
                      have he : b=529 := by omega
                      subst b
                      change blockCheck caseLookup (64*529) Case2073.rowBlock00529=true
                      exact block_00529
                    ·
                      have he : b=530 := by omega
                      subst b
                      change blockCheck caseLookup (64*530) Case2073.rowBlock00530=true
                      exact block_00530
            ·
              by_cases h537 : b<537
              ·
                by_cases h534 : b<534
                ·
                  by_cases h532 : b<532
                  ·
                    have he : b=531 := by omega
                    subst b
                    change blockCheck caseLookup (64*531) Case2073.rowBlock00531=true
                    exact block_00531
                  ·
                    by_cases h533 : b<533
                    ·
                      have he : b=532 := by omega
                      subst b
                      change blockCheck caseLookup (64*532) Case2073.rowBlock00532=true
                      exact block_00532
                    ·
                      have he : b=533 := by omega
                      subst b
                      change blockCheck caseLookup (64*533) Case2073.rowBlock00533=true
                      exact block_00533
                ·
                  by_cases h535 : b<535
                  ·
                    have he : b=534 := by omega
                    subst b
                    change blockCheck caseLookup (64*534) Case2073.rowBlock00534=true
                    exact block_00534
                  ·
                    by_cases h536 : b<536
                    ·
                      have he : b=535 := by omega
                      subst b
                      change blockCheck caseLookup (64*535) Case2073.rowBlock00535=true
                      exact block_00535
                    ·
                      have he : b=536 := by omega
                      subst b
                      change blockCheck caseLookup (64*536) Case2073.rowBlock00536=true
                      exact block_00536
              ·
                by_cases h540 : b<540
                ·
                  by_cases h538 : b<538
                  ·
                    have he : b=537 := by omega
                    subst b
                    change blockCheck caseLookup (64*537) Case2073.rowBlock00537=true
                    exact block_00537
                  ·
                    by_cases h539 : b<539
                    ·
                      have he : b=538 := by omega
                      subst b
                      change blockCheck caseLookup (64*538) Case2073.rowBlock00538=true
                      exact block_00538
                    ·
                      have he : b=539 := by omega
                      subst b
                      change blockCheck caseLookup (64*539) Case2073.rowBlock00539=true
                      exact block_00539
                ·
                  by_cases h542 : b<542
                  ·
                    by_cases h541 : b<541
                    ·
                      have he : b=540 := by omega
                      subst b
                      change blockCheck caseLookup (64*540) Case2073.rowBlock00540=true
                      exact block_00540
                    ·
                      have he : b=541 := by omega
                      subst b
                      change blockCheck caseLookup (64*541) Case2073.rowBlock00541=true
                      exact block_00541
                  ·
                    by_cases h543 : b<543
                    ·
                      have he : b=542 := by omega
                      subst b
                      change blockCheck caseLookup (64*542) Case2073.rowBlock00542=true
                      exact block_00542
                    ·
                      have he : b=543 := by omega
                      subst b
                      change blockCheck caseLookup (64*543) Case2073.rowBlock00543=true
                      exact block_00543
        ·
          by_cases h569 : b<569
          ·
            by_cases h556 : b<556
            ·
              by_cases h550 : b<550
              ·
                by_cases h547 : b<547
                ·
                  by_cases h545 : b<545
                  ·
                    have he : b=544 := by omega
                    subst b
                    change blockCheck caseLookup (64*544) Case2073.rowBlock00544=true
                    exact block_00544
                  ·
                    by_cases h546 : b<546
                    ·
                      have he : b=545 := by omega
                      subst b
                      change blockCheck caseLookup (64*545) Case2073.rowBlock00545=true
                      exact block_00545
                    ·
                      have he : b=546 := by omega
                      subst b
                      change blockCheck caseLookup (64*546) Case2073.rowBlock00546=true
                      exact block_00546
                ·
                  by_cases h548 : b<548
                  ·
                    have he : b=547 := by omega
                    subst b
                    change blockCheck caseLookup (64*547) Case2073.rowBlock00547=true
                    exact block_00547
                  ·
                    by_cases h549 : b<549
                    ·
                      have he : b=548 := by omega
                      subst b
                      change blockCheck caseLookup (64*548) Case2073.rowBlock00548=true
                      exact block_00548
                    ·
                      have he : b=549 := by omega
                      subst b
                      change blockCheck caseLookup (64*549) Case2073.rowBlock00549=true
                      exact block_00549
              ·
                by_cases h553 : b<553
                ·
                  by_cases h551 : b<551
                  ·
                    have he : b=550 := by omega
                    subst b
                    change blockCheck caseLookup (64*550) Case2073.rowBlock00550=true
                    exact block_00550
                  ·
                    by_cases h552 : b<552
                    ·
                      have he : b=551 := by omega
                      subst b
                      change blockCheck caseLookup (64*551) Case2073.rowBlock00551=true
                      exact block_00551
                    ·
                      have he : b=552 := by omega
                      subst b
                      change blockCheck caseLookup (64*552) Case2073.rowBlock00552=true
                      exact block_00552
                ·
                  by_cases h554 : b<554
                  ·
                    have he : b=553 := by omega
                    subst b
                    change blockCheck caseLookup (64*553) Case2073.rowBlock00553=true
                    exact block_00553
                  ·
                    by_cases h555 : b<555
                    ·
                      have he : b=554 := by omega
                      subst b
                      change blockCheck caseLookup (64*554) Case2073.rowBlock00554=true
                      exact block_00554
                    ·
                      have he : b=555 := by omega
                      subst b
                      change blockCheck caseLookup (64*555) Case2073.rowBlock00555=true
                      exact block_00555
            ·
              by_cases h562 : b<562
              ·
                by_cases h559 : b<559
                ·
                  by_cases h557 : b<557
                  ·
                    have he : b=556 := by omega
                    subst b
                    change blockCheck caseLookup (64*556) Case2073.rowBlock00556=true
                    exact block_00556
                  ·
                    by_cases h558 : b<558
                    ·
                      have he : b=557 := by omega
                      subst b
                      change blockCheck caseLookup (64*557) Case2073.rowBlock00557=true
                      exact block_00557
                    ·
                      have he : b=558 := by omega
                      subst b
                      change blockCheck caseLookup (64*558) Case2073.rowBlock00558=true
                      exact block_00558
                ·
                  by_cases h560 : b<560
                  ·
                    have he : b=559 := by omega
                    subst b
                    change blockCheck caseLookup (64*559) Case2073.rowBlock00559=true
                    exact block_00559
                  ·
                    by_cases h561 : b<561
                    ·
                      have he : b=560 := by omega
                      subst b
                      change blockCheck caseLookup (64*560) Case2073.rowBlock00560=true
                      exact block_00560
                    ·
                      have he : b=561 := by omega
                      subst b
                      change blockCheck caseLookup (64*561) Case2073.rowBlock00561=true
                      exact block_00561
              ·
                by_cases h565 : b<565
                ·
                  by_cases h563 : b<563
                  ·
                    have he : b=562 := by omega
                    subst b
                    change blockCheck caseLookup (64*562) Case2073.rowBlock00562=true
                    exact block_00562
                  ·
                    by_cases h564 : b<564
                    ·
                      have he : b=563 := by omega
                      subst b
                      change blockCheck caseLookup (64*563) Case2073.rowBlock00563=true
                      exact block_00563
                    ·
                      have he : b=564 := by omega
                      subst b
                      change blockCheck caseLookup (64*564) Case2073.rowBlock00564=true
                      exact block_00564
                ·
                  by_cases h567 : b<567
                  ·
                    by_cases h566 : b<566
                    ·
                      have he : b=565 := by omega
                      subst b
                      change blockCheck caseLookup (64*565) Case2073.rowBlock00565=true
                      exact block_00565
                    ·
                      have he : b=566 := by omega
                      subst b
                      change blockCheck caseLookup (64*566) Case2073.rowBlock00566=true
                      exact block_00566
                  ·
                    by_cases h568 : b<568
                    ·
                      have he : b=567 := by omega
                      subst b
                      change blockCheck caseLookup (64*567) Case2073.rowBlock00567=true
                      exact block_00567
                    ·
                      have he : b=568 := by omega
                      subst b
                      change blockCheck caseLookup (64*568) Case2073.rowBlock00568=true
                      exact block_00568
          ·
            by_cases h581 : b<581
            ·
              by_cases h575 : b<575
              ·
                by_cases h572 : b<572
                ·
                  by_cases h570 : b<570
                  ·
                    have he : b=569 := by omega
                    subst b
                    change blockCheck caseLookup (64*569) Case2073.rowBlock00569=true
                    exact block_00569
                  ·
                    by_cases h571 : b<571
                    ·
                      have he : b=570 := by omega
                      subst b
                      change blockCheck caseLookup (64*570) Case2073.rowBlock00570=true
                      exact block_00570
                    ·
                      have he : b=571 := by omega
                      subst b
                      change blockCheck caseLookup (64*571) Case2073.rowBlock00571=true
                      exact block_00571
                ·
                  by_cases h573 : b<573
                  ·
                    have he : b=572 := by omega
                    subst b
                    change blockCheck caseLookup (64*572) Case2073.rowBlock00572=true
                    exact block_00572
                  ·
                    by_cases h574 : b<574
                    ·
                      have he : b=573 := by omega
                      subst b
                      change blockCheck caseLookup (64*573) Case2073.rowBlock00573=true
                      exact block_00573
                    ·
                      have he : b=574 := by omega
                      subst b
                      change blockCheck caseLookup (64*574) Case2073.rowBlock00574=true
                      exact block_00574
              ·
                by_cases h578 : b<578
                ·
                  by_cases h576 : b<576
                  ·
                    have he : b=575 := by omega
                    subst b
                    change blockCheck caseLookup (64*575) Case2073.rowBlock00575=true
                    exact block_00575
                  ·
                    by_cases h577 : b<577
                    ·
                      have he : b=576 := by omega
                      subst b
                      change blockCheck caseLookup (64*576) Case2073.rowBlock00576=true
                      exact block_00576
                    ·
                      have he : b=577 := by omega
                      subst b
                      change blockCheck caseLookup (64*577) Case2073.rowBlock00577=true
                      exact block_00577
                ·
                  by_cases h579 : b<579
                  ·
                    have he : b=578 := by omega
                    subst b
                    change blockCheck caseLookup (64*578) Case2073.rowBlock00578=true
                    exact block_00578
                  ·
                    by_cases h580 : b<580
                    ·
                      have he : b=579 := by omega
                      subst b
                      change blockCheck caseLookup (64*579) Case2073.rowBlock00579=true
                      exact block_00579
                    ·
                      have he : b=580 := by omega
                      subst b
                      change blockCheck caseLookup (64*580) Case2073.rowBlock00580=true
                      exact block_00580
            ·
              by_cases h587 : b<587
              ·
                by_cases h584 : b<584
                ·
                  by_cases h582 : b<582
                  ·
                    have he : b=581 := by omega
                    subst b
                    change blockCheck caseLookup (64*581) Case2073.rowBlock00581=true
                    exact block_00581
                  ·
                    by_cases h583 : b<583
                    ·
                      have he : b=582 := by omega
                      subst b
                      change blockCheck caseLookup (64*582) Case2073.rowBlock00582=true
                      exact block_00582
                    ·
                      have he : b=583 := by omega
                      subst b
                      change blockCheck caseLookup (64*583) Case2073.rowBlock00583=true
                      exact block_00583
                ·
                  by_cases h585 : b<585
                  ·
                    have he : b=584 := by omega
                    subst b
                    change blockCheck caseLookup (64*584) Case2073.rowBlock00584=true
                    exact block_00584
                  ·
                    by_cases h586 : b<586
                    ·
                      have he : b=585 := by omega
                      subst b
                      change blockCheck caseLookup (64*585) Case2073.rowBlock00585=true
                      exact block_00585
                    ·
                      have he : b=586 := by omega
                      subst b
                      change blockCheck caseLookup (64*586) Case2073.rowBlock00586=true
                      exact block_00586
              ·
                by_cases h590 : b<590
                ·
                  by_cases h588 : b<588
                  ·
                    have he : b=587 := by omega
                    subst b
                    change blockCheck caseLookup (64*587) Case2073.rowBlock00587=true
                    exact block_00587
                  ·
                    by_cases h589 : b<589
                    ·
                      have he : b=588 := by omega
                      subst b
                      change blockCheck caseLookup (64*588) Case2073.rowBlock00588=true
                      exact block_00588
                    ·
                      have he : b=589 := by omega
                      subst b
                      change blockCheck caseLookup (64*589) Case2073.rowBlock00589=true
                      exact block_00589
                ·
                  by_cases h592 : b<592
                  ·
                    by_cases h591 : b<591
                    ·
                      have he : b=590 := by omega
                      subst b
                      change blockCheck caseLookup (64*590) Case2073.rowBlock00590=true
                      exact block_00590
                    ·
                      have he : b=591 := by omega
                      subst b
                      change blockCheck caseLookup (64*591) Case2073.rowBlock00591=true
                      exact block_00591
                  ·
                    by_cases h593 : b<593
                    ·
                      have he : b=592 := by omega
                      subst b
                      change blockCheck caseLookup (64*592) Case2073.rowBlock00592=true
                      exact block_00592
                    ·
                      have he : b=593 := by omega
                      subst b
                      change blockCheck caseLookup (64*593) Case2073.rowBlock00593=true
                      exact block_00593
    ·
      by_cases h693 : b<693
      ·
        by_cases h643 : b<643
        ·
          by_cases h618 : b<618
          ·
            by_cases h606 : b<606
            ·
              by_cases h600 : b<600
              ·
                by_cases h597 : b<597
                ·
                  by_cases h595 : b<595
                  ·
                    have he : b=594 := by omega
                    subst b
                    change blockCheck caseLookup (64*594) Case2073.rowBlock00594=true
                    exact block_00594
                  ·
                    by_cases h596 : b<596
                    ·
                      have he : b=595 := by omega
                      subst b
                      change blockCheck caseLookup (64*595) Case2073.rowBlock00595=true
                      exact block_00595
                    ·
                      have he : b=596 := by omega
                      subst b
                      change blockCheck caseLookup (64*596) Case2073.rowBlock00596=true
                      exact block_00596
                ·
                  by_cases h598 : b<598
                  ·
                    have he : b=597 := by omega
                    subst b
                    change blockCheck caseLookup (64*597) Case2073.rowBlock00597=true
                    exact block_00597
                  ·
                    by_cases h599 : b<599
                    ·
                      have he : b=598 := by omega
                      subst b
                      change blockCheck caseLookup (64*598) Case2073.rowBlock00598=true
                      exact block_00598
                    ·
                      have he : b=599 := by omega
                      subst b
                      change blockCheck caseLookup (64*599) Case2073.rowBlock00599=true
                      exact block_00599
              ·
                by_cases h603 : b<603
                ·
                  by_cases h601 : b<601
                  ·
                    have he : b=600 := by omega
                    subst b
                    change blockCheck caseLookup (64*600) Case2073.rowBlock00600=true
                    exact block_00600
                  ·
                    by_cases h602 : b<602
                    ·
                      have he : b=601 := by omega
                      subst b
                      change blockCheck caseLookup (64*601) Case2073.rowBlock00601=true
                      exact block_00601
                    ·
                      have he : b=602 := by omega
                      subst b
                      change blockCheck caseLookup (64*602) Case2073.rowBlock00602=true
                      exact block_00602
                ·
                  by_cases h604 : b<604
                  ·
                    have he : b=603 := by omega
                    subst b
                    change blockCheck caseLookup (64*603) Case2073.rowBlock00603=true
                    exact block_00603
                  ·
                    by_cases h605 : b<605
                    ·
                      have he : b=604 := by omega
                      subst b
                      change blockCheck caseLookup (64*604) Case2073.rowBlock00604=true
                      exact block_00604
                    ·
                      have he : b=605 := by omega
                      subst b
                      change blockCheck caseLookup (64*605) Case2073.rowBlock00605=true
                      exact block_00605
            ·
              by_cases h612 : b<612
              ·
                by_cases h609 : b<609
                ·
                  by_cases h607 : b<607
                  ·
                    have he : b=606 := by omega
                    subst b
                    change blockCheck caseLookup (64*606) Case2073.rowBlock00606=true
                    exact block_00606
                  ·
                    by_cases h608 : b<608
                    ·
                      have he : b=607 := by omega
                      subst b
                      change blockCheck caseLookup (64*607) Case2073.rowBlock00607=true
                      exact block_00607
                    ·
                      have he : b=608 := by omega
                      subst b
                      change blockCheck caseLookup (64*608) Case2073.rowBlock00608=true
                      exact block_00608
                ·
                  by_cases h610 : b<610
                  ·
                    have he : b=609 := by omega
                    subst b
                    change blockCheck caseLookup (64*609) Case2073.rowBlock00609=true
                    exact block_00609
                  ·
                    by_cases h611 : b<611
                    ·
                      have he : b=610 := by omega
                      subst b
                      change blockCheck caseLookup (64*610) Case2073.rowBlock00610=true
                      exact block_00610
                    ·
                      have he : b=611 := by omega
                      subst b
                      change blockCheck caseLookup (64*611) Case2073.rowBlock00611=true
                      exact block_00611
              ·
                by_cases h615 : b<615
                ·
                  by_cases h613 : b<613
                  ·
                    have he : b=612 := by omega
                    subst b
                    change blockCheck caseLookup (64*612) Case2073.rowBlock00612=true
                    exact block_00612
                  ·
                    by_cases h614 : b<614
                    ·
                      have he : b=613 := by omega
                      subst b
                      change blockCheck caseLookup (64*613) Case2073.rowBlock00613=true
                      exact block_00613
                    ·
                      have he : b=614 := by omega
                      subst b
                      change blockCheck caseLookup (64*614) Case2073.rowBlock00614=true
                      exact block_00614
                ·
                  by_cases h616 : b<616
                  ·
                    have he : b=615 := by omega
                    subst b
                    change blockCheck caseLookup (64*615) Case2073.rowBlock00615=true
                    exact block_00615
                  ·
                    by_cases h617 : b<617
                    ·
                      have he : b=616 := by omega
                      subst b
                      change blockCheck caseLookup (64*616) Case2073.rowBlock00616=true
                      exact block_00616
                    ·
                      have he : b=617 := by omega
                      subst b
                      change blockCheck caseLookup (64*617) Case2073.rowBlock00617=true
                      exact block_00617
          ·
            by_cases h630 : b<630
            ·
              by_cases h624 : b<624
              ·
                by_cases h621 : b<621
                ·
                  by_cases h619 : b<619
                  ·
                    have he : b=618 := by omega
                    subst b
                    change blockCheck caseLookup (64*618) Case2073.rowBlock00618=true
                    exact block_00618
                  ·
                    by_cases h620 : b<620
                    ·
                      have he : b=619 := by omega
                      subst b
                      change blockCheck caseLookup (64*619) Case2073.rowBlock00619=true
                      exact block_00619
                    ·
                      have he : b=620 := by omega
                      subst b
                      change blockCheck caseLookup (64*620) Case2073.rowBlock00620=true
                      exact block_00620
                ·
                  by_cases h622 : b<622
                  ·
                    have he : b=621 := by omega
                    subst b
                    change blockCheck caseLookup (64*621) Case2073.rowBlock00621=true
                    exact block_00621
                  ·
                    by_cases h623 : b<623
                    ·
                      have he : b=622 := by omega
                      subst b
                      change blockCheck caseLookup (64*622) Case2073.rowBlock00622=true
                      exact block_00622
                    ·
                      have he : b=623 := by omega
                      subst b
                      change blockCheck caseLookup (64*623) Case2073.rowBlock00623=true
                      exact block_00623
              ·
                by_cases h627 : b<627
                ·
                  by_cases h625 : b<625
                  ·
                    have he : b=624 := by omega
                    subst b
                    change blockCheck caseLookup (64*624) Case2073.rowBlock00624=true
                    exact block_00624
                  ·
                    by_cases h626 : b<626
                    ·
                      have he : b=625 := by omega
                      subst b
                      change blockCheck caseLookup (64*625) Case2073.rowBlock00625=true
                      exact block_00625
                    ·
                      have he : b=626 := by omega
                      subst b
                      change blockCheck caseLookup (64*626) Case2073.rowBlock00626=true
                      exact block_00626
                ·
                  by_cases h628 : b<628
                  ·
                    have he : b=627 := by omega
                    subst b
                    change blockCheck caseLookup (64*627) Case2073.rowBlock00627=true
                    exact block_00627
                  ·
                    by_cases h629 : b<629
                    ·
                      have he : b=628 := by omega
                      subst b
                      change blockCheck caseLookup (64*628) Case2073.rowBlock00628=true
                      exact block_00628
                    ·
                      have he : b=629 := by omega
                      subst b
                      change blockCheck caseLookup (64*629) Case2073.rowBlock00629=true
                      exact block_00629
            ·
              by_cases h636 : b<636
              ·
                by_cases h633 : b<633
                ·
                  by_cases h631 : b<631
                  ·
                    have he : b=630 := by omega
                    subst b
                    change blockCheck caseLookup (64*630) Case2073.rowBlock00630=true
                    exact block_00630
                  ·
                    by_cases h632 : b<632
                    ·
                      have he : b=631 := by omega
                      subst b
                      change blockCheck caseLookup (64*631) Case2073.rowBlock00631=true
                      exact block_00631
                    ·
                      have he : b=632 := by omega
                      subst b
                      change blockCheck caseLookup (64*632) Case2073.rowBlock00632=true
                      exact block_00632
                ·
                  by_cases h634 : b<634
                  ·
                    have he : b=633 := by omega
                    subst b
                    change blockCheck caseLookup (64*633) Case2073.rowBlock00633=true
                    exact block_00633
                  ·
                    by_cases h635 : b<635
                    ·
                      have he : b=634 := by omega
                      subst b
                      change blockCheck caseLookup (64*634) Case2073.rowBlock00634=true
                      exact block_00634
                    ·
                      have he : b=635 := by omega
                      subst b
                      change blockCheck caseLookup (64*635) Case2073.rowBlock00635=true
                      exact block_00635
              ·
                by_cases h639 : b<639
                ·
                  by_cases h637 : b<637
                  ·
                    have he : b=636 := by omega
                    subst b
                    change blockCheck caseLookup (64*636) Case2073.rowBlock00636=true
                    exact block_00636
                  ·
                    by_cases h638 : b<638
                    ·
                      have he : b=637 := by omega
                      subst b
                      change blockCheck caseLookup (64*637) Case2073.rowBlock00637=true
                      exact block_00637
                    ·
                      have he : b=638 := by omega
                      subst b
                      change blockCheck caseLookup (64*638) Case2073.rowBlock00638=true
                      exact block_00638
                ·
                  by_cases h641 : b<641
                  ·
                    by_cases h640 : b<640
                    ·
                      have he : b=639 := by omega
                      subst b
                      change blockCheck caseLookup (64*639) Case2073.rowBlock00639=true
                      exact block_00639
                    ·
                      have he : b=640 := by omega
                      subst b
                      change blockCheck caseLookup (64*640) Case2073.rowBlock00640=true
                      exact block_00640
                  ·
                    by_cases h642 : b<642
                    ·
                      have he : b=641 := by omega
                      subst b
                      change blockCheck caseLookup (64*641) Case2073.rowBlock00641=true
                      exact block_00641
                    ·
                      have he : b=642 := by omega
                      subst b
                      change blockCheck caseLookup (64*642) Case2073.rowBlock00642=true
                      exact block_00642
        ·
          by_cases h668 : b<668
          ·
            by_cases h655 : b<655
            ·
              by_cases h649 : b<649
              ·
                by_cases h646 : b<646
                ·
                  by_cases h644 : b<644
                  ·
                    have he : b=643 := by omega
                    subst b
                    change blockCheck caseLookup (64*643) Case2073.rowBlock00643=true
                    exact block_00643
                  ·
                    by_cases h645 : b<645
                    ·
                      have he : b=644 := by omega
                      subst b
                      change blockCheck caseLookup (64*644) Case2073.rowBlock00644=true
                      exact block_00644
                    ·
                      have he : b=645 := by omega
                      subst b
                      change blockCheck caseLookup (64*645) Case2073.rowBlock00645=true
                      exact block_00645
                ·
                  by_cases h647 : b<647
                  ·
                    have he : b=646 := by omega
                    subst b
                    change blockCheck caseLookup (64*646) Case2073.rowBlock00646=true
                    exact block_00646
                  ·
                    by_cases h648 : b<648
                    ·
                      have he : b=647 := by omega
                      subst b
                      change blockCheck caseLookup (64*647) Case2073.rowBlock00647=true
                      exact block_00647
                    ·
                      have he : b=648 := by omega
                      subst b
                      change blockCheck caseLookup (64*648) Case2073.rowBlock00648=true
                      exact block_00648
              ·
                by_cases h652 : b<652
                ·
                  by_cases h650 : b<650
                  ·
                    have he : b=649 := by omega
                    subst b
                    change blockCheck caseLookup (64*649) Case2073.rowBlock00649=true
                    exact block_00649
                  ·
                    by_cases h651 : b<651
                    ·
                      have he : b=650 := by omega
                      subst b
                      change blockCheck caseLookup (64*650) Case2073.rowBlock00650=true
                      exact block_00650
                    ·
                      have he : b=651 := by omega
                      subst b
                      change blockCheck caseLookup (64*651) Case2073.rowBlock00651=true
                      exact block_00651
                ·
                  by_cases h653 : b<653
                  ·
                    have he : b=652 := by omega
                    subst b
                    change blockCheck caseLookup (64*652) Case2073.rowBlock00652=true
                    exact block_00652
                  ·
                    by_cases h654 : b<654
                    ·
                      have he : b=653 := by omega
                      subst b
                      change blockCheck caseLookup (64*653) Case2073.rowBlock00653=true
                      exact block_00653
                    ·
                      have he : b=654 := by omega
                      subst b
                      change blockCheck caseLookup (64*654) Case2073.rowBlock00654=true
                      exact block_00654
            ·
              by_cases h661 : b<661
              ·
                by_cases h658 : b<658
                ·
                  by_cases h656 : b<656
                  ·
                    have he : b=655 := by omega
                    subst b
                    change blockCheck caseLookup (64*655) Case2073.rowBlock00655=true
                    exact block_00655
                  ·
                    by_cases h657 : b<657
                    ·
                      have he : b=656 := by omega
                      subst b
                      change blockCheck caseLookup (64*656) Case2073.rowBlock00656=true
                      exact block_00656
                    ·
                      have he : b=657 := by omega
                      subst b
                      change blockCheck caseLookup (64*657) Case2073.rowBlock00657=true
                      exact block_00657
                ·
                  by_cases h659 : b<659
                  ·
                    have he : b=658 := by omega
                    subst b
                    change blockCheck caseLookup (64*658) Case2073.rowBlock00658=true
                    exact block_00658
                  ·
                    by_cases h660 : b<660
                    ·
                      have he : b=659 := by omega
                      subst b
                      change blockCheck caseLookup (64*659) Case2073.rowBlock00659=true
                      exact block_00659
                    ·
                      have he : b=660 := by omega
                      subst b
                      change blockCheck caseLookup (64*660) Case2073.rowBlock00660=true
                      exact block_00660
              ·
                by_cases h664 : b<664
                ·
                  by_cases h662 : b<662
                  ·
                    have he : b=661 := by omega
                    subst b
                    change blockCheck caseLookup (64*661) Case2073.rowBlock00661=true
                    exact block_00661
                  ·
                    by_cases h663 : b<663
                    ·
                      have he : b=662 := by omega
                      subst b
                      change blockCheck caseLookup (64*662) Case2073.rowBlock00662=true
                      exact block_00662
                    ·
                      have he : b=663 := by omega
                      subst b
                      change blockCheck caseLookup (64*663) Case2073.rowBlock00663=true
                      exact block_00663
                ·
                  by_cases h666 : b<666
                  ·
                    by_cases h665 : b<665
                    ·
                      have he : b=664 := by omega
                      subst b
                      change blockCheck caseLookup (64*664) Case2073.rowBlock00664=true
                      exact block_00664
                    ·
                      have he : b=665 := by omega
                      subst b
                      change blockCheck caseLookup (64*665) Case2073.rowBlock00665=true
                      exact block_00665
                  ·
                    by_cases h667 : b<667
                    ·
                      have he : b=666 := by omega
                      subst b
                      change blockCheck caseLookup (64*666) Case2073.rowBlock00666=true
                      exact block_00666
                    ·
                      have he : b=667 := by omega
                      subst b
                      change blockCheck caseLookup (64*667) Case2073.rowBlock00667=true
                      exact block_00667
          ·
            by_cases h680 : b<680
            ·
              by_cases h674 : b<674
              ·
                by_cases h671 : b<671
                ·
                  by_cases h669 : b<669
                  ·
                    have he : b=668 := by omega
                    subst b
                    change blockCheck caseLookup (64*668) Case2073.rowBlock00668=true
                    exact block_00668
                  ·
                    by_cases h670 : b<670
                    ·
                      have he : b=669 := by omega
                      subst b
                      change blockCheck caseLookup (64*669) Case2073.rowBlock00669=true
                      exact block_00669
                    ·
                      have he : b=670 := by omega
                      subst b
                      change blockCheck caseLookup (64*670) Case2073.rowBlock00670=true
                      exact block_00670
                ·
                  by_cases h672 : b<672
                  ·
                    have he : b=671 := by omega
                    subst b
                    change blockCheck caseLookup (64*671) Case2073.rowBlock00671=true
                    exact block_00671
                  ·
                    by_cases h673 : b<673
                    ·
                      have he : b=672 := by omega
                      subst b
                      change blockCheck caseLookup (64*672) Case2073.rowBlock00672=true
                      exact block_00672
                    ·
                      have he : b=673 := by omega
                      subst b
                      change blockCheck caseLookup (64*673) Case2073.rowBlock00673=true
                      exact block_00673
              ·
                by_cases h677 : b<677
                ·
                  by_cases h675 : b<675
                  ·
                    have he : b=674 := by omega
                    subst b
                    change blockCheck caseLookup (64*674) Case2073.rowBlock00674=true
                    exact block_00674
                  ·
                    by_cases h676 : b<676
                    ·
                      have he : b=675 := by omega
                      subst b
                      change blockCheck caseLookup (64*675) Case2073.rowBlock00675=true
                      exact block_00675
                    ·
                      have he : b=676 := by omega
                      subst b
                      change blockCheck caseLookup (64*676) Case2073.rowBlock00676=true
                      exact block_00676
                ·
                  by_cases h678 : b<678
                  ·
                    have he : b=677 := by omega
                    subst b
                    change blockCheck caseLookup (64*677) Case2073.rowBlock00677=true
                    exact block_00677
                  ·
                    by_cases h679 : b<679
                    ·
                      have he : b=678 := by omega
                      subst b
                      change blockCheck caseLookup (64*678) Case2073.rowBlock00678=true
                      exact block_00678
                    ·
                      have he : b=679 := by omega
                      subst b
                      change blockCheck caseLookup (64*679) Case2073.rowBlock00679=true
                      exact block_00679
            ·
              by_cases h686 : b<686
              ·
                by_cases h683 : b<683
                ·
                  by_cases h681 : b<681
                  ·
                    have he : b=680 := by omega
                    subst b
                    change blockCheck caseLookup (64*680) Case2073.rowBlock00680=true
                    exact block_00680
                  ·
                    by_cases h682 : b<682
                    ·
                      have he : b=681 := by omega
                      subst b
                      change blockCheck caseLookup (64*681) Case2073.rowBlock00681=true
                      exact block_00681
                    ·
                      have he : b=682 := by omega
                      subst b
                      change blockCheck caseLookup (64*682) Case2073.rowBlock00682=true
                      exact block_00682
                ·
                  by_cases h684 : b<684
                  ·
                    have he : b=683 := by omega
                    subst b
                    change blockCheck caseLookup (64*683) Case2073.rowBlock00683=true
                    exact block_00683
                  ·
                    by_cases h685 : b<685
                    ·
                      have he : b=684 := by omega
                      subst b
                      change blockCheck caseLookup (64*684) Case2073.rowBlock00684=true
                      exact block_00684
                    ·
                      have he : b=685 := by omega
                      subst b
                      change blockCheck caseLookup (64*685) Case2073.rowBlock00685=true
                      exact block_00685
              ·
                by_cases h689 : b<689
                ·
                  by_cases h687 : b<687
                  ·
                    have he : b=686 := by omega
                    subst b
                    change blockCheck caseLookup (64*686) Case2073.rowBlock00686=true
                    exact block_00686
                  ·
                    by_cases h688 : b<688
                    ·
                      have he : b=687 := by omega
                      subst b
                      change blockCheck caseLookup (64*687) Case2073.rowBlock00687=true
                      exact block_00687
                    ·
                      have he : b=688 := by omega
                      subst b
                      change blockCheck caseLookup (64*688) Case2073.rowBlock00688=true
                      exact block_00688
                ·
                  by_cases h691 : b<691
                  ·
                    by_cases h690 : b<690
                    ·
                      have he : b=689 := by omega
                      subst b
                      change blockCheck caseLookup (64*689) Case2073.rowBlock00689=true
                      exact block_00689
                    ·
                      have he : b=690 := by omega
                      subst b
                      change blockCheck caseLookup (64*690) Case2073.rowBlock00690=true
                      exact block_00690
                  ·
                    by_cases h692 : b<692
                    ·
                      have he : b=691 := by omega
                      subst b
                      change blockCheck caseLookup (64*691) Case2073.rowBlock00691=true
                      exact block_00691
                    ·
                      have he : b=692 := by omega
                      subst b
                      change blockCheck caseLookup (64*692) Case2073.rowBlock00692=true
                      exact block_00692
      ·
        by_cases h742 : b<742
        ·
          by_cases h717 : b<717
          ·
            by_cases h705 : b<705
            ·
              by_cases h699 : b<699
              ·
                by_cases h696 : b<696
                ·
                  by_cases h694 : b<694
                  ·
                    have he : b=693 := by omega
                    subst b
                    change blockCheck caseLookup (64*693) Case2073.rowBlock00693=true
                    exact block_00693
                  ·
                    by_cases h695 : b<695
                    ·
                      have he : b=694 := by omega
                      subst b
                      change blockCheck caseLookup (64*694) Case2073.rowBlock00694=true
                      exact block_00694
                    ·
                      have he : b=695 := by omega
                      subst b
                      change blockCheck caseLookup (64*695) Case2073.rowBlock00695=true
                      exact block_00695
                ·
                  by_cases h697 : b<697
                  ·
                    have he : b=696 := by omega
                    subst b
                    change blockCheck caseLookup (64*696) Case2073.rowBlock00696=true
                    exact block_00696
                  ·
                    by_cases h698 : b<698
                    ·
                      have he : b=697 := by omega
                      subst b
                      change blockCheck caseLookup (64*697) Case2073.rowBlock00697=true
                      exact block_00697
                    ·
                      have he : b=698 := by omega
                      subst b
                      change blockCheck caseLookup (64*698) Case2073.rowBlock00698=true
                      exact block_00698
              ·
                by_cases h702 : b<702
                ·
                  by_cases h700 : b<700
                  ·
                    have he : b=699 := by omega
                    subst b
                    change blockCheck caseLookup (64*699) Case2073.rowBlock00699=true
                    exact block_00699
                  ·
                    by_cases h701 : b<701
                    ·
                      have he : b=700 := by omega
                      subst b
                      change blockCheck caseLookup (64*700) Case2073.rowBlock00700=true
                      exact block_00700
                    ·
                      have he : b=701 := by omega
                      subst b
                      change blockCheck caseLookup (64*701) Case2073.rowBlock00701=true
                      exact block_00701
                ·
                  by_cases h703 : b<703
                  ·
                    have he : b=702 := by omega
                    subst b
                    change blockCheck caseLookup (64*702) Case2073.rowBlock00702=true
                    exact block_00702
                  ·
                    by_cases h704 : b<704
                    ·
                      have he : b=703 := by omega
                      subst b
                      change blockCheck caseLookup (64*703) Case2073.rowBlock00703=true
                      exact block_00703
                    ·
                      have he : b=704 := by omega
                      subst b
                      change blockCheck caseLookup (64*704) Case2073.rowBlock00704=true
                      exact block_00704
            ·
              by_cases h711 : b<711
              ·
                by_cases h708 : b<708
                ·
                  by_cases h706 : b<706
                  ·
                    have he : b=705 := by omega
                    subst b
                    change blockCheck caseLookup (64*705) Case2073.rowBlock00705=true
                    exact block_00705
                  ·
                    by_cases h707 : b<707
                    ·
                      have he : b=706 := by omega
                      subst b
                      change blockCheck caseLookup (64*706) Case2073.rowBlock00706=true
                      exact block_00706
                    ·
                      have he : b=707 := by omega
                      subst b
                      change blockCheck caseLookup (64*707) Case2073.rowBlock00707=true
                      exact block_00707
                ·
                  by_cases h709 : b<709
                  ·
                    have he : b=708 := by omega
                    subst b
                    change blockCheck caseLookup (64*708) Case2073.rowBlock00708=true
                    exact block_00708
                  ·
                    by_cases h710 : b<710
                    ·
                      have he : b=709 := by omega
                      subst b
                      change blockCheck caseLookup (64*709) Case2073.rowBlock00709=true
                      exact block_00709
                    ·
                      have he : b=710 := by omega
                      subst b
                      change blockCheck caseLookup (64*710) Case2073.rowBlock00710=true
                      exact block_00710
              ·
                by_cases h714 : b<714
                ·
                  by_cases h712 : b<712
                  ·
                    have he : b=711 := by omega
                    subst b
                    change blockCheck caseLookup (64*711) Case2073.rowBlock00711=true
                    exact block_00711
                  ·
                    by_cases h713 : b<713
                    ·
                      have he : b=712 := by omega
                      subst b
                      change blockCheck caseLookup (64*712) Case2073.rowBlock00712=true
                      exact block_00712
                    ·
                      have he : b=713 := by omega
                      subst b
                      change blockCheck caseLookup (64*713) Case2073.rowBlock00713=true
                      exact block_00713
                ·
                  by_cases h715 : b<715
                  ·
                    have he : b=714 := by omega
                    subst b
                    change blockCheck caseLookup (64*714) Case2073.rowBlock00714=true
                    exact block_00714
                  ·
                    by_cases h716 : b<716
                    ·
                      have he : b=715 := by omega
                      subst b
                      change blockCheck caseLookup (64*715) Case2073.rowBlock00715=true
                      exact block_00715
                    ·
                      have he : b=716 := by omega
                      subst b
                      change blockCheck caseLookup (64*716) Case2073.rowBlock00716=true
                      exact block_00716
          ·
            by_cases h729 : b<729
            ·
              by_cases h723 : b<723
              ·
                by_cases h720 : b<720
                ·
                  by_cases h718 : b<718
                  ·
                    have he : b=717 := by omega
                    subst b
                    change blockCheck caseLookup (64*717) Case2073.rowBlock00717=true
                    exact block_00717
                  ·
                    by_cases h719 : b<719
                    ·
                      have he : b=718 := by omega
                      subst b
                      change blockCheck caseLookup (64*718) Case2073.rowBlock00718=true
                      exact block_00718
                    ·
                      have he : b=719 := by omega
                      subst b
                      change blockCheck caseLookup (64*719) Case2073.rowBlock00719=true
                      exact block_00719
                ·
                  by_cases h721 : b<721
                  ·
                    have he : b=720 := by omega
                    subst b
                    change blockCheck caseLookup (64*720) Case2073.rowBlock00720=true
                    exact block_00720
                  ·
                    by_cases h722 : b<722
                    ·
                      have he : b=721 := by omega
                      subst b
                      change blockCheck caseLookup (64*721) Case2073.rowBlock00721=true
                      exact block_00721
                    ·
                      have he : b=722 := by omega
                      subst b
                      change blockCheck caseLookup (64*722) Case2073.rowBlock00722=true
                      exact block_00722
              ·
                by_cases h726 : b<726
                ·
                  by_cases h724 : b<724
                  ·
                    have he : b=723 := by omega
                    subst b
                    change blockCheck caseLookup (64*723) Case2073.rowBlock00723=true
                    exact block_00723
                  ·
                    by_cases h725 : b<725
                    ·
                      have he : b=724 := by omega
                      subst b
                      change blockCheck caseLookup (64*724) Case2073.rowBlock00724=true
                      exact block_00724
                    ·
                      have he : b=725 := by omega
                      subst b
                      change blockCheck caseLookup (64*725) Case2073.rowBlock00725=true
                      exact block_00725
                ·
                  by_cases h727 : b<727
                  ·
                    have he : b=726 := by omega
                    subst b
                    change blockCheck caseLookup (64*726) Case2073.rowBlock00726=true
                    exact block_00726
                  ·
                    by_cases h728 : b<728
                    ·
                      have he : b=727 := by omega
                      subst b
                      change blockCheck caseLookup (64*727) Case2073.rowBlock00727=true
                      exact block_00727
                    ·
                      have he : b=728 := by omega
                      subst b
                      change blockCheck caseLookup (64*728) Case2073.rowBlock00728=true
                      exact block_00728
            ·
              by_cases h735 : b<735
              ·
                by_cases h732 : b<732
                ·
                  by_cases h730 : b<730
                  ·
                    have he : b=729 := by omega
                    subst b
                    change blockCheck caseLookup (64*729) Case2073.rowBlock00729=true
                    exact block_00729
                  ·
                    by_cases h731 : b<731
                    ·
                      have he : b=730 := by omega
                      subst b
                      change blockCheck caseLookup (64*730) Case2073.rowBlock00730=true
                      exact block_00730
                    ·
                      have he : b=731 := by omega
                      subst b
                      change blockCheck caseLookup (64*731) Case2073.rowBlock00731=true
                      exact block_00731
                ·
                  by_cases h733 : b<733
                  ·
                    have he : b=732 := by omega
                    subst b
                    change blockCheck caseLookup (64*732) Case2073.rowBlock00732=true
                    exact block_00732
                  ·
                    by_cases h734 : b<734
                    ·
                      have he : b=733 := by omega
                      subst b
                      change blockCheck caseLookup (64*733) Case2073.rowBlock00733=true
                      exact block_00733
                    ·
                      have he : b=734 := by omega
                      subst b
                      change blockCheck caseLookup (64*734) Case2073.rowBlock00734=true
                      exact block_00734
              ·
                by_cases h738 : b<738
                ·
                  by_cases h736 : b<736
                  ·
                    have he : b=735 := by omega
                    subst b
                    change blockCheck caseLookup (64*735) Case2073.rowBlock00735=true
                    exact block_00735
                  ·
                    by_cases h737 : b<737
                    ·
                      have he : b=736 := by omega
                      subst b
                      change blockCheck caseLookup (64*736) Case2073.rowBlock00736=true
                      exact block_00736
                    ·
                      have he : b=737 := by omega
                      subst b
                      change blockCheck caseLookup (64*737) Case2073.rowBlock00737=true
                      exact block_00737
                ·
                  by_cases h740 : b<740
                  ·
                    by_cases h739 : b<739
                    ·
                      have he : b=738 := by omega
                      subst b
                      change blockCheck caseLookup (64*738) Case2073.rowBlock00738=true
                      exact block_00738
                    ·
                      have he : b=739 := by omega
                      subst b
                      change blockCheck caseLookup (64*739) Case2073.rowBlock00739=true
                      exact block_00739
                  ·
                    by_cases h741 : b<741
                    ·
                      have he : b=740 := by omega
                      subst b
                      change blockCheck caseLookup (64*740) Case2073.rowBlock00740=true
                      exact block_00740
                    ·
                      have he : b=741 := by omega
                      subst b
                      change blockCheck caseLookup (64*741) Case2073.rowBlock00741=true
                      exact block_00741
        ·
          by_cases h767 : b<767
          ·
            by_cases h754 : b<754
            ·
              by_cases h748 : b<748
              ·
                by_cases h745 : b<745
                ·
                  by_cases h743 : b<743
                  ·
                    have he : b=742 := by omega
                    subst b
                    change blockCheck caseLookup (64*742) Case2073.rowBlock00742=true
                    exact block_00742
                  ·
                    by_cases h744 : b<744
                    ·
                      have he : b=743 := by omega
                      subst b
                      change blockCheck caseLookup (64*743) Case2073.rowBlock00743=true
                      exact block_00743
                    ·
                      have he : b=744 := by omega
                      subst b
                      change blockCheck caseLookup (64*744) Case2073.rowBlock00744=true
                      exact block_00744
                ·
                  by_cases h746 : b<746
                  ·
                    have he : b=745 := by omega
                    subst b
                    change blockCheck caseLookup (64*745) Case2073.rowBlock00745=true
                    exact block_00745
                  ·
                    by_cases h747 : b<747
                    ·
                      have he : b=746 := by omega
                      subst b
                      change blockCheck caseLookup (64*746) Case2073.rowBlock00746=true
                      exact block_00746
                    ·
                      have he : b=747 := by omega
                      subst b
                      change blockCheck caseLookup (64*747) Case2073.rowBlock00747=true
                      exact block_00747
              ·
                by_cases h751 : b<751
                ·
                  by_cases h749 : b<749
                  ·
                    have he : b=748 := by omega
                    subst b
                    change blockCheck caseLookup (64*748) Case2073.rowBlock00748=true
                    exact block_00748
                  ·
                    by_cases h750 : b<750
                    ·
                      have he : b=749 := by omega
                      subst b
                      change blockCheck caseLookup (64*749) Case2073.rowBlock00749=true
                      exact block_00749
                    ·
                      have he : b=750 := by omega
                      subst b
                      change blockCheck caseLookup (64*750) Case2073.rowBlock00750=true
                      exact block_00750
                ·
                  by_cases h752 : b<752
                  ·
                    have he : b=751 := by omega
                    subst b
                    change blockCheck caseLookup (64*751) Case2073.rowBlock00751=true
                    exact block_00751
                  ·
                    by_cases h753 : b<753
                    ·
                      have he : b=752 := by omega
                      subst b
                      change blockCheck caseLookup (64*752) Case2073.rowBlock00752=true
                      exact block_00752
                    ·
                      have he : b=753 := by omega
                      subst b
                      change blockCheck caseLookup (64*753) Case2073.rowBlock00753=true
                      exact block_00753
            ·
              by_cases h760 : b<760
              ·
                by_cases h757 : b<757
                ·
                  by_cases h755 : b<755
                  ·
                    have he : b=754 := by omega
                    subst b
                    change blockCheck caseLookup (64*754) Case2073.rowBlock00754=true
                    exact block_00754
                  ·
                    by_cases h756 : b<756
                    ·
                      have he : b=755 := by omega
                      subst b
                      change blockCheck caseLookup (64*755) Case2073.rowBlock00755=true
                      exact block_00755
                    ·
                      have he : b=756 := by omega
                      subst b
                      change blockCheck caseLookup (64*756) Case2073.rowBlock00756=true
                      exact block_00756
                ·
                  by_cases h758 : b<758
                  ·
                    have he : b=757 := by omega
                    subst b
                    change blockCheck caseLookup (64*757) Case2073.rowBlock00757=true
                    exact block_00757
                  ·
                    by_cases h759 : b<759
                    ·
                      have he : b=758 := by omega
                      subst b
                      change blockCheck caseLookup (64*758) Case2073.rowBlock00758=true
                      exact block_00758
                    ·
                      have he : b=759 := by omega
                      subst b
                      change blockCheck caseLookup (64*759) Case2073.rowBlock00759=true
                      exact block_00759
              ·
                by_cases h763 : b<763
                ·
                  by_cases h761 : b<761
                  ·
                    have he : b=760 := by omega
                    subst b
                    change blockCheck caseLookup (64*760) Case2073.rowBlock00760=true
                    exact block_00760
                  ·
                    by_cases h762 : b<762
                    ·
                      have he : b=761 := by omega
                      subst b
                      change blockCheck caseLookup (64*761) Case2073.rowBlock00761=true
                      exact block_00761
                    ·
                      have he : b=762 := by omega
                      subst b
                      change blockCheck caseLookup (64*762) Case2073.rowBlock00762=true
                      exact block_00762
                ·
                  by_cases h765 : b<765
                  ·
                    by_cases h764 : b<764
                    ·
                      have he : b=763 := by omega
                      subst b
                      change blockCheck caseLookup (64*763) Case2073.rowBlock00763=true
                      exact block_00763
                    ·
                      have he : b=764 := by omega
                      subst b
                      change blockCheck caseLookup (64*764) Case2073.rowBlock00764=true
                      exact block_00764
                  ·
                    by_cases h766 : b<766
                    ·
                      have he : b=765 := by omega
                      subst b
                      change blockCheck caseLookup (64*765) Case2073.rowBlock00765=true
                      exact block_00765
                    ·
                      have he : b=766 := by omega
                      subst b
                      change blockCheck caseLookup (64*766) Case2073.rowBlock00766=true
                      exact block_00766
          ·
            by_cases h779 : b<779
            ·
              by_cases h773 : b<773
              ·
                by_cases h770 : b<770
                ·
                  by_cases h768 : b<768
                  ·
                    have he : b=767 := by omega
                    subst b
                    change blockCheck caseLookup (64*767) Case2073.rowBlock00767=true
                    exact block_00767
                  ·
                    by_cases h769 : b<769
                    ·
                      have he : b=768 := by omega
                      subst b
                      change blockCheck caseLookup (64*768) Case2073.rowBlock00768=true
                      exact block_00768
                    ·
                      have he : b=769 := by omega
                      subst b
                      change blockCheck caseLookup (64*769) Case2073.rowBlock00769=true
                      exact block_00769
                ·
                  by_cases h771 : b<771
                  ·
                    have he : b=770 := by omega
                    subst b
                    change blockCheck caseLookup (64*770) Case2073.rowBlock00770=true
                    exact block_00770
                  ·
                    by_cases h772 : b<772
                    ·
                      have he : b=771 := by omega
                      subst b
                      change blockCheck caseLookup (64*771) Case2073.rowBlock00771=true
                      exact block_00771
                    ·
                      have he : b=772 := by omega
                      subst b
                      change blockCheck caseLookup (64*772) Case2073.rowBlock00772=true
                      exact block_00772
              ·
                by_cases h776 : b<776
                ·
                  by_cases h774 : b<774
                  ·
                    have he : b=773 := by omega
                    subst b
                    change blockCheck caseLookup (64*773) Case2073.rowBlock00773=true
                    exact block_00773
                  ·
                    by_cases h775 : b<775
                    ·
                      have he : b=774 := by omega
                      subst b
                      change blockCheck caseLookup (64*774) Case2073.rowBlock00774=true
                      exact block_00774
                    ·
                      have he : b=775 := by omega
                      subst b
                      change blockCheck caseLookup (64*775) Case2073.rowBlock00775=true
                      exact block_00775
                ·
                  by_cases h777 : b<777
                  ·
                    have he : b=776 := by omega
                    subst b
                    change blockCheck caseLookup (64*776) Case2073.rowBlock00776=true
                    exact block_00776
                  ·
                    by_cases h778 : b<778
                    ·
                      have he : b=777 := by omega
                      subst b
                      change blockCheck caseLookup (64*777) Case2073.rowBlock00777=true
                      exact block_00777
                    ·
                      have he : b=778 := by omega
                      subst b
                      change blockCheck caseLookup (64*778) Case2073.rowBlock00778=true
                      exact block_00778
            ·
              by_cases h785 : b<785
              ·
                by_cases h782 : b<782
                ·
                  by_cases h780 : b<780
                  ·
                    have he : b=779 := by omega
                    subst b
                    change blockCheck caseLookup (64*779) Case2073.rowBlock00779=true
                    exact block_00779
                  ·
                    by_cases h781 : b<781
                    ·
                      have he : b=780 := by omega
                      subst b
                      change blockCheck caseLookup (64*780) Case2073.rowBlock00780=true
                      exact block_00780
                    ·
                      have he : b=781 := by omega
                      subst b
                      change blockCheck caseLookup (64*781) Case2073.rowBlock00781=true
                      exact block_00781
                ·
                  by_cases h783 : b<783
                  ·
                    have he : b=782 := by omega
                    subst b
                    change blockCheck caseLookup (64*782) Case2073.rowBlock00782=true
                    exact block_00782
                  ·
                    by_cases h784 : b<784
                    ·
                      have he : b=783 := by omega
                      subst b
                      change blockCheck caseLookup (64*783) Case2073.rowBlock00783=true
                      exact block_00783
                    ·
                      have he : b=784 := by omega
                      subst b
                      change blockCheck caseLookup (64*784) Case2073.rowBlock00784=true
                      exact block_00784
              ·
                by_cases h788 : b<788
                ·
                  by_cases h786 : b<786
                  ·
                    have he : b=785 := by omega
                    subst b
                    change blockCheck caseLookup (64*785) Case2073.rowBlock00785=true
                    exact block_00785
                  ·
                    by_cases h787 : b<787
                    ·
                      have he : b=786 := by omega
                      subst b
                      change blockCheck caseLookup (64*786) Case2073.rowBlock00786=true
                      exact block_00786
                    ·
                      have he : b=787 := by omega
                      subst b
                      change blockCheck caseLookup (64*787) Case2073.rowBlock00787=true
                      exact block_00787
                ·
                  by_cases h790 : b<790
                  ·
                    by_cases h789 : b<789
                    ·
                      have he : b=788 := by omega
                      subst b
                      change blockCheck caseLookup (64*788) Case2073.rowBlock00788=true
                      exact block_00788
                    ·
                      have he : b=789 := by omega
                      subst b
                      change blockCheck caseLookup (64*789) Case2073.rowBlock00789=true
                      exact block_00789
                  ·
                    by_cases h791 : b<791
                    ·
                      have he : b=790 := by omega
                      subst b
                      change blockCheck caseLookup (64*790) Case2073.rowBlock00790=true
                      exact block_00790
                    ·
                      have he : b=791 := by omega
                      subst b
                      change blockCheck caseLookup (64*791) Case2073.rowBlock00791=true
                      exact block_00791
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2073.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2073.nodeCount Case2073.getRow Case2073.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2073.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2073.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2073.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2073
namespace TanukiP62.OutputGraphBranchCover.SplitCase2074
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2074.nodeCount Case2074.getRow Case2074.getWeight
theorem root_bound : Case2074.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2074.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2074.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2074.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2074.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2074.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2074.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2074.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2074.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2074.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2074.rowBlock b)=true := by
  change b<4 at hb
  by_cases h2 : b<2
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case2074.rowBlock00000=true
      exact block_00000
    ·
      have he : b=1 := by omega
      subst b
      change blockCheck caseLookup (64*1) Case2074.rowBlock00001=true
      exact block_00001
  ·
    by_cases h3 : b<3
    ·
      have he : b=2 := by omega
      subst b
      change blockCheck caseLookup (64*2) Case2074.rowBlock00002=true
      exact block_00002
    ·
      have he : b=3 := by omega
      subst b
      change blockCheck caseLookup (64*3) Case2074.rowBlock00003=true
      exact block_00003
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2074.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2074.nodeCount Case2074.getRow Case2074.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2074.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2074.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2074.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2074
namespace TanukiP62.OutputGraphBranchCover.SplitCase2075
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2075.nodeCount Case2075.getRow Case2075.getWeight
theorem root_bound : Case2075.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2075.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2075.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2075.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2075.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2075.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2075.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2075.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2075.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2075.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case2075.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case2075.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case2075.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case2075.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case2075.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case2075.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case2075.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case2075.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case2075.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case2075.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case2075.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case2075.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case2075.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case2075.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case2075.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case2075.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case2075.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case2075.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case2075.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case2075.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case2075.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case2075.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2075.rowBlock b)=true := by
  change b<26 at hb
  by_cases h13 : b<13
  ·
    by_cases h6 : b<6
    ·
      by_cases h3 : b<3
      ·
        by_cases h1 : b<1
        ·
          have he : b=0 := by omega
          subst b
          change blockCheck caseLookup (64*0) Case2075.rowBlock00000=true
          exact block_00000
        ·
          by_cases h2 : b<2
          ·
            have he : b=1 := by omega
            subst b
            change blockCheck caseLookup (64*1) Case2075.rowBlock00001=true
            exact block_00001
          ·
            have he : b=2 := by omega
            subst b
            change blockCheck caseLookup (64*2) Case2075.rowBlock00002=true
            exact block_00002
      ·
        by_cases h4 : b<4
        ·
          have he : b=3 := by omega
          subst b
          change blockCheck caseLookup (64*3) Case2075.rowBlock00003=true
          exact block_00003
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change blockCheck caseLookup (64*4) Case2075.rowBlock00004=true
            exact block_00004
          ·
            have he : b=5 := by omega
            subst b
            change blockCheck caseLookup (64*5) Case2075.rowBlock00005=true
            exact block_00005
    ·
      by_cases h9 : b<9
      ·
        by_cases h7 : b<7
        ·
          have he : b=6 := by omega
          subst b
          change blockCheck caseLookup (64*6) Case2075.rowBlock00006=true
          exact block_00006
        ·
          by_cases h8 : b<8
          ·
            have he : b=7 := by omega
            subst b
            change blockCheck caseLookup (64*7) Case2075.rowBlock00007=true
            exact block_00007
          ·
            have he : b=8 := by omega
            subst b
            change blockCheck caseLookup (64*8) Case2075.rowBlock00008=true
            exact block_00008
      ·
        by_cases h11 : b<11
        ·
          by_cases h10 : b<10
          ·
            have he : b=9 := by omega
            subst b
            change blockCheck caseLookup (64*9) Case2075.rowBlock00009=true
            exact block_00009
          ·
            have he : b=10 := by omega
            subst b
            change blockCheck caseLookup (64*10) Case2075.rowBlock00010=true
            exact block_00010
        ·
          by_cases h12 : b<12
          ·
            have he : b=11 := by omega
            subst b
            change blockCheck caseLookup (64*11) Case2075.rowBlock00011=true
            exact block_00011
          ·
            have he : b=12 := by omega
            subst b
            change blockCheck caseLookup (64*12) Case2075.rowBlock00012=true
            exact block_00012
  ·
    by_cases h19 : b<19
    ·
      by_cases h16 : b<16
      ·
        by_cases h14 : b<14
        ·
          have he : b=13 := by omega
          subst b
          change blockCheck caseLookup (64*13) Case2075.rowBlock00013=true
          exact block_00013
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change blockCheck caseLookup (64*14) Case2075.rowBlock00014=true
            exact block_00014
          ·
            have he : b=15 := by omega
            subst b
            change blockCheck caseLookup (64*15) Case2075.rowBlock00015=true
            exact block_00015
      ·
        by_cases h17 : b<17
        ·
          have he : b=16 := by omega
          subst b
          change blockCheck caseLookup (64*16) Case2075.rowBlock00016=true
          exact block_00016
        ·
          by_cases h18 : b<18
          ·
            have he : b=17 := by omega
            subst b
            change blockCheck caseLookup (64*17) Case2075.rowBlock00017=true
            exact block_00017
          ·
            have he : b=18 := by omega
            subst b
            change blockCheck caseLookup (64*18) Case2075.rowBlock00018=true
            exact block_00018
    ·
      by_cases h22 : b<22
      ·
        by_cases h20 : b<20
        ·
          have he : b=19 := by omega
          subst b
          change blockCheck caseLookup (64*19) Case2075.rowBlock00019=true
          exact block_00019
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change blockCheck caseLookup (64*20) Case2075.rowBlock00020=true
            exact block_00020
          ·
            have he : b=21 := by omega
            subst b
            change blockCheck caseLookup (64*21) Case2075.rowBlock00021=true
            exact block_00021
      ·
        by_cases h24 : b<24
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change blockCheck caseLookup (64*22) Case2075.rowBlock00022=true
            exact block_00022
          ·
            have he : b=23 := by omega
            subst b
            change blockCheck caseLookup (64*23) Case2075.rowBlock00023=true
            exact block_00023
        ·
          by_cases h25 : b<25
          ·
            have he : b=24 := by omega
            subst b
            change blockCheck caseLookup (64*24) Case2075.rowBlock00024=true
            exact block_00024
          ·
            have he : b=25 := by omega
            subst b
            change blockCheck caseLookup (64*25) Case2075.rowBlock00025=true
            exact block_00025
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2075.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2075.nodeCount Case2075.getRow Case2075.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2075.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2075.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2075.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2075
namespace TanukiP62.OutputGraphBranchCover.SplitCase2076
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2076.nodeCount Case2076.getRow Case2076.getWeight
theorem root_bound : Case2076.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2076.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2076.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2076.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2076.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2076.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2076.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2076.rowBlock b)=true := by
  change b<1 at hb
  have he : b=0 := by omega
  subst b
  change blockCheck caseLookup (64*0) Case2076.rowBlock00000=true
  exact block_00000
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2076.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2076.nodeCount Case2076.getRow Case2076.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2076.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2076.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2076.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2076
namespace TanukiP62.OutputGraphBranchCover.SplitCase2077
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2077.nodeCount Case2077.getRow Case2077.getWeight
theorem root_bound : Case2077.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2077.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2077.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2077.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2077.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2077.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2077.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2077.rowBlock b)=true := by
  change b<1 at hb
  have he : b=0 := by omega
  subst b
  change blockCheck caseLookup (64*0) Case2077.rowBlock00000=true
  exact block_00000
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2077.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2077.nodeCount Case2077.getRow Case2077.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2077.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2077.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2077.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2077
namespace TanukiP62.OutputGraphBranchCover.SplitCase2078
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2078.nodeCount Case2078.getRow Case2078.getWeight
theorem root_bound : Case2078.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2078.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2078.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2078.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2078.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2078.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2078.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2078.rowBlock b)=true := by
  change b<1 at hb
  have he : b=0 := by omega
  subst b
  change blockCheck caseLookup (64*0) Case2078.rowBlock00000=true
  exact block_00000
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2078.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2078.nodeCount Case2078.getRow Case2078.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2078.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2078.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2078.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2078
namespace TanukiP62.OutputGraphBranchCover.SplitCase2079
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2079.nodeCount Case2079.getRow Case2079.getWeight
theorem root_bound : Case2079.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2079.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2079.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2079.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2079.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2079.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2079.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2079.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2079.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2079.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2079.rowBlock b)=true := by
  change b<4 at hb
  by_cases h2 : b<2
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case2079.rowBlock00000=true
      exact block_00000
    ·
      have he : b=1 := by omega
      subst b
      change blockCheck caseLookup (64*1) Case2079.rowBlock00001=true
      exact block_00001
  ·
    by_cases h3 : b<3
    ·
      have he : b=2 := by omega
      subst b
      change blockCheck caseLookup (64*2) Case2079.rowBlock00002=true
      exact block_00002
    ·
      have he : b=3 := by omega
      subst b
      change blockCheck caseLookup (64*3) Case2079.rowBlock00003=true
      exact block_00003
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2079.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2079.nodeCount Case2079.getRow Case2079.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2079.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2079.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2079.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2079
end
