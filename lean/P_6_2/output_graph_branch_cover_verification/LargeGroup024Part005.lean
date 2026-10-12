import P_6_2.output_graph_branch_cover_verification.CaseExclusion
import P_6_2.output_graph_branch_cover_verification.Case1576
import P_6_2.output_graph_branch_cover_verification.Case1576WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1577
import P_6_2.output_graph_branch_cover_verification.Case1577WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1578
import P_6_2.output_graph_branch_cover_verification.Case1578WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1579
import P_6_2.output_graph_branch_cover_verification.Case1579WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1580
import P_6_2.output_graph_branch_cover_verification.Case1580WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1581
import P_6_2.output_graph_branch_cover_verification.Case1581WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1582
import P_6_2.output_graph_branch_cover_verification.Case1582WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1583
import P_6_2.output_graph_branch_cover_verification.Case1583WeightBinding
open TanukiP62.BooleanField TanukiP62.DistinctOutputProfile TanukiP62.OutputGraphSymmetry
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace TanukiP62.OutputGraphBranchCover.SplitCase1576
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1576.nodeCount Case1576.getRow Case1576.getWeight
theorem root_bound : Case1576.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1576.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1576.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1576.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1576.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1576.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1576.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1576.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1576.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1576.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1576.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1576.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case1576.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case1576.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case1576.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1576.rowBlock b)=true := by
  change b<9 at hb
  by_cases h4 : b<4
  ·
    by_cases h2 : b<2
    ·
      by_cases h1 : b<1
      ·
        have he : b=0 := by omega
        subst b
        change blockCheck caseLookup (64*0) Case1576.rowBlock00000=true
        exact block_00000
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck caseLookup (64*1) Case1576.rowBlock00001=true
        exact block_00001
    ·
      by_cases h3 : b<3
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck caseLookup (64*2) Case1576.rowBlock00002=true
        exact block_00002
      ·
        have he : b=3 := by omega
        subst b
        change blockCheck caseLookup (64*3) Case1576.rowBlock00003=true
        exact block_00003
  ·
    by_cases h6 : b<6
    ·
      by_cases h5 : b<5
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case1576.rowBlock00004=true
        exact block_00004
      ·
        have he : b=5 := by omega
        subst b
        change blockCheck caseLookup (64*5) Case1576.rowBlock00005=true
        exact block_00005
    ·
      by_cases h7 : b<7
      ·
        have he : b=6 := by omega
        subst b
        change blockCheck caseLookup (64*6) Case1576.rowBlock00006=true
        exact block_00006
      ·
        by_cases h8 : b<8
        ·
          have he : b=7 := by omega
          subst b
          change blockCheck caseLookup (64*7) Case1576.rowBlock00007=true
          exact block_00007
        ·
          have he : b=8 := by omega
          subst b
          change blockCheck caseLookup (64*8) Case1576.rowBlock00008=true
          exact block_00008
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1576.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1576.nodeCount Case1576.getRow Case1576.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1576.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1576.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1576.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1576
namespace TanukiP62.OutputGraphBranchCover.SplitCase1577
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1577.nodeCount Case1577.getRow Case1577.getWeight
theorem root_bound : Case1577.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1577.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1577.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1577.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1577.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1577.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1577.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1577.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1577.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1577.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1577.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1577.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1577.rowBlock b)=true := by
  change b<6 at hb
  by_cases h3 : b<3
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case1577.rowBlock00000=true
      exact block_00000
    ·
      by_cases h2 : b<2
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck caseLookup (64*1) Case1577.rowBlock00001=true
        exact block_00001
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck caseLookup (64*2) Case1577.rowBlock00002=true
        exact block_00002
  ·
    by_cases h4 : b<4
    ·
      have he : b=3 := by omega
      subst b
      change blockCheck caseLookup (64*3) Case1577.rowBlock00003=true
      exact block_00003
    ·
      by_cases h5 : b<5
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case1577.rowBlock00004=true
        exact block_00004
      ·
        have he : b=5 := by omega
        subst b
        change blockCheck caseLookup (64*5) Case1577.rowBlock00005=true
        exact block_00005
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1577.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1577.nodeCount Case1577.getRow Case1577.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1577.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1577.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1577.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1577
namespace TanukiP62.OutputGraphBranchCover.SplitCase1578
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1578.nodeCount Case1578.getRow Case1578.getWeight
theorem root_bound : Case1578.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1578.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1578.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1578.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1578.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1578.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1578.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1578.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1578.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1578.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1578.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1578.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case1578.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case1578.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case1578.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case1578.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case1578.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case1578.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case1578.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case1578.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case1578.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case1578.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case1578.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case1578.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case1578.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case1578.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case1578.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case1578.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case1578.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case1578.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case1578.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case1578.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case1578.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case1578.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case1578.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case1578.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case1578.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem block_00031 : blockCheck caseLookup 1984 Case1578.rowBlock00031=true := by decide +kernel
#print axioms block_00031
theorem block_00032 : blockCheck caseLookup 2048 Case1578.rowBlock00032=true := by decide +kernel
#print axioms block_00032
theorem block_00033 : blockCheck caseLookup 2112 Case1578.rowBlock00033=true := by decide +kernel
#print axioms block_00033
theorem block_00034 : blockCheck caseLookup 2176 Case1578.rowBlock00034=true := by decide +kernel
#print axioms block_00034
theorem block_00035 : blockCheck caseLookup 2240 Case1578.rowBlock00035=true := by decide +kernel
#print axioms block_00035
theorem block_00036 : blockCheck caseLookup 2304 Case1578.rowBlock00036=true := by decide +kernel
#print axioms block_00036
theorem block_00037 : blockCheck caseLookup 2368 Case1578.rowBlock00037=true := by decide +kernel
#print axioms block_00037
theorem block_00038 : blockCheck caseLookup 2432 Case1578.rowBlock00038=true := by decide +kernel
#print axioms block_00038
theorem block_00039 : blockCheck caseLookup 2496 Case1578.rowBlock00039=true := by decide +kernel
#print axioms block_00039
theorem block_00040 : blockCheck caseLookup 2560 Case1578.rowBlock00040=true := by decide +kernel
#print axioms block_00040
theorem block_00041 : blockCheck caseLookup 2624 Case1578.rowBlock00041=true := by decide +kernel
#print axioms block_00041
theorem block_00042 : blockCheck caseLookup 2688 Case1578.rowBlock00042=true := by decide +kernel
#print axioms block_00042
theorem block_00043 : blockCheck caseLookup 2752 Case1578.rowBlock00043=true := by decide +kernel
#print axioms block_00043
theorem block_00044 : blockCheck caseLookup 2816 Case1578.rowBlock00044=true := by decide +kernel
#print axioms block_00044
theorem block_00045 : blockCheck caseLookup 2880 Case1578.rowBlock00045=true := by decide +kernel
#print axioms block_00045
theorem block_00046 : blockCheck caseLookup 2944 Case1578.rowBlock00046=true := by decide +kernel
#print axioms block_00046
theorem block_00047 : blockCheck caseLookup 3008 Case1578.rowBlock00047=true := by decide +kernel
#print axioms block_00047
theorem block_00048 : blockCheck caseLookup 3072 Case1578.rowBlock00048=true := by decide +kernel
#print axioms block_00048
theorem block_00049 : blockCheck caseLookup 3136 Case1578.rowBlock00049=true := by decide +kernel
#print axioms block_00049
theorem block_00050 : blockCheck caseLookup 3200 Case1578.rowBlock00050=true := by decide +kernel
#print axioms block_00050
theorem block_00051 : blockCheck caseLookup 3264 Case1578.rowBlock00051=true := by decide +kernel
#print axioms block_00051
theorem block_00052 : blockCheck caseLookup 3328 Case1578.rowBlock00052=true := by decide +kernel
#print axioms block_00052
theorem block_00053 : blockCheck caseLookup 3392 Case1578.rowBlock00053=true := by decide +kernel
#print axioms block_00053
theorem block_00054 : blockCheck caseLookup 3456 Case1578.rowBlock00054=true := by decide +kernel
#print axioms block_00054
theorem block_00055 : blockCheck caseLookup 3520 Case1578.rowBlock00055=true := by decide +kernel
#print axioms block_00055
theorem block_00056 : blockCheck caseLookup 3584 Case1578.rowBlock00056=true := by decide +kernel
#print axioms block_00056
theorem block_00057 : blockCheck caseLookup 3648 Case1578.rowBlock00057=true := by decide +kernel
#print axioms block_00057
theorem block_00058 : blockCheck caseLookup 3712 Case1578.rowBlock00058=true := by decide +kernel
#print axioms block_00058
theorem block_00059 : blockCheck caseLookup 3776 Case1578.rowBlock00059=true := by decide +kernel
#print axioms block_00059
theorem block_00060 : blockCheck caseLookup 3840 Case1578.rowBlock00060=true := by decide +kernel
#print axioms block_00060
theorem block_00061 : blockCheck caseLookup 3904 Case1578.rowBlock00061=true := by decide +kernel
#print axioms block_00061
theorem block_00062 : blockCheck caseLookup 3968 Case1578.rowBlock00062=true := by decide +kernel
#print axioms block_00062
theorem block_00063 : blockCheck caseLookup 4032 Case1578.rowBlock00063=true := by decide +kernel
#print axioms block_00063
theorem block_00064 : blockCheck caseLookup 4096 Case1578.rowBlock00064=true := by decide +kernel
#print axioms block_00064
theorem block_00065 : blockCheck caseLookup 4160 Case1578.rowBlock00065=true := by decide +kernel
#print axioms block_00065
theorem block_00066 : blockCheck caseLookup 4224 Case1578.rowBlock00066=true := by decide +kernel
#print axioms block_00066
theorem block_00067 : blockCheck caseLookup 4288 Case1578.rowBlock00067=true := by decide +kernel
#print axioms block_00067
theorem block_00068 : blockCheck caseLookup 4352 Case1578.rowBlock00068=true := by decide +kernel
#print axioms block_00068
theorem block_00069 : blockCheck caseLookup 4416 Case1578.rowBlock00069=true := by decide +kernel
#print axioms block_00069
theorem block_00070 : blockCheck caseLookup 4480 Case1578.rowBlock00070=true := by decide +kernel
#print axioms block_00070
theorem block_00071 : blockCheck caseLookup 4544 Case1578.rowBlock00071=true := by decide +kernel
#print axioms block_00071
theorem block_00072 : blockCheck caseLookup 4608 Case1578.rowBlock00072=true := by decide +kernel
#print axioms block_00072
theorem block_00073 : blockCheck caseLookup 4672 Case1578.rowBlock00073=true := by decide +kernel
#print axioms block_00073
theorem block_00074 : blockCheck caseLookup 4736 Case1578.rowBlock00074=true := by decide +kernel
#print axioms block_00074
theorem block_00075 : blockCheck caseLookup 4800 Case1578.rowBlock00075=true := by decide +kernel
#print axioms block_00075
theorem block_00076 : blockCheck caseLookup 4864 Case1578.rowBlock00076=true := by decide +kernel
#print axioms block_00076
theorem block_00077 : blockCheck caseLookup 4928 Case1578.rowBlock00077=true := by decide +kernel
#print axioms block_00077
theorem block_00078 : blockCheck caseLookup 4992 Case1578.rowBlock00078=true := by decide +kernel
#print axioms block_00078
theorem block_00079 : blockCheck caseLookup 5056 Case1578.rowBlock00079=true := by decide +kernel
#print axioms block_00079
theorem block_00080 : blockCheck caseLookup 5120 Case1578.rowBlock00080=true := by decide +kernel
#print axioms block_00080
theorem block_00081 : blockCheck caseLookup 5184 Case1578.rowBlock00081=true := by decide +kernel
#print axioms block_00081
theorem block_00082 : blockCheck caseLookup 5248 Case1578.rowBlock00082=true := by decide +kernel
#print axioms block_00082
theorem block_00083 : blockCheck caseLookup 5312 Case1578.rowBlock00083=true := by decide +kernel
#print axioms block_00083
theorem block_00084 : blockCheck caseLookup 5376 Case1578.rowBlock00084=true := by decide +kernel
#print axioms block_00084
theorem block_00085 : blockCheck caseLookup 5440 Case1578.rowBlock00085=true := by decide +kernel
#print axioms block_00085
theorem block_00086 : blockCheck caseLookup 5504 Case1578.rowBlock00086=true := by decide +kernel
#print axioms block_00086
theorem block_00087 : blockCheck caseLookup 5568 Case1578.rowBlock00087=true := by decide +kernel
#print axioms block_00087
theorem block_00088 : blockCheck caseLookup 5632 Case1578.rowBlock00088=true := by decide +kernel
#print axioms block_00088
theorem block_00089 : blockCheck caseLookup 5696 Case1578.rowBlock00089=true := by decide +kernel
#print axioms block_00089
theorem block_00090 : blockCheck caseLookup 5760 Case1578.rowBlock00090=true := by decide +kernel
#print axioms block_00090
theorem block_00091 : blockCheck caseLookup 5824 Case1578.rowBlock00091=true := by decide +kernel
#print axioms block_00091
theorem block_00092 : blockCheck caseLookup 5888 Case1578.rowBlock00092=true := by decide +kernel
#print axioms block_00092
theorem block_00093 : blockCheck caseLookup 5952 Case1578.rowBlock00093=true := by decide +kernel
#print axioms block_00093
theorem block_00094 : blockCheck caseLookup 6016 Case1578.rowBlock00094=true := by decide +kernel
#print axioms block_00094
theorem block_00095 : blockCheck caseLookup 6080 Case1578.rowBlock00095=true := by decide +kernel
#print axioms block_00095
theorem block_00096 : blockCheck caseLookup 6144 Case1578.rowBlock00096=true := by decide +kernel
#print axioms block_00096
theorem block_00097 : blockCheck caseLookup 6208 Case1578.rowBlock00097=true := by decide +kernel
#print axioms block_00097
theorem block_00098 : blockCheck caseLookup 6272 Case1578.rowBlock00098=true := by decide +kernel
#print axioms block_00098
theorem block_00099 : blockCheck caseLookup 6336 Case1578.rowBlock00099=true := by decide +kernel
#print axioms block_00099
theorem block_00100 : blockCheck caseLookup 6400 Case1578.rowBlock00100=true := by decide +kernel
#print axioms block_00100
theorem block_00101 : blockCheck caseLookup 6464 Case1578.rowBlock00101=true := by decide +kernel
#print axioms block_00101
theorem block_00102 : blockCheck caseLookup 6528 Case1578.rowBlock00102=true := by decide +kernel
#print axioms block_00102
theorem block_00103 : blockCheck caseLookup 6592 Case1578.rowBlock00103=true := by decide +kernel
#print axioms block_00103
theorem block_00104 : blockCheck caseLookup 6656 Case1578.rowBlock00104=true := by decide +kernel
#print axioms block_00104
theorem block_00105 : blockCheck caseLookup 6720 Case1578.rowBlock00105=true := by decide +kernel
#print axioms block_00105
theorem block_00106 : blockCheck caseLookup 6784 Case1578.rowBlock00106=true := by decide +kernel
#print axioms block_00106
theorem block_00107 : blockCheck caseLookup 6848 Case1578.rowBlock00107=true := by decide +kernel
#print axioms block_00107
theorem block_00108 : blockCheck caseLookup 6912 Case1578.rowBlock00108=true := by decide +kernel
#print axioms block_00108
theorem block_00109 : blockCheck caseLookup 6976 Case1578.rowBlock00109=true := by decide +kernel
#print axioms block_00109
theorem block_00110 : blockCheck caseLookup 7040 Case1578.rowBlock00110=true := by decide +kernel
#print axioms block_00110
theorem block_00111 : blockCheck caseLookup 7104 Case1578.rowBlock00111=true := by decide +kernel
#print axioms block_00111
theorem block_00112 : blockCheck caseLookup 7168 Case1578.rowBlock00112=true := by decide +kernel
#print axioms block_00112
theorem block_00113 : blockCheck caseLookup 7232 Case1578.rowBlock00113=true := by decide +kernel
#print axioms block_00113
theorem block_00114 : blockCheck caseLookup 7296 Case1578.rowBlock00114=true := by decide +kernel
#print axioms block_00114
theorem block_00115 : blockCheck caseLookup 7360 Case1578.rowBlock00115=true := by decide +kernel
#print axioms block_00115
theorem block_00116 : blockCheck caseLookup 7424 Case1578.rowBlock00116=true := by decide +kernel
#print axioms block_00116
theorem block_00117 : blockCheck caseLookup 7488 Case1578.rowBlock00117=true := by decide +kernel
#print axioms block_00117
theorem block_00118 : blockCheck caseLookup 7552 Case1578.rowBlock00118=true := by decide +kernel
#print axioms block_00118
theorem block_00119 : blockCheck caseLookup 7616 Case1578.rowBlock00119=true := by decide +kernel
#print axioms block_00119
theorem block_00120 : blockCheck caseLookup 7680 Case1578.rowBlock00120=true := by decide +kernel
#print axioms block_00120
theorem block_00121 : blockCheck caseLookup 7744 Case1578.rowBlock00121=true := by decide +kernel
#print axioms block_00121
theorem block_00122 : blockCheck caseLookup 7808 Case1578.rowBlock00122=true := by decide +kernel
#print axioms block_00122
theorem block_00123 : blockCheck caseLookup 7872 Case1578.rowBlock00123=true := by decide +kernel
#print axioms block_00123
theorem block_00124 : blockCheck caseLookup 7936 Case1578.rowBlock00124=true := by decide +kernel
#print axioms block_00124
theorem block_00125 : blockCheck caseLookup 8000 Case1578.rowBlock00125=true := by decide +kernel
#print axioms block_00125
theorem block_00126 : blockCheck caseLookup 8064 Case1578.rowBlock00126=true := by decide +kernel
#print axioms block_00126
theorem block_00127 : blockCheck caseLookup 8128 Case1578.rowBlock00127=true := by decide +kernel
#print axioms block_00127
theorem block_00128 : blockCheck caseLookup 8192 Case1578.rowBlock00128=true := by decide +kernel
#print axioms block_00128
theorem block_00129 : blockCheck caseLookup 8256 Case1578.rowBlock00129=true := by decide +kernel
#print axioms block_00129
theorem block_00130 : blockCheck caseLookup 8320 Case1578.rowBlock00130=true := by decide +kernel
#print axioms block_00130
theorem block_00131 : blockCheck caseLookup 8384 Case1578.rowBlock00131=true := by decide +kernel
#print axioms block_00131
theorem block_00132 : blockCheck caseLookup 8448 Case1578.rowBlock00132=true := by decide +kernel
#print axioms block_00132
theorem block_00133 : blockCheck caseLookup 8512 Case1578.rowBlock00133=true := by decide +kernel
#print axioms block_00133
theorem block_00134 : blockCheck caseLookup 8576 Case1578.rowBlock00134=true := by decide +kernel
#print axioms block_00134
theorem block_00135 : blockCheck caseLookup 8640 Case1578.rowBlock00135=true := by decide +kernel
#print axioms block_00135
theorem block_00136 : blockCheck caseLookup 8704 Case1578.rowBlock00136=true := by decide +kernel
#print axioms block_00136
theorem block_00137 : blockCheck caseLookup 8768 Case1578.rowBlock00137=true := by decide +kernel
#print axioms block_00137
theorem block_00138 : blockCheck caseLookup 8832 Case1578.rowBlock00138=true := by decide +kernel
#print axioms block_00138
theorem block_00139 : blockCheck caseLookup 8896 Case1578.rowBlock00139=true := by decide +kernel
#print axioms block_00139
theorem block_00140 : blockCheck caseLookup 8960 Case1578.rowBlock00140=true := by decide +kernel
#print axioms block_00140
theorem block_00141 : blockCheck caseLookup 9024 Case1578.rowBlock00141=true := by decide +kernel
#print axioms block_00141
theorem block_00142 : blockCheck caseLookup 9088 Case1578.rowBlock00142=true := by decide +kernel
#print axioms block_00142
theorem block_00143 : blockCheck caseLookup 9152 Case1578.rowBlock00143=true := by decide +kernel
#print axioms block_00143
theorem block_00144 : blockCheck caseLookup 9216 Case1578.rowBlock00144=true := by decide +kernel
#print axioms block_00144
theorem block_00145 : blockCheck caseLookup 9280 Case1578.rowBlock00145=true := by decide +kernel
#print axioms block_00145
theorem block_00146 : blockCheck caseLookup 9344 Case1578.rowBlock00146=true := by decide +kernel
#print axioms block_00146
theorem block_00147 : blockCheck caseLookup 9408 Case1578.rowBlock00147=true := by decide +kernel
#print axioms block_00147
theorem block_00148 : blockCheck caseLookup 9472 Case1578.rowBlock00148=true := by decide +kernel
#print axioms block_00148
theorem block_00149 : blockCheck caseLookup 9536 Case1578.rowBlock00149=true := by decide +kernel
#print axioms block_00149
theorem block_00150 : blockCheck caseLookup 9600 Case1578.rowBlock00150=true := by decide +kernel
#print axioms block_00150
theorem block_00151 : blockCheck caseLookup 9664 Case1578.rowBlock00151=true := by decide +kernel
#print axioms block_00151
theorem block_00152 : blockCheck caseLookup 9728 Case1578.rowBlock00152=true := by decide +kernel
#print axioms block_00152
theorem block_00153 : blockCheck caseLookup 9792 Case1578.rowBlock00153=true := by decide +kernel
#print axioms block_00153
theorem block_00154 : blockCheck caseLookup 9856 Case1578.rowBlock00154=true := by decide +kernel
#print axioms block_00154
theorem block_00155 : blockCheck caseLookup 9920 Case1578.rowBlock00155=true := by decide +kernel
#print axioms block_00155
theorem block_00156 : blockCheck caseLookup 9984 Case1578.rowBlock00156=true := by decide +kernel
#print axioms block_00156
theorem block_00157 : blockCheck caseLookup 10048 Case1578.rowBlock00157=true := by decide +kernel
#print axioms block_00157
theorem block_00158 : blockCheck caseLookup 10112 Case1578.rowBlock00158=true := by decide +kernel
#print axioms block_00158
theorem block_00159 : blockCheck caseLookup 10176 Case1578.rowBlock00159=true := by decide +kernel
#print axioms block_00159
theorem block_00160 : blockCheck caseLookup 10240 Case1578.rowBlock00160=true := by decide +kernel
#print axioms block_00160
theorem block_00161 : blockCheck caseLookup 10304 Case1578.rowBlock00161=true := by decide +kernel
#print axioms block_00161
theorem block_00162 : blockCheck caseLookup 10368 Case1578.rowBlock00162=true := by decide +kernel
#print axioms block_00162
theorem block_00163 : blockCheck caseLookup 10432 Case1578.rowBlock00163=true := by decide +kernel
#print axioms block_00163
theorem block_00164 : blockCheck caseLookup 10496 Case1578.rowBlock00164=true := by decide +kernel
#print axioms block_00164
theorem block_00165 : blockCheck caseLookup 10560 Case1578.rowBlock00165=true := by decide +kernel
#print axioms block_00165
theorem block_00166 : blockCheck caseLookup 10624 Case1578.rowBlock00166=true := by decide +kernel
#print axioms block_00166
theorem block_00167 : blockCheck caseLookup 10688 Case1578.rowBlock00167=true := by decide +kernel
#print axioms block_00167
theorem block_00168 : blockCheck caseLookup 10752 Case1578.rowBlock00168=true := by decide +kernel
#print axioms block_00168
theorem block_00169 : blockCheck caseLookup 10816 Case1578.rowBlock00169=true := by decide +kernel
#print axioms block_00169
theorem block_00170 : blockCheck caseLookup 10880 Case1578.rowBlock00170=true := by decide +kernel
#print axioms block_00170
theorem block_00171 : blockCheck caseLookup 10944 Case1578.rowBlock00171=true := by decide +kernel
#print axioms block_00171
theorem block_00172 : blockCheck caseLookup 11008 Case1578.rowBlock00172=true := by decide +kernel
#print axioms block_00172
theorem block_00173 : blockCheck caseLookup 11072 Case1578.rowBlock00173=true := by decide +kernel
#print axioms block_00173
theorem block_00174 : blockCheck caseLookup 11136 Case1578.rowBlock00174=true := by decide +kernel
#print axioms block_00174
theorem block_00175 : blockCheck caseLookup 11200 Case1578.rowBlock00175=true := by decide +kernel
#print axioms block_00175
theorem block_00176 : blockCheck caseLookup 11264 Case1578.rowBlock00176=true := by decide +kernel
#print axioms block_00176
theorem block_00177 : blockCheck caseLookup 11328 Case1578.rowBlock00177=true := by decide +kernel
#print axioms block_00177
theorem block_00178 : blockCheck caseLookup 11392 Case1578.rowBlock00178=true := by decide +kernel
#print axioms block_00178
theorem block_00179 : blockCheck caseLookup 11456 Case1578.rowBlock00179=true := by decide +kernel
#print axioms block_00179
theorem block_00180 : blockCheck caseLookup 11520 Case1578.rowBlock00180=true := by decide +kernel
#print axioms block_00180
theorem block_00181 : blockCheck caseLookup 11584 Case1578.rowBlock00181=true := by decide +kernel
#print axioms block_00181
theorem block_00182 : blockCheck caseLookup 11648 Case1578.rowBlock00182=true := by decide +kernel
#print axioms block_00182
theorem block_00183 : blockCheck caseLookup 11712 Case1578.rowBlock00183=true := by decide +kernel
#print axioms block_00183
theorem block_00184 : blockCheck caseLookup 11776 Case1578.rowBlock00184=true := by decide +kernel
#print axioms block_00184
theorem block_00185 : blockCheck caseLookup 11840 Case1578.rowBlock00185=true := by decide +kernel
#print axioms block_00185
theorem block_00186 : blockCheck caseLookup 11904 Case1578.rowBlock00186=true := by decide +kernel
#print axioms block_00186
theorem block_00187 : blockCheck caseLookup 11968 Case1578.rowBlock00187=true := by decide +kernel
#print axioms block_00187
theorem block_00188 : blockCheck caseLookup 12032 Case1578.rowBlock00188=true := by decide +kernel
#print axioms block_00188
theorem block_00189 : blockCheck caseLookup 12096 Case1578.rowBlock00189=true := by decide +kernel
#print axioms block_00189
theorem block_00190 : blockCheck caseLookup 12160 Case1578.rowBlock00190=true := by decide +kernel
#print axioms block_00190
theorem block_00191 : blockCheck caseLookup 12224 Case1578.rowBlock00191=true := by decide +kernel
#print axioms block_00191
theorem block_00192 : blockCheck caseLookup 12288 Case1578.rowBlock00192=true := by decide +kernel
#print axioms block_00192
theorem block_00193 : blockCheck caseLookup 12352 Case1578.rowBlock00193=true := by decide +kernel
#print axioms block_00193
theorem block_00194 : blockCheck caseLookup 12416 Case1578.rowBlock00194=true := by decide +kernel
#print axioms block_00194
theorem block_00195 : blockCheck caseLookup 12480 Case1578.rowBlock00195=true := by decide +kernel
#print axioms block_00195
theorem block_00196 : blockCheck caseLookup 12544 Case1578.rowBlock00196=true := by decide +kernel
#print axioms block_00196
theorem block_00197 : blockCheck caseLookup 12608 Case1578.rowBlock00197=true := by decide +kernel
#print axioms block_00197
theorem block_00198 : blockCheck caseLookup 12672 Case1578.rowBlock00198=true := by decide +kernel
#print axioms block_00198
theorem block_00199 : blockCheck caseLookup 12736 Case1578.rowBlock00199=true := by decide +kernel
#print axioms block_00199
theorem block_00200 : blockCheck caseLookup 12800 Case1578.rowBlock00200=true := by decide +kernel
#print axioms block_00200
theorem block_00201 : blockCheck caseLookup 12864 Case1578.rowBlock00201=true := by decide +kernel
#print axioms block_00201
theorem block_00202 : blockCheck caseLookup 12928 Case1578.rowBlock00202=true := by decide +kernel
#print axioms block_00202
theorem block_00203 : blockCheck caseLookup 12992 Case1578.rowBlock00203=true := by decide +kernel
#print axioms block_00203
theorem block_00204 : blockCheck caseLookup 13056 Case1578.rowBlock00204=true := by decide +kernel
#print axioms block_00204
theorem block_00205 : blockCheck caseLookup 13120 Case1578.rowBlock00205=true := by decide +kernel
#print axioms block_00205
theorem block_00206 : blockCheck caseLookup 13184 Case1578.rowBlock00206=true := by decide +kernel
#print axioms block_00206
theorem block_00207 : blockCheck caseLookup 13248 Case1578.rowBlock00207=true := by decide +kernel
#print axioms block_00207
theorem block_00208 : blockCheck caseLookup 13312 Case1578.rowBlock00208=true := by decide +kernel
#print axioms block_00208
theorem block_00209 : blockCheck caseLookup 13376 Case1578.rowBlock00209=true := by decide +kernel
#print axioms block_00209
theorem block_00210 : blockCheck caseLookup 13440 Case1578.rowBlock00210=true := by decide +kernel
#print axioms block_00210
theorem block_00211 : blockCheck caseLookup 13504 Case1578.rowBlock00211=true := by decide +kernel
#print axioms block_00211
theorem block_00212 : blockCheck caseLookup 13568 Case1578.rowBlock00212=true := by decide +kernel
#print axioms block_00212
theorem block_00213 : blockCheck caseLookup 13632 Case1578.rowBlock00213=true := by decide +kernel
#print axioms block_00213
theorem block_00214 : blockCheck caseLookup 13696 Case1578.rowBlock00214=true := by decide +kernel
#print axioms block_00214
theorem block_00215 : blockCheck caseLookup 13760 Case1578.rowBlock00215=true := by decide +kernel
#print axioms block_00215
theorem block_00216 : blockCheck caseLookup 13824 Case1578.rowBlock00216=true := by decide +kernel
#print axioms block_00216
theorem block_00217 : blockCheck caseLookup 13888 Case1578.rowBlock00217=true := by decide +kernel
#print axioms block_00217
theorem block_00218 : blockCheck caseLookup 13952 Case1578.rowBlock00218=true := by decide +kernel
#print axioms block_00218
theorem block_00219 : blockCheck caseLookup 14016 Case1578.rowBlock00219=true := by decide +kernel
#print axioms block_00219
theorem block_00220 : blockCheck caseLookup 14080 Case1578.rowBlock00220=true := by decide +kernel
#print axioms block_00220
theorem block_00221 : blockCheck caseLookup 14144 Case1578.rowBlock00221=true := by decide +kernel
#print axioms block_00221
theorem block_00222 : blockCheck caseLookup 14208 Case1578.rowBlock00222=true := by decide +kernel
#print axioms block_00222
theorem block_00223 : blockCheck caseLookup 14272 Case1578.rowBlock00223=true := by decide +kernel
#print axioms block_00223
theorem block_00224 : blockCheck caseLookup 14336 Case1578.rowBlock00224=true := by decide +kernel
#print axioms block_00224
theorem block_00225 : blockCheck caseLookup 14400 Case1578.rowBlock00225=true := by decide +kernel
#print axioms block_00225
theorem block_00226 : blockCheck caseLookup 14464 Case1578.rowBlock00226=true := by decide +kernel
#print axioms block_00226
theorem block_00227 : blockCheck caseLookup 14528 Case1578.rowBlock00227=true := by decide +kernel
#print axioms block_00227
theorem block_00228 : blockCheck caseLookup 14592 Case1578.rowBlock00228=true := by decide +kernel
#print axioms block_00228
theorem block_00229 : blockCheck caseLookup 14656 Case1578.rowBlock00229=true := by decide +kernel
#print axioms block_00229
theorem block_00230 : blockCheck caseLookup 14720 Case1578.rowBlock00230=true := by decide +kernel
#print axioms block_00230
theorem block_00231 : blockCheck caseLookup 14784 Case1578.rowBlock00231=true := by decide +kernel
#print axioms block_00231
theorem block_00232 : blockCheck caseLookup 14848 Case1578.rowBlock00232=true := by decide +kernel
#print axioms block_00232
theorem block_00233 : blockCheck caseLookup 14912 Case1578.rowBlock00233=true := by decide +kernel
#print axioms block_00233
theorem block_00234 : blockCheck caseLookup 14976 Case1578.rowBlock00234=true := by decide +kernel
#print axioms block_00234
theorem block_00235 : blockCheck caseLookup 15040 Case1578.rowBlock00235=true := by decide +kernel
#print axioms block_00235
theorem block_00236 : blockCheck caseLookup 15104 Case1578.rowBlock00236=true := by decide +kernel
#print axioms block_00236
theorem block_00237 : blockCheck caseLookup 15168 Case1578.rowBlock00237=true := by decide +kernel
#print axioms block_00237
theorem block_00238 : blockCheck caseLookup 15232 Case1578.rowBlock00238=true := by decide +kernel
#print axioms block_00238
theorem block_00239 : blockCheck caseLookup 15296 Case1578.rowBlock00239=true := by decide +kernel
#print axioms block_00239
theorem block_00240 : blockCheck caseLookup 15360 Case1578.rowBlock00240=true := by decide +kernel
#print axioms block_00240
theorem block_00241 : blockCheck caseLookup 15424 Case1578.rowBlock00241=true := by decide +kernel
#print axioms block_00241
theorem block_00242 : blockCheck caseLookup 15488 Case1578.rowBlock00242=true := by decide +kernel
#print axioms block_00242
theorem block_00243 : blockCheck caseLookup 15552 Case1578.rowBlock00243=true := by decide +kernel
#print axioms block_00243
theorem block_00244 : blockCheck caseLookup 15616 Case1578.rowBlock00244=true := by decide +kernel
#print axioms block_00244
theorem block_00245 : blockCheck caseLookup 15680 Case1578.rowBlock00245=true := by decide +kernel
#print axioms block_00245
theorem block_00246 : blockCheck caseLookup 15744 Case1578.rowBlock00246=true := by decide +kernel
#print axioms block_00246
theorem block_00247 : blockCheck caseLookup 15808 Case1578.rowBlock00247=true := by decide +kernel
#print axioms block_00247
theorem block_00248 : blockCheck caseLookup 15872 Case1578.rowBlock00248=true := by decide +kernel
#print axioms block_00248
theorem block_00249 : blockCheck caseLookup 15936 Case1578.rowBlock00249=true := by decide +kernel
#print axioms block_00249
theorem block_00250 : blockCheck caseLookup 16000 Case1578.rowBlock00250=true := by decide +kernel
#print axioms block_00250
theorem block_00251 : blockCheck caseLookup 16064 Case1578.rowBlock00251=true := by decide +kernel
#print axioms block_00251
theorem block_00252 : blockCheck caseLookup 16128 Case1578.rowBlock00252=true := by decide +kernel
#print axioms block_00252
theorem block_00253 : blockCheck caseLookup 16192 Case1578.rowBlock00253=true := by decide +kernel
#print axioms block_00253
theorem block_00254 : blockCheck caseLookup 16256 Case1578.rowBlock00254=true := by decide +kernel
#print axioms block_00254
theorem block_00255 : blockCheck caseLookup 16320 Case1578.rowBlock00255=true := by decide +kernel
#print axioms block_00255
theorem block_00256 : blockCheck caseLookup 16384 Case1578.rowBlock00256=true := by decide +kernel
#print axioms block_00256
theorem block_00257 : blockCheck caseLookup 16448 Case1578.rowBlock00257=true := by decide +kernel
#print axioms block_00257
theorem block_00258 : blockCheck caseLookup 16512 Case1578.rowBlock00258=true := by decide +kernel
#print axioms block_00258
theorem block_00259 : blockCheck caseLookup 16576 Case1578.rowBlock00259=true := by decide +kernel
#print axioms block_00259
theorem block_00260 : blockCheck caseLookup 16640 Case1578.rowBlock00260=true := by decide +kernel
#print axioms block_00260
theorem block_00261 : blockCheck caseLookup 16704 Case1578.rowBlock00261=true := by decide +kernel
#print axioms block_00261
theorem block_00262 : blockCheck caseLookup 16768 Case1578.rowBlock00262=true := by decide +kernel
#print axioms block_00262
theorem block_00263 : blockCheck caseLookup 16832 Case1578.rowBlock00263=true := by decide +kernel
#print axioms block_00263
theorem block_00264 : blockCheck caseLookup 16896 Case1578.rowBlock00264=true := by decide +kernel
#print axioms block_00264
theorem block_00265 : blockCheck caseLookup 16960 Case1578.rowBlock00265=true := by decide +kernel
#print axioms block_00265
theorem block_00266 : blockCheck caseLookup 17024 Case1578.rowBlock00266=true := by decide +kernel
#print axioms block_00266
theorem block_00267 : blockCheck caseLookup 17088 Case1578.rowBlock00267=true := by decide +kernel
#print axioms block_00267
theorem block_00268 : blockCheck caseLookup 17152 Case1578.rowBlock00268=true := by decide +kernel
#print axioms block_00268
theorem block_00269 : blockCheck caseLookup 17216 Case1578.rowBlock00269=true := by decide +kernel
#print axioms block_00269
theorem block_00270 : blockCheck caseLookup 17280 Case1578.rowBlock00270=true := by decide +kernel
#print axioms block_00270
theorem block_00271 : blockCheck caseLookup 17344 Case1578.rowBlock00271=true := by decide +kernel
#print axioms block_00271
theorem block_00272 : blockCheck caseLookup 17408 Case1578.rowBlock00272=true := by decide +kernel
#print axioms block_00272
theorem block_00273 : blockCheck caseLookup 17472 Case1578.rowBlock00273=true := by decide +kernel
#print axioms block_00273
theorem block_00274 : blockCheck caseLookup 17536 Case1578.rowBlock00274=true := by decide +kernel
#print axioms block_00274
theorem block_00275 : blockCheck caseLookup 17600 Case1578.rowBlock00275=true := by decide +kernel
#print axioms block_00275
theorem block_00276 : blockCheck caseLookup 17664 Case1578.rowBlock00276=true := by decide +kernel
#print axioms block_00276
theorem block_00277 : blockCheck caseLookup 17728 Case1578.rowBlock00277=true := by decide +kernel
#print axioms block_00277
theorem block_00278 : blockCheck caseLookup 17792 Case1578.rowBlock00278=true := by decide +kernel
#print axioms block_00278
theorem block_00279 : blockCheck caseLookup 17856 Case1578.rowBlock00279=true := by decide +kernel
#print axioms block_00279
theorem block_00280 : blockCheck caseLookup 17920 Case1578.rowBlock00280=true := by decide +kernel
#print axioms block_00280
theorem block_00281 : blockCheck caseLookup 17984 Case1578.rowBlock00281=true := by decide +kernel
#print axioms block_00281
theorem block_00282 : blockCheck caseLookup 18048 Case1578.rowBlock00282=true := by decide +kernel
#print axioms block_00282
theorem block_00283 : blockCheck caseLookup 18112 Case1578.rowBlock00283=true := by decide +kernel
#print axioms block_00283
theorem block_00284 : blockCheck caseLookup 18176 Case1578.rowBlock00284=true := by decide +kernel
#print axioms block_00284
theorem block_00285 : blockCheck caseLookup 18240 Case1578.rowBlock00285=true := by decide +kernel
#print axioms block_00285
theorem block_00286 : blockCheck caseLookup 18304 Case1578.rowBlock00286=true := by decide +kernel
#print axioms block_00286
theorem block_00287 : blockCheck caseLookup 18368 Case1578.rowBlock00287=true := by decide +kernel
#print axioms block_00287
theorem block_00288 : blockCheck caseLookup 18432 Case1578.rowBlock00288=true := by decide +kernel
#print axioms block_00288
theorem block_00289 : blockCheck caseLookup 18496 Case1578.rowBlock00289=true := by decide +kernel
#print axioms block_00289
theorem block_00290 : blockCheck caseLookup 18560 Case1578.rowBlock00290=true := by decide +kernel
#print axioms block_00290
theorem block_00291 : blockCheck caseLookup 18624 Case1578.rowBlock00291=true := by decide +kernel
#print axioms block_00291
theorem block_00292 : blockCheck caseLookup 18688 Case1578.rowBlock00292=true := by decide +kernel
#print axioms block_00292
theorem block_00293 : blockCheck caseLookup 18752 Case1578.rowBlock00293=true := by decide +kernel
#print axioms block_00293
theorem block_00294 : blockCheck caseLookup 18816 Case1578.rowBlock00294=true := by decide +kernel
#print axioms block_00294
theorem block_00295 : blockCheck caseLookup 18880 Case1578.rowBlock00295=true := by decide +kernel
#print axioms block_00295
theorem block_00296 : blockCheck caseLookup 18944 Case1578.rowBlock00296=true := by decide +kernel
#print axioms block_00296
theorem block_00297 : blockCheck caseLookup 19008 Case1578.rowBlock00297=true := by decide +kernel
#print axioms block_00297
theorem block_00298 : blockCheck caseLookup 19072 Case1578.rowBlock00298=true := by decide +kernel
#print axioms block_00298
theorem block_00299 : blockCheck caseLookup 19136 Case1578.rowBlock00299=true := by decide +kernel
#print axioms block_00299
theorem block_00300 : blockCheck caseLookup 19200 Case1578.rowBlock00300=true := by decide +kernel
#print axioms block_00300
theorem block_00301 : blockCheck caseLookup 19264 Case1578.rowBlock00301=true := by decide +kernel
#print axioms block_00301
theorem block_00302 : blockCheck caseLookup 19328 Case1578.rowBlock00302=true := by decide +kernel
#print axioms block_00302
theorem block_00303 : blockCheck caseLookup 19392 Case1578.rowBlock00303=true := by decide +kernel
#print axioms block_00303
theorem block_00304 : blockCheck caseLookup 19456 Case1578.rowBlock00304=true := by decide +kernel
#print axioms block_00304
theorem block_00305 : blockCheck caseLookup 19520 Case1578.rowBlock00305=true := by decide +kernel
#print axioms block_00305
theorem block_00306 : blockCheck caseLookup 19584 Case1578.rowBlock00306=true := by decide +kernel
#print axioms block_00306
theorem block_00307 : blockCheck caseLookup 19648 Case1578.rowBlock00307=true := by decide +kernel
#print axioms block_00307
theorem block_00308 : blockCheck caseLookup 19712 Case1578.rowBlock00308=true := by decide +kernel
#print axioms block_00308
theorem block_00309 : blockCheck caseLookup 19776 Case1578.rowBlock00309=true := by decide +kernel
#print axioms block_00309
theorem block_00310 : blockCheck caseLookup 19840 Case1578.rowBlock00310=true := by decide +kernel
#print axioms block_00310
theorem block_00311 : blockCheck caseLookup 19904 Case1578.rowBlock00311=true := by decide +kernel
#print axioms block_00311
theorem block_00312 : blockCheck caseLookup 19968 Case1578.rowBlock00312=true := by decide +kernel
#print axioms block_00312
theorem block_00313 : blockCheck caseLookup 20032 Case1578.rowBlock00313=true := by decide +kernel
#print axioms block_00313
theorem block_00314 : blockCheck caseLookup 20096 Case1578.rowBlock00314=true := by decide +kernel
#print axioms block_00314
theorem block_00315 : blockCheck caseLookup 20160 Case1578.rowBlock00315=true := by decide +kernel
#print axioms block_00315
theorem block_00316 : blockCheck caseLookup 20224 Case1578.rowBlock00316=true := by decide +kernel
#print axioms block_00316
theorem block_00317 : blockCheck caseLookup 20288 Case1578.rowBlock00317=true := by decide +kernel
#print axioms block_00317
theorem block_00318 : blockCheck caseLookup 20352 Case1578.rowBlock00318=true := by decide +kernel
#print axioms block_00318
theorem block_00319 : blockCheck caseLookup 20416 Case1578.rowBlock00319=true := by decide +kernel
#print axioms block_00319
theorem block_00320 : blockCheck caseLookup 20480 Case1578.rowBlock00320=true := by decide +kernel
#print axioms block_00320
theorem block_00321 : blockCheck caseLookup 20544 Case1578.rowBlock00321=true := by decide +kernel
#print axioms block_00321
theorem block_00322 : blockCheck caseLookup 20608 Case1578.rowBlock00322=true := by decide +kernel
#print axioms block_00322
theorem block_00323 : blockCheck caseLookup 20672 Case1578.rowBlock00323=true := by decide +kernel
#print axioms block_00323
theorem block_00324 : blockCheck caseLookup 20736 Case1578.rowBlock00324=true := by decide +kernel
#print axioms block_00324
theorem block_00325 : blockCheck caseLookup 20800 Case1578.rowBlock00325=true := by decide +kernel
#print axioms block_00325
theorem block_00326 : blockCheck caseLookup 20864 Case1578.rowBlock00326=true := by decide +kernel
#print axioms block_00326
theorem block_00327 : blockCheck caseLookup 20928 Case1578.rowBlock00327=true := by decide +kernel
#print axioms block_00327
theorem block_00328 : blockCheck caseLookup 20992 Case1578.rowBlock00328=true := by decide +kernel
#print axioms block_00328
theorem block_00329 : blockCheck caseLookup 21056 Case1578.rowBlock00329=true := by decide +kernel
#print axioms block_00329
theorem block_00330 : blockCheck caseLookup 21120 Case1578.rowBlock00330=true := by decide +kernel
#print axioms block_00330
theorem block_00331 : blockCheck caseLookup 21184 Case1578.rowBlock00331=true := by decide +kernel
#print axioms block_00331
theorem block_00332 : blockCheck caseLookup 21248 Case1578.rowBlock00332=true := by decide +kernel
#print axioms block_00332
theorem block_00333 : blockCheck caseLookup 21312 Case1578.rowBlock00333=true := by decide +kernel
#print axioms block_00333
theorem block_00334 : blockCheck caseLookup 21376 Case1578.rowBlock00334=true := by decide +kernel
#print axioms block_00334
theorem block_00335 : blockCheck caseLookup 21440 Case1578.rowBlock00335=true := by decide +kernel
#print axioms block_00335
theorem block_00336 : blockCheck caseLookup 21504 Case1578.rowBlock00336=true := by decide +kernel
#print axioms block_00336
theorem block_00337 : blockCheck caseLookup 21568 Case1578.rowBlock00337=true := by decide +kernel
#print axioms block_00337
theorem block_00338 : blockCheck caseLookup 21632 Case1578.rowBlock00338=true := by decide +kernel
#print axioms block_00338
theorem block_00339 : blockCheck caseLookup 21696 Case1578.rowBlock00339=true := by decide +kernel
#print axioms block_00339
theorem block_00340 : blockCheck caseLookup 21760 Case1578.rowBlock00340=true := by decide +kernel
#print axioms block_00340
theorem block_00341 : blockCheck caseLookup 21824 Case1578.rowBlock00341=true := by decide +kernel
#print axioms block_00341
theorem block_00342 : blockCheck caseLookup 21888 Case1578.rowBlock00342=true := by decide +kernel
#print axioms block_00342
theorem block_00343 : blockCheck caseLookup 21952 Case1578.rowBlock00343=true := by decide +kernel
#print axioms block_00343
theorem block_00344 : blockCheck caseLookup 22016 Case1578.rowBlock00344=true := by decide +kernel
#print axioms block_00344
theorem block_00345 : blockCheck caseLookup 22080 Case1578.rowBlock00345=true := by decide +kernel
#print axioms block_00345
theorem block_00346 : blockCheck caseLookup 22144 Case1578.rowBlock00346=true := by decide +kernel
#print axioms block_00346
theorem block_00347 : blockCheck caseLookup 22208 Case1578.rowBlock00347=true := by decide +kernel
#print axioms block_00347
theorem block_00348 : blockCheck caseLookup 22272 Case1578.rowBlock00348=true := by decide +kernel
#print axioms block_00348
theorem block_00349 : blockCheck caseLookup 22336 Case1578.rowBlock00349=true := by decide +kernel
#print axioms block_00349
theorem block_00350 : blockCheck caseLookup 22400 Case1578.rowBlock00350=true := by decide +kernel
#print axioms block_00350
theorem block_00351 : blockCheck caseLookup 22464 Case1578.rowBlock00351=true := by decide +kernel
#print axioms block_00351
theorem block_00352 : blockCheck caseLookup 22528 Case1578.rowBlock00352=true := by decide +kernel
#print axioms block_00352
theorem block_00353 : blockCheck caseLookup 22592 Case1578.rowBlock00353=true := by decide +kernel
#print axioms block_00353
theorem block_00354 : blockCheck caseLookup 22656 Case1578.rowBlock00354=true := by decide +kernel
#print axioms block_00354
theorem block_00355 : blockCheck caseLookup 22720 Case1578.rowBlock00355=true := by decide +kernel
#print axioms block_00355
theorem block_00356 : blockCheck caseLookup 22784 Case1578.rowBlock00356=true := by decide +kernel
#print axioms block_00356
theorem block_00357 : blockCheck caseLookup 22848 Case1578.rowBlock00357=true := by decide +kernel
#print axioms block_00357
theorem block_00358 : blockCheck caseLookup 22912 Case1578.rowBlock00358=true := by decide +kernel
#print axioms block_00358
theorem block_00359 : blockCheck caseLookup 22976 Case1578.rowBlock00359=true := by decide +kernel
#print axioms block_00359
theorem block_00360 : blockCheck caseLookup 23040 Case1578.rowBlock00360=true := by decide +kernel
#print axioms block_00360
theorem block_00361 : blockCheck caseLookup 23104 Case1578.rowBlock00361=true := by decide +kernel
#print axioms block_00361
theorem block_00362 : blockCheck caseLookup 23168 Case1578.rowBlock00362=true := by decide +kernel
#print axioms block_00362
theorem block_00363 : blockCheck caseLookup 23232 Case1578.rowBlock00363=true := by decide +kernel
#print axioms block_00363
theorem block_00364 : blockCheck caseLookup 23296 Case1578.rowBlock00364=true := by decide +kernel
#print axioms block_00364
theorem block_00365 : blockCheck caseLookup 23360 Case1578.rowBlock00365=true := by decide +kernel
#print axioms block_00365
theorem block_00366 : blockCheck caseLookup 23424 Case1578.rowBlock00366=true := by decide +kernel
#print axioms block_00366
theorem block_00367 : blockCheck caseLookup 23488 Case1578.rowBlock00367=true := by decide +kernel
#print axioms block_00367
theorem block_00368 : blockCheck caseLookup 23552 Case1578.rowBlock00368=true := by decide +kernel
#print axioms block_00368
theorem block_00369 : blockCheck caseLookup 23616 Case1578.rowBlock00369=true := by decide +kernel
#print axioms block_00369
theorem block_00370 : blockCheck caseLookup 23680 Case1578.rowBlock00370=true := by decide +kernel
#print axioms block_00370
theorem block_00371 : blockCheck caseLookup 23744 Case1578.rowBlock00371=true := by decide +kernel
#print axioms block_00371
theorem block_00372 : blockCheck caseLookup 23808 Case1578.rowBlock00372=true := by decide +kernel
#print axioms block_00372
theorem block_00373 : blockCheck caseLookup 23872 Case1578.rowBlock00373=true := by decide +kernel
#print axioms block_00373
theorem block_00374 : blockCheck caseLookup 23936 Case1578.rowBlock00374=true := by decide +kernel
#print axioms block_00374
theorem block_00375 : blockCheck caseLookup 24000 Case1578.rowBlock00375=true := by decide +kernel
#print axioms block_00375
theorem block_00376 : blockCheck caseLookup 24064 Case1578.rowBlock00376=true := by decide +kernel
#print axioms block_00376
theorem block_00377 : blockCheck caseLookup 24128 Case1578.rowBlock00377=true := by decide +kernel
#print axioms block_00377
theorem block_00378 : blockCheck caseLookup 24192 Case1578.rowBlock00378=true := by decide +kernel
#print axioms block_00378
theorem block_00379 : blockCheck caseLookup 24256 Case1578.rowBlock00379=true := by decide +kernel
#print axioms block_00379
theorem block_00380 : blockCheck caseLookup 24320 Case1578.rowBlock00380=true := by decide +kernel
#print axioms block_00380
theorem block_00381 : blockCheck caseLookup 24384 Case1578.rowBlock00381=true := by decide +kernel
#print axioms block_00381
theorem block_00382 : blockCheck caseLookup 24448 Case1578.rowBlock00382=true := by decide +kernel
#print axioms block_00382
theorem block_00383 : blockCheck caseLookup 24512 Case1578.rowBlock00383=true := by decide +kernel
#print axioms block_00383
theorem block_00384 : blockCheck caseLookup 24576 Case1578.rowBlock00384=true := by decide +kernel
#print axioms block_00384
theorem block_00385 : blockCheck caseLookup 24640 Case1578.rowBlock00385=true := by decide +kernel
#print axioms block_00385
theorem block_00386 : blockCheck caseLookup 24704 Case1578.rowBlock00386=true := by decide +kernel
#print axioms block_00386
theorem block_00387 : blockCheck caseLookup 24768 Case1578.rowBlock00387=true := by decide +kernel
#print axioms block_00387
theorem block_00388 : blockCheck caseLookup 24832 Case1578.rowBlock00388=true := by decide +kernel
#print axioms block_00388
theorem block_00389 : blockCheck caseLookup 24896 Case1578.rowBlock00389=true := by decide +kernel
#print axioms block_00389
theorem block_00390 : blockCheck caseLookup 24960 Case1578.rowBlock00390=true := by decide +kernel
#print axioms block_00390
theorem block_00391 : blockCheck caseLookup 25024 Case1578.rowBlock00391=true := by decide +kernel
#print axioms block_00391
theorem block_00392 : blockCheck caseLookup 25088 Case1578.rowBlock00392=true := by decide +kernel
#print axioms block_00392
theorem block_00393 : blockCheck caseLookup 25152 Case1578.rowBlock00393=true := by decide +kernel
#print axioms block_00393
theorem block_00394 : blockCheck caseLookup 25216 Case1578.rowBlock00394=true := by decide +kernel
#print axioms block_00394
theorem block_00395 : blockCheck caseLookup 25280 Case1578.rowBlock00395=true := by decide +kernel
#print axioms block_00395
theorem block_00396 : blockCheck caseLookup 25344 Case1578.rowBlock00396=true := by decide +kernel
#print axioms block_00396
theorem block_00397 : blockCheck caseLookup 25408 Case1578.rowBlock00397=true := by decide +kernel
#print axioms block_00397
theorem block_00398 : blockCheck caseLookup 25472 Case1578.rowBlock00398=true := by decide +kernel
#print axioms block_00398
theorem block_00399 : blockCheck caseLookup 25536 Case1578.rowBlock00399=true := by decide +kernel
#print axioms block_00399
theorem block_00400 : blockCheck caseLookup 25600 Case1578.rowBlock00400=true := by decide +kernel
#print axioms block_00400
theorem block_00401 : blockCheck caseLookup 25664 Case1578.rowBlock00401=true := by decide +kernel
#print axioms block_00401
theorem block_00402 : blockCheck caseLookup 25728 Case1578.rowBlock00402=true := by decide +kernel
#print axioms block_00402
theorem block_00403 : blockCheck caseLookup 25792 Case1578.rowBlock00403=true := by decide +kernel
#print axioms block_00403
theorem block_00404 : blockCheck caseLookup 25856 Case1578.rowBlock00404=true := by decide +kernel
#print axioms block_00404
theorem block_00405 : blockCheck caseLookup 25920 Case1578.rowBlock00405=true := by decide +kernel
#print axioms block_00405
theorem block_00406 : blockCheck caseLookup 25984 Case1578.rowBlock00406=true := by decide +kernel
#print axioms block_00406
theorem block_00407 : blockCheck caseLookup 26048 Case1578.rowBlock00407=true := by decide +kernel
#print axioms block_00407
theorem block_00408 : blockCheck caseLookup 26112 Case1578.rowBlock00408=true := by decide +kernel
#print axioms block_00408
theorem block_00409 : blockCheck caseLookup 26176 Case1578.rowBlock00409=true := by decide +kernel
#print axioms block_00409
theorem block_00410 : blockCheck caseLookup 26240 Case1578.rowBlock00410=true := by decide +kernel
#print axioms block_00410
theorem block_00411 : blockCheck caseLookup 26304 Case1578.rowBlock00411=true := by decide +kernel
#print axioms block_00411
theorem block_00412 : blockCheck caseLookup 26368 Case1578.rowBlock00412=true := by decide +kernel
#print axioms block_00412
theorem block_00413 : blockCheck caseLookup 26432 Case1578.rowBlock00413=true := by decide +kernel
#print axioms block_00413
theorem block_00414 : blockCheck caseLookup 26496 Case1578.rowBlock00414=true := by decide +kernel
#print axioms block_00414
theorem block_00415 : blockCheck caseLookup 26560 Case1578.rowBlock00415=true := by decide +kernel
#print axioms block_00415
theorem block_00416 : blockCheck caseLookup 26624 Case1578.rowBlock00416=true := by decide +kernel
#print axioms block_00416
theorem block_00417 : blockCheck caseLookup 26688 Case1578.rowBlock00417=true := by decide +kernel
#print axioms block_00417
theorem block_00418 : blockCheck caseLookup 26752 Case1578.rowBlock00418=true := by decide +kernel
#print axioms block_00418
theorem block_00419 : blockCheck caseLookup 26816 Case1578.rowBlock00419=true := by decide +kernel
#print axioms block_00419
theorem block_00420 : blockCheck caseLookup 26880 Case1578.rowBlock00420=true := by decide +kernel
#print axioms block_00420
theorem block_00421 : blockCheck caseLookup 26944 Case1578.rowBlock00421=true := by decide +kernel
#print axioms block_00421
theorem block_00422 : blockCheck caseLookup 27008 Case1578.rowBlock00422=true := by decide +kernel
#print axioms block_00422
theorem block_00423 : blockCheck caseLookup 27072 Case1578.rowBlock00423=true := by decide +kernel
#print axioms block_00423
theorem block_00424 : blockCheck caseLookup 27136 Case1578.rowBlock00424=true := by decide +kernel
#print axioms block_00424
theorem block_00425 : blockCheck caseLookup 27200 Case1578.rowBlock00425=true := by decide +kernel
#print axioms block_00425
theorem block_00426 : blockCheck caseLookup 27264 Case1578.rowBlock00426=true := by decide +kernel
#print axioms block_00426
theorem block_00427 : blockCheck caseLookup 27328 Case1578.rowBlock00427=true := by decide +kernel
#print axioms block_00427
theorem block_00428 : blockCheck caseLookup 27392 Case1578.rowBlock00428=true := by decide +kernel
#print axioms block_00428
theorem block_00429 : blockCheck caseLookup 27456 Case1578.rowBlock00429=true := by decide +kernel
#print axioms block_00429
theorem block_00430 : blockCheck caseLookup 27520 Case1578.rowBlock00430=true := by decide +kernel
#print axioms block_00430
theorem block_00431 : blockCheck caseLookup 27584 Case1578.rowBlock00431=true := by decide +kernel
#print axioms block_00431
theorem block_00432 : blockCheck caseLookup 27648 Case1578.rowBlock00432=true := by decide +kernel
#print axioms block_00432
theorem block_00433 : blockCheck caseLookup 27712 Case1578.rowBlock00433=true := by decide +kernel
#print axioms block_00433
theorem block_00434 : blockCheck caseLookup 27776 Case1578.rowBlock00434=true := by decide +kernel
#print axioms block_00434
theorem block_00435 : blockCheck caseLookup 27840 Case1578.rowBlock00435=true := by decide +kernel
#print axioms block_00435
theorem block_00436 : blockCheck caseLookup 27904 Case1578.rowBlock00436=true := by decide +kernel
#print axioms block_00436
theorem block_00437 : blockCheck caseLookup 27968 Case1578.rowBlock00437=true := by decide +kernel
#print axioms block_00437
theorem block_00438 : blockCheck caseLookup 28032 Case1578.rowBlock00438=true := by decide +kernel
#print axioms block_00438
theorem block_00439 : blockCheck caseLookup 28096 Case1578.rowBlock00439=true := by decide +kernel
#print axioms block_00439
theorem block_00440 : blockCheck caseLookup 28160 Case1578.rowBlock00440=true := by decide +kernel
#print axioms block_00440
theorem block_00441 : blockCheck caseLookup 28224 Case1578.rowBlock00441=true := by decide +kernel
#print axioms block_00441
theorem block_00442 : blockCheck caseLookup 28288 Case1578.rowBlock00442=true := by decide +kernel
#print axioms block_00442
theorem block_00443 : blockCheck caseLookup 28352 Case1578.rowBlock00443=true := by decide +kernel
#print axioms block_00443
theorem block_00444 : blockCheck caseLookup 28416 Case1578.rowBlock00444=true := by decide +kernel
#print axioms block_00444
theorem block_00445 : blockCheck caseLookup 28480 Case1578.rowBlock00445=true := by decide +kernel
#print axioms block_00445
theorem block_00446 : blockCheck caseLookup 28544 Case1578.rowBlock00446=true := by decide +kernel
#print axioms block_00446
theorem block_00447 : blockCheck caseLookup 28608 Case1578.rowBlock00447=true := by decide +kernel
#print axioms block_00447
theorem block_00448 : blockCheck caseLookup 28672 Case1578.rowBlock00448=true := by decide +kernel
#print axioms block_00448
theorem block_00449 : blockCheck caseLookup 28736 Case1578.rowBlock00449=true := by decide +kernel
#print axioms block_00449
theorem block_00450 : blockCheck caseLookup 28800 Case1578.rowBlock00450=true := by decide +kernel
#print axioms block_00450
theorem block_00451 : blockCheck caseLookup 28864 Case1578.rowBlock00451=true := by decide +kernel
#print axioms block_00451
theorem block_00452 : blockCheck caseLookup 28928 Case1578.rowBlock00452=true := by decide +kernel
#print axioms block_00452
theorem block_00453 : blockCheck caseLookup 28992 Case1578.rowBlock00453=true := by decide +kernel
#print axioms block_00453
theorem block_00454 : blockCheck caseLookup 29056 Case1578.rowBlock00454=true := by decide +kernel
#print axioms block_00454
theorem block_00455 : blockCheck caseLookup 29120 Case1578.rowBlock00455=true := by decide +kernel
#print axioms block_00455
theorem block_00456 : blockCheck caseLookup 29184 Case1578.rowBlock00456=true := by decide +kernel
#print axioms block_00456
theorem block_00457 : blockCheck caseLookup 29248 Case1578.rowBlock00457=true := by decide +kernel
#print axioms block_00457
theorem block_00458 : blockCheck caseLookup 29312 Case1578.rowBlock00458=true := by decide +kernel
#print axioms block_00458
theorem block_00459 : blockCheck caseLookup 29376 Case1578.rowBlock00459=true := by decide +kernel
#print axioms block_00459
theorem block_00460 : blockCheck caseLookup 29440 Case1578.rowBlock00460=true := by decide +kernel
#print axioms block_00460
theorem block_00461 : blockCheck caseLookup 29504 Case1578.rowBlock00461=true := by decide +kernel
#print axioms block_00461
theorem block_00462 : blockCheck caseLookup 29568 Case1578.rowBlock00462=true := by decide +kernel
#print axioms block_00462
theorem block_00463 : blockCheck caseLookup 29632 Case1578.rowBlock00463=true := by decide +kernel
#print axioms block_00463
theorem block_00464 : blockCheck caseLookup 29696 Case1578.rowBlock00464=true := by decide +kernel
#print axioms block_00464
theorem block_00465 : blockCheck caseLookup 29760 Case1578.rowBlock00465=true := by decide +kernel
#print axioms block_00465
theorem block_00466 : blockCheck caseLookup 29824 Case1578.rowBlock00466=true := by decide +kernel
#print axioms block_00466
theorem block_00467 : blockCheck caseLookup 29888 Case1578.rowBlock00467=true := by decide +kernel
#print axioms block_00467
theorem block_00468 : blockCheck caseLookup 29952 Case1578.rowBlock00468=true := by decide +kernel
#print axioms block_00468
theorem block_00469 : blockCheck caseLookup 30016 Case1578.rowBlock00469=true := by decide +kernel
#print axioms block_00469
theorem block_00470 : blockCheck caseLookup 30080 Case1578.rowBlock00470=true := by decide +kernel
#print axioms block_00470
theorem block_00471 : blockCheck caseLookup 30144 Case1578.rowBlock00471=true := by decide +kernel
#print axioms block_00471
theorem block_00472 : blockCheck caseLookup 30208 Case1578.rowBlock00472=true := by decide +kernel
#print axioms block_00472
theorem block_00473 : blockCheck caseLookup 30272 Case1578.rowBlock00473=true := by decide +kernel
#print axioms block_00473
theorem block_00474 : blockCheck caseLookup 30336 Case1578.rowBlock00474=true := by decide +kernel
#print axioms block_00474
theorem block_00475 : blockCheck caseLookup 30400 Case1578.rowBlock00475=true := by decide +kernel
#print axioms block_00475
theorem block_00476 : blockCheck caseLookup 30464 Case1578.rowBlock00476=true := by decide +kernel
#print axioms block_00476
theorem block_00477 : blockCheck caseLookup 30528 Case1578.rowBlock00477=true := by decide +kernel
#print axioms block_00477
theorem block_00478 : blockCheck caseLookup 30592 Case1578.rowBlock00478=true := by decide +kernel
#print axioms block_00478
theorem block_00479 : blockCheck caseLookup 30656 Case1578.rowBlock00479=true := by decide +kernel
#print axioms block_00479
theorem block_00480 : blockCheck caseLookup 30720 Case1578.rowBlock00480=true := by decide +kernel
#print axioms block_00480
theorem block_00481 : blockCheck caseLookup 30784 Case1578.rowBlock00481=true := by decide +kernel
#print axioms block_00481
theorem block_00482 : blockCheck caseLookup 30848 Case1578.rowBlock00482=true := by decide +kernel
#print axioms block_00482
theorem block_00483 : blockCheck caseLookup 30912 Case1578.rowBlock00483=true := by decide +kernel
#print axioms block_00483
theorem block_00484 : blockCheck caseLookup 30976 Case1578.rowBlock00484=true := by decide +kernel
#print axioms block_00484
theorem block_00485 : blockCheck caseLookup 31040 Case1578.rowBlock00485=true := by decide +kernel
#print axioms block_00485
theorem block_00486 : blockCheck caseLookup 31104 Case1578.rowBlock00486=true := by decide +kernel
#print axioms block_00486
theorem block_00487 : blockCheck caseLookup 31168 Case1578.rowBlock00487=true := by decide +kernel
#print axioms block_00487
theorem block_00488 : blockCheck caseLookup 31232 Case1578.rowBlock00488=true := by decide +kernel
#print axioms block_00488
theorem block_00489 : blockCheck caseLookup 31296 Case1578.rowBlock00489=true := by decide +kernel
#print axioms block_00489
theorem block_00490 : blockCheck caseLookup 31360 Case1578.rowBlock00490=true := by decide +kernel
#print axioms block_00490
theorem block_00491 : blockCheck caseLookup 31424 Case1578.rowBlock00491=true := by decide +kernel
#print axioms block_00491
theorem block_00492 : blockCheck caseLookup 31488 Case1578.rowBlock00492=true := by decide +kernel
#print axioms block_00492
theorem block_00493 : blockCheck caseLookup 31552 Case1578.rowBlock00493=true := by decide +kernel
#print axioms block_00493
theorem block_00494 : blockCheck caseLookup 31616 Case1578.rowBlock00494=true := by decide +kernel
#print axioms block_00494
theorem block_00495 : blockCheck caseLookup 31680 Case1578.rowBlock00495=true := by decide +kernel
#print axioms block_00495
theorem block_00496 : blockCheck caseLookup 31744 Case1578.rowBlock00496=true := by decide +kernel
#print axioms block_00496
theorem block_00497 : blockCheck caseLookup 31808 Case1578.rowBlock00497=true := by decide +kernel
#print axioms block_00497
theorem block_00498 : blockCheck caseLookup 31872 Case1578.rowBlock00498=true := by decide +kernel
#print axioms block_00498
theorem block_00499 : blockCheck caseLookup 31936 Case1578.rowBlock00499=true := by decide +kernel
#print axioms block_00499
theorem block_00500 : blockCheck caseLookup 32000 Case1578.rowBlock00500=true := by decide +kernel
#print axioms block_00500
theorem block_00501 : blockCheck caseLookup 32064 Case1578.rowBlock00501=true := by decide +kernel
#print axioms block_00501
theorem block_00502 : blockCheck caseLookup 32128 Case1578.rowBlock00502=true := by decide +kernel
#print axioms block_00502
theorem block_00503 : blockCheck caseLookup 32192 Case1578.rowBlock00503=true := by decide +kernel
#print axioms block_00503
theorem block_00504 : blockCheck caseLookup 32256 Case1578.rowBlock00504=true := by decide +kernel
#print axioms block_00504
theorem block_00505 : blockCheck caseLookup 32320 Case1578.rowBlock00505=true := by decide +kernel
#print axioms block_00505
theorem block_00506 : blockCheck caseLookup 32384 Case1578.rowBlock00506=true := by decide +kernel
#print axioms block_00506
theorem block_00507 : blockCheck caseLookup 32448 Case1578.rowBlock00507=true := by decide +kernel
#print axioms block_00507
theorem block_00508 : blockCheck caseLookup 32512 Case1578.rowBlock00508=true := by decide +kernel
#print axioms block_00508
theorem block_00509 : blockCheck caseLookup 32576 Case1578.rowBlock00509=true := by decide +kernel
#print axioms block_00509
theorem block_00510 : blockCheck caseLookup 32640 Case1578.rowBlock00510=true := by decide +kernel
#print axioms block_00510
theorem block_00511 : blockCheck caseLookup 32704 Case1578.rowBlock00511=true := by decide +kernel
#print axioms block_00511
theorem block_00512 : blockCheck caseLookup 32768 Case1578.rowBlock00512=true := by decide +kernel
#print axioms block_00512
theorem block_00513 : blockCheck caseLookup 32832 Case1578.rowBlock00513=true := by decide +kernel
#print axioms block_00513
theorem block_00514 : blockCheck caseLookup 32896 Case1578.rowBlock00514=true := by decide +kernel
#print axioms block_00514
theorem block_00515 : blockCheck caseLookup 32960 Case1578.rowBlock00515=true := by decide +kernel
#print axioms block_00515
theorem block_00516 : blockCheck caseLookup 33024 Case1578.rowBlock00516=true := by decide +kernel
#print axioms block_00516
theorem block_00517 : blockCheck caseLookup 33088 Case1578.rowBlock00517=true := by decide +kernel
#print axioms block_00517
theorem block_00518 : blockCheck caseLookup 33152 Case1578.rowBlock00518=true := by decide +kernel
#print axioms block_00518
theorem block_00519 : blockCheck caseLookup 33216 Case1578.rowBlock00519=true := by decide +kernel
#print axioms block_00519
theorem block_00520 : blockCheck caseLookup 33280 Case1578.rowBlock00520=true := by decide +kernel
#print axioms block_00520
theorem block_00521 : blockCheck caseLookup 33344 Case1578.rowBlock00521=true := by decide +kernel
#print axioms block_00521
theorem block_00522 : blockCheck caseLookup 33408 Case1578.rowBlock00522=true := by decide +kernel
#print axioms block_00522
theorem block_00523 : blockCheck caseLookup 33472 Case1578.rowBlock00523=true := by decide +kernel
#print axioms block_00523
theorem block_00524 : blockCheck caseLookup 33536 Case1578.rowBlock00524=true := by decide +kernel
#print axioms block_00524
theorem block_00525 : blockCheck caseLookup 33600 Case1578.rowBlock00525=true := by decide +kernel
#print axioms block_00525
theorem block_00526 : blockCheck caseLookup 33664 Case1578.rowBlock00526=true := by decide +kernel
#print axioms block_00526
theorem block_00527 : blockCheck caseLookup 33728 Case1578.rowBlock00527=true := by decide +kernel
#print axioms block_00527
theorem block_00528 : blockCheck caseLookup 33792 Case1578.rowBlock00528=true := by decide +kernel
#print axioms block_00528
theorem block_00529 : blockCheck caseLookup 33856 Case1578.rowBlock00529=true := by decide +kernel
#print axioms block_00529
theorem block_00530 : blockCheck caseLookup 33920 Case1578.rowBlock00530=true := by decide +kernel
#print axioms block_00530
theorem block_00531 : blockCheck caseLookup 33984 Case1578.rowBlock00531=true := by decide +kernel
#print axioms block_00531
theorem block_00532 : blockCheck caseLookup 34048 Case1578.rowBlock00532=true := by decide +kernel
#print axioms block_00532
theorem block_00533 : blockCheck caseLookup 34112 Case1578.rowBlock00533=true := by decide +kernel
#print axioms block_00533
theorem block_00534 : blockCheck caseLookup 34176 Case1578.rowBlock00534=true := by decide +kernel
#print axioms block_00534
theorem block_00535 : blockCheck caseLookup 34240 Case1578.rowBlock00535=true := by decide +kernel
#print axioms block_00535
theorem block_00536 : blockCheck caseLookup 34304 Case1578.rowBlock00536=true := by decide +kernel
#print axioms block_00536
theorem block_00537 : blockCheck caseLookup 34368 Case1578.rowBlock00537=true := by decide +kernel
#print axioms block_00537
theorem block_00538 : blockCheck caseLookup 34432 Case1578.rowBlock00538=true := by decide +kernel
#print axioms block_00538
theorem block_00539 : blockCheck caseLookup 34496 Case1578.rowBlock00539=true := by decide +kernel
#print axioms block_00539
theorem block_00540 : blockCheck caseLookup 34560 Case1578.rowBlock00540=true := by decide +kernel
#print axioms block_00540
theorem block_00541 : blockCheck caseLookup 34624 Case1578.rowBlock00541=true := by decide +kernel
#print axioms block_00541
theorem block_00542 : blockCheck caseLookup 34688 Case1578.rowBlock00542=true := by decide +kernel
#print axioms block_00542
theorem block_00543 : blockCheck caseLookup 34752 Case1578.rowBlock00543=true := by decide +kernel
#print axioms block_00543
theorem block_00544 : blockCheck caseLookup 34816 Case1578.rowBlock00544=true := by decide +kernel
#print axioms block_00544
theorem block_00545 : blockCheck caseLookup 34880 Case1578.rowBlock00545=true := by decide +kernel
#print axioms block_00545
theorem block_00546 : blockCheck caseLookup 34944 Case1578.rowBlock00546=true := by decide +kernel
#print axioms block_00546
theorem block_00547 : blockCheck caseLookup 35008 Case1578.rowBlock00547=true := by decide +kernel
#print axioms block_00547
theorem block_00548 : blockCheck caseLookup 35072 Case1578.rowBlock00548=true := by decide +kernel
#print axioms block_00548
theorem block_00549 : blockCheck caseLookup 35136 Case1578.rowBlock00549=true := by decide +kernel
#print axioms block_00549
theorem block_00550 : blockCheck caseLookup 35200 Case1578.rowBlock00550=true := by decide +kernel
#print axioms block_00550
theorem block_00551 : blockCheck caseLookup 35264 Case1578.rowBlock00551=true := by decide +kernel
#print axioms block_00551
theorem block_00552 : blockCheck caseLookup 35328 Case1578.rowBlock00552=true := by decide +kernel
#print axioms block_00552
theorem block_00553 : blockCheck caseLookup 35392 Case1578.rowBlock00553=true := by decide +kernel
#print axioms block_00553
theorem block_00554 : blockCheck caseLookup 35456 Case1578.rowBlock00554=true := by decide +kernel
#print axioms block_00554
theorem block_00555 : blockCheck caseLookup 35520 Case1578.rowBlock00555=true := by decide +kernel
#print axioms block_00555
theorem block_00556 : blockCheck caseLookup 35584 Case1578.rowBlock00556=true := by decide +kernel
#print axioms block_00556
theorem block_00557 : blockCheck caseLookup 35648 Case1578.rowBlock00557=true := by decide +kernel
#print axioms block_00557
theorem block_00558 : blockCheck caseLookup 35712 Case1578.rowBlock00558=true := by decide +kernel
#print axioms block_00558
theorem block_00559 : blockCheck caseLookup 35776 Case1578.rowBlock00559=true := by decide +kernel
#print axioms block_00559
theorem block_00560 : blockCheck caseLookup 35840 Case1578.rowBlock00560=true := by decide +kernel
#print axioms block_00560
theorem block_00561 : blockCheck caseLookup 35904 Case1578.rowBlock00561=true := by decide +kernel
#print axioms block_00561
theorem block_00562 : blockCheck caseLookup 35968 Case1578.rowBlock00562=true := by decide +kernel
#print axioms block_00562
theorem block_00563 : blockCheck caseLookup 36032 Case1578.rowBlock00563=true := by decide +kernel
#print axioms block_00563
theorem block_00564 : blockCheck caseLookup 36096 Case1578.rowBlock00564=true := by decide +kernel
#print axioms block_00564
theorem block_00565 : blockCheck caseLookup 36160 Case1578.rowBlock00565=true := by decide +kernel
#print axioms block_00565
theorem block_00566 : blockCheck caseLookup 36224 Case1578.rowBlock00566=true := by decide +kernel
#print axioms block_00566
theorem block_00567 : blockCheck caseLookup 36288 Case1578.rowBlock00567=true := by decide +kernel
#print axioms block_00567
theorem block_00568 : blockCheck caseLookup 36352 Case1578.rowBlock00568=true := by decide +kernel
#print axioms block_00568
theorem block_00569 : blockCheck caseLookup 36416 Case1578.rowBlock00569=true := by decide +kernel
#print axioms block_00569
theorem block_00570 : blockCheck caseLookup 36480 Case1578.rowBlock00570=true := by decide +kernel
#print axioms block_00570
theorem block_00571 : blockCheck caseLookup 36544 Case1578.rowBlock00571=true := by decide +kernel
#print axioms block_00571
theorem block_00572 : blockCheck caseLookup 36608 Case1578.rowBlock00572=true := by decide +kernel
#print axioms block_00572
theorem block_00573 : blockCheck caseLookup 36672 Case1578.rowBlock00573=true := by decide +kernel
#print axioms block_00573
theorem block_00574 : blockCheck caseLookup 36736 Case1578.rowBlock00574=true := by decide +kernel
#print axioms block_00574
theorem block_00575 : blockCheck caseLookup 36800 Case1578.rowBlock00575=true := by decide +kernel
#print axioms block_00575
theorem block_00576 : blockCheck caseLookup 36864 Case1578.rowBlock00576=true := by decide +kernel
#print axioms block_00576
theorem block_00577 : blockCheck caseLookup 36928 Case1578.rowBlock00577=true := by decide +kernel
#print axioms block_00577
theorem block_00578 : blockCheck caseLookup 36992 Case1578.rowBlock00578=true := by decide +kernel
#print axioms block_00578
theorem block_00579 : blockCheck caseLookup 37056 Case1578.rowBlock00579=true := by decide +kernel
#print axioms block_00579
theorem block_00580 : blockCheck caseLookup 37120 Case1578.rowBlock00580=true := by decide +kernel
#print axioms block_00580
theorem block_00581 : blockCheck caseLookup 37184 Case1578.rowBlock00581=true := by decide +kernel
#print axioms block_00581
theorem block_00582 : blockCheck caseLookup 37248 Case1578.rowBlock00582=true := by decide +kernel
#print axioms block_00582
theorem block_00583 : blockCheck caseLookup 37312 Case1578.rowBlock00583=true := by decide +kernel
#print axioms block_00583
theorem block_00584 : blockCheck caseLookup 37376 Case1578.rowBlock00584=true := by decide +kernel
#print axioms block_00584
theorem block_00585 : blockCheck caseLookup 37440 Case1578.rowBlock00585=true := by decide +kernel
#print axioms block_00585
theorem block_00586 : blockCheck caseLookup 37504 Case1578.rowBlock00586=true := by decide +kernel
#print axioms block_00586
theorem block_00587 : blockCheck caseLookup 37568 Case1578.rowBlock00587=true := by decide +kernel
#print axioms block_00587
theorem block_00588 : blockCheck caseLookup 37632 Case1578.rowBlock00588=true := by decide +kernel
#print axioms block_00588
theorem block_00589 : blockCheck caseLookup 37696 Case1578.rowBlock00589=true := by decide +kernel
#print axioms block_00589
theorem block_00590 : blockCheck caseLookup 37760 Case1578.rowBlock00590=true := by decide +kernel
#print axioms block_00590
theorem block_00591 : blockCheck caseLookup 37824 Case1578.rowBlock00591=true := by decide +kernel
#print axioms block_00591
theorem block_00592 : blockCheck caseLookup 37888 Case1578.rowBlock00592=true := by decide +kernel
#print axioms block_00592
theorem block_00593 : blockCheck caseLookup 37952 Case1578.rowBlock00593=true := by decide +kernel
#print axioms block_00593
theorem block_00594 : blockCheck caseLookup 38016 Case1578.rowBlock00594=true := by decide +kernel
#print axioms block_00594
theorem block_00595 : blockCheck caseLookup 38080 Case1578.rowBlock00595=true := by decide +kernel
#print axioms block_00595
theorem block_00596 : blockCheck caseLookup 38144 Case1578.rowBlock00596=true := by decide +kernel
#print axioms block_00596
theorem block_00597 : blockCheck caseLookup 38208 Case1578.rowBlock00597=true := by decide +kernel
#print axioms block_00597
theorem block_00598 : blockCheck caseLookup 38272 Case1578.rowBlock00598=true := by decide +kernel
#print axioms block_00598
theorem block_00599 : blockCheck caseLookup 38336 Case1578.rowBlock00599=true := by decide +kernel
#print axioms block_00599
theorem block_00600 : blockCheck caseLookup 38400 Case1578.rowBlock00600=true := by decide +kernel
#print axioms block_00600
theorem block_00601 : blockCheck caseLookup 38464 Case1578.rowBlock00601=true := by decide +kernel
#print axioms block_00601
theorem block_00602 : blockCheck caseLookup 38528 Case1578.rowBlock00602=true := by decide +kernel
#print axioms block_00602
theorem block_00603 : blockCheck caseLookup 38592 Case1578.rowBlock00603=true := by decide +kernel
#print axioms block_00603
theorem block_00604 : blockCheck caseLookup 38656 Case1578.rowBlock00604=true := by decide +kernel
#print axioms block_00604
theorem block_00605 : blockCheck caseLookup 38720 Case1578.rowBlock00605=true := by decide +kernel
#print axioms block_00605
theorem block_00606 : blockCheck caseLookup 38784 Case1578.rowBlock00606=true := by decide +kernel
#print axioms block_00606
theorem block_00607 : blockCheck caseLookup 38848 Case1578.rowBlock00607=true := by decide +kernel
#print axioms block_00607
theorem block_00608 : blockCheck caseLookup 38912 Case1578.rowBlock00608=true := by decide +kernel
#print axioms block_00608
theorem block_00609 : blockCheck caseLookup 38976 Case1578.rowBlock00609=true := by decide +kernel
#print axioms block_00609
theorem block_00610 : blockCheck caseLookup 39040 Case1578.rowBlock00610=true := by decide +kernel
#print axioms block_00610
theorem block_00611 : blockCheck caseLookup 39104 Case1578.rowBlock00611=true := by decide +kernel
#print axioms block_00611
theorem block_00612 : blockCheck caseLookup 39168 Case1578.rowBlock00612=true := by decide +kernel
#print axioms block_00612
theorem block_00613 : blockCheck caseLookup 39232 Case1578.rowBlock00613=true := by decide +kernel
#print axioms block_00613
theorem block_00614 : blockCheck caseLookup 39296 Case1578.rowBlock00614=true := by decide +kernel
#print axioms block_00614
theorem block_00615 : blockCheck caseLookup 39360 Case1578.rowBlock00615=true := by decide +kernel
#print axioms block_00615
theorem block_00616 : blockCheck caseLookup 39424 Case1578.rowBlock00616=true := by decide +kernel
#print axioms block_00616
theorem block_00617 : blockCheck caseLookup 39488 Case1578.rowBlock00617=true := by decide +kernel
#print axioms block_00617
theorem block_00618 : blockCheck caseLookup 39552 Case1578.rowBlock00618=true := by decide +kernel
#print axioms block_00618
theorem block_00619 : blockCheck caseLookup 39616 Case1578.rowBlock00619=true := by decide +kernel
#print axioms block_00619
theorem block_00620 : blockCheck caseLookup 39680 Case1578.rowBlock00620=true := by decide +kernel
#print axioms block_00620
theorem block_00621 : blockCheck caseLookup 39744 Case1578.rowBlock00621=true := by decide +kernel
#print axioms block_00621
theorem block_00622 : blockCheck caseLookup 39808 Case1578.rowBlock00622=true := by decide +kernel
#print axioms block_00622
theorem block_00623 : blockCheck caseLookup 39872 Case1578.rowBlock00623=true := by decide +kernel
#print axioms block_00623
theorem block_00624 : blockCheck caseLookup 39936 Case1578.rowBlock00624=true := by decide +kernel
#print axioms block_00624
theorem block_00625 : blockCheck caseLookup 40000 Case1578.rowBlock00625=true := by decide +kernel
#print axioms block_00625
theorem block_00626 : blockCheck caseLookup 40064 Case1578.rowBlock00626=true := by decide +kernel
#print axioms block_00626
theorem block_00627 : blockCheck caseLookup 40128 Case1578.rowBlock00627=true := by decide +kernel
#print axioms block_00627
theorem block_00628 : blockCheck caseLookup 40192 Case1578.rowBlock00628=true := by decide +kernel
#print axioms block_00628
theorem block_00629 : blockCheck caseLookup 40256 Case1578.rowBlock00629=true := by decide +kernel
#print axioms block_00629
theorem block_00630 : blockCheck caseLookup 40320 Case1578.rowBlock00630=true := by decide +kernel
#print axioms block_00630
theorem block_00631 : blockCheck caseLookup 40384 Case1578.rowBlock00631=true := by decide +kernel
#print axioms block_00631
theorem block_00632 : blockCheck caseLookup 40448 Case1578.rowBlock00632=true := by decide +kernel
#print axioms block_00632
theorem block_00633 : blockCheck caseLookup 40512 Case1578.rowBlock00633=true := by decide +kernel
#print axioms block_00633
theorem block_00634 : blockCheck caseLookup 40576 Case1578.rowBlock00634=true := by decide +kernel
#print axioms block_00634
theorem block_00635 : blockCheck caseLookup 40640 Case1578.rowBlock00635=true := by decide +kernel
#print axioms block_00635
theorem block_00636 : blockCheck caseLookup 40704 Case1578.rowBlock00636=true := by decide +kernel
#print axioms block_00636
theorem block_00637 : blockCheck caseLookup 40768 Case1578.rowBlock00637=true := by decide +kernel
#print axioms block_00637
theorem block_00638 : blockCheck caseLookup 40832 Case1578.rowBlock00638=true := by decide +kernel
#print axioms block_00638
theorem block_00639 : blockCheck caseLookup 40896 Case1578.rowBlock00639=true := by decide +kernel
#print axioms block_00639
theorem block_00640 : blockCheck caseLookup 40960 Case1578.rowBlock00640=true := by decide +kernel
#print axioms block_00640
theorem block_00641 : blockCheck caseLookup 41024 Case1578.rowBlock00641=true := by decide +kernel
#print axioms block_00641
theorem block_00642 : blockCheck caseLookup 41088 Case1578.rowBlock00642=true := by decide +kernel
#print axioms block_00642
theorem block_00643 : blockCheck caseLookup 41152 Case1578.rowBlock00643=true := by decide +kernel
#print axioms block_00643
theorem block_00644 : blockCheck caseLookup 41216 Case1578.rowBlock00644=true := by decide +kernel
#print axioms block_00644
theorem block_00645 : blockCheck caseLookup 41280 Case1578.rowBlock00645=true := by decide +kernel
#print axioms block_00645
theorem block_00646 : blockCheck caseLookup 41344 Case1578.rowBlock00646=true := by decide +kernel
#print axioms block_00646
theorem block_00647 : blockCheck caseLookup 41408 Case1578.rowBlock00647=true := by decide +kernel
#print axioms block_00647
theorem block_00648 : blockCheck caseLookup 41472 Case1578.rowBlock00648=true := by decide +kernel
#print axioms block_00648
theorem block_00649 : blockCheck caseLookup 41536 Case1578.rowBlock00649=true := by decide +kernel
#print axioms block_00649
theorem block_00650 : blockCheck caseLookup 41600 Case1578.rowBlock00650=true := by decide +kernel
#print axioms block_00650
theorem block_00651 : blockCheck caseLookup 41664 Case1578.rowBlock00651=true := by decide +kernel
#print axioms block_00651
theorem block_00652 : blockCheck caseLookup 41728 Case1578.rowBlock00652=true := by decide +kernel
#print axioms block_00652
theorem block_00653 : blockCheck caseLookup 41792 Case1578.rowBlock00653=true := by decide +kernel
#print axioms block_00653
theorem block_00654 : blockCheck caseLookup 41856 Case1578.rowBlock00654=true := by decide +kernel
#print axioms block_00654
theorem block_00655 : blockCheck caseLookup 41920 Case1578.rowBlock00655=true := by decide +kernel
#print axioms block_00655
theorem block_00656 : blockCheck caseLookup 41984 Case1578.rowBlock00656=true := by decide +kernel
#print axioms block_00656
theorem block_00657 : blockCheck caseLookup 42048 Case1578.rowBlock00657=true := by decide +kernel
#print axioms block_00657
theorem block_00658 : blockCheck caseLookup 42112 Case1578.rowBlock00658=true := by decide +kernel
#print axioms block_00658
theorem block_00659 : blockCheck caseLookup 42176 Case1578.rowBlock00659=true := by decide +kernel
#print axioms block_00659
theorem block_00660 : blockCheck caseLookup 42240 Case1578.rowBlock00660=true := by decide +kernel
#print axioms block_00660
theorem block_00661 : blockCheck caseLookup 42304 Case1578.rowBlock00661=true := by decide +kernel
#print axioms block_00661
theorem block_00662 : blockCheck caseLookup 42368 Case1578.rowBlock00662=true := by decide +kernel
#print axioms block_00662
theorem block_00663 : blockCheck caseLookup 42432 Case1578.rowBlock00663=true := by decide +kernel
#print axioms block_00663
theorem block_00664 : blockCheck caseLookup 42496 Case1578.rowBlock00664=true := by decide +kernel
#print axioms block_00664
theorem block_00665 : blockCheck caseLookup 42560 Case1578.rowBlock00665=true := by decide +kernel
#print axioms block_00665
theorem block_00666 : blockCheck caseLookup 42624 Case1578.rowBlock00666=true := by decide +kernel
#print axioms block_00666
theorem block_00667 : blockCheck caseLookup 42688 Case1578.rowBlock00667=true := by decide +kernel
#print axioms block_00667
theorem block_00668 : blockCheck caseLookup 42752 Case1578.rowBlock00668=true := by decide +kernel
#print axioms block_00668
theorem block_00669 : blockCheck caseLookup 42816 Case1578.rowBlock00669=true := by decide +kernel
#print axioms block_00669
theorem block_00670 : blockCheck caseLookup 42880 Case1578.rowBlock00670=true := by decide +kernel
#print axioms block_00670
theorem block_00671 : blockCheck caseLookup 42944 Case1578.rowBlock00671=true := by decide +kernel
#print axioms block_00671
theorem block_00672 : blockCheck caseLookup 43008 Case1578.rowBlock00672=true := by decide +kernel
#print axioms block_00672
theorem block_00673 : blockCheck caseLookup 43072 Case1578.rowBlock00673=true := by decide +kernel
#print axioms block_00673
theorem block_00674 : blockCheck caseLookup 43136 Case1578.rowBlock00674=true := by decide +kernel
#print axioms block_00674
theorem block_00675 : blockCheck caseLookup 43200 Case1578.rowBlock00675=true := by decide +kernel
#print axioms block_00675
theorem block_00676 : blockCheck caseLookup 43264 Case1578.rowBlock00676=true := by decide +kernel
#print axioms block_00676
theorem block_00677 : blockCheck caseLookup 43328 Case1578.rowBlock00677=true := by decide +kernel
#print axioms block_00677
theorem block_00678 : blockCheck caseLookup 43392 Case1578.rowBlock00678=true := by decide +kernel
#print axioms block_00678
theorem block_00679 : blockCheck caseLookup 43456 Case1578.rowBlock00679=true := by decide +kernel
#print axioms block_00679
theorem block_00680 : blockCheck caseLookup 43520 Case1578.rowBlock00680=true := by decide +kernel
#print axioms block_00680
theorem block_00681 : blockCheck caseLookup 43584 Case1578.rowBlock00681=true := by decide +kernel
#print axioms block_00681
theorem block_00682 : blockCheck caseLookup 43648 Case1578.rowBlock00682=true := by decide +kernel
#print axioms block_00682
theorem block_00683 : blockCheck caseLookup 43712 Case1578.rowBlock00683=true := by decide +kernel
#print axioms block_00683
theorem block_00684 : blockCheck caseLookup 43776 Case1578.rowBlock00684=true := by decide +kernel
#print axioms block_00684
theorem block_00685 : blockCheck caseLookup 43840 Case1578.rowBlock00685=true := by decide +kernel
#print axioms block_00685
theorem block_00686 : blockCheck caseLookup 43904 Case1578.rowBlock00686=true := by decide +kernel
#print axioms block_00686
theorem block_00687 : blockCheck caseLookup 43968 Case1578.rowBlock00687=true := by decide +kernel
#print axioms block_00687
theorem block_00688 : blockCheck caseLookup 44032 Case1578.rowBlock00688=true := by decide +kernel
#print axioms block_00688
theorem block_00689 : blockCheck caseLookup 44096 Case1578.rowBlock00689=true := by decide +kernel
#print axioms block_00689
theorem block_00690 : blockCheck caseLookup 44160 Case1578.rowBlock00690=true := by decide +kernel
#print axioms block_00690
theorem block_00691 : blockCheck caseLookup 44224 Case1578.rowBlock00691=true := by decide +kernel
#print axioms block_00691
theorem block_00692 : blockCheck caseLookup 44288 Case1578.rowBlock00692=true := by decide +kernel
#print axioms block_00692
theorem block_00693 : blockCheck caseLookup 44352 Case1578.rowBlock00693=true := by decide +kernel
#print axioms block_00693
theorem block_00694 : blockCheck caseLookup 44416 Case1578.rowBlock00694=true := by decide +kernel
#print axioms block_00694
theorem block_00695 : blockCheck caseLookup 44480 Case1578.rowBlock00695=true := by decide +kernel
#print axioms block_00695
theorem block_00696 : blockCheck caseLookup 44544 Case1578.rowBlock00696=true := by decide +kernel
#print axioms block_00696
theorem block_00697 : blockCheck caseLookup 44608 Case1578.rowBlock00697=true := by decide +kernel
#print axioms block_00697
theorem block_00698 : blockCheck caseLookup 44672 Case1578.rowBlock00698=true := by decide +kernel
#print axioms block_00698
theorem block_00699 : blockCheck caseLookup 44736 Case1578.rowBlock00699=true := by decide +kernel
#print axioms block_00699
theorem block_00700 : blockCheck caseLookup 44800 Case1578.rowBlock00700=true := by decide +kernel
#print axioms block_00700
theorem block_00701 : blockCheck caseLookup 44864 Case1578.rowBlock00701=true := by decide +kernel
#print axioms block_00701
theorem block_00702 : blockCheck caseLookup 44928 Case1578.rowBlock00702=true := by decide +kernel
#print axioms block_00702
theorem block_00703 : blockCheck caseLookup 44992 Case1578.rowBlock00703=true := by decide +kernel
#print axioms block_00703
theorem block_00704 : blockCheck caseLookup 45056 Case1578.rowBlock00704=true := by decide +kernel
#print axioms block_00704
theorem block_00705 : blockCheck caseLookup 45120 Case1578.rowBlock00705=true := by decide +kernel
#print axioms block_00705
theorem block_00706 : blockCheck caseLookup 45184 Case1578.rowBlock00706=true := by decide +kernel
#print axioms block_00706
theorem block_00707 : blockCheck caseLookup 45248 Case1578.rowBlock00707=true := by decide +kernel
#print axioms block_00707
theorem block_00708 : blockCheck caseLookup 45312 Case1578.rowBlock00708=true := by decide +kernel
#print axioms block_00708
theorem block_00709 : blockCheck caseLookup 45376 Case1578.rowBlock00709=true := by decide +kernel
#print axioms block_00709
theorem block_00710 : blockCheck caseLookup 45440 Case1578.rowBlock00710=true := by decide +kernel
#print axioms block_00710
theorem block_00711 : blockCheck caseLookup 45504 Case1578.rowBlock00711=true := by decide +kernel
#print axioms block_00711
theorem block_00712 : blockCheck caseLookup 45568 Case1578.rowBlock00712=true := by decide +kernel
#print axioms block_00712
theorem block_00713 : blockCheck caseLookup 45632 Case1578.rowBlock00713=true := by decide +kernel
#print axioms block_00713
theorem block_00714 : blockCheck caseLookup 45696 Case1578.rowBlock00714=true := by decide +kernel
#print axioms block_00714
theorem block_00715 : blockCheck caseLookup 45760 Case1578.rowBlock00715=true := by decide +kernel
#print axioms block_00715
theorem block_00716 : blockCheck caseLookup 45824 Case1578.rowBlock00716=true := by decide +kernel
#print axioms block_00716
theorem block_00717 : blockCheck caseLookup 45888 Case1578.rowBlock00717=true := by decide +kernel
#print axioms block_00717
theorem block_00718 : blockCheck caseLookup 45952 Case1578.rowBlock00718=true := by decide +kernel
#print axioms block_00718
theorem block_00719 : blockCheck caseLookup 46016 Case1578.rowBlock00719=true := by decide +kernel
#print axioms block_00719
theorem block_00720 : blockCheck caseLookup 46080 Case1578.rowBlock00720=true := by decide +kernel
#print axioms block_00720
theorem block_00721 : blockCheck caseLookup 46144 Case1578.rowBlock00721=true := by decide +kernel
#print axioms block_00721
theorem block_00722 : blockCheck caseLookup 46208 Case1578.rowBlock00722=true := by decide +kernel
#print axioms block_00722
theorem block_00723 : blockCheck caseLookup 46272 Case1578.rowBlock00723=true := by decide +kernel
#print axioms block_00723
theorem block_00724 : blockCheck caseLookup 46336 Case1578.rowBlock00724=true := by decide +kernel
#print axioms block_00724
theorem block_00725 : blockCheck caseLookup 46400 Case1578.rowBlock00725=true := by decide +kernel
#print axioms block_00725
theorem block_00726 : blockCheck caseLookup 46464 Case1578.rowBlock00726=true := by decide +kernel
#print axioms block_00726
theorem block_00727 : blockCheck caseLookup 46528 Case1578.rowBlock00727=true := by decide +kernel
#print axioms block_00727
theorem block_00728 : blockCheck caseLookup 46592 Case1578.rowBlock00728=true := by decide +kernel
#print axioms block_00728
theorem block_00729 : blockCheck caseLookup 46656 Case1578.rowBlock00729=true := by decide +kernel
#print axioms block_00729
theorem block_00730 : blockCheck caseLookup 46720 Case1578.rowBlock00730=true := by decide +kernel
#print axioms block_00730
theorem block_00731 : blockCheck caseLookup 46784 Case1578.rowBlock00731=true := by decide +kernel
#print axioms block_00731
theorem block_00732 : blockCheck caseLookup 46848 Case1578.rowBlock00732=true := by decide +kernel
#print axioms block_00732
theorem block_00733 : blockCheck caseLookup 46912 Case1578.rowBlock00733=true := by decide +kernel
#print axioms block_00733
theorem block_00734 : blockCheck caseLookup 46976 Case1578.rowBlock00734=true := by decide +kernel
#print axioms block_00734
theorem block_00735 : blockCheck caseLookup 47040 Case1578.rowBlock00735=true := by decide +kernel
#print axioms block_00735
theorem block_00736 : blockCheck caseLookup 47104 Case1578.rowBlock00736=true := by decide +kernel
#print axioms block_00736
theorem block_00737 : blockCheck caseLookup 47168 Case1578.rowBlock00737=true := by decide +kernel
#print axioms block_00737
theorem block_00738 : blockCheck caseLookup 47232 Case1578.rowBlock00738=true := by decide +kernel
#print axioms block_00738
theorem block_00739 : blockCheck caseLookup 47296 Case1578.rowBlock00739=true := by decide +kernel
#print axioms block_00739
theorem block_00740 : blockCheck caseLookup 47360 Case1578.rowBlock00740=true := by decide +kernel
#print axioms block_00740
theorem block_00741 : blockCheck caseLookup 47424 Case1578.rowBlock00741=true := by decide +kernel
#print axioms block_00741
theorem block_00742 : blockCheck caseLookup 47488 Case1578.rowBlock00742=true := by decide +kernel
#print axioms block_00742
theorem block_00743 : blockCheck caseLookup 47552 Case1578.rowBlock00743=true := by decide +kernel
#print axioms block_00743
theorem block_00744 : blockCheck caseLookup 47616 Case1578.rowBlock00744=true := by decide +kernel
#print axioms block_00744
theorem block_00745 : blockCheck caseLookup 47680 Case1578.rowBlock00745=true := by decide +kernel
#print axioms block_00745
theorem block_00746 : blockCheck caseLookup 47744 Case1578.rowBlock00746=true := by decide +kernel
#print axioms block_00746
theorem block_00747 : blockCheck caseLookup 47808 Case1578.rowBlock00747=true := by decide +kernel
#print axioms block_00747
theorem block_00748 : blockCheck caseLookup 47872 Case1578.rowBlock00748=true := by decide +kernel
#print axioms block_00748
theorem block_00749 : blockCheck caseLookup 47936 Case1578.rowBlock00749=true := by decide +kernel
#print axioms block_00749
theorem block_00750 : blockCheck caseLookup 48000 Case1578.rowBlock00750=true := by decide +kernel
#print axioms block_00750
theorem block_00751 : blockCheck caseLookup 48064 Case1578.rowBlock00751=true := by decide +kernel
#print axioms block_00751
theorem block_00752 : blockCheck caseLookup 48128 Case1578.rowBlock00752=true := by decide +kernel
#print axioms block_00752
theorem block_00753 : blockCheck caseLookup 48192 Case1578.rowBlock00753=true := by decide +kernel
#print axioms block_00753
theorem block_00754 : blockCheck caseLookup 48256 Case1578.rowBlock00754=true := by decide +kernel
#print axioms block_00754
theorem block_00755 : blockCheck caseLookup 48320 Case1578.rowBlock00755=true := by decide +kernel
#print axioms block_00755
theorem block_00756 : blockCheck caseLookup 48384 Case1578.rowBlock00756=true := by decide +kernel
#print axioms block_00756
theorem block_00757 : blockCheck caseLookup 48448 Case1578.rowBlock00757=true := by decide +kernel
#print axioms block_00757
theorem block_00758 : blockCheck caseLookup 48512 Case1578.rowBlock00758=true := by decide +kernel
#print axioms block_00758
theorem block_00759 : blockCheck caseLookup 48576 Case1578.rowBlock00759=true := by decide +kernel
#print axioms block_00759
theorem block_00760 : blockCheck caseLookup 48640 Case1578.rowBlock00760=true := by decide +kernel
#print axioms block_00760
theorem block_00761 : blockCheck caseLookup 48704 Case1578.rowBlock00761=true := by decide +kernel
#print axioms block_00761
theorem block_00762 : blockCheck caseLookup 48768 Case1578.rowBlock00762=true := by decide +kernel
#print axioms block_00762
theorem block_00763 : blockCheck caseLookup 48832 Case1578.rowBlock00763=true := by decide +kernel
#print axioms block_00763
theorem block_00764 : blockCheck caseLookup 48896 Case1578.rowBlock00764=true := by decide +kernel
#print axioms block_00764
theorem block_00765 : blockCheck caseLookup 48960 Case1578.rowBlock00765=true := by decide +kernel
#print axioms block_00765
theorem block_00766 : blockCheck caseLookup 49024 Case1578.rowBlock00766=true := by decide +kernel
#print axioms block_00766
theorem block_00767 : blockCheck caseLookup 49088 Case1578.rowBlock00767=true := by decide +kernel
#print axioms block_00767
theorem block_00768 : blockCheck caseLookup 49152 Case1578.rowBlock00768=true := by decide +kernel
#print axioms block_00768
theorem block_00769 : blockCheck caseLookup 49216 Case1578.rowBlock00769=true := by decide +kernel
#print axioms block_00769
theorem block_00770 : blockCheck caseLookup 49280 Case1578.rowBlock00770=true := by decide +kernel
#print axioms block_00770
theorem block_00771 : blockCheck caseLookup 49344 Case1578.rowBlock00771=true := by decide +kernel
#print axioms block_00771
theorem block_00772 : blockCheck caseLookup 49408 Case1578.rowBlock00772=true := by decide +kernel
#print axioms block_00772
theorem block_00773 : blockCheck caseLookup 49472 Case1578.rowBlock00773=true := by decide +kernel
#print axioms block_00773
theorem block_00774 : blockCheck caseLookup 49536 Case1578.rowBlock00774=true := by decide +kernel
#print axioms block_00774
theorem block_00775 : blockCheck caseLookup 49600 Case1578.rowBlock00775=true := by decide +kernel
#print axioms block_00775
theorem block_00776 : blockCheck caseLookup 49664 Case1578.rowBlock00776=true := by decide +kernel
#print axioms block_00776
theorem block_00777 : blockCheck caseLookup 49728 Case1578.rowBlock00777=true := by decide +kernel
#print axioms block_00777
theorem block_00778 : blockCheck caseLookup 49792 Case1578.rowBlock00778=true := by decide +kernel
#print axioms block_00778
theorem block_00779 : blockCheck caseLookup 49856 Case1578.rowBlock00779=true := by decide +kernel
#print axioms block_00779
theorem block_00780 : blockCheck caseLookup 49920 Case1578.rowBlock00780=true := by decide +kernel
#print axioms block_00780
theorem block_00781 : blockCheck caseLookup 49984 Case1578.rowBlock00781=true := by decide +kernel
#print axioms block_00781
theorem block_00782 : blockCheck caseLookup 50048 Case1578.rowBlock00782=true := by decide +kernel
#print axioms block_00782
theorem block_00783 : blockCheck caseLookup 50112 Case1578.rowBlock00783=true := by decide +kernel
#print axioms block_00783
theorem block_00784 : blockCheck caseLookup 50176 Case1578.rowBlock00784=true := by decide +kernel
#print axioms block_00784
theorem block_00785 : blockCheck caseLookup 50240 Case1578.rowBlock00785=true := by decide +kernel
#print axioms block_00785
theorem block_00786 : blockCheck caseLookup 50304 Case1578.rowBlock00786=true := by decide +kernel
#print axioms block_00786
theorem block_00787 : blockCheck caseLookup 50368 Case1578.rowBlock00787=true := by decide +kernel
#print axioms block_00787
theorem block_00788 : blockCheck caseLookup 50432 Case1578.rowBlock00788=true := by decide +kernel
#print axioms block_00788
theorem block_00789 : blockCheck caseLookup 50496 Case1578.rowBlock00789=true := by decide +kernel
#print axioms block_00789
theorem block_00790 : blockCheck caseLookup 50560 Case1578.rowBlock00790=true := by decide +kernel
#print axioms block_00790
theorem block_00791 : blockCheck caseLookup 50624 Case1578.rowBlock00791=true := by decide +kernel
#print axioms block_00791
theorem block_00792 : blockCheck caseLookup 50688 Case1578.rowBlock00792=true := by decide +kernel
#print axioms block_00792
theorem block_00793 : blockCheck caseLookup 50752 Case1578.rowBlock00793=true := by decide +kernel
#print axioms block_00793
theorem block_00794 : blockCheck caseLookup 50816 Case1578.rowBlock00794=true := by decide +kernel
#print axioms block_00794
theorem block_00795 : blockCheck caseLookup 50880 Case1578.rowBlock00795=true := by decide +kernel
#print axioms block_00795
theorem block_00796 : blockCheck caseLookup 50944 Case1578.rowBlock00796=true := by decide +kernel
#print axioms block_00796
theorem block_00797 : blockCheck caseLookup 51008 Case1578.rowBlock00797=true := by decide +kernel
#print axioms block_00797
theorem block_00798 : blockCheck caseLookup 51072 Case1578.rowBlock00798=true := by decide +kernel
#print axioms block_00798
theorem block_00799 : blockCheck caseLookup 51136 Case1578.rowBlock00799=true := by decide +kernel
#print axioms block_00799
theorem block_00800 : blockCheck caseLookup 51200 Case1578.rowBlock00800=true := by decide +kernel
#print axioms block_00800
theorem block_00801 : blockCheck caseLookup 51264 Case1578.rowBlock00801=true := by decide +kernel
#print axioms block_00801
theorem block_00802 : blockCheck caseLookup 51328 Case1578.rowBlock00802=true := by decide +kernel
#print axioms block_00802
theorem block_00803 : blockCheck caseLookup 51392 Case1578.rowBlock00803=true := by decide +kernel
#print axioms block_00803
theorem block_00804 : blockCheck caseLookup 51456 Case1578.rowBlock00804=true := by decide +kernel
#print axioms block_00804
theorem block_00805 : blockCheck caseLookup 51520 Case1578.rowBlock00805=true := by decide +kernel
#print axioms block_00805
theorem block_00806 : blockCheck caseLookup 51584 Case1578.rowBlock00806=true := by decide +kernel
#print axioms block_00806
theorem block_00807 : blockCheck caseLookup 51648 Case1578.rowBlock00807=true := by decide +kernel
#print axioms block_00807
theorem block_00808 : blockCheck caseLookup 51712 Case1578.rowBlock00808=true := by decide +kernel
#print axioms block_00808
theorem block_00809 : blockCheck caseLookup 51776 Case1578.rowBlock00809=true := by decide +kernel
#print axioms block_00809
theorem block_00810 : blockCheck caseLookup 51840 Case1578.rowBlock00810=true := by decide +kernel
#print axioms block_00810
theorem block_00811 : blockCheck caseLookup 51904 Case1578.rowBlock00811=true := by decide +kernel
#print axioms block_00811
theorem block_00812 : blockCheck caseLookup 51968 Case1578.rowBlock00812=true := by decide +kernel
#print axioms block_00812
theorem block_00813 : blockCheck caseLookup 52032 Case1578.rowBlock00813=true := by decide +kernel
#print axioms block_00813
theorem block_00814 : blockCheck caseLookup 52096 Case1578.rowBlock00814=true := by decide +kernel
#print axioms block_00814
theorem block_00815 : blockCheck caseLookup 52160 Case1578.rowBlock00815=true := by decide +kernel
#print axioms block_00815
theorem block_00816 : blockCheck caseLookup 52224 Case1578.rowBlock00816=true := by decide +kernel
#print axioms block_00816
theorem block_00817 : blockCheck caseLookup 52288 Case1578.rowBlock00817=true := by decide +kernel
#print axioms block_00817
theorem block_00818 : blockCheck caseLookup 52352 Case1578.rowBlock00818=true := by decide +kernel
#print axioms block_00818
theorem block_00819 : blockCheck caseLookup 52416 Case1578.rowBlock00819=true := by decide +kernel
#print axioms block_00819
theorem block_00820 : blockCheck caseLookup 52480 Case1578.rowBlock00820=true := by decide +kernel
#print axioms block_00820
theorem block_00821 : blockCheck caseLookup 52544 Case1578.rowBlock00821=true := by decide +kernel
#print axioms block_00821
theorem block_00822 : blockCheck caseLookup 52608 Case1578.rowBlock00822=true := by decide +kernel
#print axioms block_00822
theorem block_00823 : blockCheck caseLookup 52672 Case1578.rowBlock00823=true := by decide +kernel
#print axioms block_00823
theorem block_00824 : blockCheck caseLookup 52736 Case1578.rowBlock00824=true := by decide +kernel
#print axioms block_00824
theorem block_00825 : blockCheck caseLookup 52800 Case1578.rowBlock00825=true := by decide +kernel
#print axioms block_00825
theorem block_00826 : blockCheck caseLookup 52864 Case1578.rowBlock00826=true := by decide +kernel
#print axioms block_00826
theorem block_00827 : blockCheck caseLookup 52928 Case1578.rowBlock00827=true := by decide +kernel
#print axioms block_00827
theorem block_00828 : blockCheck caseLookup 52992 Case1578.rowBlock00828=true := by decide +kernel
#print axioms block_00828
theorem block_00829 : blockCheck caseLookup 53056 Case1578.rowBlock00829=true := by decide +kernel
#print axioms block_00829
theorem block_00830 : blockCheck caseLookup 53120 Case1578.rowBlock00830=true := by decide +kernel
#print axioms block_00830
theorem block_00831 : blockCheck caseLookup 53184 Case1578.rowBlock00831=true := by decide +kernel
#print axioms block_00831
theorem block_00832 : blockCheck caseLookup 53248 Case1578.rowBlock00832=true := by decide +kernel
#print axioms block_00832
theorem block_00833 : blockCheck caseLookup 53312 Case1578.rowBlock00833=true := by decide +kernel
#print axioms block_00833
theorem block_00834 : blockCheck caseLookup 53376 Case1578.rowBlock00834=true := by decide +kernel
#print axioms block_00834
theorem block_00835 : blockCheck caseLookup 53440 Case1578.rowBlock00835=true := by decide +kernel
#print axioms block_00835
theorem block_00836 : blockCheck caseLookup 53504 Case1578.rowBlock00836=true := by decide +kernel
#print axioms block_00836
theorem block_00837 : blockCheck caseLookup 53568 Case1578.rowBlock00837=true := by decide +kernel
#print axioms block_00837
theorem block_00838 : blockCheck caseLookup 53632 Case1578.rowBlock00838=true := by decide +kernel
#print axioms block_00838
theorem block_00839 : blockCheck caseLookup 53696 Case1578.rowBlock00839=true := by decide +kernel
#print axioms block_00839
theorem block_00840 : blockCheck caseLookup 53760 Case1578.rowBlock00840=true := by decide +kernel
#print axioms block_00840
theorem block_00841 : blockCheck caseLookup 53824 Case1578.rowBlock00841=true := by decide +kernel
#print axioms block_00841
theorem block_00842 : blockCheck caseLookup 53888 Case1578.rowBlock00842=true := by decide +kernel
#print axioms block_00842
theorem block_00843 : blockCheck caseLookup 53952 Case1578.rowBlock00843=true := by decide +kernel
#print axioms block_00843
theorem block_00844 : blockCheck caseLookup 54016 Case1578.rowBlock00844=true := by decide +kernel
#print axioms block_00844
theorem block_00845 : blockCheck caseLookup 54080 Case1578.rowBlock00845=true := by decide +kernel
#print axioms block_00845
theorem block_00846 : blockCheck caseLookup 54144 Case1578.rowBlock00846=true := by decide +kernel
#print axioms block_00846
theorem block_00847 : blockCheck caseLookup 54208 Case1578.rowBlock00847=true := by decide +kernel
#print axioms block_00847
theorem block_00848 : blockCheck caseLookup 54272 Case1578.rowBlock00848=true := by decide +kernel
#print axioms block_00848
theorem block_00849 : blockCheck caseLookup 54336 Case1578.rowBlock00849=true := by decide +kernel
#print axioms block_00849
theorem block_00850 : blockCheck caseLookup 54400 Case1578.rowBlock00850=true := by decide +kernel
#print axioms block_00850
theorem block_00851 : blockCheck caseLookup 54464 Case1578.rowBlock00851=true := by decide +kernel
#print axioms block_00851
theorem block_00852 : blockCheck caseLookup 54528 Case1578.rowBlock00852=true := by decide +kernel
#print axioms block_00852
theorem block_00853 : blockCheck caseLookup 54592 Case1578.rowBlock00853=true := by decide +kernel
#print axioms block_00853
theorem block_00854 : blockCheck caseLookup 54656 Case1578.rowBlock00854=true := by decide +kernel
#print axioms block_00854
theorem block_00855 : blockCheck caseLookup 54720 Case1578.rowBlock00855=true := by decide +kernel
#print axioms block_00855
theorem block_00856 : blockCheck caseLookup 54784 Case1578.rowBlock00856=true := by decide +kernel
#print axioms block_00856
theorem block_00857 : blockCheck caseLookup 54848 Case1578.rowBlock00857=true := by decide +kernel
#print axioms block_00857
theorem block_00858 : blockCheck caseLookup 54912 Case1578.rowBlock00858=true := by decide +kernel
#print axioms block_00858
theorem block_00859 : blockCheck caseLookup 54976 Case1578.rowBlock00859=true := by decide +kernel
#print axioms block_00859
theorem block_00860 : blockCheck caseLookup 55040 Case1578.rowBlock00860=true := by decide +kernel
#print axioms block_00860
theorem block_00861 : blockCheck caseLookup 55104 Case1578.rowBlock00861=true := by decide +kernel
#print axioms block_00861
theorem block_00862 : blockCheck caseLookup 55168 Case1578.rowBlock00862=true := by decide +kernel
#print axioms block_00862
theorem block_00863 : blockCheck caseLookup 55232 Case1578.rowBlock00863=true := by decide +kernel
#print axioms block_00863
theorem block_00864 : blockCheck caseLookup 55296 Case1578.rowBlock00864=true := by decide +kernel
#print axioms block_00864
theorem block_00865 : blockCheck caseLookup 55360 Case1578.rowBlock00865=true := by decide +kernel
#print axioms block_00865
theorem block_00866 : blockCheck caseLookup 55424 Case1578.rowBlock00866=true := by decide +kernel
#print axioms block_00866
theorem block_00867 : blockCheck caseLookup 55488 Case1578.rowBlock00867=true := by decide +kernel
#print axioms block_00867
theorem block_00868 : blockCheck caseLookup 55552 Case1578.rowBlock00868=true := by decide +kernel
#print axioms block_00868
theorem block_00869 : blockCheck caseLookup 55616 Case1578.rowBlock00869=true := by decide +kernel
#print axioms block_00869
theorem block_00870 : blockCheck caseLookup 55680 Case1578.rowBlock00870=true := by decide +kernel
#print axioms block_00870
theorem block_00871 : blockCheck caseLookup 55744 Case1578.rowBlock00871=true := by decide +kernel
#print axioms block_00871
theorem block_00872 : blockCheck caseLookup 55808 Case1578.rowBlock00872=true := by decide +kernel
#print axioms block_00872
theorem block_00873 : blockCheck caseLookup 55872 Case1578.rowBlock00873=true := by decide +kernel
#print axioms block_00873
theorem block_00874 : blockCheck caseLookup 55936 Case1578.rowBlock00874=true := by decide +kernel
#print axioms block_00874
theorem block_00875 : blockCheck caseLookup 56000 Case1578.rowBlock00875=true := by decide +kernel
#print axioms block_00875
theorem block_00876 : blockCheck caseLookup 56064 Case1578.rowBlock00876=true := by decide +kernel
#print axioms block_00876
theorem block_00877 : blockCheck caseLookup 56128 Case1578.rowBlock00877=true := by decide +kernel
#print axioms block_00877
theorem block_00878 : blockCheck caseLookup 56192 Case1578.rowBlock00878=true := by decide +kernel
#print axioms block_00878
theorem block_00879 : blockCheck caseLookup 56256 Case1578.rowBlock00879=true := by decide +kernel
#print axioms block_00879
theorem block_00880 : blockCheck caseLookup 56320 Case1578.rowBlock00880=true := by decide +kernel
#print axioms block_00880
theorem block_00881 : blockCheck caseLookup 56384 Case1578.rowBlock00881=true := by decide +kernel
#print axioms block_00881
theorem block_00882 : blockCheck caseLookup 56448 Case1578.rowBlock00882=true := by decide +kernel
#print axioms block_00882
theorem block_00883 : blockCheck caseLookup 56512 Case1578.rowBlock00883=true := by decide +kernel
#print axioms block_00883
theorem block_00884 : blockCheck caseLookup 56576 Case1578.rowBlock00884=true := by decide +kernel
#print axioms block_00884
theorem block_00885 : blockCheck caseLookup 56640 Case1578.rowBlock00885=true := by decide +kernel
#print axioms block_00885
theorem block_00886 : blockCheck caseLookup 56704 Case1578.rowBlock00886=true := by decide +kernel
#print axioms block_00886
theorem block_00887 : blockCheck caseLookup 56768 Case1578.rowBlock00887=true := by decide +kernel
#print axioms block_00887
theorem block_00888 : blockCheck caseLookup 56832 Case1578.rowBlock00888=true := by decide +kernel
#print axioms block_00888
theorem block_00889 : blockCheck caseLookup 56896 Case1578.rowBlock00889=true := by decide +kernel
#print axioms block_00889
theorem block_00890 : blockCheck caseLookup 56960 Case1578.rowBlock00890=true := by decide +kernel
#print axioms block_00890
theorem block_00891 : blockCheck caseLookup 57024 Case1578.rowBlock00891=true := by decide +kernel
#print axioms block_00891
theorem block_00892 : blockCheck caseLookup 57088 Case1578.rowBlock00892=true := by decide +kernel
#print axioms block_00892
theorem block_00893 : blockCheck caseLookup 57152 Case1578.rowBlock00893=true := by decide +kernel
#print axioms block_00893
theorem block_00894 : blockCheck caseLookup 57216 Case1578.rowBlock00894=true := by decide +kernel
#print axioms block_00894
theorem block_00895 : blockCheck caseLookup 57280 Case1578.rowBlock00895=true := by decide +kernel
#print axioms block_00895
theorem block_00896 : blockCheck caseLookup 57344 Case1578.rowBlock00896=true := by decide +kernel
#print axioms block_00896
theorem block_00897 : blockCheck caseLookup 57408 Case1578.rowBlock00897=true := by decide +kernel
#print axioms block_00897
theorem block_00898 : blockCheck caseLookup 57472 Case1578.rowBlock00898=true := by decide +kernel
#print axioms block_00898
theorem block_00899 : blockCheck caseLookup 57536 Case1578.rowBlock00899=true := by decide +kernel
#print axioms block_00899
theorem block_00900 : blockCheck caseLookup 57600 Case1578.rowBlock00900=true := by decide +kernel
#print axioms block_00900
theorem block_00901 : blockCheck caseLookup 57664 Case1578.rowBlock00901=true := by decide +kernel
#print axioms block_00901
theorem block_00902 : blockCheck caseLookup 57728 Case1578.rowBlock00902=true := by decide +kernel
#print axioms block_00902
theorem block_00903 : blockCheck caseLookup 57792 Case1578.rowBlock00903=true := by decide +kernel
#print axioms block_00903
theorem block_00904 : blockCheck caseLookup 57856 Case1578.rowBlock00904=true := by decide +kernel
#print axioms block_00904
theorem block_00905 : blockCheck caseLookup 57920 Case1578.rowBlock00905=true := by decide +kernel
#print axioms block_00905
theorem block_00906 : blockCheck caseLookup 57984 Case1578.rowBlock00906=true := by decide +kernel
#print axioms block_00906
theorem block_00907 : blockCheck caseLookup 58048 Case1578.rowBlock00907=true := by decide +kernel
#print axioms block_00907
theorem block_00908 : blockCheck caseLookup 58112 Case1578.rowBlock00908=true := by decide +kernel
#print axioms block_00908
theorem block_00909 : blockCheck caseLookup 58176 Case1578.rowBlock00909=true := by decide +kernel
#print axioms block_00909
theorem block_00910 : blockCheck caseLookup 58240 Case1578.rowBlock00910=true := by decide +kernel
#print axioms block_00910
theorem block_00911 : blockCheck caseLookup 58304 Case1578.rowBlock00911=true := by decide +kernel
#print axioms block_00911
theorem block_00912 : blockCheck caseLookup 58368 Case1578.rowBlock00912=true := by decide +kernel
#print axioms block_00912
theorem block_00913 : blockCheck caseLookup 58432 Case1578.rowBlock00913=true := by decide +kernel
#print axioms block_00913
theorem block_00914 : blockCheck caseLookup 58496 Case1578.rowBlock00914=true := by decide +kernel
#print axioms block_00914
theorem block_00915 : blockCheck caseLookup 58560 Case1578.rowBlock00915=true := by decide +kernel
#print axioms block_00915
theorem block_00916 : blockCheck caseLookup 58624 Case1578.rowBlock00916=true := by decide +kernel
#print axioms block_00916
theorem block_00917 : blockCheck caseLookup 58688 Case1578.rowBlock00917=true := by decide +kernel
#print axioms block_00917
theorem block_00918 : blockCheck caseLookup 58752 Case1578.rowBlock00918=true := by decide +kernel
#print axioms block_00918
theorem block_00919 : blockCheck caseLookup 58816 Case1578.rowBlock00919=true := by decide +kernel
#print axioms block_00919
theorem block_00920 : blockCheck caseLookup 58880 Case1578.rowBlock00920=true := by decide +kernel
#print axioms block_00920
theorem block_00921 : blockCheck caseLookup 58944 Case1578.rowBlock00921=true := by decide +kernel
#print axioms block_00921
theorem block_00922 : blockCheck caseLookup 59008 Case1578.rowBlock00922=true := by decide +kernel
#print axioms block_00922
theorem block_00923 : blockCheck caseLookup 59072 Case1578.rowBlock00923=true := by decide +kernel
#print axioms block_00923
theorem block_00924 : blockCheck caseLookup 59136 Case1578.rowBlock00924=true := by decide +kernel
#print axioms block_00924
theorem block_00925 : blockCheck caseLookup 59200 Case1578.rowBlock00925=true := by decide +kernel
#print axioms block_00925
theorem block_00926 : blockCheck caseLookup 59264 Case1578.rowBlock00926=true := by decide +kernel
#print axioms block_00926
theorem block_00927 : blockCheck caseLookup 59328 Case1578.rowBlock00927=true := by decide +kernel
#print axioms block_00927
theorem block_00928 : blockCheck caseLookup 59392 Case1578.rowBlock00928=true := by decide +kernel
#print axioms block_00928
theorem block_00929 : blockCheck caseLookup 59456 Case1578.rowBlock00929=true := by decide +kernel
#print axioms block_00929
theorem block_00930 : blockCheck caseLookup 59520 Case1578.rowBlock00930=true := by decide +kernel
#print axioms block_00930
theorem block_00931 : blockCheck caseLookup 59584 Case1578.rowBlock00931=true := by decide +kernel
#print axioms block_00931
theorem block_00932 : blockCheck caseLookup 59648 Case1578.rowBlock00932=true := by decide +kernel
#print axioms block_00932
theorem block_00933 : blockCheck caseLookup 59712 Case1578.rowBlock00933=true := by decide +kernel
#print axioms block_00933
theorem block_00934 : blockCheck caseLookup 59776 Case1578.rowBlock00934=true := by decide +kernel
#print axioms block_00934
theorem block_00935 : blockCheck caseLookup 59840 Case1578.rowBlock00935=true := by decide +kernel
#print axioms block_00935
theorem block_00936 : blockCheck caseLookup 59904 Case1578.rowBlock00936=true := by decide +kernel
#print axioms block_00936
theorem block_00937 : blockCheck caseLookup 59968 Case1578.rowBlock00937=true := by decide +kernel
#print axioms block_00937
theorem block_00938 : blockCheck caseLookup 60032 Case1578.rowBlock00938=true := by decide +kernel
#print axioms block_00938
theorem block_00939 : blockCheck caseLookup 60096 Case1578.rowBlock00939=true := by decide +kernel
#print axioms block_00939
theorem block_00940 : blockCheck caseLookup 60160 Case1578.rowBlock00940=true := by decide +kernel
#print axioms block_00940
theorem block_00941 : blockCheck caseLookup 60224 Case1578.rowBlock00941=true := by decide +kernel
#print axioms block_00941
theorem block_00942 : blockCheck caseLookup 60288 Case1578.rowBlock00942=true := by decide +kernel
#print axioms block_00942
theorem block_00943 : blockCheck caseLookup 60352 Case1578.rowBlock00943=true := by decide +kernel
#print axioms block_00943
theorem block_00944 : blockCheck caseLookup 60416 Case1578.rowBlock00944=true := by decide +kernel
#print axioms block_00944
theorem block_00945 : blockCheck caseLookup 60480 Case1578.rowBlock00945=true := by decide +kernel
#print axioms block_00945
theorem block_00946 : blockCheck caseLookup 60544 Case1578.rowBlock00946=true := by decide +kernel
#print axioms block_00946
theorem block_00947 : blockCheck caseLookup 60608 Case1578.rowBlock00947=true := by decide +kernel
#print axioms block_00947
theorem block_00948 : blockCheck caseLookup 60672 Case1578.rowBlock00948=true := by decide +kernel
#print axioms block_00948
theorem block_00949 : blockCheck caseLookup 60736 Case1578.rowBlock00949=true := by decide +kernel
#print axioms block_00949
theorem block_00950 : blockCheck caseLookup 60800 Case1578.rowBlock00950=true := by decide +kernel
#print axioms block_00950
theorem block_00951 : blockCheck caseLookup 60864 Case1578.rowBlock00951=true := by decide +kernel
#print axioms block_00951
theorem block_00952 : blockCheck caseLookup 60928 Case1578.rowBlock00952=true := by decide +kernel
#print axioms block_00952
theorem block_00953 : blockCheck caseLookup 60992 Case1578.rowBlock00953=true := by decide +kernel
#print axioms block_00953
theorem block_00954 : blockCheck caseLookup 61056 Case1578.rowBlock00954=true := by decide +kernel
#print axioms block_00954
theorem block_00955 : blockCheck caseLookup 61120 Case1578.rowBlock00955=true := by decide +kernel
#print axioms block_00955
theorem block_00956 : blockCheck caseLookup 61184 Case1578.rowBlock00956=true := by decide +kernel
#print axioms block_00956
theorem block_00957 : blockCheck caseLookup 61248 Case1578.rowBlock00957=true := by decide +kernel
#print axioms block_00957
theorem block_00958 : blockCheck caseLookup 61312 Case1578.rowBlock00958=true := by decide +kernel
#print axioms block_00958
theorem block_00959 : blockCheck caseLookup 61376 Case1578.rowBlock00959=true := by decide +kernel
#print axioms block_00959
theorem block_00960 : blockCheck caseLookup 61440 Case1578.rowBlock00960=true := by decide +kernel
#print axioms block_00960
theorem block_00961 : blockCheck caseLookup 61504 Case1578.rowBlock00961=true := by decide +kernel
#print axioms block_00961
theorem block_00962 : blockCheck caseLookup 61568 Case1578.rowBlock00962=true := by decide +kernel
#print axioms block_00962
theorem block_00963 : blockCheck caseLookup 61632 Case1578.rowBlock00963=true := by decide +kernel
#print axioms block_00963
theorem block_00964 : blockCheck caseLookup 61696 Case1578.rowBlock00964=true := by decide +kernel
#print axioms block_00964
theorem block_00965 : blockCheck caseLookup 61760 Case1578.rowBlock00965=true := by decide +kernel
#print axioms block_00965
theorem block_00966 : blockCheck caseLookup 61824 Case1578.rowBlock00966=true := by decide +kernel
#print axioms block_00966
theorem block_00967 : blockCheck caseLookup 61888 Case1578.rowBlock00967=true := by decide +kernel
#print axioms block_00967
theorem block_00968 : blockCheck caseLookup 61952 Case1578.rowBlock00968=true := by decide +kernel
#print axioms block_00968
theorem block_00969 : blockCheck caseLookup 62016 Case1578.rowBlock00969=true := by decide +kernel
#print axioms block_00969
theorem block_00970 : blockCheck caseLookup 62080 Case1578.rowBlock00970=true := by decide +kernel
#print axioms block_00970
theorem block_00971 : blockCheck caseLookup 62144 Case1578.rowBlock00971=true := by decide +kernel
#print axioms block_00971
theorem block_00972 : blockCheck caseLookup 62208 Case1578.rowBlock00972=true := by decide +kernel
#print axioms block_00972
theorem block_00973 : blockCheck caseLookup 62272 Case1578.rowBlock00973=true := by decide +kernel
#print axioms block_00973
theorem block_00974 : blockCheck caseLookup 62336 Case1578.rowBlock00974=true := by decide +kernel
#print axioms block_00974
theorem block_00975 : blockCheck caseLookup 62400 Case1578.rowBlock00975=true := by decide +kernel
#print axioms block_00975
theorem block_00976 : blockCheck caseLookup 62464 Case1578.rowBlock00976=true := by decide +kernel
#print axioms block_00976
theorem block_00977 : blockCheck caseLookup 62528 Case1578.rowBlock00977=true := by decide +kernel
#print axioms block_00977
theorem block_00978 : blockCheck caseLookup 62592 Case1578.rowBlock00978=true := by decide +kernel
#print axioms block_00978
theorem block_00979 : blockCheck caseLookup 62656 Case1578.rowBlock00979=true := by decide +kernel
#print axioms block_00979
theorem block_00980 : blockCheck caseLookup 62720 Case1578.rowBlock00980=true := by decide +kernel
#print axioms block_00980
theorem block_00981 : blockCheck caseLookup 62784 Case1578.rowBlock00981=true := by decide +kernel
#print axioms block_00981
theorem block_00982 : blockCheck caseLookup 62848 Case1578.rowBlock00982=true := by decide +kernel
#print axioms block_00982
theorem block_00983 : blockCheck caseLookup 62912 Case1578.rowBlock00983=true := by decide +kernel
#print axioms block_00983
theorem block_00984 : blockCheck caseLookup 62976 Case1578.rowBlock00984=true := by decide +kernel
#print axioms block_00984
theorem block_00985 : blockCheck caseLookup 63040 Case1578.rowBlock00985=true := by decide +kernel
#print axioms block_00985
theorem block_00986 : blockCheck caseLookup 63104 Case1578.rowBlock00986=true := by decide +kernel
#print axioms block_00986
theorem block_00987 : blockCheck caseLookup 63168 Case1578.rowBlock00987=true := by decide +kernel
#print axioms block_00987
theorem block_00988 : blockCheck caseLookup 63232 Case1578.rowBlock00988=true := by decide +kernel
#print axioms block_00988
theorem block_00989 : blockCheck caseLookup 63296 Case1578.rowBlock00989=true := by decide +kernel
#print axioms block_00989
theorem block_00990 : blockCheck caseLookup 63360 Case1578.rowBlock00990=true := by decide +kernel
#print axioms block_00990
theorem block_00991 : blockCheck caseLookup 63424 Case1578.rowBlock00991=true := by decide +kernel
#print axioms block_00991
theorem block_00992 : blockCheck caseLookup 63488 Case1578.rowBlock00992=true := by decide +kernel
#print axioms block_00992
theorem block_00993 : blockCheck caseLookup 63552 Case1578.rowBlock00993=true := by decide +kernel
#print axioms block_00993
theorem block_00994 : blockCheck caseLookup 63616 Case1578.rowBlock00994=true := by decide +kernel
#print axioms block_00994
theorem block_00995 : blockCheck caseLookup 63680 Case1578.rowBlock00995=true := by decide +kernel
#print axioms block_00995
theorem block_00996 : blockCheck caseLookup 63744 Case1578.rowBlock00996=true := by decide +kernel
#print axioms block_00996
theorem block_00997 : blockCheck caseLookup 63808 Case1578.rowBlock00997=true := by decide +kernel
#print axioms block_00997
theorem block_00998 : blockCheck caseLookup 63872 Case1578.rowBlock00998=true := by decide +kernel
#print axioms block_00998
theorem block_00999 : blockCheck caseLookup 63936 Case1578.rowBlock00999=true := by decide +kernel
#print axioms block_00999
theorem block_01000 : blockCheck caseLookup 64000 Case1578.rowBlock01000=true := by decide +kernel
#print axioms block_01000
theorem block_01001 : blockCheck caseLookup 64064 Case1578.rowBlock01001=true := by decide +kernel
#print axioms block_01001
theorem block_01002 : blockCheck caseLookup 64128 Case1578.rowBlock01002=true := by decide +kernel
#print axioms block_01002
theorem block_01003 : blockCheck caseLookup 64192 Case1578.rowBlock01003=true := by decide +kernel
#print axioms block_01003
theorem block_01004 : blockCheck caseLookup 64256 Case1578.rowBlock01004=true := by decide +kernel
#print axioms block_01004
theorem block_01005 : blockCheck caseLookup 64320 Case1578.rowBlock01005=true := by decide +kernel
#print axioms block_01005
theorem block_01006 : blockCheck caseLookup 64384 Case1578.rowBlock01006=true := by decide +kernel
#print axioms block_01006
theorem block_01007 : blockCheck caseLookup 64448 Case1578.rowBlock01007=true := by decide +kernel
#print axioms block_01007
theorem block_01008 : blockCheck caseLookup 64512 Case1578.rowBlock01008=true := by decide +kernel
#print axioms block_01008
theorem block_01009 : blockCheck caseLookup 64576 Case1578.rowBlock01009=true := by decide +kernel
#print axioms block_01009
theorem block_01010 : blockCheck caseLookup 64640 Case1578.rowBlock01010=true := by decide +kernel
#print axioms block_01010
theorem block_01011 : blockCheck caseLookup 64704 Case1578.rowBlock01011=true := by decide +kernel
#print axioms block_01011
theorem block_01012 : blockCheck caseLookup 64768 Case1578.rowBlock01012=true := by decide +kernel
#print axioms block_01012
theorem block_01013 : blockCheck caseLookup 64832 Case1578.rowBlock01013=true := by decide +kernel
#print axioms block_01013
theorem block_01014 : blockCheck caseLookup 64896 Case1578.rowBlock01014=true := by decide +kernel
#print axioms block_01014
theorem block_01015 : blockCheck caseLookup 64960 Case1578.rowBlock01015=true := by decide +kernel
#print axioms block_01015
theorem block_01016 : blockCheck caseLookup 65024 Case1578.rowBlock01016=true := by decide +kernel
#print axioms block_01016
theorem block_01017 : blockCheck caseLookup 65088 Case1578.rowBlock01017=true := by decide +kernel
#print axioms block_01017
theorem block_01018 : blockCheck caseLookup 65152 Case1578.rowBlock01018=true := by decide +kernel
#print axioms block_01018
theorem block_01019 : blockCheck caseLookup 65216 Case1578.rowBlock01019=true := by decide +kernel
#print axioms block_01019
theorem block_01020 : blockCheck caseLookup 65280 Case1578.rowBlock01020=true := by decide +kernel
#print axioms block_01020
theorem block_01021 : blockCheck caseLookup 65344 Case1578.rowBlock01021=true := by decide +kernel
#print axioms block_01021
theorem block_01022 : blockCheck caseLookup 65408 Case1578.rowBlock01022=true := by decide +kernel
#print axioms block_01022
theorem block_01023 : blockCheck caseLookup 65472 Case1578.rowBlock01023=true := by decide +kernel
#print axioms block_01023
theorem block_01024 : blockCheck caseLookup 65536 Case1578.rowBlock01024=true := by decide +kernel
#print axioms block_01024
theorem block_01025 : blockCheck caseLookup 65600 Case1578.rowBlock01025=true := by decide +kernel
#print axioms block_01025
theorem block_01026 : blockCheck caseLookup 65664 Case1578.rowBlock01026=true := by decide +kernel
#print axioms block_01026
theorem block_01027 : blockCheck caseLookup 65728 Case1578.rowBlock01027=true := by decide +kernel
#print axioms block_01027
theorem block_01028 : blockCheck caseLookup 65792 Case1578.rowBlock01028=true := by decide +kernel
#print axioms block_01028
theorem block_01029 : blockCheck caseLookup 65856 Case1578.rowBlock01029=true := by decide +kernel
#print axioms block_01029
theorem block_01030 : blockCheck caseLookup 65920 Case1578.rowBlock01030=true := by decide +kernel
#print axioms block_01030
theorem block_01031 : blockCheck caseLookup 65984 Case1578.rowBlock01031=true := by decide +kernel
#print axioms block_01031
theorem block_01032 : blockCheck caseLookup 66048 Case1578.rowBlock01032=true := by decide +kernel
#print axioms block_01032
theorem block_01033 : blockCheck caseLookup 66112 Case1578.rowBlock01033=true := by decide +kernel
#print axioms block_01033
theorem block_01034 : blockCheck caseLookup 66176 Case1578.rowBlock01034=true := by decide +kernel
#print axioms block_01034
theorem block_01035 : blockCheck caseLookup 66240 Case1578.rowBlock01035=true := by decide +kernel
#print axioms block_01035
theorem block_01036 : blockCheck caseLookup 66304 Case1578.rowBlock01036=true := by decide +kernel
#print axioms block_01036
theorem block_01037 : blockCheck caseLookup 66368 Case1578.rowBlock01037=true := by decide +kernel
#print axioms block_01037
theorem block_01038 : blockCheck caseLookup 66432 Case1578.rowBlock01038=true := by decide +kernel
#print axioms block_01038
theorem block_01039 : blockCheck caseLookup 66496 Case1578.rowBlock01039=true := by decide +kernel
#print axioms block_01039
theorem block_01040 : blockCheck caseLookup 66560 Case1578.rowBlock01040=true := by decide +kernel
#print axioms block_01040
theorem block_01041 : blockCheck caseLookup 66624 Case1578.rowBlock01041=true := by decide +kernel
#print axioms block_01041
theorem block_01042 : blockCheck caseLookup 66688 Case1578.rowBlock01042=true := by decide +kernel
#print axioms block_01042
theorem block_01043 : blockCheck caseLookup 66752 Case1578.rowBlock01043=true := by decide +kernel
#print axioms block_01043
theorem block_01044 : blockCheck caseLookup 66816 Case1578.rowBlock01044=true := by decide +kernel
#print axioms block_01044
theorem block_01045 : blockCheck caseLookup 66880 Case1578.rowBlock01045=true := by decide +kernel
#print axioms block_01045
theorem block_01046 : blockCheck caseLookup 66944 Case1578.rowBlock01046=true := by decide +kernel
#print axioms block_01046
theorem block_01047 : blockCheck caseLookup 67008 Case1578.rowBlock01047=true := by decide +kernel
#print axioms block_01047
theorem block_01048 : blockCheck caseLookup 67072 Case1578.rowBlock01048=true := by decide +kernel
#print axioms block_01048
theorem block_01049 : blockCheck caseLookup 67136 Case1578.rowBlock01049=true := by decide +kernel
#print axioms block_01049
theorem block_01050 : blockCheck caseLookup 67200 Case1578.rowBlock01050=true := by decide +kernel
#print axioms block_01050
theorem block_01051 : blockCheck caseLookup 67264 Case1578.rowBlock01051=true := by decide +kernel
#print axioms block_01051
theorem block_01052 : blockCheck caseLookup 67328 Case1578.rowBlock01052=true := by decide +kernel
#print axioms block_01052
theorem block_01053 : blockCheck caseLookup 67392 Case1578.rowBlock01053=true := by decide +kernel
#print axioms block_01053
theorem block_01054 : blockCheck caseLookup 67456 Case1578.rowBlock01054=true := by decide +kernel
#print axioms block_01054
theorem block_01055 : blockCheck caseLookup 67520 Case1578.rowBlock01055=true := by decide +kernel
#print axioms block_01055
theorem block_01056 : blockCheck caseLookup 67584 Case1578.rowBlock01056=true := by decide +kernel
#print axioms block_01056
theorem block_01057 : blockCheck caseLookup 67648 Case1578.rowBlock01057=true := by decide +kernel
#print axioms block_01057
theorem block_01058 : blockCheck caseLookup 67712 Case1578.rowBlock01058=true := by decide +kernel
#print axioms block_01058
theorem block_01059 : blockCheck caseLookup 67776 Case1578.rowBlock01059=true := by decide +kernel
#print axioms block_01059
theorem block_01060 : blockCheck caseLookup 67840 Case1578.rowBlock01060=true := by decide +kernel
#print axioms block_01060
theorem block_01061 : blockCheck caseLookup 67904 Case1578.rowBlock01061=true := by decide +kernel
#print axioms block_01061
theorem block_01062 : blockCheck caseLookup 67968 Case1578.rowBlock01062=true := by decide +kernel
#print axioms block_01062
theorem block_01063 : blockCheck caseLookup 68032 Case1578.rowBlock01063=true := by decide +kernel
#print axioms block_01063
theorem block_01064 : blockCheck caseLookup 68096 Case1578.rowBlock01064=true := by decide +kernel
#print axioms block_01064
theorem block_01065 : blockCheck caseLookup 68160 Case1578.rowBlock01065=true := by decide +kernel
#print axioms block_01065
theorem block_01066 : blockCheck caseLookup 68224 Case1578.rowBlock01066=true := by decide +kernel
#print axioms block_01066
theorem block_01067 : blockCheck caseLookup 68288 Case1578.rowBlock01067=true := by decide +kernel
#print axioms block_01067
theorem block_01068 : blockCheck caseLookup 68352 Case1578.rowBlock01068=true := by decide +kernel
#print axioms block_01068
theorem block_01069 : blockCheck caseLookup 68416 Case1578.rowBlock01069=true := by decide +kernel
#print axioms block_01069
theorem block_01070 : blockCheck caseLookup 68480 Case1578.rowBlock01070=true := by decide +kernel
#print axioms block_01070
theorem block_01071 : blockCheck caseLookup 68544 Case1578.rowBlock01071=true := by decide +kernel
#print axioms block_01071
theorem block_01072 : blockCheck caseLookup 68608 Case1578.rowBlock01072=true := by decide +kernel
#print axioms block_01072
theorem block_01073 : blockCheck caseLookup 68672 Case1578.rowBlock01073=true := by decide +kernel
#print axioms block_01073
theorem block_01074 : blockCheck caseLookup 68736 Case1578.rowBlock01074=true := by decide +kernel
#print axioms block_01074
theorem block_01075 : blockCheck caseLookup 68800 Case1578.rowBlock01075=true := by decide +kernel
#print axioms block_01075
theorem block_01076 : blockCheck caseLookup 68864 Case1578.rowBlock01076=true := by decide +kernel
#print axioms block_01076
theorem block_01077 : blockCheck caseLookup 68928 Case1578.rowBlock01077=true := by decide +kernel
#print axioms block_01077
theorem block_01078 : blockCheck caseLookup 68992 Case1578.rowBlock01078=true := by decide +kernel
#print axioms block_01078
theorem block_01079 : blockCheck caseLookup 69056 Case1578.rowBlock01079=true := by decide +kernel
#print axioms block_01079
theorem block_01080 : blockCheck caseLookup 69120 Case1578.rowBlock01080=true := by decide +kernel
#print axioms block_01080
theorem block_01081 : blockCheck caseLookup 69184 Case1578.rowBlock01081=true := by decide +kernel
#print axioms block_01081
theorem block_01082 : blockCheck caseLookup 69248 Case1578.rowBlock01082=true := by decide +kernel
#print axioms block_01082
theorem block_01083 : blockCheck caseLookup 69312 Case1578.rowBlock01083=true := by decide +kernel
#print axioms block_01083
theorem block_01084 : blockCheck caseLookup 69376 Case1578.rowBlock01084=true := by decide +kernel
#print axioms block_01084
theorem block_01085 : blockCheck caseLookup 69440 Case1578.rowBlock01085=true := by decide +kernel
#print axioms block_01085
theorem block_01086 : blockCheck caseLookup 69504 Case1578.rowBlock01086=true := by decide +kernel
#print axioms block_01086
theorem block_01087 : blockCheck caseLookup 69568 Case1578.rowBlock01087=true := by decide +kernel
#print axioms block_01087
theorem block_01088 : blockCheck caseLookup 69632 Case1578.rowBlock01088=true := by decide +kernel
#print axioms block_01088
theorem block_01089 : blockCheck caseLookup 69696 Case1578.rowBlock01089=true := by decide +kernel
#print axioms block_01089
theorem block_01090 : blockCheck caseLookup 69760 Case1578.rowBlock01090=true := by decide +kernel
#print axioms block_01090
theorem block_01091 : blockCheck caseLookup 69824 Case1578.rowBlock01091=true := by decide +kernel
#print axioms block_01091
theorem block_01092 : blockCheck caseLookup 69888 Case1578.rowBlock01092=true := by decide +kernel
#print axioms block_01092
theorem block_01093 : blockCheck caseLookup 69952 Case1578.rowBlock01093=true := by decide +kernel
#print axioms block_01093
theorem block_01094 : blockCheck caseLookup 70016 Case1578.rowBlock01094=true := by decide +kernel
#print axioms block_01094
theorem block_01095 : blockCheck caseLookup 70080 Case1578.rowBlock01095=true := by decide +kernel
#print axioms block_01095
theorem block_01096 : blockCheck caseLookup 70144 Case1578.rowBlock01096=true := by decide +kernel
#print axioms block_01096
theorem block_01097 : blockCheck caseLookup 70208 Case1578.rowBlock01097=true := by decide +kernel
#print axioms block_01097
theorem block_01098 : blockCheck caseLookup 70272 Case1578.rowBlock01098=true := by decide +kernel
#print axioms block_01098
theorem block_01099 : blockCheck caseLookup 70336 Case1578.rowBlock01099=true := by decide +kernel
#print axioms block_01099
theorem block_01100 : blockCheck caseLookup 70400 Case1578.rowBlock01100=true := by decide +kernel
#print axioms block_01100
theorem block_01101 : blockCheck caseLookup 70464 Case1578.rowBlock01101=true := by decide +kernel
#print axioms block_01101
theorem block_01102 : blockCheck caseLookup 70528 Case1578.rowBlock01102=true := by decide +kernel
#print axioms block_01102
theorem block_01103 : blockCheck caseLookup 70592 Case1578.rowBlock01103=true := by decide +kernel
#print axioms block_01103
theorem block_01104 : blockCheck caseLookup 70656 Case1578.rowBlock01104=true := by decide +kernel
#print axioms block_01104
theorem block_01105 : blockCheck caseLookup 70720 Case1578.rowBlock01105=true := by decide +kernel
#print axioms block_01105
theorem block_01106 : blockCheck caseLookup 70784 Case1578.rowBlock01106=true := by decide +kernel
#print axioms block_01106
theorem block_01107 : blockCheck caseLookup 70848 Case1578.rowBlock01107=true := by decide +kernel
#print axioms block_01107
theorem block_01108 : blockCheck caseLookup 70912 Case1578.rowBlock01108=true := by decide +kernel
#print axioms block_01108
theorem block_01109 : blockCheck caseLookup 70976 Case1578.rowBlock01109=true := by decide +kernel
#print axioms block_01109
theorem block_01110 : blockCheck caseLookup 71040 Case1578.rowBlock01110=true := by decide +kernel
#print axioms block_01110
theorem block_01111 : blockCheck caseLookup 71104 Case1578.rowBlock01111=true := by decide +kernel
#print axioms block_01111
theorem block_01112 : blockCheck caseLookup 71168 Case1578.rowBlock01112=true := by decide +kernel
#print axioms block_01112
theorem block_01113 : blockCheck caseLookup 71232 Case1578.rowBlock01113=true := by decide +kernel
#print axioms block_01113
theorem block_01114 : blockCheck caseLookup 71296 Case1578.rowBlock01114=true := by decide +kernel
#print axioms block_01114
theorem block_01115 : blockCheck caseLookup 71360 Case1578.rowBlock01115=true := by decide +kernel
#print axioms block_01115
theorem block_01116 : blockCheck caseLookup 71424 Case1578.rowBlock01116=true := by decide +kernel
#print axioms block_01116
theorem block_01117 : blockCheck caseLookup 71488 Case1578.rowBlock01117=true := by decide +kernel
#print axioms block_01117
theorem block_01118 : blockCheck caseLookup 71552 Case1578.rowBlock01118=true := by decide +kernel
#print axioms block_01118
theorem block_01119 : blockCheck caseLookup 71616 Case1578.rowBlock01119=true := by decide +kernel
#print axioms block_01119
theorem block_01120 : blockCheck caseLookup 71680 Case1578.rowBlock01120=true := by decide +kernel
#print axioms block_01120
theorem block_01121 : blockCheck caseLookup 71744 Case1578.rowBlock01121=true := by decide +kernel
#print axioms block_01121
theorem block_01122 : blockCheck caseLookup 71808 Case1578.rowBlock01122=true := by decide +kernel
#print axioms block_01122
theorem block_01123 : blockCheck caseLookup 71872 Case1578.rowBlock01123=true := by decide +kernel
#print axioms block_01123
theorem block_01124 : blockCheck caseLookup 71936 Case1578.rowBlock01124=true := by decide +kernel
#print axioms block_01124
theorem block_01125 : blockCheck caseLookup 72000 Case1578.rowBlock01125=true := by decide +kernel
#print axioms block_01125
theorem block_01126 : blockCheck caseLookup 72064 Case1578.rowBlock01126=true := by decide +kernel
#print axioms block_01126
theorem block_01127 : blockCheck caseLookup 72128 Case1578.rowBlock01127=true := by decide +kernel
#print axioms block_01127
theorem block_01128 : blockCheck caseLookup 72192 Case1578.rowBlock01128=true := by decide +kernel
#print axioms block_01128
theorem block_01129 : blockCheck caseLookup 72256 Case1578.rowBlock01129=true := by decide +kernel
#print axioms block_01129
theorem block_01130 : blockCheck caseLookup 72320 Case1578.rowBlock01130=true := by decide +kernel
#print axioms block_01130
theorem block_01131 : blockCheck caseLookup 72384 Case1578.rowBlock01131=true := by decide +kernel
#print axioms block_01131
theorem block_01132 : blockCheck caseLookup 72448 Case1578.rowBlock01132=true := by decide +kernel
#print axioms block_01132
theorem block_01133 : blockCheck caseLookup 72512 Case1578.rowBlock01133=true := by decide +kernel
#print axioms block_01133
theorem block_01134 : blockCheck caseLookup 72576 Case1578.rowBlock01134=true := by decide +kernel
#print axioms block_01134
theorem block_01135 : blockCheck caseLookup 72640 Case1578.rowBlock01135=true := by decide +kernel
#print axioms block_01135
theorem block_01136 : blockCheck caseLookup 72704 Case1578.rowBlock01136=true := by decide +kernel
#print axioms block_01136
theorem block_01137 : blockCheck caseLookup 72768 Case1578.rowBlock01137=true := by decide +kernel
#print axioms block_01137
theorem block_01138 : blockCheck caseLookup 72832 Case1578.rowBlock01138=true := by decide +kernel
#print axioms block_01138
theorem block_01139 : blockCheck caseLookup 72896 Case1578.rowBlock01139=true := by decide +kernel
#print axioms block_01139
theorem block_01140 : blockCheck caseLookup 72960 Case1578.rowBlock01140=true := by decide +kernel
#print axioms block_01140
theorem block_01141 : blockCheck caseLookup 73024 Case1578.rowBlock01141=true := by decide +kernel
#print axioms block_01141
theorem block_01142 : blockCheck caseLookup 73088 Case1578.rowBlock01142=true := by decide +kernel
#print axioms block_01142
theorem block_01143 : blockCheck caseLookup 73152 Case1578.rowBlock01143=true := by decide +kernel
#print axioms block_01143
theorem block_01144 : blockCheck caseLookup 73216 Case1578.rowBlock01144=true := by decide +kernel
#print axioms block_01144
theorem block_01145 : blockCheck caseLookup 73280 Case1578.rowBlock01145=true := by decide +kernel
#print axioms block_01145
theorem block_01146 : blockCheck caseLookup 73344 Case1578.rowBlock01146=true := by decide +kernel
#print axioms block_01146
theorem block_01147 : blockCheck caseLookup 73408 Case1578.rowBlock01147=true := by decide +kernel
#print axioms block_01147
theorem block_01148 : blockCheck caseLookup 73472 Case1578.rowBlock01148=true := by decide +kernel
#print axioms block_01148
theorem block_01149 : blockCheck caseLookup 73536 Case1578.rowBlock01149=true := by decide +kernel
#print axioms block_01149
theorem block_01150 : blockCheck caseLookup 73600 Case1578.rowBlock01150=true := by decide +kernel
#print axioms block_01150
theorem block_01151 : blockCheck caseLookup 73664 Case1578.rowBlock01151=true := by decide +kernel
#print axioms block_01151
theorem block_01152 : blockCheck caseLookup 73728 Case1578.rowBlock01152=true := by decide +kernel
#print axioms block_01152
theorem block_01153 : blockCheck caseLookup 73792 Case1578.rowBlock01153=true := by decide +kernel
#print axioms block_01153
theorem block_01154 : blockCheck caseLookup 73856 Case1578.rowBlock01154=true := by decide +kernel
#print axioms block_01154
theorem block_01155 : blockCheck caseLookup 73920 Case1578.rowBlock01155=true := by decide +kernel
#print axioms block_01155
theorem block_01156 : blockCheck caseLookup 73984 Case1578.rowBlock01156=true := by decide +kernel
#print axioms block_01156
theorem block_01157 : blockCheck caseLookup 74048 Case1578.rowBlock01157=true := by decide +kernel
#print axioms block_01157
theorem block_01158 : blockCheck caseLookup 74112 Case1578.rowBlock01158=true := by decide +kernel
#print axioms block_01158
theorem block_01159 : blockCheck caseLookup 74176 Case1578.rowBlock01159=true := by decide +kernel
#print axioms block_01159
theorem block_01160 : blockCheck caseLookup 74240 Case1578.rowBlock01160=true := by decide +kernel
#print axioms block_01160
theorem block_01161 : blockCheck caseLookup 74304 Case1578.rowBlock01161=true := by decide +kernel
#print axioms block_01161
theorem block_01162 : blockCheck caseLookup 74368 Case1578.rowBlock01162=true := by decide +kernel
#print axioms block_01162
theorem block_01163 : blockCheck caseLookup 74432 Case1578.rowBlock01163=true := by decide +kernel
#print axioms block_01163
theorem block_01164 : blockCheck caseLookup 74496 Case1578.rowBlock01164=true := by decide +kernel
#print axioms block_01164
theorem block_01165 : blockCheck caseLookup 74560 Case1578.rowBlock01165=true := by decide +kernel
#print axioms block_01165
theorem block_01166 : blockCheck caseLookup 74624 Case1578.rowBlock01166=true := by decide +kernel
#print axioms block_01166
theorem block_01167 : blockCheck caseLookup 74688 Case1578.rowBlock01167=true := by decide +kernel
#print axioms block_01167
theorem block_01168 : blockCheck caseLookup 74752 Case1578.rowBlock01168=true := by decide +kernel
#print axioms block_01168
theorem block_01169 : blockCheck caseLookup 74816 Case1578.rowBlock01169=true := by decide +kernel
#print axioms block_01169
theorem block_01170 : blockCheck caseLookup 74880 Case1578.rowBlock01170=true := by decide +kernel
#print axioms block_01170
theorem block_01171 : blockCheck caseLookup 74944 Case1578.rowBlock01171=true := by decide +kernel
#print axioms block_01171
theorem block_01172 : blockCheck caseLookup 75008 Case1578.rowBlock01172=true := by decide +kernel
#print axioms block_01172
theorem block_01173 : blockCheck caseLookup 75072 Case1578.rowBlock01173=true := by decide +kernel
#print axioms block_01173
theorem block_01174 : blockCheck caseLookup 75136 Case1578.rowBlock01174=true := by decide +kernel
#print axioms block_01174
theorem block_01175 : blockCheck caseLookup 75200 Case1578.rowBlock01175=true := by decide +kernel
#print axioms block_01175
theorem block_01176 : blockCheck caseLookup 75264 Case1578.rowBlock01176=true := by decide +kernel
#print axioms block_01176
theorem block_01177 : blockCheck caseLookup 75328 Case1578.rowBlock01177=true := by decide +kernel
#print axioms block_01177
theorem block_01178 : blockCheck caseLookup 75392 Case1578.rowBlock01178=true := by decide +kernel
#print axioms block_01178
theorem block_01179 : blockCheck caseLookup 75456 Case1578.rowBlock01179=true := by decide +kernel
#print axioms block_01179
theorem block_01180 : blockCheck caseLookup 75520 Case1578.rowBlock01180=true := by decide +kernel
#print axioms block_01180
theorem block_01181 : blockCheck caseLookup 75584 Case1578.rowBlock01181=true := by decide +kernel
#print axioms block_01181
theorem block_01182 : blockCheck caseLookup 75648 Case1578.rowBlock01182=true := by decide +kernel
#print axioms block_01182
theorem block_01183 : blockCheck caseLookup 75712 Case1578.rowBlock01183=true := by decide +kernel
#print axioms block_01183
theorem block_01184 : blockCheck caseLookup 75776 Case1578.rowBlock01184=true := by decide +kernel
#print axioms block_01184
theorem block_01185 : blockCheck caseLookup 75840 Case1578.rowBlock01185=true := by decide +kernel
#print axioms block_01185
theorem block_01186 : blockCheck caseLookup 75904 Case1578.rowBlock01186=true := by decide +kernel
#print axioms block_01186
theorem block_01187 : blockCheck caseLookup 75968 Case1578.rowBlock01187=true := by decide +kernel
#print axioms block_01187
theorem block_01188 : blockCheck caseLookup 76032 Case1578.rowBlock01188=true := by decide +kernel
#print axioms block_01188
theorem block_01189 : blockCheck caseLookup 76096 Case1578.rowBlock01189=true := by decide +kernel
#print axioms block_01189
theorem block_01190 : blockCheck caseLookup 76160 Case1578.rowBlock01190=true := by decide +kernel
#print axioms block_01190
theorem block_01191 : blockCheck caseLookup 76224 Case1578.rowBlock01191=true := by decide +kernel
#print axioms block_01191
theorem block_01192 : blockCheck caseLookup 76288 Case1578.rowBlock01192=true := by decide +kernel
#print axioms block_01192
theorem block_01193 : blockCheck caseLookup 76352 Case1578.rowBlock01193=true := by decide +kernel
#print axioms block_01193
theorem block_01194 : blockCheck caseLookup 76416 Case1578.rowBlock01194=true := by decide +kernel
#print axioms block_01194
theorem block_01195 : blockCheck caseLookup 76480 Case1578.rowBlock01195=true := by decide +kernel
#print axioms block_01195
theorem block_01196 : blockCheck caseLookup 76544 Case1578.rowBlock01196=true := by decide +kernel
#print axioms block_01196
theorem block_01197 : blockCheck caseLookup 76608 Case1578.rowBlock01197=true := by decide +kernel
#print axioms block_01197
theorem block_01198 : blockCheck caseLookup 76672 Case1578.rowBlock01198=true := by decide +kernel
#print axioms block_01198
theorem block_01199 : blockCheck caseLookup 76736 Case1578.rowBlock01199=true := by decide +kernel
#print axioms block_01199
theorem block_01200 : blockCheck caseLookup 76800 Case1578.rowBlock01200=true := by decide +kernel
#print axioms block_01200
theorem block_01201 : blockCheck caseLookup 76864 Case1578.rowBlock01201=true := by decide +kernel
#print axioms block_01201
theorem block_01202 : blockCheck caseLookup 76928 Case1578.rowBlock01202=true := by decide +kernel
#print axioms block_01202
theorem block_01203 : blockCheck caseLookup 76992 Case1578.rowBlock01203=true := by decide +kernel
#print axioms block_01203
theorem block_01204 : blockCheck caseLookup 77056 Case1578.rowBlock01204=true := by decide +kernel
#print axioms block_01204
theorem block_01205 : blockCheck caseLookup 77120 Case1578.rowBlock01205=true := by decide +kernel
#print axioms block_01205
theorem block_01206 : blockCheck caseLookup 77184 Case1578.rowBlock01206=true := by decide +kernel
#print axioms block_01206
theorem block_01207 : blockCheck caseLookup 77248 Case1578.rowBlock01207=true := by decide +kernel
#print axioms block_01207
theorem block_01208 : blockCheck caseLookup 77312 Case1578.rowBlock01208=true := by decide +kernel
#print axioms block_01208
theorem block_01209 : blockCheck caseLookup 77376 Case1578.rowBlock01209=true := by decide +kernel
#print axioms block_01209
theorem block_01210 : blockCheck caseLookup 77440 Case1578.rowBlock01210=true := by decide +kernel
#print axioms block_01210
theorem block_01211 : blockCheck caseLookup 77504 Case1578.rowBlock01211=true := by decide +kernel
#print axioms block_01211
theorem block_01212 : blockCheck caseLookup 77568 Case1578.rowBlock01212=true := by decide +kernel
#print axioms block_01212
theorem block_01213 : blockCheck caseLookup 77632 Case1578.rowBlock01213=true := by decide +kernel
#print axioms block_01213
theorem block_01214 : blockCheck caseLookup 77696 Case1578.rowBlock01214=true := by decide +kernel
#print axioms block_01214
theorem block_01215 : blockCheck caseLookup 77760 Case1578.rowBlock01215=true := by decide +kernel
#print axioms block_01215
theorem block_01216 : blockCheck caseLookup 77824 Case1578.rowBlock01216=true := by decide +kernel
#print axioms block_01216
theorem block_01217 : blockCheck caseLookup 77888 Case1578.rowBlock01217=true := by decide +kernel
#print axioms block_01217
theorem block_01218 : blockCheck caseLookup 77952 Case1578.rowBlock01218=true := by decide +kernel
#print axioms block_01218
theorem block_01219 : blockCheck caseLookup 78016 Case1578.rowBlock01219=true := by decide +kernel
#print axioms block_01219
theorem block_01220 : blockCheck caseLookup 78080 Case1578.rowBlock01220=true := by decide +kernel
#print axioms block_01220
theorem block_01221 : blockCheck caseLookup 78144 Case1578.rowBlock01221=true := by decide +kernel
#print axioms block_01221
theorem block_01222 : blockCheck caseLookup 78208 Case1578.rowBlock01222=true := by decide +kernel
#print axioms block_01222
theorem block_01223 : blockCheck caseLookup 78272 Case1578.rowBlock01223=true := by decide +kernel
#print axioms block_01223
theorem block_01224 : blockCheck caseLookup 78336 Case1578.rowBlock01224=true := by decide +kernel
#print axioms block_01224
theorem block_01225 : blockCheck caseLookup 78400 Case1578.rowBlock01225=true := by decide +kernel
#print axioms block_01225
theorem block_01226 : blockCheck caseLookup 78464 Case1578.rowBlock01226=true := by decide +kernel
#print axioms block_01226
theorem block_01227 : blockCheck caseLookup 78528 Case1578.rowBlock01227=true := by decide +kernel
#print axioms block_01227
theorem block_01228 : blockCheck caseLookup 78592 Case1578.rowBlock01228=true := by decide +kernel
#print axioms block_01228
theorem block_01229 : blockCheck caseLookup 78656 Case1578.rowBlock01229=true := by decide +kernel
#print axioms block_01229
theorem block_01230 : blockCheck caseLookup 78720 Case1578.rowBlock01230=true := by decide +kernel
#print axioms block_01230
theorem block_01231 : blockCheck caseLookup 78784 Case1578.rowBlock01231=true := by decide +kernel
#print axioms block_01231
theorem block_01232 : blockCheck caseLookup 78848 Case1578.rowBlock01232=true := by decide +kernel
#print axioms block_01232
theorem block_01233 : blockCheck caseLookup 78912 Case1578.rowBlock01233=true := by decide +kernel
#print axioms block_01233
theorem block_01234 : blockCheck caseLookup 78976 Case1578.rowBlock01234=true := by decide +kernel
#print axioms block_01234
theorem block_01235 : blockCheck caseLookup 79040 Case1578.rowBlock01235=true := by decide +kernel
#print axioms block_01235
theorem block_01236 : blockCheck caseLookup 79104 Case1578.rowBlock01236=true := by decide +kernel
#print axioms block_01236
theorem block_01237 : blockCheck caseLookup 79168 Case1578.rowBlock01237=true := by decide +kernel
#print axioms block_01237
theorem block_01238 : blockCheck caseLookup 79232 Case1578.rowBlock01238=true := by decide +kernel
#print axioms block_01238
theorem block_01239 : blockCheck caseLookup 79296 Case1578.rowBlock01239=true := by decide +kernel
#print axioms block_01239
theorem block_01240 : blockCheck caseLookup 79360 Case1578.rowBlock01240=true := by decide +kernel
#print axioms block_01240
theorem block_01241 : blockCheck caseLookup 79424 Case1578.rowBlock01241=true := by decide +kernel
#print axioms block_01241
theorem block_01242 : blockCheck caseLookup 79488 Case1578.rowBlock01242=true := by decide +kernel
#print axioms block_01242
theorem block_01243 : blockCheck caseLookup 79552 Case1578.rowBlock01243=true := by decide +kernel
#print axioms block_01243
theorem block_01244 : blockCheck caseLookup 79616 Case1578.rowBlock01244=true := by decide +kernel
#print axioms block_01244
theorem block_01245 : blockCheck caseLookup 79680 Case1578.rowBlock01245=true := by decide +kernel
#print axioms block_01245
theorem block_01246 : blockCheck caseLookup 79744 Case1578.rowBlock01246=true := by decide +kernel
#print axioms block_01246
theorem block_01247 : blockCheck caseLookup 79808 Case1578.rowBlock01247=true := by decide +kernel
#print axioms block_01247
theorem block_01248 : blockCheck caseLookup 79872 Case1578.rowBlock01248=true := by decide +kernel
#print axioms block_01248
theorem block_01249 : blockCheck caseLookup 79936 Case1578.rowBlock01249=true := by decide +kernel
#print axioms block_01249
theorem block_01250 : blockCheck caseLookup 80000 Case1578.rowBlock01250=true := by decide +kernel
#print axioms block_01250
theorem block_01251 : blockCheck caseLookup 80064 Case1578.rowBlock01251=true := by decide +kernel
#print axioms block_01251
theorem block_01252 : blockCheck caseLookup 80128 Case1578.rowBlock01252=true := by decide +kernel
#print axioms block_01252
theorem block_01253 : blockCheck caseLookup 80192 Case1578.rowBlock01253=true := by decide +kernel
#print axioms block_01253
theorem block_01254 : blockCheck caseLookup 80256 Case1578.rowBlock01254=true := by decide +kernel
#print axioms block_01254
theorem block_01255 : blockCheck caseLookup 80320 Case1578.rowBlock01255=true := by decide +kernel
#print axioms block_01255
theorem block_01256 : blockCheck caseLookup 80384 Case1578.rowBlock01256=true := by decide +kernel
#print axioms block_01256
theorem block_01257 : blockCheck caseLookup 80448 Case1578.rowBlock01257=true := by decide +kernel
#print axioms block_01257
theorem block_01258 : blockCheck caseLookup 80512 Case1578.rowBlock01258=true := by decide +kernel
#print axioms block_01258
theorem block_01259 : blockCheck caseLookup 80576 Case1578.rowBlock01259=true := by decide +kernel
#print axioms block_01259
theorem block_01260 : blockCheck caseLookup 80640 Case1578.rowBlock01260=true := by decide +kernel
#print axioms block_01260
theorem block_01261 : blockCheck caseLookup 80704 Case1578.rowBlock01261=true := by decide +kernel
#print axioms block_01261
theorem block_01262 : blockCheck caseLookup 80768 Case1578.rowBlock01262=true := by decide +kernel
#print axioms block_01262
theorem block_01263 : blockCheck caseLookup 80832 Case1578.rowBlock01263=true := by decide +kernel
#print axioms block_01263
theorem block_01264 : blockCheck caseLookup 80896 Case1578.rowBlock01264=true := by decide +kernel
#print axioms block_01264
theorem block_01265 : blockCheck caseLookup 80960 Case1578.rowBlock01265=true := by decide +kernel
#print axioms block_01265
theorem block_01266 : blockCheck caseLookup 81024 Case1578.rowBlock01266=true := by decide +kernel
#print axioms block_01266
theorem block_01267 : blockCheck caseLookup 81088 Case1578.rowBlock01267=true := by decide +kernel
#print axioms block_01267
theorem block_01268 : blockCheck caseLookup 81152 Case1578.rowBlock01268=true := by decide +kernel
#print axioms block_01268
theorem block_01269 : blockCheck caseLookup 81216 Case1578.rowBlock01269=true := by decide +kernel
#print axioms block_01269
theorem block_01270 : blockCheck caseLookup 81280 Case1578.rowBlock01270=true := by decide +kernel
#print axioms block_01270
theorem block_01271 : blockCheck caseLookup 81344 Case1578.rowBlock01271=true := by decide +kernel
#print axioms block_01271
theorem block_01272 : blockCheck caseLookup 81408 Case1578.rowBlock01272=true := by decide +kernel
#print axioms block_01272
theorem block_01273 : blockCheck caseLookup 81472 Case1578.rowBlock01273=true := by decide +kernel
#print axioms block_01273
theorem block_01274 : blockCheck caseLookup 81536 Case1578.rowBlock01274=true := by decide +kernel
#print axioms block_01274
theorem block_01275 : blockCheck caseLookup 81600 Case1578.rowBlock01275=true := by decide +kernel
#print axioms block_01275
theorem block_01276 : blockCheck caseLookup 81664 Case1578.rowBlock01276=true := by decide +kernel
#print axioms block_01276
theorem block_01277 : blockCheck caseLookup 81728 Case1578.rowBlock01277=true := by decide +kernel
#print axioms block_01277
theorem block_01278 : blockCheck caseLookup 81792 Case1578.rowBlock01278=true := by decide +kernel
#print axioms block_01278
theorem block_01279 : blockCheck caseLookup 81856 Case1578.rowBlock01279=true := by decide +kernel
#print axioms block_01279
theorem block_01280 : blockCheck caseLookup 81920 Case1578.rowBlock01280=true := by decide +kernel
#print axioms block_01280
theorem block_01281 : blockCheck caseLookup 81984 Case1578.rowBlock01281=true := by decide +kernel
#print axioms block_01281
theorem block_01282 : blockCheck caseLookup 82048 Case1578.rowBlock01282=true := by decide +kernel
#print axioms block_01282
theorem block_01283 : blockCheck caseLookup 82112 Case1578.rowBlock01283=true := by decide +kernel
#print axioms block_01283
theorem block_01284 : blockCheck caseLookup 82176 Case1578.rowBlock01284=true := by decide +kernel
#print axioms block_01284
theorem block_01285 : blockCheck caseLookup 82240 Case1578.rowBlock01285=true := by decide +kernel
#print axioms block_01285
theorem block_01286 : blockCheck caseLookup 82304 Case1578.rowBlock01286=true := by decide +kernel
#print axioms block_01286
theorem block_01287 : blockCheck caseLookup 82368 Case1578.rowBlock01287=true := by decide +kernel
#print axioms block_01287
theorem block_01288 : blockCheck caseLookup 82432 Case1578.rowBlock01288=true := by decide +kernel
#print axioms block_01288
theorem block_01289 : blockCheck caseLookup 82496 Case1578.rowBlock01289=true := by decide +kernel
#print axioms block_01289
theorem block_01290 : blockCheck caseLookup 82560 Case1578.rowBlock01290=true := by decide +kernel
#print axioms block_01290
theorem block_01291 : blockCheck caseLookup 82624 Case1578.rowBlock01291=true := by decide +kernel
#print axioms block_01291
theorem block_01292 : blockCheck caseLookup 82688 Case1578.rowBlock01292=true := by decide +kernel
#print axioms block_01292
theorem block_01293 : blockCheck caseLookup 82752 Case1578.rowBlock01293=true := by decide +kernel
#print axioms block_01293
theorem block_01294 : blockCheck caseLookup 82816 Case1578.rowBlock01294=true := by decide +kernel
#print axioms block_01294
theorem block_01295 : blockCheck caseLookup 82880 Case1578.rowBlock01295=true := by decide +kernel
#print axioms block_01295
theorem block_01296 : blockCheck caseLookup 82944 Case1578.rowBlock01296=true := by decide +kernel
#print axioms block_01296
theorem block_01297 : blockCheck caseLookup 83008 Case1578.rowBlock01297=true := by decide +kernel
#print axioms block_01297
theorem block_01298 : blockCheck caseLookup 83072 Case1578.rowBlock01298=true := by decide +kernel
#print axioms block_01298
theorem block_01299 : blockCheck caseLookup 83136 Case1578.rowBlock01299=true := by decide +kernel
#print axioms block_01299
theorem block_01300 : blockCheck caseLookup 83200 Case1578.rowBlock01300=true := by decide +kernel
#print axioms block_01300
theorem block_01301 : blockCheck caseLookup 83264 Case1578.rowBlock01301=true := by decide +kernel
#print axioms block_01301
theorem block_01302 : blockCheck caseLookup 83328 Case1578.rowBlock01302=true := by decide +kernel
#print axioms block_01302
theorem block_01303 : blockCheck caseLookup 83392 Case1578.rowBlock01303=true := by decide +kernel
#print axioms block_01303
theorem block_01304 : blockCheck caseLookup 83456 Case1578.rowBlock01304=true := by decide +kernel
#print axioms block_01304
theorem block_01305 : blockCheck caseLookup 83520 Case1578.rowBlock01305=true := by decide +kernel
#print axioms block_01305
theorem block_01306 : blockCheck caseLookup 83584 Case1578.rowBlock01306=true := by decide +kernel
#print axioms block_01306
theorem block_01307 : blockCheck caseLookup 83648 Case1578.rowBlock01307=true := by decide +kernel
#print axioms block_01307
theorem block_01308 : blockCheck caseLookup 83712 Case1578.rowBlock01308=true := by decide +kernel
#print axioms block_01308
theorem block_01309 : blockCheck caseLookup 83776 Case1578.rowBlock01309=true := by decide +kernel
#print axioms block_01309
theorem block_01310 : blockCheck caseLookup 83840 Case1578.rowBlock01310=true := by decide +kernel
#print axioms block_01310
theorem block_01311 : blockCheck caseLookup 83904 Case1578.rowBlock01311=true := by decide +kernel
#print axioms block_01311
theorem block_01312 : blockCheck caseLookup 83968 Case1578.rowBlock01312=true := by decide +kernel
#print axioms block_01312
theorem block_01313 : blockCheck caseLookup 84032 Case1578.rowBlock01313=true := by decide +kernel
#print axioms block_01313
theorem block_01314 : blockCheck caseLookup 84096 Case1578.rowBlock01314=true := by decide +kernel
#print axioms block_01314
theorem block_01315 : blockCheck caseLookup 84160 Case1578.rowBlock01315=true := by decide +kernel
#print axioms block_01315
theorem block_01316 : blockCheck caseLookup 84224 Case1578.rowBlock01316=true := by decide +kernel
#print axioms block_01316
theorem block_01317 : blockCheck caseLookup 84288 Case1578.rowBlock01317=true := by decide +kernel
#print axioms block_01317
theorem block_01318 : blockCheck caseLookup 84352 Case1578.rowBlock01318=true := by decide +kernel
#print axioms block_01318
theorem block_01319 : blockCheck caseLookup 84416 Case1578.rowBlock01319=true := by decide +kernel
#print axioms block_01319
theorem block_01320 : blockCheck caseLookup 84480 Case1578.rowBlock01320=true := by decide +kernel
#print axioms block_01320
theorem block_01321 : blockCheck caseLookup 84544 Case1578.rowBlock01321=true := by decide +kernel
#print axioms block_01321
theorem block_01322 : blockCheck caseLookup 84608 Case1578.rowBlock01322=true := by decide +kernel
#print axioms block_01322
theorem block_01323 : blockCheck caseLookup 84672 Case1578.rowBlock01323=true := by decide +kernel
#print axioms block_01323
theorem block_01324 : blockCheck caseLookup 84736 Case1578.rowBlock01324=true := by decide +kernel
#print axioms block_01324
theorem block_01325 : blockCheck caseLookup 84800 Case1578.rowBlock01325=true := by decide +kernel
#print axioms block_01325
theorem block_01326 : blockCheck caseLookup 84864 Case1578.rowBlock01326=true := by decide +kernel
#print axioms block_01326
theorem block_01327 : blockCheck caseLookup 84928 Case1578.rowBlock01327=true := by decide +kernel
#print axioms block_01327
theorem block_01328 : blockCheck caseLookup 84992 Case1578.rowBlock01328=true := by decide +kernel
#print axioms block_01328
theorem block_01329 : blockCheck caseLookup 85056 Case1578.rowBlock01329=true := by decide +kernel
#print axioms block_01329
theorem block_01330 : blockCheck caseLookup 85120 Case1578.rowBlock01330=true := by decide +kernel
#print axioms block_01330
theorem block_01331 : blockCheck caseLookup 85184 Case1578.rowBlock01331=true := by decide +kernel
#print axioms block_01331
theorem block_01332 : blockCheck caseLookup 85248 Case1578.rowBlock01332=true := by decide +kernel
#print axioms block_01332
theorem block_01333 : blockCheck caseLookup 85312 Case1578.rowBlock01333=true := by decide +kernel
#print axioms block_01333
theorem block_01334 : blockCheck caseLookup 85376 Case1578.rowBlock01334=true := by decide +kernel
#print axioms block_01334
theorem block_01335 : blockCheck caseLookup 85440 Case1578.rowBlock01335=true := by decide +kernel
#print axioms block_01335
theorem block_01336 : blockCheck caseLookup 85504 Case1578.rowBlock01336=true := by decide +kernel
#print axioms block_01336
theorem block_01337 : blockCheck caseLookup 85568 Case1578.rowBlock01337=true := by decide +kernel
#print axioms block_01337
theorem block_01338 : blockCheck caseLookup 85632 Case1578.rowBlock01338=true := by decide +kernel
#print axioms block_01338
theorem block_01339 : blockCheck caseLookup 85696 Case1578.rowBlock01339=true := by decide +kernel
#print axioms block_01339
theorem block_01340 : blockCheck caseLookup 85760 Case1578.rowBlock01340=true := by decide +kernel
#print axioms block_01340
theorem block_01341 : blockCheck caseLookup 85824 Case1578.rowBlock01341=true := by decide +kernel
#print axioms block_01341
theorem block_01342 : blockCheck caseLookup 85888 Case1578.rowBlock01342=true := by decide +kernel
#print axioms block_01342
theorem block_01343 : blockCheck caseLookup 85952 Case1578.rowBlock01343=true := by decide +kernel
#print axioms block_01343
theorem block_01344 : blockCheck caseLookup 86016 Case1578.rowBlock01344=true := by decide +kernel
#print axioms block_01344
theorem block_01345 : blockCheck caseLookup 86080 Case1578.rowBlock01345=true := by decide +kernel
#print axioms block_01345
theorem block_01346 : blockCheck caseLookup 86144 Case1578.rowBlock01346=true := by decide +kernel
#print axioms block_01346
theorem block_01347 : blockCheck caseLookup 86208 Case1578.rowBlock01347=true := by decide +kernel
#print axioms block_01347
theorem block_01348 : blockCheck caseLookup 86272 Case1578.rowBlock01348=true := by decide +kernel
#print axioms block_01348
theorem block_01349 : blockCheck caseLookup 86336 Case1578.rowBlock01349=true := by decide +kernel
#print axioms block_01349
theorem block_01350 : blockCheck caseLookup 86400 Case1578.rowBlock01350=true := by decide +kernel
#print axioms block_01350
theorem block_01351 : blockCheck caseLookup 86464 Case1578.rowBlock01351=true := by decide +kernel
#print axioms block_01351
theorem block_01352 : blockCheck caseLookup 86528 Case1578.rowBlock01352=true := by decide +kernel
#print axioms block_01352
theorem block_01353 : blockCheck caseLookup 86592 Case1578.rowBlock01353=true := by decide +kernel
#print axioms block_01353
theorem block_01354 : blockCheck caseLookup 86656 Case1578.rowBlock01354=true := by decide +kernel
#print axioms block_01354
theorem block_01355 : blockCheck caseLookup 86720 Case1578.rowBlock01355=true := by decide +kernel
#print axioms block_01355
theorem block_01356 : blockCheck caseLookup 86784 Case1578.rowBlock01356=true := by decide +kernel
#print axioms block_01356
theorem block_01357 : blockCheck caseLookup 86848 Case1578.rowBlock01357=true := by decide +kernel
#print axioms block_01357
theorem block_01358 : blockCheck caseLookup 86912 Case1578.rowBlock01358=true := by decide +kernel
#print axioms block_01358
theorem block_01359 : blockCheck caseLookup 86976 Case1578.rowBlock01359=true := by decide +kernel
#print axioms block_01359
theorem block_01360 : blockCheck caseLookup 87040 Case1578.rowBlock01360=true := by decide +kernel
#print axioms block_01360
theorem block_01361 : blockCheck caseLookup 87104 Case1578.rowBlock01361=true := by decide +kernel
#print axioms block_01361
theorem block_01362 : blockCheck caseLookup 87168 Case1578.rowBlock01362=true := by decide +kernel
#print axioms block_01362
theorem block_01363 : blockCheck caseLookup 87232 Case1578.rowBlock01363=true := by decide +kernel
#print axioms block_01363
theorem block_01364 : blockCheck caseLookup 87296 Case1578.rowBlock01364=true := by decide +kernel
#print axioms block_01364
theorem block_01365 : blockCheck caseLookup 87360 Case1578.rowBlock01365=true := by decide +kernel
#print axioms block_01365
theorem block_01366 : blockCheck caseLookup 87424 Case1578.rowBlock01366=true := by decide +kernel
#print axioms block_01366
theorem block_01367 : blockCheck caseLookup 87488 Case1578.rowBlock01367=true := by decide +kernel
#print axioms block_01367
theorem block_01368 : blockCheck caseLookup 87552 Case1578.rowBlock01368=true := by decide +kernel
#print axioms block_01368
theorem block_01369 : blockCheck caseLookup 87616 Case1578.rowBlock01369=true := by decide +kernel
#print axioms block_01369
theorem block_01370 : blockCheck caseLookup 87680 Case1578.rowBlock01370=true := by decide +kernel
#print axioms block_01370
theorem block_01371 : blockCheck caseLookup 87744 Case1578.rowBlock01371=true := by decide +kernel
#print axioms block_01371
theorem block_01372 : blockCheck caseLookup 87808 Case1578.rowBlock01372=true := by decide +kernel
#print axioms block_01372
theorem block_01373 : blockCheck caseLookup 87872 Case1578.rowBlock01373=true := by decide +kernel
#print axioms block_01373
theorem block_01374 : blockCheck caseLookup 87936 Case1578.rowBlock01374=true := by decide +kernel
#print axioms block_01374
theorem block_01375 : blockCheck caseLookup 88000 Case1578.rowBlock01375=true := by decide +kernel
#print axioms block_01375
theorem block_01376 : blockCheck caseLookup 88064 Case1578.rowBlock01376=true := by decide +kernel
#print axioms block_01376
theorem block_01377 : blockCheck caseLookup 88128 Case1578.rowBlock01377=true := by decide +kernel
#print axioms block_01377
theorem block_01378 : blockCheck caseLookup 88192 Case1578.rowBlock01378=true := by decide +kernel
#print axioms block_01378
theorem block_01379 : blockCheck caseLookup 88256 Case1578.rowBlock01379=true := by decide +kernel
#print axioms block_01379
theorem block_01380 : blockCheck caseLookup 88320 Case1578.rowBlock01380=true := by decide +kernel
#print axioms block_01380
theorem block_01381 : blockCheck caseLookup 88384 Case1578.rowBlock01381=true := by decide +kernel
#print axioms block_01381
theorem block_01382 : blockCheck caseLookup 88448 Case1578.rowBlock01382=true := by decide +kernel
#print axioms block_01382
theorem block_01383 : blockCheck caseLookup 88512 Case1578.rowBlock01383=true := by decide +kernel
#print axioms block_01383
theorem block_01384 : blockCheck caseLookup 88576 Case1578.rowBlock01384=true := by decide +kernel
#print axioms block_01384
theorem block_01385 : blockCheck caseLookup 88640 Case1578.rowBlock01385=true := by decide +kernel
#print axioms block_01385
theorem block_01386 : blockCheck caseLookup 88704 Case1578.rowBlock01386=true := by decide +kernel
#print axioms block_01386
theorem block_01387 : blockCheck caseLookup 88768 Case1578.rowBlock01387=true := by decide +kernel
#print axioms block_01387
theorem block_01388 : blockCheck caseLookup 88832 Case1578.rowBlock01388=true := by decide +kernel
#print axioms block_01388
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1578.rowBlock b)=true := by
  change b<1389 at hb
  by_cases h694 : b<694
  ·
    by_cases h347 : b<347
    ·
      by_cases h173 : b<173
      ·
        by_cases h86 : b<86
        ·
          by_cases h43 : b<43
          ·
            by_cases h21 : b<21
            ·
              by_cases h10 : b<10
              ·
                by_cases h5 : b<5
                ·
                  by_cases h2 : b<2
                  ·
                    by_cases h1 : b<1
                    ·
                      have he : b=0 := by omega
                      subst b
                      change blockCheck caseLookup (64*0) Case1578.rowBlock00000=true
                      exact block_00000
                    ·
                      have he : b=1 := by omega
                      subst b
                      change blockCheck caseLookup (64*1) Case1578.rowBlock00001=true
                      exact block_00001
                  ·
                    by_cases h3 : b<3
                    ·
                      have he : b=2 := by omega
                      subst b
                      change blockCheck caseLookup (64*2) Case1578.rowBlock00002=true
                      exact block_00002
                    ·
                      by_cases h4 : b<4
                      ·
                        have he : b=3 := by omega
                        subst b
                        change blockCheck caseLookup (64*3) Case1578.rowBlock00003=true
                        exact block_00003
                      ·
                        have he : b=4 := by omega
                        subst b
                        change blockCheck caseLookup (64*4) Case1578.rowBlock00004=true
                        exact block_00004
                ·
                  by_cases h7 : b<7
                  ·
                    by_cases h6 : b<6
                    ·
                      have he : b=5 := by omega
                      subst b
                      change blockCheck caseLookup (64*5) Case1578.rowBlock00005=true
                      exact block_00005
                    ·
                      have he : b=6 := by omega
                      subst b
                      change blockCheck caseLookup (64*6) Case1578.rowBlock00006=true
                      exact block_00006
                  ·
                    by_cases h8 : b<8
                    ·
                      have he : b=7 := by omega
                      subst b
                      change blockCheck caseLookup (64*7) Case1578.rowBlock00007=true
                      exact block_00007
                    ·
                      by_cases h9 : b<9
                      ·
                        have he : b=8 := by omega
                        subst b
                        change blockCheck caseLookup (64*8) Case1578.rowBlock00008=true
                        exact block_00008
                      ·
                        have he : b=9 := by omega
                        subst b
                        change blockCheck caseLookup (64*9) Case1578.rowBlock00009=true
                        exact block_00009
              ·
                by_cases h15 : b<15
                ·
                  by_cases h12 : b<12
                  ·
                    by_cases h11 : b<11
                    ·
                      have he : b=10 := by omega
                      subst b
                      change blockCheck caseLookup (64*10) Case1578.rowBlock00010=true
                      exact block_00010
                    ·
                      have he : b=11 := by omega
                      subst b
                      change blockCheck caseLookup (64*11) Case1578.rowBlock00011=true
                      exact block_00011
                  ·
                    by_cases h13 : b<13
                    ·
                      have he : b=12 := by omega
                      subst b
                      change blockCheck caseLookup (64*12) Case1578.rowBlock00012=true
                      exact block_00012
                    ·
                      by_cases h14 : b<14
                      ·
                        have he : b=13 := by omega
                        subst b
                        change blockCheck caseLookup (64*13) Case1578.rowBlock00013=true
                        exact block_00013
                      ·
                        have he : b=14 := by omega
                        subst b
                        change blockCheck caseLookup (64*14) Case1578.rowBlock00014=true
                        exact block_00014
                ·
                  by_cases h18 : b<18
                  ·
                    by_cases h16 : b<16
                    ·
                      have he : b=15 := by omega
                      subst b
                      change blockCheck caseLookup (64*15) Case1578.rowBlock00015=true
                      exact block_00015
                    ·
                      by_cases h17 : b<17
                      ·
                        have he : b=16 := by omega
                        subst b
                        change blockCheck caseLookup (64*16) Case1578.rowBlock00016=true
                        exact block_00016
                      ·
                        have he : b=17 := by omega
                        subst b
                        change blockCheck caseLookup (64*17) Case1578.rowBlock00017=true
                        exact block_00017
                  ·
                    by_cases h19 : b<19
                    ·
                      have he : b=18 := by omega
                      subst b
                      change blockCheck caseLookup (64*18) Case1578.rowBlock00018=true
                      exact block_00018
                    ·
                      by_cases h20 : b<20
                      ·
                        have he : b=19 := by omega
                        subst b
                        change blockCheck caseLookup (64*19) Case1578.rowBlock00019=true
                        exact block_00019
                      ·
                        have he : b=20 := by omega
                        subst b
                        change blockCheck caseLookup (64*20) Case1578.rowBlock00020=true
                        exact block_00020
            ·
              by_cases h32 : b<32
              ·
                by_cases h26 : b<26
                ·
                  by_cases h23 : b<23
                  ·
                    by_cases h22 : b<22
                    ·
                      have he : b=21 := by omega
                      subst b
                      change blockCheck caseLookup (64*21) Case1578.rowBlock00021=true
                      exact block_00021
                    ·
                      have he : b=22 := by omega
                      subst b
                      change blockCheck caseLookup (64*22) Case1578.rowBlock00022=true
                      exact block_00022
                  ·
                    by_cases h24 : b<24
                    ·
                      have he : b=23 := by omega
                      subst b
                      change blockCheck caseLookup (64*23) Case1578.rowBlock00023=true
                      exact block_00023
                    ·
                      by_cases h25 : b<25
                      ·
                        have he : b=24 := by omega
                        subst b
                        change blockCheck caseLookup (64*24) Case1578.rowBlock00024=true
                        exact block_00024
                      ·
                        have he : b=25 := by omega
                        subst b
                        change blockCheck caseLookup (64*25) Case1578.rowBlock00025=true
                        exact block_00025
                ·
                  by_cases h29 : b<29
                  ·
                    by_cases h27 : b<27
                    ·
                      have he : b=26 := by omega
                      subst b
                      change blockCheck caseLookup (64*26) Case1578.rowBlock00026=true
                      exact block_00026
                    ·
                      by_cases h28 : b<28
                      ·
                        have he : b=27 := by omega
                        subst b
                        change blockCheck caseLookup (64*27) Case1578.rowBlock00027=true
                        exact block_00027
                      ·
                        have he : b=28 := by omega
                        subst b
                        change blockCheck caseLookup (64*28) Case1578.rowBlock00028=true
                        exact block_00028
                  ·
                    by_cases h30 : b<30
                    ·
                      have he : b=29 := by omega
                      subst b
                      change blockCheck caseLookup (64*29) Case1578.rowBlock00029=true
                      exact block_00029
                    ·
                      by_cases h31 : b<31
                      ·
                        have he : b=30 := by omega
                        subst b
                        change blockCheck caseLookup (64*30) Case1578.rowBlock00030=true
                        exact block_00030
                      ·
                        have he : b=31 := by omega
                        subst b
                        change blockCheck caseLookup (64*31) Case1578.rowBlock00031=true
                        exact block_00031
              ·
                by_cases h37 : b<37
                ·
                  by_cases h34 : b<34
                  ·
                    by_cases h33 : b<33
                    ·
                      have he : b=32 := by omega
                      subst b
                      change blockCheck caseLookup (64*32) Case1578.rowBlock00032=true
                      exact block_00032
                    ·
                      have he : b=33 := by omega
                      subst b
                      change blockCheck caseLookup (64*33) Case1578.rowBlock00033=true
                      exact block_00033
                  ·
                    by_cases h35 : b<35
                    ·
                      have he : b=34 := by omega
                      subst b
                      change blockCheck caseLookup (64*34) Case1578.rowBlock00034=true
                      exact block_00034
                    ·
                      by_cases h36 : b<36
                      ·
                        have he : b=35 := by omega
                        subst b
                        change blockCheck caseLookup (64*35) Case1578.rowBlock00035=true
                        exact block_00035
                      ·
                        have he : b=36 := by omega
                        subst b
                        change blockCheck caseLookup (64*36) Case1578.rowBlock00036=true
                        exact block_00036
                ·
                  by_cases h40 : b<40
                  ·
                    by_cases h38 : b<38
                    ·
                      have he : b=37 := by omega
                      subst b
                      change blockCheck caseLookup (64*37) Case1578.rowBlock00037=true
                      exact block_00037
                    ·
                      by_cases h39 : b<39
                      ·
                        have he : b=38 := by omega
                        subst b
                        change blockCheck caseLookup (64*38) Case1578.rowBlock00038=true
                        exact block_00038
                      ·
                        have he : b=39 := by omega
                        subst b
                        change blockCheck caseLookup (64*39) Case1578.rowBlock00039=true
                        exact block_00039
                  ·
                    by_cases h41 : b<41
                    ·
                      have he : b=40 := by omega
                      subst b
                      change blockCheck caseLookup (64*40) Case1578.rowBlock00040=true
                      exact block_00040
                    ·
                      by_cases h42 : b<42
                      ·
                        have he : b=41 := by omega
                        subst b
                        change blockCheck caseLookup (64*41) Case1578.rowBlock00041=true
                        exact block_00041
                      ·
                        have he : b=42 := by omega
                        subst b
                        change blockCheck caseLookup (64*42) Case1578.rowBlock00042=true
                        exact block_00042
          ·
            by_cases h64 : b<64
            ·
              by_cases h53 : b<53
              ·
                by_cases h48 : b<48
                ·
                  by_cases h45 : b<45
                  ·
                    by_cases h44 : b<44
                    ·
                      have he : b=43 := by omega
                      subst b
                      change blockCheck caseLookup (64*43) Case1578.rowBlock00043=true
                      exact block_00043
                    ·
                      have he : b=44 := by omega
                      subst b
                      change blockCheck caseLookup (64*44) Case1578.rowBlock00044=true
                      exact block_00044
                  ·
                    by_cases h46 : b<46
                    ·
                      have he : b=45 := by omega
                      subst b
                      change blockCheck caseLookup (64*45) Case1578.rowBlock00045=true
                      exact block_00045
                    ·
                      by_cases h47 : b<47
                      ·
                        have he : b=46 := by omega
                        subst b
                        change blockCheck caseLookup (64*46) Case1578.rowBlock00046=true
                        exact block_00046
                      ·
                        have he : b=47 := by omega
                        subst b
                        change blockCheck caseLookup (64*47) Case1578.rowBlock00047=true
                        exact block_00047
                ·
                  by_cases h50 : b<50
                  ·
                    by_cases h49 : b<49
                    ·
                      have he : b=48 := by omega
                      subst b
                      change blockCheck caseLookup (64*48) Case1578.rowBlock00048=true
                      exact block_00048
                    ·
                      have he : b=49 := by omega
                      subst b
                      change blockCheck caseLookup (64*49) Case1578.rowBlock00049=true
                      exact block_00049
                  ·
                    by_cases h51 : b<51
                    ·
                      have he : b=50 := by omega
                      subst b
                      change blockCheck caseLookup (64*50) Case1578.rowBlock00050=true
                      exact block_00050
                    ·
                      by_cases h52 : b<52
                      ·
                        have he : b=51 := by omega
                        subst b
                        change blockCheck caseLookup (64*51) Case1578.rowBlock00051=true
                        exact block_00051
                      ·
                        have he : b=52 := by omega
                        subst b
                        change blockCheck caseLookup (64*52) Case1578.rowBlock00052=true
                        exact block_00052
              ·
                by_cases h58 : b<58
                ·
                  by_cases h55 : b<55
                  ·
                    by_cases h54 : b<54
                    ·
                      have he : b=53 := by omega
                      subst b
                      change blockCheck caseLookup (64*53) Case1578.rowBlock00053=true
                      exact block_00053
                    ·
                      have he : b=54 := by omega
                      subst b
                      change blockCheck caseLookup (64*54) Case1578.rowBlock00054=true
                      exact block_00054
                  ·
                    by_cases h56 : b<56
                    ·
                      have he : b=55 := by omega
                      subst b
                      change blockCheck caseLookup (64*55) Case1578.rowBlock00055=true
                      exact block_00055
                    ·
                      by_cases h57 : b<57
                      ·
                        have he : b=56 := by omega
                        subst b
                        change blockCheck caseLookup (64*56) Case1578.rowBlock00056=true
                        exact block_00056
                      ·
                        have he : b=57 := by omega
                        subst b
                        change blockCheck caseLookup (64*57) Case1578.rowBlock00057=true
                        exact block_00057
                ·
                  by_cases h61 : b<61
                  ·
                    by_cases h59 : b<59
                    ·
                      have he : b=58 := by omega
                      subst b
                      change blockCheck caseLookup (64*58) Case1578.rowBlock00058=true
                      exact block_00058
                    ·
                      by_cases h60 : b<60
                      ·
                        have he : b=59 := by omega
                        subst b
                        change blockCheck caseLookup (64*59) Case1578.rowBlock00059=true
                        exact block_00059
                      ·
                        have he : b=60 := by omega
                        subst b
                        change blockCheck caseLookup (64*60) Case1578.rowBlock00060=true
                        exact block_00060
                  ·
                    by_cases h62 : b<62
                    ·
                      have he : b=61 := by omega
                      subst b
                      change blockCheck caseLookup (64*61) Case1578.rowBlock00061=true
                      exact block_00061
                    ·
                      by_cases h63 : b<63
                      ·
                        have he : b=62 := by omega
                        subst b
                        change blockCheck caseLookup (64*62) Case1578.rowBlock00062=true
                        exact block_00062
                      ·
                        have he : b=63 := by omega
                        subst b
                        change blockCheck caseLookup (64*63) Case1578.rowBlock00063=true
                        exact block_00063
            ·
              by_cases h75 : b<75
              ·
                by_cases h69 : b<69
                ·
                  by_cases h66 : b<66
                  ·
                    by_cases h65 : b<65
                    ·
                      have he : b=64 := by omega
                      subst b
                      change blockCheck caseLookup (64*64) Case1578.rowBlock00064=true
                      exact block_00064
                    ·
                      have he : b=65 := by omega
                      subst b
                      change blockCheck caseLookup (64*65) Case1578.rowBlock00065=true
                      exact block_00065
                  ·
                    by_cases h67 : b<67
                    ·
                      have he : b=66 := by omega
                      subst b
                      change blockCheck caseLookup (64*66) Case1578.rowBlock00066=true
                      exact block_00066
                    ·
                      by_cases h68 : b<68
                      ·
                        have he : b=67 := by omega
                        subst b
                        change blockCheck caseLookup (64*67) Case1578.rowBlock00067=true
                        exact block_00067
                      ·
                        have he : b=68 := by omega
                        subst b
                        change blockCheck caseLookup (64*68) Case1578.rowBlock00068=true
                        exact block_00068
                ·
                  by_cases h72 : b<72
                  ·
                    by_cases h70 : b<70
                    ·
                      have he : b=69 := by omega
                      subst b
                      change blockCheck caseLookup (64*69) Case1578.rowBlock00069=true
                      exact block_00069
                    ·
                      by_cases h71 : b<71
                      ·
                        have he : b=70 := by omega
                        subst b
                        change blockCheck caseLookup (64*70) Case1578.rowBlock00070=true
                        exact block_00070
                      ·
                        have he : b=71 := by omega
                        subst b
                        change blockCheck caseLookup (64*71) Case1578.rowBlock00071=true
                        exact block_00071
                  ·
                    by_cases h73 : b<73
                    ·
                      have he : b=72 := by omega
                      subst b
                      change blockCheck caseLookup (64*72) Case1578.rowBlock00072=true
                      exact block_00072
                    ·
                      by_cases h74 : b<74
                      ·
                        have he : b=73 := by omega
                        subst b
                        change blockCheck caseLookup (64*73) Case1578.rowBlock00073=true
                        exact block_00073
                      ·
                        have he : b=74 := by omega
                        subst b
                        change blockCheck caseLookup (64*74) Case1578.rowBlock00074=true
                        exact block_00074
              ·
                by_cases h80 : b<80
                ·
                  by_cases h77 : b<77
                  ·
                    by_cases h76 : b<76
                    ·
                      have he : b=75 := by omega
                      subst b
                      change blockCheck caseLookup (64*75) Case1578.rowBlock00075=true
                      exact block_00075
                    ·
                      have he : b=76 := by omega
                      subst b
                      change blockCheck caseLookup (64*76) Case1578.rowBlock00076=true
                      exact block_00076
                  ·
                    by_cases h78 : b<78
                    ·
                      have he : b=77 := by omega
                      subst b
                      change blockCheck caseLookup (64*77) Case1578.rowBlock00077=true
                      exact block_00077
                    ·
                      by_cases h79 : b<79
                      ·
                        have he : b=78 := by omega
                        subst b
                        change blockCheck caseLookup (64*78) Case1578.rowBlock00078=true
                        exact block_00078
                      ·
                        have he : b=79 := by omega
                        subst b
                        change blockCheck caseLookup (64*79) Case1578.rowBlock00079=true
                        exact block_00079
                ·
                  by_cases h83 : b<83
                  ·
                    by_cases h81 : b<81
                    ·
                      have he : b=80 := by omega
                      subst b
                      change blockCheck caseLookup (64*80) Case1578.rowBlock00080=true
                      exact block_00080
                    ·
                      by_cases h82 : b<82
                      ·
                        have he : b=81 := by omega
                        subst b
                        change blockCheck caseLookup (64*81) Case1578.rowBlock00081=true
                        exact block_00081
                      ·
                        have he : b=82 := by omega
                        subst b
                        change blockCheck caseLookup (64*82) Case1578.rowBlock00082=true
                        exact block_00082
                  ·
                    by_cases h84 : b<84
                    ·
                      have he : b=83 := by omega
                      subst b
                      change blockCheck caseLookup (64*83) Case1578.rowBlock00083=true
                      exact block_00083
                    ·
                      by_cases h85 : b<85
                      ·
                        have he : b=84 := by omega
                        subst b
                        change blockCheck caseLookup (64*84) Case1578.rowBlock00084=true
                        exact block_00084
                      ·
                        have he : b=85 := by omega
                        subst b
                        change blockCheck caseLookup (64*85) Case1578.rowBlock00085=true
                        exact block_00085
        ·
          by_cases h129 : b<129
          ·
            by_cases h107 : b<107
            ·
              by_cases h96 : b<96
              ·
                by_cases h91 : b<91
                ·
                  by_cases h88 : b<88
                  ·
                    by_cases h87 : b<87
                    ·
                      have he : b=86 := by omega
                      subst b
                      change blockCheck caseLookup (64*86) Case1578.rowBlock00086=true
                      exact block_00086
                    ·
                      have he : b=87 := by omega
                      subst b
                      change blockCheck caseLookup (64*87) Case1578.rowBlock00087=true
                      exact block_00087
                  ·
                    by_cases h89 : b<89
                    ·
                      have he : b=88 := by omega
                      subst b
                      change blockCheck caseLookup (64*88) Case1578.rowBlock00088=true
                      exact block_00088
                    ·
                      by_cases h90 : b<90
                      ·
                        have he : b=89 := by omega
                        subst b
                        change blockCheck caseLookup (64*89) Case1578.rowBlock00089=true
                        exact block_00089
                      ·
                        have he : b=90 := by omega
                        subst b
                        change blockCheck caseLookup (64*90) Case1578.rowBlock00090=true
                        exact block_00090
                ·
                  by_cases h93 : b<93
                  ·
                    by_cases h92 : b<92
                    ·
                      have he : b=91 := by omega
                      subst b
                      change blockCheck caseLookup (64*91) Case1578.rowBlock00091=true
                      exact block_00091
                    ·
                      have he : b=92 := by omega
                      subst b
                      change blockCheck caseLookup (64*92) Case1578.rowBlock00092=true
                      exact block_00092
                  ·
                    by_cases h94 : b<94
                    ·
                      have he : b=93 := by omega
                      subst b
                      change blockCheck caseLookup (64*93) Case1578.rowBlock00093=true
                      exact block_00093
                    ·
                      by_cases h95 : b<95
                      ·
                        have he : b=94 := by omega
                        subst b
                        change blockCheck caseLookup (64*94) Case1578.rowBlock00094=true
                        exact block_00094
                      ·
                        have he : b=95 := by omega
                        subst b
                        change blockCheck caseLookup (64*95) Case1578.rowBlock00095=true
                        exact block_00095
              ·
                by_cases h101 : b<101
                ·
                  by_cases h98 : b<98
                  ·
                    by_cases h97 : b<97
                    ·
                      have he : b=96 := by omega
                      subst b
                      change blockCheck caseLookup (64*96) Case1578.rowBlock00096=true
                      exact block_00096
                    ·
                      have he : b=97 := by omega
                      subst b
                      change blockCheck caseLookup (64*97) Case1578.rowBlock00097=true
                      exact block_00097
                  ·
                    by_cases h99 : b<99
                    ·
                      have he : b=98 := by omega
                      subst b
                      change blockCheck caseLookup (64*98) Case1578.rowBlock00098=true
                      exact block_00098
                    ·
                      by_cases h100 : b<100
                      ·
                        have he : b=99 := by omega
                        subst b
                        change blockCheck caseLookup (64*99) Case1578.rowBlock00099=true
                        exact block_00099
                      ·
                        have he : b=100 := by omega
                        subst b
                        change blockCheck caseLookup (64*100) Case1578.rowBlock00100=true
                        exact block_00100
                ·
                  by_cases h104 : b<104
                  ·
                    by_cases h102 : b<102
                    ·
                      have he : b=101 := by omega
                      subst b
                      change blockCheck caseLookup (64*101) Case1578.rowBlock00101=true
                      exact block_00101
                    ·
                      by_cases h103 : b<103
                      ·
                        have he : b=102 := by omega
                        subst b
                        change blockCheck caseLookup (64*102) Case1578.rowBlock00102=true
                        exact block_00102
                      ·
                        have he : b=103 := by omega
                        subst b
                        change blockCheck caseLookup (64*103) Case1578.rowBlock00103=true
                        exact block_00103
                  ·
                    by_cases h105 : b<105
                    ·
                      have he : b=104 := by omega
                      subst b
                      change blockCheck caseLookup (64*104) Case1578.rowBlock00104=true
                      exact block_00104
                    ·
                      by_cases h106 : b<106
                      ·
                        have he : b=105 := by omega
                        subst b
                        change blockCheck caseLookup (64*105) Case1578.rowBlock00105=true
                        exact block_00105
                      ·
                        have he : b=106 := by omega
                        subst b
                        change blockCheck caseLookup (64*106) Case1578.rowBlock00106=true
                        exact block_00106
            ·
              by_cases h118 : b<118
              ·
                by_cases h112 : b<112
                ·
                  by_cases h109 : b<109
                  ·
                    by_cases h108 : b<108
                    ·
                      have he : b=107 := by omega
                      subst b
                      change blockCheck caseLookup (64*107) Case1578.rowBlock00107=true
                      exact block_00107
                    ·
                      have he : b=108 := by omega
                      subst b
                      change blockCheck caseLookup (64*108) Case1578.rowBlock00108=true
                      exact block_00108
                  ·
                    by_cases h110 : b<110
                    ·
                      have he : b=109 := by omega
                      subst b
                      change blockCheck caseLookup (64*109) Case1578.rowBlock00109=true
                      exact block_00109
                    ·
                      by_cases h111 : b<111
                      ·
                        have he : b=110 := by omega
                        subst b
                        change blockCheck caseLookup (64*110) Case1578.rowBlock00110=true
                        exact block_00110
                      ·
                        have he : b=111 := by omega
                        subst b
                        change blockCheck caseLookup (64*111) Case1578.rowBlock00111=true
                        exact block_00111
                ·
                  by_cases h115 : b<115
                  ·
                    by_cases h113 : b<113
                    ·
                      have he : b=112 := by omega
                      subst b
                      change blockCheck caseLookup (64*112) Case1578.rowBlock00112=true
                      exact block_00112
                    ·
                      by_cases h114 : b<114
                      ·
                        have he : b=113 := by omega
                        subst b
                        change blockCheck caseLookup (64*113) Case1578.rowBlock00113=true
                        exact block_00113
                      ·
                        have he : b=114 := by omega
                        subst b
                        change blockCheck caseLookup (64*114) Case1578.rowBlock00114=true
                        exact block_00114
                  ·
                    by_cases h116 : b<116
                    ·
                      have he : b=115 := by omega
                      subst b
                      change blockCheck caseLookup (64*115) Case1578.rowBlock00115=true
                      exact block_00115
                    ·
                      by_cases h117 : b<117
                      ·
                        have he : b=116 := by omega
                        subst b
                        change blockCheck caseLookup (64*116) Case1578.rowBlock00116=true
                        exact block_00116
                      ·
                        have he : b=117 := by omega
                        subst b
                        change blockCheck caseLookup (64*117) Case1578.rowBlock00117=true
                        exact block_00117
              ·
                by_cases h123 : b<123
                ·
                  by_cases h120 : b<120
                  ·
                    by_cases h119 : b<119
                    ·
                      have he : b=118 := by omega
                      subst b
                      change blockCheck caseLookup (64*118) Case1578.rowBlock00118=true
                      exact block_00118
                    ·
                      have he : b=119 := by omega
                      subst b
                      change blockCheck caseLookup (64*119) Case1578.rowBlock00119=true
                      exact block_00119
                  ·
                    by_cases h121 : b<121
                    ·
                      have he : b=120 := by omega
                      subst b
                      change blockCheck caseLookup (64*120) Case1578.rowBlock00120=true
                      exact block_00120
                    ·
                      by_cases h122 : b<122
                      ·
                        have he : b=121 := by omega
                        subst b
                        change blockCheck caseLookup (64*121) Case1578.rowBlock00121=true
                        exact block_00121
                      ·
                        have he : b=122 := by omega
                        subst b
                        change blockCheck caseLookup (64*122) Case1578.rowBlock00122=true
                        exact block_00122
                ·
                  by_cases h126 : b<126
                  ·
                    by_cases h124 : b<124
                    ·
                      have he : b=123 := by omega
                      subst b
                      change blockCheck caseLookup (64*123) Case1578.rowBlock00123=true
                      exact block_00123
                    ·
                      by_cases h125 : b<125
                      ·
                        have he : b=124 := by omega
                        subst b
                        change blockCheck caseLookup (64*124) Case1578.rowBlock00124=true
                        exact block_00124
                      ·
                        have he : b=125 := by omega
                        subst b
                        change blockCheck caseLookup (64*125) Case1578.rowBlock00125=true
                        exact block_00125
                  ·
                    by_cases h127 : b<127
                    ·
                      have he : b=126 := by omega
                      subst b
                      change blockCheck caseLookup (64*126) Case1578.rowBlock00126=true
                      exact block_00126
                    ·
                      by_cases h128 : b<128
                      ·
                        have he : b=127 := by omega
                        subst b
                        change blockCheck caseLookup (64*127) Case1578.rowBlock00127=true
                        exact block_00127
                      ·
                        have he : b=128 := by omega
                        subst b
                        change blockCheck caseLookup (64*128) Case1578.rowBlock00128=true
                        exact block_00128
          ·
            by_cases h151 : b<151
            ·
              by_cases h140 : b<140
              ·
                by_cases h134 : b<134
                ·
                  by_cases h131 : b<131
                  ·
                    by_cases h130 : b<130
                    ·
                      have he : b=129 := by omega
                      subst b
                      change blockCheck caseLookup (64*129) Case1578.rowBlock00129=true
                      exact block_00129
                    ·
                      have he : b=130 := by omega
                      subst b
                      change blockCheck caseLookup (64*130) Case1578.rowBlock00130=true
                      exact block_00130
                  ·
                    by_cases h132 : b<132
                    ·
                      have he : b=131 := by omega
                      subst b
                      change blockCheck caseLookup (64*131) Case1578.rowBlock00131=true
                      exact block_00131
                    ·
                      by_cases h133 : b<133
                      ·
                        have he : b=132 := by omega
                        subst b
                        change blockCheck caseLookup (64*132) Case1578.rowBlock00132=true
                        exact block_00132
                      ·
                        have he : b=133 := by omega
                        subst b
                        change blockCheck caseLookup (64*133) Case1578.rowBlock00133=true
                        exact block_00133
                ·
                  by_cases h137 : b<137
                  ·
                    by_cases h135 : b<135
                    ·
                      have he : b=134 := by omega
                      subst b
                      change blockCheck caseLookup (64*134) Case1578.rowBlock00134=true
                      exact block_00134
                    ·
                      by_cases h136 : b<136
                      ·
                        have he : b=135 := by omega
                        subst b
                        change blockCheck caseLookup (64*135) Case1578.rowBlock00135=true
                        exact block_00135
                      ·
                        have he : b=136 := by omega
                        subst b
                        change blockCheck caseLookup (64*136) Case1578.rowBlock00136=true
                        exact block_00136
                  ·
                    by_cases h138 : b<138
                    ·
                      have he : b=137 := by omega
                      subst b
                      change blockCheck caseLookup (64*137) Case1578.rowBlock00137=true
                      exact block_00137
                    ·
                      by_cases h139 : b<139
                      ·
                        have he : b=138 := by omega
                        subst b
                        change blockCheck caseLookup (64*138) Case1578.rowBlock00138=true
                        exact block_00138
                      ·
                        have he : b=139 := by omega
                        subst b
                        change blockCheck caseLookup (64*139) Case1578.rowBlock00139=true
                        exact block_00139
              ·
                by_cases h145 : b<145
                ·
                  by_cases h142 : b<142
                  ·
                    by_cases h141 : b<141
                    ·
                      have he : b=140 := by omega
                      subst b
                      change blockCheck caseLookup (64*140) Case1578.rowBlock00140=true
                      exact block_00140
                    ·
                      have he : b=141 := by omega
                      subst b
                      change blockCheck caseLookup (64*141) Case1578.rowBlock00141=true
                      exact block_00141
                  ·
                    by_cases h143 : b<143
                    ·
                      have he : b=142 := by omega
                      subst b
                      change blockCheck caseLookup (64*142) Case1578.rowBlock00142=true
                      exact block_00142
                    ·
                      by_cases h144 : b<144
                      ·
                        have he : b=143 := by omega
                        subst b
                        change blockCheck caseLookup (64*143) Case1578.rowBlock00143=true
                        exact block_00143
                      ·
                        have he : b=144 := by omega
                        subst b
                        change blockCheck caseLookup (64*144) Case1578.rowBlock00144=true
                        exact block_00144
                ·
                  by_cases h148 : b<148
                  ·
                    by_cases h146 : b<146
                    ·
                      have he : b=145 := by omega
                      subst b
                      change blockCheck caseLookup (64*145) Case1578.rowBlock00145=true
                      exact block_00145
                    ·
                      by_cases h147 : b<147
                      ·
                        have he : b=146 := by omega
                        subst b
                        change blockCheck caseLookup (64*146) Case1578.rowBlock00146=true
                        exact block_00146
                      ·
                        have he : b=147 := by omega
                        subst b
                        change blockCheck caseLookup (64*147) Case1578.rowBlock00147=true
                        exact block_00147
                  ·
                    by_cases h149 : b<149
                    ·
                      have he : b=148 := by omega
                      subst b
                      change blockCheck caseLookup (64*148) Case1578.rowBlock00148=true
                      exact block_00148
                    ·
                      by_cases h150 : b<150
                      ·
                        have he : b=149 := by omega
                        subst b
                        change blockCheck caseLookup (64*149) Case1578.rowBlock00149=true
                        exact block_00149
                      ·
                        have he : b=150 := by omega
                        subst b
                        change blockCheck caseLookup (64*150) Case1578.rowBlock00150=true
                        exact block_00150
            ·
              by_cases h162 : b<162
              ·
                by_cases h156 : b<156
                ·
                  by_cases h153 : b<153
                  ·
                    by_cases h152 : b<152
                    ·
                      have he : b=151 := by omega
                      subst b
                      change blockCheck caseLookup (64*151) Case1578.rowBlock00151=true
                      exact block_00151
                    ·
                      have he : b=152 := by omega
                      subst b
                      change blockCheck caseLookup (64*152) Case1578.rowBlock00152=true
                      exact block_00152
                  ·
                    by_cases h154 : b<154
                    ·
                      have he : b=153 := by omega
                      subst b
                      change blockCheck caseLookup (64*153) Case1578.rowBlock00153=true
                      exact block_00153
                    ·
                      by_cases h155 : b<155
                      ·
                        have he : b=154 := by omega
                        subst b
                        change blockCheck caseLookup (64*154) Case1578.rowBlock00154=true
                        exact block_00154
                      ·
                        have he : b=155 := by omega
                        subst b
                        change blockCheck caseLookup (64*155) Case1578.rowBlock00155=true
                        exact block_00155
                ·
                  by_cases h159 : b<159
                  ·
                    by_cases h157 : b<157
                    ·
                      have he : b=156 := by omega
                      subst b
                      change blockCheck caseLookup (64*156) Case1578.rowBlock00156=true
                      exact block_00156
                    ·
                      by_cases h158 : b<158
                      ·
                        have he : b=157 := by omega
                        subst b
                        change blockCheck caseLookup (64*157) Case1578.rowBlock00157=true
                        exact block_00157
                      ·
                        have he : b=158 := by omega
                        subst b
                        change blockCheck caseLookup (64*158) Case1578.rowBlock00158=true
                        exact block_00158
                  ·
                    by_cases h160 : b<160
                    ·
                      have he : b=159 := by omega
                      subst b
                      change blockCheck caseLookup (64*159) Case1578.rowBlock00159=true
                      exact block_00159
                    ·
                      by_cases h161 : b<161
                      ·
                        have he : b=160 := by omega
                        subst b
                        change blockCheck caseLookup (64*160) Case1578.rowBlock00160=true
                        exact block_00160
                      ·
                        have he : b=161 := by omega
                        subst b
                        change blockCheck caseLookup (64*161) Case1578.rowBlock00161=true
                        exact block_00161
              ·
                by_cases h167 : b<167
                ·
                  by_cases h164 : b<164
                  ·
                    by_cases h163 : b<163
                    ·
                      have he : b=162 := by omega
                      subst b
                      change blockCheck caseLookup (64*162) Case1578.rowBlock00162=true
                      exact block_00162
                    ·
                      have he : b=163 := by omega
                      subst b
                      change blockCheck caseLookup (64*163) Case1578.rowBlock00163=true
                      exact block_00163
                  ·
                    by_cases h165 : b<165
                    ·
                      have he : b=164 := by omega
                      subst b
                      change blockCheck caseLookup (64*164) Case1578.rowBlock00164=true
                      exact block_00164
                    ·
                      by_cases h166 : b<166
                      ·
                        have he : b=165 := by omega
                        subst b
                        change blockCheck caseLookup (64*165) Case1578.rowBlock00165=true
                        exact block_00165
                      ·
                        have he : b=166 := by omega
                        subst b
                        change blockCheck caseLookup (64*166) Case1578.rowBlock00166=true
                        exact block_00166
                ·
                  by_cases h170 : b<170
                  ·
                    by_cases h168 : b<168
                    ·
                      have he : b=167 := by omega
                      subst b
                      change blockCheck caseLookup (64*167) Case1578.rowBlock00167=true
                      exact block_00167
                    ·
                      by_cases h169 : b<169
                      ·
                        have he : b=168 := by omega
                        subst b
                        change blockCheck caseLookup (64*168) Case1578.rowBlock00168=true
                        exact block_00168
                      ·
                        have he : b=169 := by omega
                        subst b
                        change blockCheck caseLookup (64*169) Case1578.rowBlock00169=true
                        exact block_00169
                  ·
                    by_cases h171 : b<171
                    ·
                      have he : b=170 := by omega
                      subst b
                      change blockCheck caseLookup (64*170) Case1578.rowBlock00170=true
                      exact block_00170
                    ·
                      by_cases h172 : b<172
                      ·
                        have he : b=171 := by omega
                        subst b
                        change blockCheck caseLookup (64*171) Case1578.rowBlock00171=true
                        exact block_00171
                      ·
                        have he : b=172 := by omega
                        subst b
                        change blockCheck caseLookup (64*172) Case1578.rowBlock00172=true
                        exact block_00172
      ·
        by_cases h260 : b<260
        ·
          by_cases h216 : b<216
          ·
            by_cases h194 : b<194
            ·
              by_cases h183 : b<183
              ·
                by_cases h178 : b<178
                ·
                  by_cases h175 : b<175
                  ·
                    by_cases h174 : b<174
                    ·
                      have he : b=173 := by omega
                      subst b
                      change blockCheck caseLookup (64*173) Case1578.rowBlock00173=true
                      exact block_00173
                    ·
                      have he : b=174 := by omega
                      subst b
                      change blockCheck caseLookup (64*174) Case1578.rowBlock00174=true
                      exact block_00174
                  ·
                    by_cases h176 : b<176
                    ·
                      have he : b=175 := by omega
                      subst b
                      change blockCheck caseLookup (64*175) Case1578.rowBlock00175=true
                      exact block_00175
                    ·
                      by_cases h177 : b<177
                      ·
                        have he : b=176 := by omega
                        subst b
                        change blockCheck caseLookup (64*176) Case1578.rowBlock00176=true
                        exact block_00176
                      ·
                        have he : b=177 := by omega
                        subst b
                        change blockCheck caseLookup (64*177) Case1578.rowBlock00177=true
                        exact block_00177
                ·
                  by_cases h180 : b<180
                  ·
                    by_cases h179 : b<179
                    ·
                      have he : b=178 := by omega
                      subst b
                      change blockCheck caseLookup (64*178) Case1578.rowBlock00178=true
                      exact block_00178
                    ·
                      have he : b=179 := by omega
                      subst b
                      change blockCheck caseLookup (64*179) Case1578.rowBlock00179=true
                      exact block_00179
                  ·
                    by_cases h181 : b<181
                    ·
                      have he : b=180 := by omega
                      subst b
                      change blockCheck caseLookup (64*180) Case1578.rowBlock00180=true
                      exact block_00180
                    ·
                      by_cases h182 : b<182
                      ·
                        have he : b=181 := by omega
                        subst b
                        change blockCheck caseLookup (64*181) Case1578.rowBlock00181=true
                        exact block_00181
                      ·
                        have he : b=182 := by omega
                        subst b
                        change blockCheck caseLookup (64*182) Case1578.rowBlock00182=true
                        exact block_00182
              ·
                by_cases h188 : b<188
                ·
                  by_cases h185 : b<185
                  ·
                    by_cases h184 : b<184
                    ·
                      have he : b=183 := by omega
                      subst b
                      change blockCheck caseLookup (64*183) Case1578.rowBlock00183=true
                      exact block_00183
                    ·
                      have he : b=184 := by omega
                      subst b
                      change blockCheck caseLookup (64*184) Case1578.rowBlock00184=true
                      exact block_00184
                  ·
                    by_cases h186 : b<186
                    ·
                      have he : b=185 := by omega
                      subst b
                      change blockCheck caseLookup (64*185) Case1578.rowBlock00185=true
                      exact block_00185
                    ·
                      by_cases h187 : b<187
                      ·
                        have he : b=186 := by omega
                        subst b
                        change blockCheck caseLookup (64*186) Case1578.rowBlock00186=true
                        exact block_00186
                      ·
                        have he : b=187 := by omega
                        subst b
                        change blockCheck caseLookup (64*187) Case1578.rowBlock00187=true
                        exact block_00187
                ·
                  by_cases h191 : b<191
                  ·
                    by_cases h189 : b<189
                    ·
                      have he : b=188 := by omega
                      subst b
                      change blockCheck caseLookup (64*188) Case1578.rowBlock00188=true
                      exact block_00188
                    ·
                      by_cases h190 : b<190
                      ·
                        have he : b=189 := by omega
                        subst b
                        change blockCheck caseLookup (64*189) Case1578.rowBlock00189=true
                        exact block_00189
                      ·
                        have he : b=190 := by omega
                        subst b
                        change blockCheck caseLookup (64*190) Case1578.rowBlock00190=true
                        exact block_00190
                  ·
                    by_cases h192 : b<192
                    ·
                      have he : b=191 := by omega
                      subst b
                      change blockCheck caseLookup (64*191) Case1578.rowBlock00191=true
                      exact block_00191
                    ·
                      by_cases h193 : b<193
                      ·
                        have he : b=192 := by omega
                        subst b
                        change blockCheck caseLookup (64*192) Case1578.rowBlock00192=true
                        exact block_00192
                      ·
                        have he : b=193 := by omega
                        subst b
                        change blockCheck caseLookup (64*193) Case1578.rowBlock00193=true
                        exact block_00193
            ·
              by_cases h205 : b<205
              ·
                by_cases h199 : b<199
                ·
                  by_cases h196 : b<196
                  ·
                    by_cases h195 : b<195
                    ·
                      have he : b=194 := by omega
                      subst b
                      change blockCheck caseLookup (64*194) Case1578.rowBlock00194=true
                      exact block_00194
                    ·
                      have he : b=195 := by omega
                      subst b
                      change blockCheck caseLookup (64*195) Case1578.rowBlock00195=true
                      exact block_00195
                  ·
                    by_cases h197 : b<197
                    ·
                      have he : b=196 := by omega
                      subst b
                      change blockCheck caseLookup (64*196) Case1578.rowBlock00196=true
                      exact block_00196
                    ·
                      by_cases h198 : b<198
                      ·
                        have he : b=197 := by omega
                        subst b
                        change blockCheck caseLookup (64*197) Case1578.rowBlock00197=true
                        exact block_00197
                      ·
                        have he : b=198 := by omega
                        subst b
                        change blockCheck caseLookup (64*198) Case1578.rowBlock00198=true
                        exact block_00198
                ·
                  by_cases h202 : b<202
                  ·
                    by_cases h200 : b<200
                    ·
                      have he : b=199 := by omega
                      subst b
                      change blockCheck caseLookup (64*199) Case1578.rowBlock00199=true
                      exact block_00199
                    ·
                      by_cases h201 : b<201
                      ·
                        have he : b=200 := by omega
                        subst b
                        change blockCheck caseLookup (64*200) Case1578.rowBlock00200=true
                        exact block_00200
                      ·
                        have he : b=201 := by omega
                        subst b
                        change blockCheck caseLookup (64*201) Case1578.rowBlock00201=true
                        exact block_00201
                  ·
                    by_cases h203 : b<203
                    ·
                      have he : b=202 := by omega
                      subst b
                      change blockCheck caseLookup (64*202) Case1578.rowBlock00202=true
                      exact block_00202
                    ·
                      by_cases h204 : b<204
                      ·
                        have he : b=203 := by omega
                        subst b
                        change blockCheck caseLookup (64*203) Case1578.rowBlock00203=true
                        exact block_00203
                      ·
                        have he : b=204 := by omega
                        subst b
                        change blockCheck caseLookup (64*204) Case1578.rowBlock00204=true
                        exact block_00204
              ·
                by_cases h210 : b<210
                ·
                  by_cases h207 : b<207
                  ·
                    by_cases h206 : b<206
                    ·
                      have he : b=205 := by omega
                      subst b
                      change blockCheck caseLookup (64*205) Case1578.rowBlock00205=true
                      exact block_00205
                    ·
                      have he : b=206 := by omega
                      subst b
                      change blockCheck caseLookup (64*206) Case1578.rowBlock00206=true
                      exact block_00206
                  ·
                    by_cases h208 : b<208
                    ·
                      have he : b=207 := by omega
                      subst b
                      change blockCheck caseLookup (64*207) Case1578.rowBlock00207=true
                      exact block_00207
                    ·
                      by_cases h209 : b<209
                      ·
                        have he : b=208 := by omega
                        subst b
                        change blockCheck caseLookup (64*208) Case1578.rowBlock00208=true
                        exact block_00208
                      ·
                        have he : b=209 := by omega
                        subst b
                        change blockCheck caseLookup (64*209) Case1578.rowBlock00209=true
                        exact block_00209
                ·
                  by_cases h213 : b<213
                  ·
                    by_cases h211 : b<211
                    ·
                      have he : b=210 := by omega
                      subst b
                      change blockCheck caseLookup (64*210) Case1578.rowBlock00210=true
                      exact block_00210
                    ·
                      by_cases h212 : b<212
                      ·
                        have he : b=211 := by omega
                        subst b
                        change blockCheck caseLookup (64*211) Case1578.rowBlock00211=true
                        exact block_00211
                      ·
                        have he : b=212 := by omega
                        subst b
                        change blockCheck caseLookup (64*212) Case1578.rowBlock00212=true
                        exact block_00212
                  ·
                    by_cases h214 : b<214
                    ·
                      have he : b=213 := by omega
                      subst b
                      change blockCheck caseLookup (64*213) Case1578.rowBlock00213=true
                      exact block_00213
                    ·
                      by_cases h215 : b<215
                      ·
                        have he : b=214 := by omega
                        subst b
                        change blockCheck caseLookup (64*214) Case1578.rowBlock00214=true
                        exact block_00214
                      ·
                        have he : b=215 := by omega
                        subst b
                        change blockCheck caseLookup (64*215) Case1578.rowBlock00215=true
                        exact block_00215
          ·
            by_cases h238 : b<238
            ·
              by_cases h227 : b<227
              ·
                by_cases h221 : b<221
                ·
                  by_cases h218 : b<218
                  ·
                    by_cases h217 : b<217
                    ·
                      have he : b=216 := by omega
                      subst b
                      change blockCheck caseLookup (64*216) Case1578.rowBlock00216=true
                      exact block_00216
                    ·
                      have he : b=217 := by omega
                      subst b
                      change blockCheck caseLookup (64*217) Case1578.rowBlock00217=true
                      exact block_00217
                  ·
                    by_cases h219 : b<219
                    ·
                      have he : b=218 := by omega
                      subst b
                      change blockCheck caseLookup (64*218) Case1578.rowBlock00218=true
                      exact block_00218
                    ·
                      by_cases h220 : b<220
                      ·
                        have he : b=219 := by omega
                        subst b
                        change blockCheck caseLookup (64*219) Case1578.rowBlock00219=true
                        exact block_00219
                      ·
                        have he : b=220 := by omega
                        subst b
                        change blockCheck caseLookup (64*220) Case1578.rowBlock00220=true
                        exact block_00220
                ·
                  by_cases h224 : b<224
                  ·
                    by_cases h222 : b<222
                    ·
                      have he : b=221 := by omega
                      subst b
                      change blockCheck caseLookup (64*221) Case1578.rowBlock00221=true
                      exact block_00221
                    ·
                      by_cases h223 : b<223
                      ·
                        have he : b=222 := by omega
                        subst b
                        change blockCheck caseLookup (64*222) Case1578.rowBlock00222=true
                        exact block_00222
                      ·
                        have he : b=223 := by omega
                        subst b
                        change blockCheck caseLookup (64*223) Case1578.rowBlock00223=true
                        exact block_00223
                  ·
                    by_cases h225 : b<225
                    ·
                      have he : b=224 := by omega
                      subst b
                      change blockCheck caseLookup (64*224) Case1578.rowBlock00224=true
                      exact block_00224
                    ·
                      by_cases h226 : b<226
                      ·
                        have he : b=225 := by omega
                        subst b
                        change blockCheck caseLookup (64*225) Case1578.rowBlock00225=true
                        exact block_00225
                      ·
                        have he : b=226 := by omega
                        subst b
                        change blockCheck caseLookup (64*226) Case1578.rowBlock00226=true
                        exact block_00226
              ·
                by_cases h232 : b<232
                ·
                  by_cases h229 : b<229
                  ·
                    by_cases h228 : b<228
                    ·
                      have he : b=227 := by omega
                      subst b
                      change blockCheck caseLookup (64*227) Case1578.rowBlock00227=true
                      exact block_00227
                    ·
                      have he : b=228 := by omega
                      subst b
                      change blockCheck caseLookup (64*228) Case1578.rowBlock00228=true
                      exact block_00228
                  ·
                    by_cases h230 : b<230
                    ·
                      have he : b=229 := by omega
                      subst b
                      change blockCheck caseLookup (64*229) Case1578.rowBlock00229=true
                      exact block_00229
                    ·
                      by_cases h231 : b<231
                      ·
                        have he : b=230 := by omega
                        subst b
                        change blockCheck caseLookup (64*230) Case1578.rowBlock00230=true
                        exact block_00230
                      ·
                        have he : b=231 := by omega
                        subst b
                        change blockCheck caseLookup (64*231) Case1578.rowBlock00231=true
                        exact block_00231
                ·
                  by_cases h235 : b<235
                  ·
                    by_cases h233 : b<233
                    ·
                      have he : b=232 := by omega
                      subst b
                      change blockCheck caseLookup (64*232) Case1578.rowBlock00232=true
                      exact block_00232
                    ·
                      by_cases h234 : b<234
                      ·
                        have he : b=233 := by omega
                        subst b
                        change blockCheck caseLookup (64*233) Case1578.rowBlock00233=true
                        exact block_00233
                      ·
                        have he : b=234 := by omega
                        subst b
                        change blockCheck caseLookup (64*234) Case1578.rowBlock00234=true
                        exact block_00234
                  ·
                    by_cases h236 : b<236
                    ·
                      have he : b=235 := by omega
                      subst b
                      change blockCheck caseLookup (64*235) Case1578.rowBlock00235=true
                      exact block_00235
                    ·
                      by_cases h237 : b<237
                      ·
                        have he : b=236 := by omega
                        subst b
                        change blockCheck caseLookup (64*236) Case1578.rowBlock00236=true
                        exact block_00236
                      ·
                        have he : b=237 := by omega
                        subst b
                        change blockCheck caseLookup (64*237) Case1578.rowBlock00237=true
                        exact block_00237
            ·
              by_cases h249 : b<249
              ·
                by_cases h243 : b<243
                ·
                  by_cases h240 : b<240
                  ·
                    by_cases h239 : b<239
                    ·
                      have he : b=238 := by omega
                      subst b
                      change blockCheck caseLookup (64*238) Case1578.rowBlock00238=true
                      exact block_00238
                    ·
                      have he : b=239 := by omega
                      subst b
                      change blockCheck caseLookup (64*239) Case1578.rowBlock00239=true
                      exact block_00239
                  ·
                    by_cases h241 : b<241
                    ·
                      have he : b=240 := by omega
                      subst b
                      change blockCheck caseLookup (64*240) Case1578.rowBlock00240=true
                      exact block_00240
                    ·
                      by_cases h242 : b<242
                      ·
                        have he : b=241 := by omega
                        subst b
                        change blockCheck caseLookup (64*241) Case1578.rowBlock00241=true
                        exact block_00241
                      ·
                        have he : b=242 := by omega
                        subst b
                        change blockCheck caseLookup (64*242) Case1578.rowBlock00242=true
                        exact block_00242
                ·
                  by_cases h246 : b<246
                  ·
                    by_cases h244 : b<244
                    ·
                      have he : b=243 := by omega
                      subst b
                      change blockCheck caseLookup (64*243) Case1578.rowBlock00243=true
                      exact block_00243
                    ·
                      by_cases h245 : b<245
                      ·
                        have he : b=244 := by omega
                        subst b
                        change blockCheck caseLookup (64*244) Case1578.rowBlock00244=true
                        exact block_00244
                      ·
                        have he : b=245 := by omega
                        subst b
                        change blockCheck caseLookup (64*245) Case1578.rowBlock00245=true
                        exact block_00245
                  ·
                    by_cases h247 : b<247
                    ·
                      have he : b=246 := by omega
                      subst b
                      change blockCheck caseLookup (64*246) Case1578.rowBlock00246=true
                      exact block_00246
                    ·
                      by_cases h248 : b<248
                      ·
                        have he : b=247 := by omega
                        subst b
                        change blockCheck caseLookup (64*247) Case1578.rowBlock00247=true
                        exact block_00247
                      ·
                        have he : b=248 := by omega
                        subst b
                        change blockCheck caseLookup (64*248) Case1578.rowBlock00248=true
                        exact block_00248
              ·
                by_cases h254 : b<254
                ·
                  by_cases h251 : b<251
                  ·
                    by_cases h250 : b<250
                    ·
                      have he : b=249 := by omega
                      subst b
                      change blockCheck caseLookup (64*249) Case1578.rowBlock00249=true
                      exact block_00249
                    ·
                      have he : b=250 := by omega
                      subst b
                      change blockCheck caseLookup (64*250) Case1578.rowBlock00250=true
                      exact block_00250
                  ·
                    by_cases h252 : b<252
                    ·
                      have he : b=251 := by omega
                      subst b
                      change blockCheck caseLookup (64*251) Case1578.rowBlock00251=true
                      exact block_00251
                    ·
                      by_cases h253 : b<253
                      ·
                        have he : b=252 := by omega
                        subst b
                        change blockCheck caseLookup (64*252) Case1578.rowBlock00252=true
                        exact block_00252
                      ·
                        have he : b=253 := by omega
                        subst b
                        change blockCheck caseLookup (64*253) Case1578.rowBlock00253=true
                        exact block_00253
                ·
                  by_cases h257 : b<257
                  ·
                    by_cases h255 : b<255
                    ·
                      have he : b=254 := by omega
                      subst b
                      change blockCheck caseLookup (64*254) Case1578.rowBlock00254=true
                      exact block_00254
                    ·
                      by_cases h256 : b<256
                      ·
                        have he : b=255 := by omega
                        subst b
                        change blockCheck caseLookup (64*255) Case1578.rowBlock00255=true
                        exact block_00255
                      ·
                        have he : b=256 := by omega
                        subst b
                        change blockCheck caseLookup (64*256) Case1578.rowBlock00256=true
                        exact block_00256
                  ·
                    by_cases h258 : b<258
                    ·
                      have he : b=257 := by omega
                      subst b
                      change blockCheck caseLookup (64*257) Case1578.rowBlock00257=true
                      exact block_00257
                    ·
                      by_cases h259 : b<259
                      ·
                        have he : b=258 := by omega
                        subst b
                        change blockCheck caseLookup (64*258) Case1578.rowBlock00258=true
                        exact block_00258
                      ·
                        have he : b=259 := by omega
                        subst b
                        change blockCheck caseLookup (64*259) Case1578.rowBlock00259=true
                        exact block_00259
        ·
          by_cases h303 : b<303
          ·
            by_cases h281 : b<281
            ·
              by_cases h270 : b<270
              ·
                by_cases h265 : b<265
                ·
                  by_cases h262 : b<262
                  ·
                    by_cases h261 : b<261
                    ·
                      have he : b=260 := by omega
                      subst b
                      change blockCheck caseLookup (64*260) Case1578.rowBlock00260=true
                      exact block_00260
                    ·
                      have he : b=261 := by omega
                      subst b
                      change blockCheck caseLookup (64*261) Case1578.rowBlock00261=true
                      exact block_00261
                  ·
                    by_cases h263 : b<263
                    ·
                      have he : b=262 := by omega
                      subst b
                      change blockCheck caseLookup (64*262) Case1578.rowBlock00262=true
                      exact block_00262
                    ·
                      by_cases h264 : b<264
                      ·
                        have he : b=263 := by omega
                        subst b
                        change blockCheck caseLookup (64*263) Case1578.rowBlock00263=true
                        exact block_00263
                      ·
                        have he : b=264 := by omega
                        subst b
                        change blockCheck caseLookup (64*264) Case1578.rowBlock00264=true
                        exact block_00264
                ·
                  by_cases h267 : b<267
                  ·
                    by_cases h266 : b<266
                    ·
                      have he : b=265 := by omega
                      subst b
                      change blockCheck caseLookup (64*265) Case1578.rowBlock00265=true
                      exact block_00265
                    ·
                      have he : b=266 := by omega
                      subst b
                      change blockCheck caseLookup (64*266) Case1578.rowBlock00266=true
                      exact block_00266
                  ·
                    by_cases h268 : b<268
                    ·
                      have he : b=267 := by omega
                      subst b
                      change blockCheck caseLookup (64*267) Case1578.rowBlock00267=true
                      exact block_00267
                    ·
                      by_cases h269 : b<269
                      ·
                        have he : b=268 := by omega
                        subst b
                        change blockCheck caseLookup (64*268) Case1578.rowBlock00268=true
                        exact block_00268
                      ·
                        have he : b=269 := by omega
                        subst b
                        change blockCheck caseLookup (64*269) Case1578.rowBlock00269=true
                        exact block_00269
              ·
                by_cases h275 : b<275
                ·
                  by_cases h272 : b<272
                  ·
                    by_cases h271 : b<271
                    ·
                      have he : b=270 := by omega
                      subst b
                      change blockCheck caseLookup (64*270) Case1578.rowBlock00270=true
                      exact block_00270
                    ·
                      have he : b=271 := by omega
                      subst b
                      change blockCheck caseLookup (64*271) Case1578.rowBlock00271=true
                      exact block_00271
                  ·
                    by_cases h273 : b<273
                    ·
                      have he : b=272 := by omega
                      subst b
                      change blockCheck caseLookup (64*272) Case1578.rowBlock00272=true
                      exact block_00272
                    ·
                      by_cases h274 : b<274
                      ·
                        have he : b=273 := by omega
                        subst b
                        change blockCheck caseLookup (64*273) Case1578.rowBlock00273=true
                        exact block_00273
                      ·
                        have he : b=274 := by omega
                        subst b
                        change blockCheck caseLookup (64*274) Case1578.rowBlock00274=true
                        exact block_00274
                ·
                  by_cases h278 : b<278
                  ·
                    by_cases h276 : b<276
                    ·
                      have he : b=275 := by omega
                      subst b
                      change blockCheck caseLookup (64*275) Case1578.rowBlock00275=true
                      exact block_00275
                    ·
                      by_cases h277 : b<277
                      ·
                        have he : b=276 := by omega
                        subst b
                        change blockCheck caseLookup (64*276) Case1578.rowBlock00276=true
                        exact block_00276
                      ·
                        have he : b=277 := by omega
                        subst b
                        change blockCheck caseLookup (64*277) Case1578.rowBlock00277=true
                        exact block_00277
                  ·
                    by_cases h279 : b<279
                    ·
                      have he : b=278 := by omega
                      subst b
                      change blockCheck caseLookup (64*278) Case1578.rowBlock00278=true
                      exact block_00278
                    ·
                      by_cases h280 : b<280
                      ·
                        have he : b=279 := by omega
                        subst b
                        change blockCheck caseLookup (64*279) Case1578.rowBlock00279=true
                        exact block_00279
                      ·
                        have he : b=280 := by omega
                        subst b
                        change blockCheck caseLookup (64*280) Case1578.rowBlock00280=true
                        exact block_00280
            ·
              by_cases h292 : b<292
              ·
                by_cases h286 : b<286
                ·
                  by_cases h283 : b<283
                  ·
                    by_cases h282 : b<282
                    ·
                      have he : b=281 := by omega
                      subst b
                      change blockCheck caseLookup (64*281) Case1578.rowBlock00281=true
                      exact block_00281
                    ·
                      have he : b=282 := by omega
                      subst b
                      change blockCheck caseLookup (64*282) Case1578.rowBlock00282=true
                      exact block_00282
                  ·
                    by_cases h284 : b<284
                    ·
                      have he : b=283 := by omega
                      subst b
                      change blockCheck caseLookup (64*283) Case1578.rowBlock00283=true
                      exact block_00283
                    ·
                      by_cases h285 : b<285
                      ·
                        have he : b=284 := by omega
                        subst b
                        change blockCheck caseLookup (64*284) Case1578.rowBlock00284=true
                        exact block_00284
                      ·
                        have he : b=285 := by omega
                        subst b
                        change blockCheck caseLookup (64*285) Case1578.rowBlock00285=true
                        exact block_00285
                ·
                  by_cases h289 : b<289
                  ·
                    by_cases h287 : b<287
                    ·
                      have he : b=286 := by omega
                      subst b
                      change blockCheck caseLookup (64*286) Case1578.rowBlock00286=true
                      exact block_00286
                    ·
                      by_cases h288 : b<288
                      ·
                        have he : b=287 := by omega
                        subst b
                        change blockCheck caseLookup (64*287) Case1578.rowBlock00287=true
                        exact block_00287
                      ·
                        have he : b=288 := by omega
                        subst b
                        change blockCheck caseLookup (64*288) Case1578.rowBlock00288=true
                        exact block_00288
                  ·
                    by_cases h290 : b<290
                    ·
                      have he : b=289 := by omega
                      subst b
                      change blockCheck caseLookup (64*289) Case1578.rowBlock00289=true
                      exact block_00289
                    ·
                      by_cases h291 : b<291
                      ·
                        have he : b=290 := by omega
                        subst b
                        change blockCheck caseLookup (64*290) Case1578.rowBlock00290=true
                        exact block_00290
                      ·
                        have he : b=291 := by omega
                        subst b
                        change blockCheck caseLookup (64*291) Case1578.rowBlock00291=true
                        exact block_00291
              ·
                by_cases h297 : b<297
                ·
                  by_cases h294 : b<294
                  ·
                    by_cases h293 : b<293
                    ·
                      have he : b=292 := by omega
                      subst b
                      change blockCheck caseLookup (64*292) Case1578.rowBlock00292=true
                      exact block_00292
                    ·
                      have he : b=293 := by omega
                      subst b
                      change blockCheck caseLookup (64*293) Case1578.rowBlock00293=true
                      exact block_00293
                  ·
                    by_cases h295 : b<295
                    ·
                      have he : b=294 := by omega
                      subst b
                      change blockCheck caseLookup (64*294) Case1578.rowBlock00294=true
                      exact block_00294
                    ·
                      by_cases h296 : b<296
                      ·
                        have he : b=295 := by omega
                        subst b
                        change blockCheck caseLookup (64*295) Case1578.rowBlock00295=true
                        exact block_00295
                      ·
                        have he : b=296 := by omega
                        subst b
                        change blockCheck caseLookup (64*296) Case1578.rowBlock00296=true
                        exact block_00296
                ·
                  by_cases h300 : b<300
                  ·
                    by_cases h298 : b<298
                    ·
                      have he : b=297 := by omega
                      subst b
                      change blockCheck caseLookup (64*297) Case1578.rowBlock00297=true
                      exact block_00297
                    ·
                      by_cases h299 : b<299
                      ·
                        have he : b=298 := by omega
                        subst b
                        change blockCheck caseLookup (64*298) Case1578.rowBlock00298=true
                        exact block_00298
                      ·
                        have he : b=299 := by omega
                        subst b
                        change blockCheck caseLookup (64*299) Case1578.rowBlock00299=true
                        exact block_00299
                  ·
                    by_cases h301 : b<301
                    ·
                      have he : b=300 := by omega
                      subst b
                      change blockCheck caseLookup (64*300) Case1578.rowBlock00300=true
                      exact block_00300
                    ·
                      by_cases h302 : b<302
                      ·
                        have he : b=301 := by omega
                        subst b
                        change blockCheck caseLookup (64*301) Case1578.rowBlock00301=true
                        exact block_00301
                      ·
                        have he : b=302 := by omega
                        subst b
                        change blockCheck caseLookup (64*302) Case1578.rowBlock00302=true
                        exact block_00302
          ·
            by_cases h325 : b<325
            ·
              by_cases h314 : b<314
              ·
                by_cases h308 : b<308
                ·
                  by_cases h305 : b<305
                  ·
                    by_cases h304 : b<304
                    ·
                      have he : b=303 := by omega
                      subst b
                      change blockCheck caseLookup (64*303) Case1578.rowBlock00303=true
                      exact block_00303
                    ·
                      have he : b=304 := by omega
                      subst b
                      change blockCheck caseLookup (64*304) Case1578.rowBlock00304=true
                      exact block_00304
                  ·
                    by_cases h306 : b<306
                    ·
                      have he : b=305 := by omega
                      subst b
                      change blockCheck caseLookup (64*305) Case1578.rowBlock00305=true
                      exact block_00305
                    ·
                      by_cases h307 : b<307
                      ·
                        have he : b=306 := by omega
                        subst b
                        change blockCheck caseLookup (64*306) Case1578.rowBlock00306=true
                        exact block_00306
                      ·
                        have he : b=307 := by omega
                        subst b
                        change blockCheck caseLookup (64*307) Case1578.rowBlock00307=true
                        exact block_00307
                ·
                  by_cases h311 : b<311
                  ·
                    by_cases h309 : b<309
                    ·
                      have he : b=308 := by omega
                      subst b
                      change blockCheck caseLookup (64*308) Case1578.rowBlock00308=true
                      exact block_00308
                    ·
                      by_cases h310 : b<310
                      ·
                        have he : b=309 := by omega
                        subst b
                        change blockCheck caseLookup (64*309) Case1578.rowBlock00309=true
                        exact block_00309
                      ·
                        have he : b=310 := by omega
                        subst b
                        change blockCheck caseLookup (64*310) Case1578.rowBlock00310=true
                        exact block_00310
                  ·
                    by_cases h312 : b<312
                    ·
                      have he : b=311 := by omega
                      subst b
                      change blockCheck caseLookup (64*311) Case1578.rowBlock00311=true
                      exact block_00311
                    ·
                      by_cases h313 : b<313
                      ·
                        have he : b=312 := by omega
                        subst b
                        change blockCheck caseLookup (64*312) Case1578.rowBlock00312=true
                        exact block_00312
                      ·
                        have he : b=313 := by omega
                        subst b
                        change blockCheck caseLookup (64*313) Case1578.rowBlock00313=true
                        exact block_00313
              ·
                by_cases h319 : b<319
                ·
                  by_cases h316 : b<316
                  ·
                    by_cases h315 : b<315
                    ·
                      have he : b=314 := by omega
                      subst b
                      change blockCheck caseLookup (64*314) Case1578.rowBlock00314=true
                      exact block_00314
                    ·
                      have he : b=315 := by omega
                      subst b
                      change blockCheck caseLookup (64*315) Case1578.rowBlock00315=true
                      exact block_00315
                  ·
                    by_cases h317 : b<317
                    ·
                      have he : b=316 := by omega
                      subst b
                      change blockCheck caseLookup (64*316) Case1578.rowBlock00316=true
                      exact block_00316
                    ·
                      by_cases h318 : b<318
                      ·
                        have he : b=317 := by omega
                        subst b
                        change blockCheck caseLookup (64*317) Case1578.rowBlock00317=true
                        exact block_00317
                      ·
                        have he : b=318 := by omega
                        subst b
                        change blockCheck caseLookup (64*318) Case1578.rowBlock00318=true
                        exact block_00318
                ·
                  by_cases h322 : b<322
                  ·
                    by_cases h320 : b<320
                    ·
                      have he : b=319 := by omega
                      subst b
                      change blockCheck caseLookup (64*319) Case1578.rowBlock00319=true
                      exact block_00319
                    ·
                      by_cases h321 : b<321
                      ·
                        have he : b=320 := by omega
                        subst b
                        change blockCheck caseLookup (64*320) Case1578.rowBlock00320=true
                        exact block_00320
                      ·
                        have he : b=321 := by omega
                        subst b
                        change blockCheck caseLookup (64*321) Case1578.rowBlock00321=true
                        exact block_00321
                  ·
                    by_cases h323 : b<323
                    ·
                      have he : b=322 := by omega
                      subst b
                      change blockCheck caseLookup (64*322) Case1578.rowBlock00322=true
                      exact block_00322
                    ·
                      by_cases h324 : b<324
                      ·
                        have he : b=323 := by omega
                        subst b
                        change blockCheck caseLookup (64*323) Case1578.rowBlock00323=true
                        exact block_00323
                      ·
                        have he : b=324 := by omega
                        subst b
                        change blockCheck caseLookup (64*324) Case1578.rowBlock00324=true
                        exact block_00324
            ·
              by_cases h336 : b<336
              ·
                by_cases h330 : b<330
                ·
                  by_cases h327 : b<327
                  ·
                    by_cases h326 : b<326
                    ·
                      have he : b=325 := by omega
                      subst b
                      change blockCheck caseLookup (64*325) Case1578.rowBlock00325=true
                      exact block_00325
                    ·
                      have he : b=326 := by omega
                      subst b
                      change blockCheck caseLookup (64*326) Case1578.rowBlock00326=true
                      exact block_00326
                  ·
                    by_cases h328 : b<328
                    ·
                      have he : b=327 := by omega
                      subst b
                      change blockCheck caseLookup (64*327) Case1578.rowBlock00327=true
                      exact block_00327
                    ·
                      by_cases h329 : b<329
                      ·
                        have he : b=328 := by omega
                        subst b
                        change blockCheck caseLookup (64*328) Case1578.rowBlock00328=true
                        exact block_00328
                      ·
                        have he : b=329 := by omega
                        subst b
                        change blockCheck caseLookup (64*329) Case1578.rowBlock00329=true
                        exact block_00329
                ·
                  by_cases h333 : b<333
                  ·
                    by_cases h331 : b<331
                    ·
                      have he : b=330 := by omega
                      subst b
                      change blockCheck caseLookup (64*330) Case1578.rowBlock00330=true
                      exact block_00330
                    ·
                      by_cases h332 : b<332
                      ·
                        have he : b=331 := by omega
                        subst b
                        change blockCheck caseLookup (64*331) Case1578.rowBlock00331=true
                        exact block_00331
                      ·
                        have he : b=332 := by omega
                        subst b
                        change blockCheck caseLookup (64*332) Case1578.rowBlock00332=true
                        exact block_00332
                  ·
                    by_cases h334 : b<334
                    ·
                      have he : b=333 := by omega
                      subst b
                      change blockCheck caseLookup (64*333) Case1578.rowBlock00333=true
                      exact block_00333
                    ·
                      by_cases h335 : b<335
                      ·
                        have he : b=334 := by omega
                        subst b
                        change blockCheck caseLookup (64*334) Case1578.rowBlock00334=true
                        exact block_00334
                      ·
                        have he : b=335 := by omega
                        subst b
                        change blockCheck caseLookup (64*335) Case1578.rowBlock00335=true
                        exact block_00335
              ·
                by_cases h341 : b<341
                ·
                  by_cases h338 : b<338
                  ·
                    by_cases h337 : b<337
                    ·
                      have he : b=336 := by omega
                      subst b
                      change blockCheck caseLookup (64*336) Case1578.rowBlock00336=true
                      exact block_00336
                    ·
                      have he : b=337 := by omega
                      subst b
                      change blockCheck caseLookup (64*337) Case1578.rowBlock00337=true
                      exact block_00337
                  ·
                    by_cases h339 : b<339
                    ·
                      have he : b=338 := by omega
                      subst b
                      change blockCheck caseLookup (64*338) Case1578.rowBlock00338=true
                      exact block_00338
                    ·
                      by_cases h340 : b<340
                      ·
                        have he : b=339 := by omega
                        subst b
                        change blockCheck caseLookup (64*339) Case1578.rowBlock00339=true
                        exact block_00339
                      ·
                        have he : b=340 := by omega
                        subst b
                        change blockCheck caseLookup (64*340) Case1578.rowBlock00340=true
                        exact block_00340
                ·
                  by_cases h344 : b<344
                  ·
                    by_cases h342 : b<342
                    ·
                      have he : b=341 := by omega
                      subst b
                      change blockCheck caseLookup (64*341) Case1578.rowBlock00341=true
                      exact block_00341
                    ·
                      by_cases h343 : b<343
                      ·
                        have he : b=342 := by omega
                        subst b
                        change blockCheck caseLookup (64*342) Case1578.rowBlock00342=true
                        exact block_00342
                      ·
                        have he : b=343 := by omega
                        subst b
                        change blockCheck caseLookup (64*343) Case1578.rowBlock00343=true
                        exact block_00343
                  ·
                    by_cases h345 : b<345
                    ·
                      have he : b=344 := by omega
                      subst b
                      change blockCheck caseLookup (64*344) Case1578.rowBlock00344=true
                      exact block_00344
                    ·
                      by_cases h346 : b<346
                      ·
                        have he : b=345 := by omega
                        subst b
                        change blockCheck caseLookup (64*345) Case1578.rowBlock00345=true
                        exact block_00345
                      ·
                        have he : b=346 := by omega
                        subst b
                        change blockCheck caseLookup (64*346) Case1578.rowBlock00346=true
                        exact block_00346
    ·
      by_cases h520 : b<520
      ·
        by_cases h433 : b<433
        ·
          by_cases h390 : b<390
          ·
            by_cases h368 : b<368
            ·
              by_cases h357 : b<357
              ·
                by_cases h352 : b<352
                ·
                  by_cases h349 : b<349
                  ·
                    by_cases h348 : b<348
                    ·
                      have he : b=347 := by omega
                      subst b
                      change blockCheck caseLookup (64*347) Case1578.rowBlock00347=true
                      exact block_00347
                    ·
                      have he : b=348 := by omega
                      subst b
                      change blockCheck caseLookup (64*348) Case1578.rowBlock00348=true
                      exact block_00348
                  ·
                    by_cases h350 : b<350
                    ·
                      have he : b=349 := by omega
                      subst b
                      change blockCheck caseLookup (64*349) Case1578.rowBlock00349=true
                      exact block_00349
                    ·
                      by_cases h351 : b<351
                      ·
                        have he : b=350 := by omega
                        subst b
                        change blockCheck caseLookup (64*350) Case1578.rowBlock00350=true
                        exact block_00350
                      ·
                        have he : b=351 := by omega
                        subst b
                        change blockCheck caseLookup (64*351) Case1578.rowBlock00351=true
                        exact block_00351
                ·
                  by_cases h354 : b<354
                  ·
                    by_cases h353 : b<353
                    ·
                      have he : b=352 := by omega
                      subst b
                      change blockCheck caseLookup (64*352) Case1578.rowBlock00352=true
                      exact block_00352
                    ·
                      have he : b=353 := by omega
                      subst b
                      change blockCheck caseLookup (64*353) Case1578.rowBlock00353=true
                      exact block_00353
                  ·
                    by_cases h355 : b<355
                    ·
                      have he : b=354 := by omega
                      subst b
                      change blockCheck caseLookup (64*354) Case1578.rowBlock00354=true
                      exact block_00354
                    ·
                      by_cases h356 : b<356
                      ·
                        have he : b=355 := by omega
                        subst b
                        change blockCheck caseLookup (64*355) Case1578.rowBlock00355=true
                        exact block_00355
                      ·
                        have he : b=356 := by omega
                        subst b
                        change blockCheck caseLookup (64*356) Case1578.rowBlock00356=true
                        exact block_00356
              ·
                by_cases h362 : b<362
                ·
                  by_cases h359 : b<359
                  ·
                    by_cases h358 : b<358
                    ·
                      have he : b=357 := by omega
                      subst b
                      change blockCheck caseLookup (64*357) Case1578.rowBlock00357=true
                      exact block_00357
                    ·
                      have he : b=358 := by omega
                      subst b
                      change blockCheck caseLookup (64*358) Case1578.rowBlock00358=true
                      exact block_00358
                  ·
                    by_cases h360 : b<360
                    ·
                      have he : b=359 := by omega
                      subst b
                      change blockCheck caseLookup (64*359) Case1578.rowBlock00359=true
                      exact block_00359
                    ·
                      by_cases h361 : b<361
                      ·
                        have he : b=360 := by omega
                        subst b
                        change blockCheck caseLookup (64*360) Case1578.rowBlock00360=true
                        exact block_00360
                      ·
                        have he : b=361 := by omega
                        subst b
                        change blockCheck caseLookup (64*361) Case1578.rowBlock00361=true
                        exact block_00361
                ·
                  by_cases h365 : b<365
                  ·
                    by_cases h363 : b<363
                    ·
                      have he : b=362 := by omega
                      subst b
                      change blockCheck caseLookup (64*362) Case1578.rowBlock00362=true
                      exact block_00362
                    ·
                      by_cases h364 : b<364
                      ·
                        have he : b=363 := by omega
                        subst b
                        change blockCheck caseLookup (64*363) Case1578.rowBlock00363=true
                        exact block_00363
                      ·
                        have he : b=364 := by omega
                        subst b
                        change blockCheck caseLookup (64*364) Case1578.rowBlock00364=true
                        exact block_00364
                  ·
                    by_cases h366 : b<366
                    ·
                      have he : b=365 := by omega
                      subst b
                      change blockCheck caseLookup (64*365) Case1578.rowBlock00365=true
                      exact block_00365
                    ·
                      by_cases h367 : b<367
                      ·
                        have he : b=366 := by omega
                        subst b
                        change blockCheck caseLookup (64*366) Case1578.rowBlock00366=true
                        exact block_00366
                      ·
                        have he : b=367 := by omega
                        subst b
                        change blockCheck caseLookup (64*367) Case1578.rowBlock00367=true
                        exact block_00367
            ·
              by_cases h379 : b<379
              ·
                by_cases h373 : b<373
                ·
                  by_cases h370 : b<370
                  ·
                    by_cases h369 : b<369
                    ·
                      have he : b=368 := by omega
                      subst b
                      change blockCheck caseLookup (64*368) Case1578.rowBlock00368=true
                      exact block_00368
                    ·
                      have he : b=369 := by omega
                      subst b
                      change blockCheck caseLookup (64*369) Case1578.rowBlock00369=true
                      exact block_00369
                  ·
                    by_cases h371 : b<371
                    ·
                      have he : b=370 := by omega
                      subst b
                      change blockCheck caseLookup (64*370) Case1578.rowBlock00370=true
                      exact block_00370
                    ·
                      by_cases h372 : b<372
                      ·
                        have he : b=371 := by omega
                        subst b
                        change blockCheck caseLookup (64*371) Case1578.rowBlock00371=true
                        exact block_00371
                      ·
                        have he : b=372 := by omega
                        subst b
                        change blockCheck caseLookup (64*372) Case1578.rowBlock00372=true
                        exact block_00372
                ·
                  by_cases h376 : b<376
                  ·
                    by_cases h374 : b<374
                    ·
                      have he : b=373 := by omega
                      subst b
                      change blockCheck caseLookup (64*373) Case1578.rowBlock00373=true
                      exact block_00373
                    ·
                      by_cases h375 : b<375
                      ·
                        have he : b=374 := by omega
                        subst b
                        change blockCheck caseLookup (64*374) Case1578.rowBlock00374=true
                        exact block_00374
                      ·
                        have he : b=375 := by omega
                        subst b
                        change blockCheck caseLookup (64*375) Case1578.rowBlock00375=true
                        exact block_00375
                  ·
                    by_cases h377 : b<377
                    ·
                      have he : b=376 := by omega
                      subst b
                      change blockCheck caseLookup (64*376) Case1578.rowBlock00376=true
                      exact block_00376
                    ·
                      by_cases h378 : b<378
                      ·
                        have he : b=377 := by omega
                        subst b
                        change blockCheck caseLookup (64*377) Case1578.rowBlock00377=true
                        exact block_00377
                      ·
                        have he : b=378 := by omega
                        subst b
                        change blockCheck caseLookup (64*378) Case1578.rowBlock00378=true
                        exact block_00378
              ·
                by_cases h384 : b<384
                ·
                  by_cases h381 : b<381
                  ·
                    by_cases h380 : b<380
                    ·
                      have he : b=379 := by omega
                      subst b
                      change blockCheck caseLookup (64*379) Case1578.rowBlock00379=true
                      exact block_00379
                    ·
                      have he : b=380 := by omega
                      subst b
                      change blockCheck caseLookup (64*380) Case1578.rowBlock00380=true
                      exact block_00380
                  ·
                    by_cases h382 : b<382
                    ·
                      have he : b=381 := by omega
                      subst b
                      change blockCheck caseLookup (64*381) Case1578.rowBlock00381=true
                      exact block_00381
                    ·
                      by_cases h383 : b<383
                      ·
                        have he : b=382 := by omega
                        subst b
                        change blockCheck caseLookup (64*382) Case1578.rowBlock00382=true
                        exact block_00382
                      ·
                        have he : b=383 := by omega
                        subst b
                        change blockCheck caseLookup (64*383) Case1578.rowBlock00383=true
                        exact block_00383
                ·
                  by_cases h387 : b<387
                  ·
                    by_cases h385 : b<385
                    ·
                      have he : b=384 := by omega
                      subst b
                      change blockCheck caseLookup (64*384) Case1578.rowBlock00384=true
                      exact block_00384
                    ·
                      by_cases h386 : b<386
                      ·
                        have he : b=385 := by omega
                        subst b
                        change blockCheck caseLookup (64*385) Case1578.rowBlock00385=true
                        exact block_00385
                      ·
                        have he : b=386 := by omega
                        subst b
                        change blockCheck caseLookup (64*386) Case1578.rowBlock00386=true
                        exact block_00386
                  ·
                    by_cases h388 : b<388
                    ·
                      have he : b=387 := by omega
                      subst b
                      change blockCheck caseLookup (64*387) Case1578.rowBlock00387=true
                      exact block_00387
                    ·
                      by_cases h389 : b<389
                      ·
                        have he : b=388 := by omega
                        subst b
                        change blockCheck caseLookup (64*388) Case1578.rowBlock00388=true
                        exact block_00388
                      ·
                        have he : b=389 := by omega
                        subst b
                        change blockCheck caseLookup (64*389) Case1578.rowBlock00389=true
                        exact block_00389
          ·
            by_cases h411 : b<411
            ·
              by_cases h400 : b<400
              ·
                by_cases h395 : b<395
                ·
                  by_cases h392 : b<392
                  ·
                    by_cases h391 : b<391
                    ·
                      have he : b=390 := by omega
                      subst b
                      change blockCheck caseLookup (64*390) Case1578.rowBlock00390=true
                      exact block_00390
                    ·
                      have he : b=391 := by omega
                      subst b
                      change blockCheck caseLookup (64*391) Case1578.rowBlock00391=true
                      exact block_00391
                  ·
                    by_cases h393 : b<393
                    ·
                      have he : b=392 := by omega
                      subst b
                      change blockCheck caseLookup (64*392) Case1578.rowBlock00392=true
                      exact block_00392
                    ·
                      by_cases h394 : b<394
                      ·
                        have he : b=393 := by omega
                        subst b
                        change blockCheck caseLookup (64*393) Case1578.rowBlock00393=true
                        exact block_00393
                      ·
                        have he : b=394 := by omega
                        subst b
                        change blockCheck caseLookup (64*394) Case1578.rowBlock00394=true
                        exact block_00394
                ·
                  by_cases h397 : b<397
                  ·
                    by_cases h396 : b<396
                    ·
                      have he : b=395 := by omega
                      subst b
                      change blockCheck caseLookup (64*395) Case1578.rowBlock00395=true
                      exact block_00395
                    ·
                      have he : b=396 := by omega
                      subst b
                      change blockCheck caseLookup (64*396) Case1578.rowBlock00396=true
                      exact block_00396
                  ·
                    by_cases h398 : b<398
                    ·
                      have he : b=397 := by omega
                      subst b
                      change blockCheck caseLookup (64*397) Case1578.rowBlock00397=true
                      exact block_00397
                    ·
                      by_cases h399 : b<399
                      ·
                        have he : b=398 := by omega
                        subst b
                        change blockCheck caseLookup (64*398) Case1578.rowBlock00398=true
                        exact block_00398
                      ·
                        have he : b=399 := by omega
                        subst b
                        change blockCheck caseLookup (64*399) Case1578.rowBlock00399=true
                        exact block_00399
              ·
                by_cases h405 : b<405
                ·
                  by_cases h402 : b<402
                  ·
                    by_cases h401 : b<401
                    ·
                      have he : b=400 := by omega
                      subst b
                      change blockCheck caseLookup (64*400) Case1578.rowBlock00400=true
                      exact block_00400
                    ·
                      have he : b=401 := by omega
                      subst b
                      change blockCheck caseLookup (64*401) Case1578.rowBlock00401=true
                      exact block_00401
                  ·
                    by_cases h403 : b<403
                    ·
                      have he : b=402 := by omega
                      subst b
                      change blockCheck caseLookup (64*402) Case1578.rowBlock00402=true
                      exact block_00402
                    ·
                      by_cases h404 : b<404
                      ·
                        have he : b=403 := by omega
                        subst b
                        change blockCheck caseLookup (64*403) Case1578.rowBlock00403=true
                        exact block_00403
                      ·
                        have he : b=404 := by omega
                        subst b
                        change blockCheck caseLookup (64*404) Case1578.rowBlock00404=true
                        exact block_00404
                ·
                  by_cases h408 : b<408
                  ·
                    by_cases h406 : b<406
                    ·
                      have he : b=405 := by omega
                      subst b
                      change blockCheck caseLookup (64*405) Case1578.rowBlock00405=true
                      exact block_00405
                    ·
                      by_cases h407 : b<407
                      ·
                        have he : b=406 := by omega
                        subst b
                        change blockCheck caseLookup (64*406) Case1578.rowBlock00406=true
                        exact block_00406
                      ·
                        have he : b=407 := by omega
                        subst b
                        change blockCheck caseLookup (64*407) Case1578.rowBlock00407=true
                        exact block_00407
                  ·
                    by_cases h409 : b<409
                    ·
                      have he : b=408 := by omega
                      subst b
                      change blockCheck caseLookup (64*408) Case1578.rowBlock00408=true
                      exact block_00408
                    ·
                      by_cases h410 : b<410
                      ·
                        have he : b=409 := by omega
                        subst b
                        change blockCheck caseLookup (64*409) Case1578.rowBlock00409=true
                        exact block_00409
                      ·
                        have he : b=410 := by omega
                        subst b
                        change blockCheck caseLookup (64*410) Case1578.rowBlock00410=true
                        exact block_00410
            ·
              by_cases h422 : b<422
              ·
                by_cases h416 : b<416
                ·
                  by_cases h413 : b<413
                  ·
                    by_cases h412 : b<412
                    ·
                      have he : b=411 := by omega
                      subst b
                      change blockCheck caseLookup (64*411) Case1578.rowBlock00411=true
                      exact block_00411
                    ·
                      have he : b=412 := by omega
                      subst b
                      change blockCheck caseLookup (64*412) Case1578.rowBlock00412=true
                      exact block_00412
                  ·
                    by_cases h414 : b<414
                    ·
                      have he : b=413 := by omega
                      subst b
                      change blockCheck caseLookup (64*413) Case1578.rowBlock00413=true
                      exact block_00413
                    ·
                      by_cases h415 : b<415
                      ·
                        have he : b=414 := by omega
                        subst b
                        change blockCheck caseLookup (64*414) Case1578.rowBlock00414=true
                        exact block_00414
                      ·
                        have he : b=415 := by omega
                        subst b
                        change blockCheck caseLookup (64*415) Case1578.rowBlock00415=true
                        exact block_00415
                ·
                  by_cases h419 : b<419
                  ·
                    by_cases h417 : b<417
                    ·
                      have he : b=416 := by omega
                      subst b
                      change blockCheck caseLookup (64*416) Case1578.rowBlock00416=true
                      exact block_00416
                    ·
                      by_cases h418 : b<418
                      ·
                        have he : b=417 := by omega
                        subst b
                        change blockCheck caseLookup (64*417) Case1578.rowBlock00417=true
                        exact block_00417
                      ·
                        have he : b=418 := by omega
                        subst b
                        change blockCheck caseLookup (64*418) Case1578.rowBlock00418=true
                        exact block_00418
                  ·
                    by_cases h420 : b<420
                    ·
                      have he : b=419 := by omega
                      subst b
                      change blockCheck caseLookup (64*419) Case1578.rowBlock00419=true
                      exact block_00419
                    ·
                      by_cases h421 : b<421
                      ·
                        have he : b=420 := by omega
                        subst b
                        change blockCheck caseLookup (64*420) Case1578.rowBlock00420=true
                        exact block_00420
                      ·
                        have he : b=421 := by omega
                        subst b
                        change blockCheck caseLookup (64*421) Case1578.rowBlock00421=true
                        exact block_00421
              ·
                by_cases h427 : b<427
                ·
                  by_cases h424 : b<424
                  ·
                    by_cases h423 : b<423
                    ·
                      have he : b=422 := by omega
                      subst b
                      change blockCheck caseLookup (64*422) Case1578.rowBlock00422=true
                      exact block_00422
                    ·
                      have he : b=423 := by omega
                      subst b
                      change blockCheck caseLookup (64*423) Case1578.rowBlock00423=true
                      exact block_00423
                  ·
                    by_cases h425 : b<425
                    ·
                      have he : b=424 := by omega
                      subst b
                      change blockCheck caseLookup (64*424) Case1578.rowBlock00424=true
                      exact block_00424
                    ·
                      by_cases h426 : b<426
                      ·
                        have he : b=425 := by omega
                        subst b
                        change blockCheck caseLookup (64*425) Case1578.rowBlock00425=true
                        exact block_00425
                      ·
                        have he : b=426 := by omega
                        subst b
                        change blockCheck caseLookup (64*426) Case1578.rowBlock00426=true
                        exact block_00426
                ·
                  by_cases h430 : b<430
                  ·
                    by_cases h428 : b<428
                    ·
                      have he : b=427 := by omega
                      subst b
                      change blockCheck caseLookup (64*427) Case1578.rowBlock00427=true
                      exact block_00427
                    ·
                      by_cases h429 : b<429
                      ·
                        have he : b=428 := by omega
                        subst b
                        change blockCheck caseLookup (64*428) Case1578.rowBlock00428=true
                        exact block_00428
                      ·
                        have he : b=429 := by omega
                        subst b
                        change blockCheck caseLookup (64*429) Case1578.rowBlock00429=true
                        exact block_00429
                  ·
                    by_cases h431 : b<431
                    ·
                      have he : b=430 := by omega
                      subst b
                      change blockCheck caseLookup (64*430) Case1578.rowBlock00430=true
                      exact block_00430
                    ·
                      by_cases h432 : b<432
                      ·
                        have he : b=431 := by omega
                        subst b
                        change blockCheck caseLookup (64*431) Case1578.rowBlock00431=true
                        exact block_00431
                      ·
                        have he : b=432 := by omega
                        subst b
                        change blockCheck caseLookup (64*432) Case1578.rowBlock00432=true
                        exact block_00432
        ·
          by_cases h476 : b<476
          ·
            by_cases h454 : b<454
            ·
              by_cases h443 : b<443
              ·
                by_cases h438 : b<438
                ·
                  by_cases h435 : b<435
                  ·
                    by_cases h434 : b<434
                    ·
                      have he : b=433 := by omega
                      subst b
                      change blockCheck caseLookup (64*433) Case1578.rowBlock00433=true
                      exact block_00433
                    ·
                      have he : b=434 := by omega
                      subst b
                      change blockCheck caseLookup (64*434) Case1578.rowBlock00434=true
                      exact block_00434
                  ·
                    by_cases h436 : b<436
                    ·
                      have he : b=435 := by omega
                      subst b
                      change blockCheck caseLookup (64*435) Case1578.rowBlock00435=true
                      exact block_00435
                    ·
                      by_cases h437 : b<437
                      ·
                        have he : b=436 := by omega
                        subst b
                        change blockCheck caseLookup (64*436) Case1578.rowBlock00436=true
                        exact block_00436
                      ·
                        have he : b=437 := by omega
                        subst b
                        change blockCheck caseLookup (64*437) Case1578.rowBlock00437=true
                        exact block_00437
                ·
                  by_cases h440 : b<440
                  ·
                    by_cases h439 : b<439
                    ·
                      have he : b=438 := by omega
                      subst b
                      change blockCheck caseLookup (64*438) Case1578.rowBlock00438=true
                      exact block_00438
                    ·
                      have he : b=439 := by omega
                      subst b
                      change blockCheck caseLookup (64*439) Case1578.rowBlock00439=true
                      exact block_00439
                  ·
                    by_cases h441 : b<441
                    ·
                      have he : b=440 := by omega
                      subst b
                      change blockCheck caseLookup (64*440) Case1578.rowBlock00440=true
                      exact block_00440
                    ·
                      by_cases h442 : b<442
                      ·
                        have he : b=441 := by omega
                        subst b
                        change blockCheck caseLookup (64*441) Case1578.rowBlock00441=true
                        exact block_00441
                      ·
                        have he : b=442 := by omega
                        subst b
                        change blockCheck caseLookup (64*442) Case1578.rowBlock00442=true
                        exact block_00442
              ·
                by_cases h448 : b<448
                ·
                  by_cases h445 : b<445
                  ·
                    by_cases h444 : b<444
                    ·
                      have he : b=443 := by omega
                      subst b
                      change blockCheck caseLookup (64*443) Case1578.rowBlock00443=true
                      exact block_00443
                    ·
                      have he : b=444 := by omega
                      subst b
                      change blockCheck caseLookup (64*444) Case1578.rowBlock00444=true
                      exact block_00444
                  ·
                    by_cases h446 : b<446
                    ·
                      have he : b=445 := by omega
                      subst b
                      change blockCheck caseLookup (64*445) Case1578.rowBlock00445=true
                      exact block_00445
                    ·
                      by_cases h447 : b<447
                      ·
                        have he : b=446 := by omega
                        subst b
                        change blockCheck caseLookup (64*446) Case1578.rowBlock00446=true
                        exact block_00446
                      ·
                        have he : b=447 := by omega
                        subst b
                        change blockCheck caseLookup (64*447) Case1578.rowBlock00447=true
                        exact block_00447
                ·
                  by_cases h451 : b<451
                  ·
                    by_cases h449 : b<449
                    ·
                      have he : b=448 := by omega
                      subst b
                      change blockCheck caseLookup (64*448) Case1578.rowBlock00448=true
                      exact block_00448
                    ·
                      by_cases h450 : b<450
                      ·
                        have he : b=449 := by omega
                        subst b
                        change blockCheck caseLookup (64*449) Case1578.rowBlock00449=true
                        exact block_00449
                      ·
                        have he : b=450 := by omega
                        subst b
                        change blockCheck caseLookup (64*450) Case1578.rowBlock00450=true
                        exact block_00450
                  ·
                    by_cases h452 : b<452
                    ·
                      have he : b=451 := by omega
                      subst b
                      change blockCheck caseLookup (64*451) Case1578.rowBlock00451=true
                      exact block_00451
                    ·
                      by_cases h453 : b<453
                      ·
                        have he : b=452 := by omega
                        subst b
                        change blockCheck caseLookup (64*452) Case1578.rowBlock00452=true
                        exact block_00452
                      ·
                        have he : b=453 := by omega
                        subst b
                        change blockCheck caseLookup (64*453) Case1578.rowBlock00453=true
                        exact block_00453
            ·
              by_cases h465 : b<465
              ·
                by_cases h459 : b<459
                ·
                  by_cases h456 : b<456
                  ·
                    by_cases h455 : b<455
                    ·
                      have he : b=454 := by omega
                      subst b
                      change blockCheck caseLookup (64*454) Case1578.rowBlock00454=true
                      exact block_00454
                    ·
                      have he : b=455 := by omega
                      subst b
                      change blockCheck caseLookup (64*455) Case1578.rowBlock00455=true
                      exact block_00455
                  ·
                    by_cases h457 : b<457
                    ·
                      have he : b=456 := by omega
                      subst b
                      change blockCheck caseLookup (64*456) Case1578.rowBlock00456=true
                      exact block_00456
                    ·
                      by_cases h458 : b<458
                      ·
                        have he : b=457 := by omega
                        subst b
                        change blockCheck caseLookup (64*457) Case1578.rowBlock00457=true
                        exact block_00457
                      ·
                        have he : b=458 := by omega
                        subst b
                        change blockCheck caseLookup (64*458) Case1578.rowBlock00458=true
                        exact block_00458
                ·
                  by_cases h462 : b<462
                  ·
                    by_cases h460 : b<460
                    ·
                      have he : b=459 := by omega
                      subst b
                      change blockCheck caseLookup (64*459) Case1578.rowBlock00459=true
                      exact block_00459
                    ·
                      by_cases h461 : b<461
                      ·
                        have he : b=460 := by omega
                        subst b
                        change blockCheck caseLookup (64*460) Case1578.rowBlock00460=true
                        exact block_00460
                      ·
                        have he : b=461 := by omega
                        subst b
                        change blockCheck caseLookup (64*461) Case1578.rowBlock00461=true
                        exact block_00461
                  ·
                    by_cases h463 : b<463
                    ·
                      have he : b=462 := by omega
                      subst b
                      change blockCheck caseLookup (64*462) Case1578.rowBlock00462=true
                      exact block_00462
                    ·
                      by_cases h464 : b<464
                      ·
                        have he : b=463 := by omega
                        subst b
                        change blockCheck caseLookup (64*463) Case1578.rowBlock00463=true
                        exact block_00463
                      ·
                        have he : b=464 := by omega
                        subst b
                        change blockCheck caseLookup (64*464) Case1578.rowBlock00464=true
                        exact block_00464
              ·
                by_cases h470 : b<470
                ·
                  by_cases h467 : b<467
                  ·
                    by_cases h466 : b<466
                    ·
                      have he : b=465 := by omega
                      subst b
                      change blockCheck caseLookup (64*465) Case1578.rowBlock00465=true
                      exact block_00465
                    ·
                      have he : b=466 := by omega
                      subst b
                      change blockCheck caseLookup (64*466) Case1578.rowBlock00466=true
                      exact block_00466
                  ·
                    by_cases h468 : b<468
                    ·
                      have he : b=467 := by omega
                      subst b
                      change blockCheck caseLookup (64*467) Case1578.rowBlock00467=true
                      exact block_00467
                    ·
                      by_cases h469 : b<469
                      ·
                        have he : b=468 := by omega
                        subst b
                        change blockCheck caseLookup (64*468) Case1578.rowBlock00468=true
                        exact block_00468
                      ·
                        have he : b=469 := by omega
                        subst b
                        change blockCheck caseLookup (64*469) Case1578.rowBlock00469=true
                        exact block_00469
                ·
                  by_cases h473 : b<473
                  ·
                    by_cases h471 : b<471
                    ·
                      have he : b=470 := by omega
                      subst b
                      change blockCheck caseLookup (64*470) Case1578.rowBlock00470=true
                      exact block_00470
                    ·
                      by_cases h472 : b<472
                      ·
                        have he : b=471 := by omega
                        subst b
                        change blockCheck caseLookup (64*471) Case1578.rowBlock00471=true
                        exact block_00471
                      ·
                        have he : b=472 := by omega
                        subst b
                        change blockCheck caseLookup (64*472) Case1578.rowBlock00472=true
                        exact block_00472
                  ·
                    by_cases h474 : b<474
                    ·
                      have he : b=473 := by omega
                      subst b
                      change blockCheck caseLookup (64*473) Case1578.rowBlock00473=true
                      exact block_00473
                    ·
                      by_cases h475 : b<475
                      ·
                        have he : b=474 := by omega
                        subst b
                        change blockCheck caseLookup (64*474) Case1578.rowBlock00474=true
                        exact block_00474
                      ·
                        have he : b=475 := by omega
                        subst b
                        change blockCheck caseLookup (64*475) Case1578.rowBlock00475=true
                        exact block_00475
          ·
            by_cases h498 : b<498
            ·
              by_cases h487 : b<487
              ·
                by_cases h481 : b<481
                ·
                  by_cases h478 : b<478
                  ·
                    by_cases h477 : b<477
                    ·
                      have he : b=476 := by omega
                      subst b
                      change blockCheck caseLookup (64*476) Case1578.rowBlock00476=true
                      exact block_00476
                    ·
                      have he : b=477 := by omega
                      subst b
                      change blockCheck caseLookup (64*477) Case1578.rowBlock00477=true
                      exact block_00477
                  ·
                    by_cases h479 : b<479
                    ·
                      have he : b=478 := by omega
                      subst b
                      change blockCheck caseLookup (64*478) Case1578.rowBlock00478=true
                      exact block_00478
                    ·
                      by_cases h480 : b<480
                      ·
                        have he : b=479 := by omega
                        subst b
                        change blockCheck caseLookup (64*479) Case1578.rowBlock00479=true
                        exact block_00479
                      ·
                        have he : b=480 := by omega
                        subst b
                        change blockCheck caseLookup (64*480) Case1578.rowBlock00480=true
                        exact block_00480
                ·
                  by_cases h484 : b<484
                  ·
                    by_cases h482 : b<482
                    ·
                      have he : b=481 := by omega
                      subst b
                      change blockCheck caseLookup (64*481) Case1578.rowBlock00481=true
                      exact block_00481
                    ·
                      by_cases h483 : b<483
                      ·
                        have he : b=482 := by omega
                        subst b
                        change blockCheck caseLookup (64*482) Case1578.rowBlock00482=true
                        exact block_00482
                      ·
                        have he : b=483 := by omega
                        subst b
                        change blockCheck caseLookup (64*483) Case1578.rowBlock00483=true
                        exact block_00483
                  ·
                    by_cases h485 : b<485
                    ·
                      have he : b=484 := by omega
                      subst b
                      change blockCheck caseLookup (64*484) Case1578.rowBlock00484=true
                      exact block_00484
                    ·
                      by_cases h486 : b<486
                      ·
                        have he : b=485 := by omega
                        subst b
                        change blockCheck caseLookup (64*485) Case1578.rowBlock00485=true
                        exact block_00485
                      ·
                        have he : b=486 := by omega
                        subst b
                        change blockCheck caseLookup (64*486) Case1578.rowBlock00486=true
                        exact block_00486
              ·
                by_cases h492 : b<492
                ·
                  by_cases h489 : b<489
                  ·
                    by_cases h488 : b<488
                    ·
                      have he : b=487 := by omega
                      subst b
                      change blockCheck caseLookup (64*487) Case1578.rowBlock00487=true
                      exact block_00487
                    ·
                      have he : b=488 := by omega
                      subst b
                      change blockCheck caseLookup (64*488) Case1578.rowBlock00488=true
                      exact block_00488
                  ·
                    by_cases h490 : b<490
                    ·
                      have he : b=489 := by omega
                      subst b
                      change blockCheck caseLookup (64*489) Case1578.rowBlock00489=true
                      exact block_00489
                    ·
                      by_cases h491 : b<491
                      ·
                        have he : b=490 := by omega
                        subst b
                        change blockCheck caseLookup (64*490) Case1578.rowBlock00490=true
                        exact block_00490
                      ·
                        have he : b=491 := by omega
                        subst b
                        change blockCheck caseLookup (64*491) Case1578.rowBlock00491=true
                        exact block_00491
                ·
                  by_cases h495 : b<495
                  ·
                    by_cases h493 : b<493
                    ·
                      have he : b=492 := by omega
                      subst b
                      change blockCheck caseLookup (64*492) Case1578.rowBlock00492=true
                      exact block_00492
                    ·
                      by_cases h494 : b<494
                      ·
                        have he : b=493 := by omega
                        subst b
                        change blockCheck caseLookup (64*493) Case1578.rowBlock00493=true
                        exact block_00493
                      ·
                        have he : b=494 := by omega
                        subst b
                        change blockCheck caseLookup (64*494) Case1578.rowBlock00494=true
                        exact block_00494
                  ·
                    by_cases h496 : b<496
                    ·
                      have he : b=495 := by omega
                      subst b
                      change blockCheck caseLookup (64*495) Case1578.rowBlock00495=true
                      exact block_00495
                    ·
                      by_cases h497 : b<497
                      ·
                        have he : b=496 := by omega
                        subst b
                        change blockCheck caseLookup (64*496) Case1578.rowBlock00496=true
                        exact block_00496
                      ·
                        have he : b=497 := by omega
                        subst b
                        change blockCheck caseLookup (64*497) Case1578.rowBlock00497=true
                        exact block_00497
            ·
              by_cases h509 : b<509
              ·
                by_cases h503 : b<503
                ·
                  by_cases h500 : b<500
                  ·
                    by_cases h499 : b<499
                    ·
                      have he : b=498 := by omega
                      subst b
                      change blockCheck caseLookup (64*498) Case1578.rowBlock00498=true
                      exact block_00498
                    ·
                      have he : b=499 := by omega
                      subst b
                      change blockCheck caseLookup (64*499) Case1578.rowBlock00499=true
                      exact block_00499
                  ·
                    by_cases h501 : b<501
                    ·
                      have he : b=500 := by omega
                      subst b
                      change blockCheck caseLookup (64*500) Case1578.rowBlock00500=true
                      exact block_00500
                    ·
                      by_cases h502 : b<502
                      ·
                        have he : b=501 := by omega
                        subst b
                        change blockCheck caseLookup (64*501) Case1578.rowBlock00501=true
                        exact block_00501
                      ·
                        have he : b=502 := by omega
                        subst b
                        change blockCheck caseLookup (64*502) Case1578.rowBlock00502=true
                        exact block_00502
                ·
                  by_cases h506 : b<506
                  ·
                    by_cases h504 : b<504
                    ·
                      have he : b=503 := by omega
                      subst b
                      change blockCheck caseLookup (64*503) Case1578.rowBlock00503=true
                      exact block_00503
                    ·
                      by_cases h505 : b<505
                      ·
                        have he : b=504 := by omega
                        subst b
                        change blockCheck caseLookup (64*504) Case1578.rowBlock00504=true
                        exact block_00504
                      ·
                        have he : b=505 := by omega
                        subst b
                        change blockCheck caseLookup (64*505) Case1578.rowBlock00505=true
                        exact block_00505
                  ·
                    by_cases h507 : b<507
                    ·
                      have he : b=506 := by omega
                      subst b
                      change blockCheck caseLookup (64*506) Case1578.rowBlock00506=true
                      exact block_00506
                    ·
                      by_cases h508 : b<508
                      ·
                        have he : b=507 := by omega
                        subst b
                        change blockCheck caseLookup (64*507) Case1578.rowBlock00507=true
                        exact block_00507
                      ·
                        have he : b=508 := by omega
                        subst b
                        change blockCheck caseLookup (64*508) Case1578.rowBlock00508=true
                        exact block_00508
              ·
                by_cases h514 : b<514
                ·
                  by_cases h511 : b<511
                  ·
                    by_cases h510 : b<510
                    ·
                      have he : b=509 := by omega
                      subst b
                      change blockCheck caseLookup (64*509) Case1578.rowBlock00509=true
                      exact block_00509
                    ·
                      have he : b=510 := by omega
                      subst b
                      change blockCheck caseLookup (64*510) Case1578.rowBlock00510=true
                      exact block_00510
                  ·
                    by_cases h512 : b<512
                    ·
                      have he : b=511 := by omega
                      subst b
                      change blockCheck caseLookup (64*511) Case1578.rowBlock00511=true
                      exact block_00511
                    ·
                      by_cases h513 : b<513
                      ·
                        have he : b=512 := by omega
                        subst b
                        change blockCheck caseLookup (64*512) Case1578.rowBlock00512=true
                        exact block_00512
                      ·
                        have he : b=513 := by omega
                        subst b
                        change blockCheck caseLookup (64*513) Case1578.rowBlock00513=true
                        exact block_00513
                ·
                  by_cases h517 : b<517
                  ·
                    by_cases h515 : b<515
                    ·
                      have he : b=514 := by omega
                      subst b
                      change blockCheck caseLookup (64*514) Case1578.rowBlock00514=true
                      exact block_00514
                    ·
                      by_cases h516 : b<516
                      ·
                        have he : b=515 := by omega
                        subst b
                        change blockCheck caseLookup (64*515) Case1578.rowBlock00515=true
                        exact block_00515
                      ·
                        have he : b=516 := by omega
                        subst b
                        change blockCheck caseLookup (64*516) Case1578.rowBlock00516=true
                        exact block_00516
                  ·
                    by_cases h518 : b<518
                    ·
                      have he : b=517 := by omega
                      subst b
                      change blockCheck caseLookup (64*517) Case1578.rowBlock00517=true
                      exact block_00517
                    ·
                      by_cases h519 : b<519
                      ·
                        have he : b=518 := by omega
                        subst b
                        change blockCheck caseLookup (64*518) Case1578.rowBlock00518=true
                        exact block_00518
                      ·
                        have he : b=519 := by omega
                        subst b
                        change blockCheck caseLookup (64*519) Case1578.rowBlock00519=true
                        exact block_00519
      ·
        by_cases h607 : b<607
        ·
          by_cases h563 : b<563
          ·
            by_cases h541 : b<541
            ·
              by_cases h530 : b<530
              ·
                by_cases h525 : b<525
                ·
                  by_cases h522 : b<522
                  ·
                    by_cases h521 : b<521
                    ·
                      have he : b=520 := by omega
                      subst b
                      change blockCheck caseLookup (64*520) Case1578.rowBlock00520=true
                      exact block_00520
                    ·
                      have he : b=521 := by omega
                      subst b
                      change blockCheck caseLookup (64*521) Case1578.rowBlock00521=true
                      exact block_00521
                  ·
                    by_cases h523 : b<523
                    ·
                      have he : b=522 := by omega
                      subst b
                      change blockCheck caseLookup (64*522) Case1578.rowBlock00522=true
                      exact block_00522
                    ·
                      by_cases h524 : b<524
                      ·
                        have he : b=523 := by omega
                        subst b
                        change blockCheck caseLookup (64*523) Case1578.rowBlock00523=true
                        exact block_00523
                      ·
                        have he : b=524 := by omega
                        subst b
                        change blockCheck caseLookup (64*524) Case1578.rowBlock00524=true
                        exact block_00524
                ·
                  by_cases h527 : b<527
                  ·
                    by_cases h526 : b<526
                    ·
                      have he : b=525 := by omega
                      subst b
                      change blockCheck caseLookup (64*525) Case1578.rowBlock00525=true
                      exact block_00525
                    ·
                      have he : b=526 := by omega
                      subst b
                      change blockCheck caseLookup (64*526) Case1578.rowBlock00526=true
                      exact block_00526
                  ·
                    by_cases h528 : b<528
                    ·
                      have he : b=527 := by omega
                      subst b
                      change blockCheck caseLookup (64*527) Case1578.rowBlock00527=true
                      exact block_00527
                    ·
                      by_cases h529 : b<529
                      ·
                        have he : b=528 := by omega
                        subst b
                        change blockCheck caseLookup (64*528) Case1578.rowBlock00528=true
                        exact block_00528
                      ·
                        have he : b=529 := by omega
                        subst b
                        change blockCheck caseLookup (64*529) Case1578.rowBlock00529=true
                        exact block_00529
              ·
                by_cases h535 : b<535
                ·
                  by_cases h532 : b<532
                  ·
                    by_cases h531 : b<531
                    ·
                      have he : b=530 := by omega
                      subst b
                      change blockCheck caseLookup (64*530) Case1578.rowBlock00530=true
                      exact block_00530
                    ·
                      have he : b=531 := by omega
                      subst b
                      change blockCheck caseLookup (64*531) Case1578.rowBlock00531=true
                      exact block_00531
                  ·
                    by_cases h533 : b<533
                    ·
                      have he : b=532 := by omega
                      subst b
                      change blockCheck caseLookup (64*532) Case1578.rowBlock00532=true
                      exact block_00532
                    ·
                      by_cases h534 : b<534
                      ·
                        have he : b=533 := by omega
                        subst b
                        change blockCheck caseLookup (64*533) Case1578.rowBlock00533=true
                        exact block_00533
                      ·
                        have he : b=534 := by omega
                        subst b
                        change blockCheck caseLookup (64*534) Case1578.rowBlock00534=true
                        exact block_00534
                ·
                  by_cases h538 : b<538
                  ·
                    by_cases h536 : b<536
                    ·
                      have he : b=535 := by omega
                      subst b
                      change blockCheck caseLookup (64*535) Case1578.rowBlock00535=true
                      exact block_00535
                    ·
                      by_cases h537 : b<537
                      ·
                        have he : b=536 := by omega
                        subst b
                        change blockCheck caseLookup (64*536) Case1578.rowBlock00536=true
                        exact block_00536
                      ·
                        have he : b=537 := by omega
                        subst b
                        change blockCheck caseLookup (64*537) Case1578.rowBlock00537=true
                        exact block_00537
                  ·
                    by_cases h539 : b<539
                    ·
                      have he : b=538 := by omega
                      subst b
                      change blockCheck caseLookup (64*538) Case1578.rowBlock00538=true
                      exact block_00538
                    ·
                      by_cases h540 : b<540
                      ·
                        have he : b=539 := by omega
                        subst b
                        change blockCheck caseLookup (64*539) Case1578.rowBlock00539=true
                        exact block_00539
                      ·
                        have he : b=540 := by omega
                        subst b
                        change blockCheck caseLookup (64*540) Case1578.rowBlock00540=true
                        exact block_00540
            ·
              by_cases h552 : b<552
              ·
                by_cases h546 : b<546
                ·
                  by_cases h543 : b<543
                  ·
                    by_cases h542 : b<542
                    ·
                      have he : b=541 := by omega
                      subst b
                      change blockCheck caseLookup (64*541) Case1578.rowBlock00541=true
                      exact block_00541
                    ·
                      have he : b=542 := by omega
                      subst b
                      change blockCheck caseLookup (64*542) Case1578.rowBlock00542=true
                      exact block_00542
                  ·
                    by_cases h544 : b<544
                    ·
                      have he : b=543 := by omega
                      subst b
                      change blockCheck caseLookup (64*543) Case1578.rowBlock00543=true
                      exact block_00543
                    ·
                      by_cases h545 : b<545
                      ·
                        have he : b=544 := by omega
                        subst b
                        change blockCheck caseLookup (64*544) Case1578.rowBlock00544=true
                        exact block_00544
                      ·
                        have he : b=545 := by omega
                        subst b
                        change blockCheck caseLookup (64*545) Case1578.rowBlock00545=true
                        exact block_00545
                ·
                  by_cases h549 : b<549
                  ·
                    by_cases h547 : b<547
                    ·
                      have he : b=546 := by omega
                      subst b
                      change blockCheck caseLookup (64*546) Case1578.rowBlock00546=true
                      exact block_00546
                    ·
                      by_cases h548 : b<548
                      ·
                        have he : b=547 := by omega
                        subst b
                        change blockCheck caseLookup (64*547) Case1578.rowBlock00547=true
                        exact block_00547
                      ·
                        have he : b=548 := by omega
                        subst b
                        change blockCheck caseLookup (64*548) Case1578.rowBlock00548=true
                        exact block_00548
                  ·
                    by_cases h550 : b<550
                    ·
                      have he : b=549 := by omega
                      subst b
                      change blockCheck caseLookup (64*549) Case1578.rowBlock00549=true
                      exact block_00549
                    ·
                      by_cases h551 : b<551
                      ·
                        have he : b=550 := by omega
                        subst b
                        change blockCheck caseLookup (64*550) Case1578.rowBlock00550=true
                        exact block_00550
                      ·
                        have he : b=551 := by omega
                        subst b
                        change blockCheck caseLookup (64*551) Case1578.rowBlock00551=true
                        exact block_00551
              ·
                by_cases h557 : b<557
                ·
                  by_cases h554 : b<554
                  ·
                    by_cases h553 : b<553
                    ·
                      have he : b=552 := by omega
                      subst b
                      change blockCheck caseLookup (64*552) Case1578.rowBlock00552=true
                      exact block_00552
                    ·
                      have he : b=553 := by omega
                      subst b
                      change blockCheck caseLookup (64*553) Case1578.rowBlock00553=true
                      exact block_00553
                  ·
                    by_cases h555 : b<555
                    ·
                      have he : b=554 := by omega
                      subst b
                      change blockCheck caseLookup (64*554) Case1578.rowBlock00554=true
                      exact block_00554
                    ·
                      by_cases h556 : b<556
                      ·
                        have he : b=555 := by omega
                        subst b
                        change blockCheck caseLookup (64*555) Case1578.rowBlock00555=true
                        exact block_00555
                      ·
                        have he : b=556 := by omega
                        subst b
                        change blockCheck caseLookup (64*556) Case1578.rowBlock00556=true
                        exact block_00556
                ·
                  by_cases h560 : b<560
                  ·
                    by_cases h558 : b<558
                    ·
                      have he : b=557 := by omega
                      subst b
                      change blockCheck caseLookup (64*557) Case1578.rowBlock00557=true
                      exact block_00557
                    ·
                      by_cases h559 : b<559
                      ·
                        have he : b=558 := by omega
                        subst b
                        change blockCheck caseLookup (64*558) Case1578.rowBlock00558=true
                        exact block_00558
                      ·
                        have he : b=559 := by omega
                        subst b
                        change blockCheck caseLookup (64*559) Case1578.rowBlock00559=true
                        exact block_00559
                  ·
                    by_cases h561 : b<561
                    ·
                      have he : b=560 := by omega
                      subst b
                      change blockCheck caseLookup (64*560) Case1578.rowBlock00560=true
                      exact block_00560
                    ·
                      by_cases h562 : b<562
                      ·
                        have he : b=561 := by omega
                        subst b
                        change blockCheck caseLookup (64*561) Case1578.rowBlock00561=true
                        exact block_00561
                      ·
                        have he : b=562 := by omega
                        subst b
                        change blockCheck caseLookup (64*562) Case1578.rowBlock00562=true
                        exact block_00562
          ·
            by_cases h585 : b<585
            ·
              by_cases h574 : b<574
              ·
                by_cases h568 : b<568
                ·
                  by_cases h565 : b<565
                  ·
                    by_cases h564 : b<564
                    ·
                      have he : b=563 := by omega
                      subst b
                      change blockCheck caseLookup (64*563) Case1578.rowBlock00563=true
                      exact block_00563
                    ·
                      have he : b=564 := by omega
                      subst b
                      change blockCheck caseLookup (64*564) Case1578.rowBlock00564=true
                      exact block_00564
                  ·
                    by_cases h566 : b<566
                    ·
                      have he : b=565 := by omega
                      subst b
                      change blockCheck caseLookup (64*565) Case1578.rowBlock00565=true
                      exact block_00565
                    ·
                      by_cases h567 : b<567
                      ·
                        have he : b=566 := by omega
                        subst b
                        change blockCheck caseLookup (64*566) Case1578.rowBlock00566=true
                        exact block_00566
                      ·
                        have he : b=567 := by omega
                        subst b
                        change blockCheck caseLookup (64*567) Case1578.rowBlock00567=true
                        exact block_00567
                ·
                  by_cases h571 : b<571
                  ·
                    by_cases h569 : b<569
                    ·
                      have he : b=568 := by omega
                      subst b
                      change blockCheck caseLookup (64*568) Case1578.rowBlock00568=true
                      exact block_00568
                    ·
                      by_cases h570 : b<570
                      ·
                        have he : b=569 := by omega
                        subst b
                        change blockCheck caseLookup (64*569) Case1578.rowBlock00569=true
                        exact block_00569
                      ·
                        have he : b=570 := by omega
                        subst b
                        change blockCheck caseLookup (64*570) Case1578.rowBlock00570=true
                        exact block_00570
                  ·
                    by_cases h572 : b<572
                    ·
                      have he : b=571 := by omega
                      subst b
                      change blockCheck caseLookup (64*571) Case1578.rowBlock00571=true
                      exact block_00571
                    ·
                      by_cases h573 : b<573
                      ·
                        have he : b=572 := by omega
                        subst b
                        change blockCheck caseLookup (64*572) Case1578.rowBlock00572=true
                        exact block_00572
                      ·
                        have he : b=573 := by omega
                        subst b
                        change blockCheck caseLookup (64*573) Case1578.rowBlock00573=true
                        exact block_00573
              ·
                by_cases h579 : b<579
                ·
                  by_cases h576 : b<576
                  ·
                    by_cases h575 : b<575
                    ·
                      have he : b=574 := by omega
                      subst b
                      change blockCheck caseLookup (64*574) Case1578.rowBlock00574=true
                      exact block_00574
                    ·
                      have he : b=575 := by omega
                      subst b
                      change blockCheck caseLookup (64*575) Case1578.rowBlock00575=true
                      exact block_00575
                  ·
                    by_cases h577 : b<577
                    ·
                      have he : b=576 := by omega
                      subst b
                      change blockCheck caseLookup (64*576) Case1578.rowBlock00576=true
                      exact block_00576
                    ·
                      by_cases h578 : b<578
                      ·
                        have he : b=577 := by omega
                        subst b
                        change blockCheck caseLookup (64*577) Case1578.rowBlock00577=true
                        exact block_00577
                      ·
                        have he : b=578 := by omega
                        subst b
                        change blockCheck caseLookup (64*578) Case1578.rowBlock00578=true
                        exact block_00578
                ·
                  by_cases h582 : b<582
                  ·
                    by_cases h580 : b<580
                    ·
                      have he : b=579 := by omega
                      subst b
                      change blockCheck caseLookup (64*579) Case1578.rowBlock00579=true
                      exact block_00579
                    ·
                      by_cases h581 : b<581
                      ·
                        have he : b=580 := by omega
                        subst b
                        change blockCheck caseLookup (64*580) Case1578.rowBlock00580=true
                        exact block_00580
                      ·
                        have he : b=581 := by omega
                        subst b
                        change blockCheck caseLookup (64*581) Case1578.rowBlock00581=true
                        exact block_00581
                  ·
                    by_cases h583 : b<583
                    ·
                      have he : b=582 := by omega
                      subst b
                      change blockCheck caseLookup (64*582) Case1578.rowBlock00582=true
                      exact block_00582
                    ·
                      by_cases h584 : b<584
                      ·
                        have he : b=583 := by omega
                        subst b
                        change blockCheck caseLookup (64*583) Case1578.rowBlock00583=true
                        exact block_00583
                      ·
                        have he : b=584 := by omega
                        subst b
                        change blockCheck caseLookup (64*584) Case1578.rowBlock00584=true
                        exact block_00584
            ·
              by_cases h596 : b<596
              ·
                by_cases h590 : b<590
                ·
                  by_cases h587 : b<587
                  ·
                    by_cases h586 : b<586
                    ·
                      have he : b=585 := by omega
                      subst b
                      change blockCheck caseLookup (64*585) Case1578.rowBlock00585=true
                      exact block_00585
                    ·
                      have he : b=586 := by omega
                      subst b
                      change blockCheck caseLookup (64*586) Case1578.rowBlock00586=true
                      exact block_00586
                  ·
                    by_cases h588 : b<588
                    ·
                      have he : b=587 := by omega
                      subst b
                      change blockCheck caseLookup (64*587) Case1578.rowBlock00587=true
                      exact block_00587
                    ·
                      by_cases h589 : b<589
                      ·
                        have he : b=588 := by omega
                        subst b
                        change blockCheck caseLookup (64*588) Case1578.rowBlock00588=true
                        exact block_00588
                      ·
                        have he : b=589 := by omega
                        subst b
                        change blockCheck caseLookup (64*589) Case1578.rowBlock00589=true
                        exact block_00589
                ·
                  by_cases h593 : b<593
                  ·
                    by_cases h591 : b<591
                    ·
                      have he : b=590 := by omega
                      subst b
                      change blockCheck caseLookup (64*590) Case1578.rowBlock00590=true
                      exact block_00590
                    ·
                      by_cases h592 : b<592
                      ·
                        have he : b=591 := by omega
                        subst b
                        change blockCheck caseLookup (64*591) Case1578.rowBlock00591=true
                        exact block_00591
                      ·
                        have he : b=592 := by omega
                        subst b
                        change blockCheck caseLookup (64*592) Case1578.rowBlock00592=true
                        exact block_00592
                  ·
                    by_cases h594 : b<594
                    ·
                      have he : b=593 := by omega
                      subst b
                      change blockCheck caseLookup (64*593) Case1578.rowBlock00593=true
                      exact block_00593
                    ·
                      by_cases h595 : b<595
                      ·
                        have he : b=594 := by omega
                        subst b
                        change blockCheck caseLookup (64*594) Case1578.rowBlock00594=true
                        exact block_00594
                      ·
                        have he : b=595 := by omega
                        subst b
                        change blockCheck caseLookup (64*595) Case1578.rowBlock00595=true
                        exact block_00595
              ·
                by_cases h601 : b<601
                ·
                  by_cases h598 : b<598
                  ·
                    by_cases h597 : b<597
                    ·
                      have he : b=596 := by omega
                      subst b
                      change blockCheck caseLookup (64*596) Case1578.rowBlock00596=true
                      exact block_00596
                    ·
                      have he : b=597 := by omega
                      subst b
                      change blockCheck caseLookup (64*597) Case1578.rowBlock00597=true
                      exact block_00597
                  ·
                    by_cases h599 : b<599
                    ·
                      have he : b=598 := by omega
                      subst b
                      change blockCheck caseLookup (64*598) Case1578.rowBlock00598=true
                      exact block_00598
                    ·
                      by_cases h600 : b<600
                      ·
                        have he : b=599 := by omega
                        subst b
                        change blockCheck caseLookup (64*599) Case1578.rowBlock00599=true
                        exact block_00599
                      ·
                        have he : b=600 := by omega
                        subst b
                        change blockCheck caseLookup (64*600) Case1578.rowBlock00600=true
                        exact block_00600
                ·
                  by_cases h604 : b<604
                  ·
                    by_cases h602 : b<602
                    ·
                      have he : b=601 := by omega
                      subst b
                      change blockCheck caseLookup (64*601) Case1578.rowBlock00601=true
                      exact block_00601
                    ·
                      by_cases h603 : b<603
                      ·
                        have he : b=602 := by omega
                        subst b
                        change blockCheck caseLookup (64*602) Case1578.rowBlock00602=true
                        exact block_00602
                      ·
                        have he : b=603 := by omega
                        subst b
                        change blockCheck caseLookup (64*603) Case1578.rowBlock00603=true
                        exact block_00603
                  ·
                    by_cases h605 : b<605
                    ·
                      have he : b=604 := by omega
                      subst b
                      change blockCheck caseLookup (64*604) Case1578.rowBlock00604=true
                      exact block_00604
                    ·
                      by_cases h606 : b<606
                      ·
                        have he : b=605 := by omega
                        subst b
                        change blockCheck caseLookup (64*605) Case1578.rowBlock00605=true
                        exact block_00605
                      ·
                        have he : b=606 := by omega
                        subst b
                        change blockCheck caseLookup (64*606) Case1578.rowBlock00606=true
                        exact block_00606
        ·
          by_cases h650 : b<650
          ·
            by_cases h628 : b<628
            ·
              by_cases h617 : b<617
              ·
                by_cases h612 : b<612
                ·
                  by_cases h609 : b<609
                  ·
                    by_cases h608 : b<608
                    ·
                      have he : b=607 := by omega
                      subst b
                      change blockCheck caseLookup (64*607) Case1578.rowBlock00607=true
                      exact block_00607
                    ·
                      have he : b=608 := by omega
                      subst b
                      change blockCheck caseLookup (64*608) Case1578.rowBlock00608=true
                      exact block_00608
                  ·
                    by_cases h610 : b<610
                    ·
                      have he : b=609 := by omega
                      subst b
                      change blockCheck caseLookup (64*609) Case1578.rowBlock00609=true
                      exact block_00609
                    ·
                      by_cases h611 : b<611
                      ·
                        have he : b=610 := by omega
                        subst b
                        change blockCheck caseLookup (64*610) Case1578.rowBlock00610=true
                        exact block_00610
                      ·
                        have he : b=611 := by omega
                        subst b
                        change blockCheck caseLookup (64*611) Case1578.rowBlock00611=true
                        exact block_00611
                ·
                  by_cases h614 : b<614
                  ·
                    by_cases h613 : b<613
                    ·
                      have he : b=612 := by omega
                      subst b
                      change blockCheck caseLookup (64*612) Case1578.rowBlock00612=true
                      exact block_00612
                    ·
                      have he : b=613 := by omega
                      subst b
                      change blockCheck caseLookup (64*613) Case1578.rowBlock00613=true
                      exact block_00613
                  ·
                    by_cases h615 : b<615
                    ·
                      have he : b=614 := by omega
                      subst b
                      change blockCheck caseLookup (64*614) Case1578.rowBlock00614=true
                      exact block_00614
                    ·
                      by_cases h616 : b<616
                      ·
                        have he : b=615 := by omega
                        subst b
                        change blockCheck caseLookup (64*615) Case1578.rowBlock00615=true
                        exact block_00615
                      ·
                        have he : b=616 := by omega
                        subst b
                        change blockCheck caseLookup (64*616) Case1578.rowBlock00616=true
                        exact block_00616
              ·
                by_cases h622 : b<622
                ·
                  by_cases h619 : b<619
                  ·
                    by_cases h618 : b<618
                    ·
                      have he : b=617 := by omega
                      subst b
                      change blockCheck caseLookup (64*617) Case1578.rowBlock00617=true
                      exact block_00617
                    ·
                      have he : b=618 := by omega
                      subst b
                      change blockCheck caseLookup (64*618) Case1578.rowBlock00618=true
                      exact block_00618
                  ·
                    by_cases h620 : b<620
                    ·
                      have he : b=619 := by omega
                      subst b
                      change blockCheck caseLookup (64*619) Case1578.rowBlock00619=true
                      exact block_00619
                    ·
                      by_cases h621 : b<621
                      ·
                        have he : b=620 := by omega
                        subst b
                        change blockCheck caseLookup (64*620) Case1578.rowBlock00620=true
                        exact block_00620
                      ·
                        have he : b=621 := by omega
                        subst b
                        change blockCheck caseLookup (64*621) Case1578.rowBlock00621=true
                        exact block_00621
                ·
                  by_cases h625 : b<625
                  ·
                    by_cases h623 : b<623
                    ·
                      have he : b=622 := by omega
                      subst b
                      change blockCheck caseLookup (64*622) Case1578.rowBlock00622=true
                      exact block_00622
                    ·
                      by_cases h624 : b<624
                      ·
                        have he : b=623 := by omega
                        subst b
                        change blockCheck caseLookup (64*623) Case1578.rowBlock00623=true
                        exact block_00623
                      ·
                        have he : b=624 := by omega
                        subst b
                        change blockCheck caseLookup (64*624) Case1578.rowBlock00624=true
                        exact block_00624
                  ·
                    by_cases h626 : b<626
                    ·
                      have he : b=625 := by omega
                      subst b
                      change blockCheck caseLookup (64*625) Case1578.rowBlock00625=true
                      exact block_00625
                    ·
                      by_cases h627 : b<627
                      ·
                        have he : b=626 := by omega
                        subst b
                        change blockCheck caseLookup (64*626) Case1578.rowBlock00626=true
                        exact block_00626
                      ·
                        have he : b=627 := by omega
                        subst b
                        change blockCheck caseLookup (64*627) Case1578.rowBlock00627=true
                        exact block_00627
            ·
              by_cases h639 : b<639
              ·
                by_cases h633 : b<633
                ·
                  by_cases h630 : b<630
                  ·
                    by_cases h629 : b<629
                    ·
                      have he : b=628 := by omega
                      subst b
                      change blockCheck caseLookup (64*628) Case1578.rowBlock00628=true
                      exact block_00628
                    ·
                      have he : b=629 := by omega
                      subst b
                      change blockCheck caseLookup (64*629) Case1578.rowBlock00629=true
                      exact block_00629
                  ·
                    by_cases h631 : b<631
                    ·
                      have he : b=630 := by omega
                      subst b
                      change blockCheck caseLookup (64*630) Case1578.rowBlock00630=true
                      exact block_00630
                    ·
                      by_cases h632 : b<632
                      ·
                        have he : b=631 := by omega
                        subst b
                        change blockCheck caseLookup (64*631) Case1578.rowBlock00631=true
                        exact block_00631
                      ·
                        have he : b=632 := by omega
                        subst b
                        change blockCheck caseLookup (64*632) Case1578.rowBlock00632=true
                        exact block_00632
                ·
                  by_cases h636 : b<636
                  ·
                    by_cases h634 : b<634
                    ·
                      have he : b=633 := by omega
                      subst b
                      change blockCheck caseLookup (64*633) Case1578.rowBlock00633=true
                      exact block_00633
                    ·
                      by_cases h635 : b<635
                      ·
                        have he : b=634 := by omega
                        subst b
                        change blockCheck caseLookup (64*634) Case1578.rowBlock00634=true
                        exact block_00634
                      ·
                        have he : b=635 := by omega
                        subst b
                        change blockCheck caseLookup (64*635) Case1578.rowBlock00635=true
                        exact block_00635
                  ·
                    by_cases h637 : b<637
                    ·
                      have he : b=636 := by omega
                      subst b
                      change blockCheck caseLookup (64*636) Case1578.rowBlock00636=true
                      exact block_00636
                    ·
                      by_cases h638 : b<638
                      ·
                        have he : b=637 := by omega
                        subst b
                        change blockCheck caseLookup (64*637) Case1578.rowBlock00637=true
                        exact block_00637
                      ·
                        have he : b=638 := by omega
                        subst b
                        change blockCheck caseLookup (64*638) Case1578.rowBlock00638=true
                        exact block_00638
              ·
                by_cases h644 : b<644
                ·
                  by_cases h641 : b<641
                  ·
                    by_cases h640 : b<640
                    ·
                      have he : b=639 := by omega
                      subst b
                      change blockCheck caseLookup (64*639) Case1578.rowBlock00639=true
                      exact block_00639
                    ·
                      have he : b=640 := by omega
                      subst b
                      change blockCheck caseLookup (64*640) Case1578.rowBlock00640=true
                      exact block_00640
                  ·
                    by_cases h642 : b<642
                    ·
                      have he : b=641 := by omega
                      subst b
                      change blockCheck caseLookup (64*641) Case1578.rowBlock00641=true
                      exact block_00641
                    ·
                      by_cases h643 : b<643
                      ·
                        have he : b=642 := by omega
                        subst b
                        change blockCheck caseLookup (64*642) Case1578.rowBlock00642=true
                        exact block_00642
                      ·
                        have he : b=643 := by omega
                        subst b
                        change blockCheck caseLookup (64*643) Case1578.rowBlock00643=true
                        exact block_00643
                ·
                  by_cases h647 : b<647
                  ·
                    by_cases h645 : b<645
                    ·
                      have he : b=644 := by omega
                      subst b
                      change blockCheck caseLookup (64*644) Case1578.rowBlock00644=true
                      exact block_00644
                    ·
                      by_cases h646 : b<646
                      ·
                        have he : b=645 := by omega
                        subst b
                        change blockCheck caseLookup (64*645) Case1578.rowBlock00645=true
                        exact block_00645
                      ·
                        have he : b=646 := by omega
                        subst b
                        change blockCheck caseLookup (64*646) Case1578.rowBlock00646=true
                        exact block_00646
                  ·
                    by_cases h648 : b<648
                    ·
                      have he : b=647 := by omega
                      subst b
                      change blockCheck caseLookup (64*647) Case1578.rowBlock00647=true
                      exact block_00647
                    ·
                      by_cases h649 : b<649
                      ·
                        have he : b=648 := by omega
                        subst b
                        change blockCheck caseLookup (64*648) Case1578.rowBlock00648=true
                        exact block_00648
                      ·
                        have he : b=649 := by omega
                        subst b
                        change blockCheck caseLookup (64*649) Case1578.rowBlock00649=true
                        exact block_00649
          ·
            by_cases h672 : b<672
            ·
              by_cases h661 : b<661
              ·
                by_cases h655 : b<655
                ·
                  by_cases h652 : b<652
                  ·
                    by_cases h651 : b<651
                    ·
                      have he : b=650 := by omega
                      subst b
                      change blockCheck caseLookup (64*650) Case1578.rowBlock00650=true
                      exact block_00650
                    ·
                      have he : b=651 := by omega
                      subst b
                      change blockCheck caseLookup (64*651) Case1578.rowBlock00651=true
                      exact block_00651
                  ·
                    by_cases h653 : b<653
                    ·
                      have he : b=652 := by omega
                      subst b
                      change blockCheck caseLookup (64*652) Case1578.rowBlock00652=true
                      exact block_00652
                    ·
                      by_cases h654 : b<654
                      ·
                        have he : b=653 := by omega
                        subst b
                        change blockCheck caseLookup (64*653) Case1578.rowBlock00653=true
                        exact block_00653
                      ·
                        have he : b=654 := by omega
                        subst b
                        change blockCheck caseLookup (64*654) Case1578.rowBlock00654=true
                        exact block_00654
                ·
                  by_cases h658 : b<658
                  ·
                    by_cases h656 : b<656
                    ·
                      have he : b=655 := by omega
                      subst b
                      change blockCheck caseLookup (64*655) Case1578.rowBlock00655=true
                      exact block_00655
                    ·
                      by_cases h657 : b<657
                      ·
                        have he : b=656 := by omega
                        subst b
                        change blockCheck caseLookup (64*656) Case1578.rowBlock00656=true
                        exact block_00656
                      ·
                        have he : b=657 := by omega
                        subst b
                        change blockCheck caseLookup (64*657) Case1578.rowBlock00657=true
                        exact block_00657
                  ·
                    by_cases h659 : b<659
                    ·
                      have he : b=658 := by omega
                      subst b
                      change blockCheck caseLookup (64*658) Case1578.rowBlock00658=true
                      exact block_00658
                    ·
                      by_cases h660 : b<660
                      ·
                        have he : b=659 := by omega
                        subst b
                        change blockCheck caseLookup (64*659) Case1578.rowBlock00659=true
                        exact block_00659
                      ·
                        have he : b=660 := by omega
                        subst b
                        change blockCheck caseLookup (64*660) Case1578.rowBlock00660=true
                        exact block_00660
              ·
                by_cases h666 : b<666
                ·
                  by_cases h663 : b<663
                  ·
                    by_cases h662 : b<662
                    ·
                      have he : b=661 := by omega
                      subst b
                      change blockCheck caseLookup (64*661) Case1578.rowBlock00661=true
                      exact block_00661
                    ·
                      have he : b=662 := by omega
                      subst b
                      change blockCheck caseLookup (64*662) Case1578.rowBlock00662=true
                      exact block_00662
                  ·
                    by_cases h664 : b<664
                    ·
                      have he : b=663 := by omega
                      subst b
                      change blockCheck caseLookup (64*663) Case1578.rowBlock00663=true
                      exact block_00663
                    ·
                      by_cases h665 : b<665
                      ·
                        have he : b=664 := by omega
                        subst b
                        change blockCheck caseLookup (64*664) Case1578.rowBlock00664=true
                        exact block_00664
                      ·
                        have he : b=665 := by omega
                        subst b
                        change blockCheck caseLookup (64*665) Case1578.rowBlock00665=true
                        exact block_00665
                ·
                  by_cases h669 : b<669
                  ·
                    by_cases h667 : b<667
                    ·
                      have he : b=666 := by omega
                      subst b
                      change blockCheck caseLookup (64*666) Case1578.rowBlock00666=true
                      exact block_00666
                    ·
                      by_cases h668 : b<668
                      ·
                        have he : b=667 := by omega
                        subst b
                        change blockCheck caseLookup (64*667) Case1578.rowBlock00667=true
                        exact block_00667
                      ·
                        have he : b=668 := by omega
                        subst b
                        change blockCheck caseLookup (64*668) Case1578.rowBlock00668=true
                        exact block_00668
                  ·
                    by_cases h670 : b<670
                    ·
                      have he : b=669 := by omega
                      subst b
                      change blockCheck caseLookup (64*669) Case1578.rowBlock00669=true
                      exact block_00669
                    ·
                      by_cases h671 : b<671
                      ·
                        have he : b=670 := by omega
                        subst b
                        change blockCheck caseLookup (64*670) Case1578.rowBlock00670=true
                        exact block_00670
                      ·
                        have he : b=671 := by omega
                        subst b
                        change blockCheck caseLookup (64*671) Case1578.rowBlock00671=true
                        exact block_00671
            ·
              by_cases h683 : b<683
              ·
                by_cases h677 : b<677
                ·
                  by_cases h674 : b<674
                  ·
                    by_cases h673 : b<673
                    ·
                      have he : b=672 := by omega
                      subst b
                      change blockCheck caseLookup (64*672) Case1578.rowBlock00672=true
                      exact block_00672
                    ·
                      have he : b=673 := by omega
                      subst b
                      change blockCheck caseLookup (64*673) Case1578.rowBlock00673=true
                      exact block_00673
                  ·
                    by_cases h675 : b<675
                    ·
                      have he : b=674 := by omega
                      subst b
                      change blockCheck caseLookup (64*674) Case1578.rowBlock00674=true
                      exact block_00674
                    ·
                      by_cases h676 : b<676
                      ·
                        have he : b=675 := by omega
                        subst b
                        change blockCheck caseLookup (64*675) Case1578.rowBlock00675=true
                        exact block_00675
                      ·
                        have he : b=676 := by omega
                        subst b
                        change blockCheck caseLookup (64*676) Case1578.rowBlock00676=true
                        exact block_00676
                ·
                  by_cases h680 : b<680
                  ·
                    by_cases h678 : b<678
                    ·
                      have he : b=677 := by omega
                      subst b
                      change blockCheck caseLookup (64*677) Case1578.rowBlock00677=true
                      exact block_00677
                    ·
                      by_cases h679 : b<679
                      ·
                        have he : b=678 := by omega
                        subst b
                        change blockCheck caseLookup (64*678) Case1578.rowBlock00678=true
                        exact block_00678
                      ·
                        have he : b=679 := by omega
                        subst b
                        change blockCheck caseLookup (64*679) Case1578.rowBlock00679=true
                        exact block_00679
                  ·
                    by_cases h681 : b<681
                    ·
                      have he : b=680 := by omega
                      subst b
                      change blockCheck caseLookup (64*680) Case1578.rowBlock00680=true
                      exact block_00680
                    ·
                      by_cases h682 : b<682
                      ·
                        have he : b=681 := by omega
                        subst b
                        change blockCheck caseLookup (64*681) Case1578.rowBlock00681=true
                        exact block_00681
                      ·
                        have he : b=682 := by omega
                        subst b
                        change blockCheck caseLookup (64*682) Case1578.rowBlock00682=true
                        exact block_00682
              ·
                by_cases h688 : b<688
                ·
                  by_cases h685 : b<685
                  ·
                    by_cases h684 : b<684
                    ·
                      have he : b=683 := by omega
                      subst b
                      change blockCheck caseLookup (64*683) Case1578.rowBlock00683=true
                      exact block_00683
                    ·
                      have he : b=684 := by omega
                      subst b
                      change blockCheck caseLookup (64*684) Case1578.rowBlock00684=true
                      exact block_00684
                  ·
                    by_cases h686 : b<686
                    ·
                      have he : b=685 := by omega
                      subst b
                      change blockCheck caseLookup (64*685) Case1578.rowBlock00685=true
                      exact block_00685
                    ·
                      by_cases h687 : b<687
                      ·
                        have he : b=686 := by omega
                        subst b
                        change blockCheck caseLookup (64*686) Case1578.rowBlock00686=true
                        exact block_00686
                      ·
                        have he : b=687 := by omega
                        subst b
                        change blockCheck caseLookup (64*687) Case1578.rowBlock00687=true
                        exact block_00687
                ·
                  by_cases h691 : b<691
                  ·
                    by_cases h689 : b<689
                    ·
                      have he : b=688 := by omega
                      subst b
                      change blockCheck caseLookup (64*688) Case1578.rowBlock00688=true
                      exact block_00688
                    ·
                      by_cases h690 : b<690
                      ·
                        have he : b=689 := by omega
                        subst b
                        change blockCheck caseLookup (64*689) Case1578.rowBlock00689=true
                        exact block_00689
                      ·
                        have he : b=690 := by omega
                        subst b
                        change blockCheck caseLookup (64*690) Case1578.rowBlock00690=true
                        exact block_00690
                  ·
                    by_cases h692 : b<692
                    ·
                      have he : b=691 := by omega
                      subst b
                      change blockCheck caseLookup (64*691) Case1578.rowBlock00691=true
                      exact block_00691
                    ·
                      by_cases h693 : b<693
                      ·
                        have he : b=692 := by omega
                        subst b
                        change blockCheck caseLookup (64*692) Case1578.rowBlock00692=true
                        exact block_00692
                      ·
                        have he : b=693 := by omega
                        subst b
                        change blockCheck caseLookup (64*693) Case1578.rowBlock00693=true
                        exact block_00693
  ·
    by_cases h1041 : b<1041
    ·
      by_cases h867 : b<867
      ·
        by_cases h780 : b<780
        ·
          by_cases h737 : b<737
          ·
            by_cases h715 : b<715
            ·
              by_cases h704 : b<704
              ·
                by_cases h699 : b<699
                ·
                  by_cases h696 : b<696
                  ·
                    by_cases h695 : b<695
                    ·
                      have he : b=694 := by omega
                      subst b
                      change blockCheck caseLookup (64*694) Case1578.rowBlock00694=true
                      exact block_00694
                    ·
                      have he : b=695 := by omega
                      subst b
                      change blockCheck caseLookup (64*695) Case1578.rowBlock00695=true
                      exact block_00695
                  ·
                    by_cases h697 : b<697
                    ·
                      have he : b=696 := by omega
                      subst b
                      change blockCheck caseLookup (64*696) Case1578.rowBlock00696=true
                      exact block_00696
                    ·
                      by_cases h698 : b<698
                      ·
                        have he : b=697 := by omega
                        subst b
                        change blockCheck caseLookup (64*697) Case1578.rowBlock00697=true
                        exact block_00697
                      ·
                        have he : b=698 := by omega
                        subst b
                        change blockCheck caseLookup (64*698) Case1578.rowBlock00698=true
                        exact block_00698
                ·
                  by_cases h701 : b<701
                  ·
                    by_cases h700 : b<700
                    ·
                      have he : b=699 := by omega
                      subst b
                      change blockCheck caseLookup (64*699) Case1578.rowBlock00699=true
                      exact block_00699
                    ·
                      have he : b=700 := by omega
                      subst b
                      change blockCheck caseLookup (64*700) Case1578.rowBlock00700=true
                      exact block_00700
                  ·
                    by_cases h702 : b<702
                    ·
                      have he : b=701 := by omega
                      subst b
                      change blockCheck caseLookup (64*701) Case1578.rowBlock00701=true
                      exact block_00701
                    ·
                      by_cases h703 : b<703
                      ·
                        have he : b=702 := by omega
                        subst b
                        change blockCheck caseLookup (64*702) Case1578.rowBlock00702=true
                        exact block_00702
                      ·
                        have he : b=703 := by omega
                        subst b
                        change blockCheck caseLookup (64*703) Case1578.rowBlock00703=true
                        exact block_00703
              ·
                by_cases h709 : b<709
                ·
                  by_cases h706 : b<706
                  ·
                    by_cases h705 : b<705
                    ·
                      have he : b=704 := by omega
                      subst b
                      change blockCheck caseLookup (64*704) Case1578.rowBlock00704=true
                      exact block_00704
                    ·
                      have he : b=705 := by omega
                      subst b
                      change blockCheck caseLookup (64*705) Case1578.rowBlock00705=true
                      exact block_00705
                  ·
                    by_cases h707 : b<707
                    ·
                      have he : b=706 := by omega
                      subst b
                      change blockCheck caseLookup (64*706) Case1578.rowBlock00706=true
                      exact block_00706
                    ·
                      by_cases h708 : b<708
                      ·
                        have he : b=707 := by omega
                        subst b
                        change blockCheck caseLookup (64*707) Case1578.rowBlock00707=true
                        exact block_00707
                      ·
                        have he : b=708 := by omega
                        subst b
                        change blockCheck caseLookup (64*708) Case1578.rowBlock00708=true
                        exact block_00708
                ·
                  by_cases h712 : b<712
                  ·
                    by_cases h710 : b<710
                    ·
                      have he : b=709 := by omega
                      subst b
                      change blockCheck caseLookup (64*709) Case1578.rowBlock00709=true
                      exact block_00709
                    ·
                      by_cases h711 : b<711
                      ·
                        have he : b=710 := by omega
                        subst b
                        change blockCheck caseLookup (64*710) Case1578.rowBlock00710=true
                        exact block_00710
                      ·
                        have he : b=711 := by omega
                        subst b
                        change blockCheck caseLookup (64*711) Case1578.rowBlock00711=true
                        exact block_00711
                  ·
                    by_cases h713 : b<713
                    ·
                      have he : b=712 := by omega
                      subst b
                      change blockCheck caseLookup (64*712) Case1578.rowBlock00712=true
                      exact block_00712
                    ·
                      by_cases h714 : b<714
                      ·
                        have he : b=713 := by omega
                        subst b
                        change blockCheck caseLookup (64*713) Case1578.rowBlock00713=true
                        exact block_00713
                      ·
                        have he : b=714 := by omega
                        subst b
                        change blockCheck caseLookup (64*714) Case1578.rowBlock00714=true
                        exact block_00714
            ·
              by_cases h726 : b<726
              ·
                by_cases h720 : b<720
                ·
                  by_cases h717 : b<717
                  ·
                    by_cases h716 : b<716
                    ·
                      have he : b=715 := by omega
                      subst b
                      change blockCheck caseLookup (64*715) Case1578.rowBlock00715=true
                      exact block_00715
                    ·
                      have he : b=716 := by omega
                      subst b
                      change blockCheck caseLookup (64*716) Case1578.rowBlock00716=true
                      exact block_00716
                  ·
                    by_cases h718 : b<718
                    ·
                      have he : b=717 := by omega
                      subst b
                      change blockCheck caseLookup (64*717) Case1578.rowBlock00717=true
                      exact block_00717
                    ·
                      by_cases h719 : b<719
                      ·
                        have he : b=718 := by omega
                        subst b
                        change blockCheck caseLookup (64*718) Case1578.rowBlock00718=true
                        exact block_00718
                      ·
                        have he : b=719 := by omega
                        subst b
                        change blockCheck caseLookup (64*719) Case1578.rowBlock00719=true
                        exact block_00719
                ·
                  by_cases h723 : b<723
                  ·
                    by_cases h721 : b<721
                    ·
                      have he : b=720 := by omega
                      subst b
                      change blockCheck caseLookup (64*720) Case1578.rowBlock00720=true
                      exact block_00720
                    ·
                      by_cases h722 : b<722
                      ·
                        have he : b=721 := by omega
                        subst b
                        change blockCheck caseLookup (64*721) Case1578.rowBlock00721=true
                        exact block_00721
                      ·
                        have he : b=722 := by omega
                        subst b
                        change blockCheck caseLookup (64*722) Case1578.rowBlock00722=true
                        exact block_00722
                  ·
                    by_cases h724 : b<724
                    ·
                      have he : b=723 := by omega
                      subst b
                      change blockCheck caseLookup (64*723) Case1578.rowBlock00723=true
                      exact block_00723
                    ·
                      by_cases h725 : b<725
                      ·
                        have he : b=724 := by omega
                        subst b
                        change blockCheck caseLookup (64*724) Case1578.rowBlock00724=true
                        exact block_00724
                      ·
                        have he : b=725 := by omega
                        subst b
                        change blockCheck caseLookup (64*725) Case1578.rowBlock00725=true
                        exact block_00725
              ·
                by_cases h731 : b<731
                ·
                  by_cases h728 : b<728
                  ·
                    by_cases h727 : b<727
                    ·
                      have he : b=726 := by omega
                      subst b
                      change blockCheck caseLookup (64*726) Case1578.rowBlock00726=true
                      exact block_00726
                    ·
                      have he : b=727 := by omega
                      subst b
                      change blockCheck caseLookup (64*727) Case1578.rowBlock00727=true
                      exact block_00727
                  ·
                    by_cases h729 : b<729
                    ·
                      have he : b=728 := by omega
                      subst b
                      change blockCheck caseLookup (64*728) Case1578.rowBlock00728=true
                      exact block_00728
                    ·
                      by_cases h730 : b<730
                      ·
                        have he : b=729 := by omega
                        subst b
                        change blockCheck caseLookup (64*729) Case1578.rowBlock00729=true
                        exact block_00729
                      ·
                        have he : b=730 := by omega
                        subst b
                        change blockCheck caseLookup (64*730) Case1578.rowBlock00730=true
                        exact block_00730
                ·
                  by_cases h734 : b<734
                  ·
                    by_cases h732 : b<732
                    ·
                      have he : b=731 := by omega
                      subst b
                      change blockCheck caseLookup (64*731) Case1578.rowBlock00731=true
                      exact block_00731
                    ·
                      by_cases h733 : b<733
                      ·
                        have he : b=732 := by omega
                        subst b
                        change blockCheck caseLookup (64*732) Case1578.rowBlock00732=true
                        exact block_00732
                      ·
                        have he : b=733 := by omega
                        subst b
                        change blockCheck caseLookup (64*733) Case1578.rowBlock00733=true
                        exact block_00733
                  ·
                    by_cases h735 : b<735
                    ·
                      have he : b=734 := by omega
                      subst b
                      change blockCheck caseLookup (64*734) Case1578.rowBlock00734=true
                      exact block_00734
                    ·
                      by_cases h736 : b<736
                      ·
                        have he : b=735 := by omega
                        subst b
                        change blockCheck caseLookup (64*735) Case1578.rowBlock00735=true
                        exact block_00735
                      ·
                        have he : b=736 := by omega
                        subst b
                        change blockCheck caseLookup (64*736) Case1578.rowBlock00736=true
                        exact block_00736
          ·
            by_cases h758 : b<758
            ·
              by_cases h747 : b<747
              ·
                by_cases h742 : b<742
                ·
                  by_cases h739 : b<739
                  ·
                    by_cases h738 : b<738
                    ·
                      have he : b=737 := by omega
                      subst b
                      change blockCheck caseLookup (64*737) Case1578.rowBlock00737=true
                      exact block_00737
                    ·
                      have he : b=738 := by omega
                      subst b
                      change blockCheck caseLookup (64*738) Case1578.rowBlock00738=true
                      exact block_00738
                  ·
                    by_cases h740 : b<740
                    ·
                      have he : b=739 := by omega
                      subst b
                      change blockCheck caseLookup (64*739) Case1578.rowBlock00739=true
                      exact block_00739
                    ·
                      by_cases h741 : b<741
                      ·
                        have he : b=740 := by omega
                        subst b
                        change blockCheck caseLookup (64*740) Case1578.rowBlock00740=true
                        exact block_00740
                      ·
                        have he : b=741 := by omega
                        subst b
                        change blockCheck caseLookup (64*741) Case1578.rowBlock00741=true
                        exact block_00741
                ·
                  by_cases h744 : b<744
                  ·
                    by_cases h743 : b<743
                    ·
                      have he : b=742 := by omega
                      subst b
                      change blockCheck caseLookup (64*742) Case1578.rowBlock00742=true
                      exact block_00742
                    ·
                      have he : b=743 := by omega
                      subst b
                      change blockCheck caseLookup (64*743) Case1578.rowBlock00743=true
                      exact block_00743
                  ·
                    by_cases h745 : b<745
                    ·
                      have he : b=744 := by omega
                      subst b
                      change blockCheck caseLookup (64*744) Case1578.rowBlock00744=true
                      exact block_00744
                    ·
                      by_cases h746 : b<746
                      ·
                        have he : b=745 := by omega
                        subst b
                        change blockCheck caseLookup (64*745) Case1578.rowBlock00745=true
                        exact block_00745
                      ·
                        have he : b=746 := by omega
                        subst b
                        change blockCheck caseLookup (64*746) Case1578.rowBlock00746=true
                        exact block_00746
              ·
                by_cases h752 : b<752
                ·
                  by_cases h749 : b<749
                  ·
                    by_cases h748 : b<748
                    ·
                      have he : b=747 := by omega
                      subst b
                      change blockCheck caseLookup (64*747) Case1578.rowBlock00747=true
                      exact block_00747
                    ·
                      have he : b=748 := by omega
                      subst b
                      change blockCheck caseLookup (64*748) Case1578.rowBlock00748=true
                      exact block_00748
                  ·
                    by_cases h750 : b<750
                    ·
                      have he : b=749 := by omega
                      subst b
                      change blockCheck caseLookup (64*749) Case1578.rowBlock00749=true
                      exact block_00749
                    ·
                      by_cases h751 : b<751
                      ·
                        have he : b=750 := by omega
                        subst b
                        change blockCheck caseLookup (64*750) Case1578.rowBlock00750=true
                        exact block_00750
                      ·
                        have he : b=751 := by omega
                        subst b
                        change blockCheck caseLookup (64*751) Case1578.rowBlock00751=true
                        exact block_00751
                ·
                  by_cases h755 : b<755
                  ·
                    by_cases h753 : b<753
                    ·
                      have he : b=752 := by omega
                      subst b
                      change blockCheck caseLookup (64*752) Case1578.rowBlock00752=true
                      exact block_00752
                    ·
                      by_cases h754 : b<754
                      ·
                        have he : b=753 := by omega
                        subst b
                        change blockCheck caseLookup (64*753) Case1578.rowBlock00753=true
                        exact block_00753
                      ·
                        have he : b=754 := by omega
                        subst b
                        change blockCheck caseLookup (64*754) Case1578.rowBlock00754=true
                        exact block_00754
                  ·
                    by_cases h756 : b<756
                    ·
                      have he : b=755 := by omega
                      subst b
                      change blockCheck caseLookup (64*755) Case1578.rowBlock00755=true
                      exact block_00755
                    ·
                      by_cases h757 : b<757
                      ·
                        have he : b=756 := by omega
                        subst b
                        change blockCheck caseLookup (64*756) Case1578.rowBlock00756=true
                        exact block_00756
                      ·
                        have he : b=757 := by omega
                        subst b
                        change blockCheck caseLookup (64*757) Case1578.rowBlock00757=true
                        exact block_00757
            ·
              by_cases h769 : b<769
              ·
                by_cases h763 : b<763
                ·
                  by_cases h760 : b<760
                  ·
                    by_cases h759 : b<759
                    ·
                      have he : b=758 := by omega
                      subst b
                      change blockCheck caseLookup (64*758) Case1578.rowBlock00758=true
                      exact block_00758
                    ·
                      have he : b=759 := by omega
                      subst b
                      change blockCheck caseLookup (64*759) Case1578.rowBlock00759=true
                      exact block_00759
                  ·
                    by_cases h761 : b<761
                    ·
                      have he : b=760 := by omega
                      subst b
                      change blockCheck caseLookup (64*760) Case1578.rowBlock00760=true
                      exact block_00760
                    ·
                      by_cases h762 : b<762
                      ·
                        have he : b=761 := by omega
                        subst b
                        change blockCheck caseLookup (64*761) Case1578.rowBlock00761=true
                        exact block_00761
                      ·
                        have he : b=762 := by omega
                        subst b
                        change blockCheck caseLookup (64*762) Case1578.rowBlock00762=true
                        exact block_00762
                ·
                  by_cases h766 : b<766
                  ·
                    by_cases h764 : b<764
                    ·
                      have he : b=763 := by omega
                      subst b
                      change blockCheck caseLookup (64*763) Case1578.rowBlock00763=true
                      exact block_00763
                    ·
                      by_cases h765 : b<765
                      ·
                        have he : b=764 := by omega
                        subst b
                        change blockCheck caseLookup (64*764) Case1578.rowBlock00764=true
                        exact block_00764
                      ·
                        have he : b=765 := by omega
                        subst b
                        change blockCheck caseLookup (64*765) Case1578.rowBlock00765=true
                        exact block_00765
                  ·
                    by_cases h767 : b<767
                    ·
                      have he : b=766 := by omega
                      subst b
                      change blockCheck caseLookup (64*766) Case1578.rowBlock00766=true
                      exact block_00766
                    ·
                      by_cases h768 : b<768
                      ·
                        have he : b=767 := by omega
                        subst b
                        change blockCheck caseLookup (64*767) Case1578.rowBlock00767=true
                        exact block_00767
                      ·
                        have he : b=768 := by omega
                        subst b
                        change blockCheck caseLookup (64*768) Case1578.rowBlock00768=true
                        exact block_00768
              ·
                by_cases h774 : b<774
                ·
                  by_cases h771 : b<771
                  ·
                    by_cases h770 : b<770
                    ·
                      have he : b=769 := by omega
                      subst b
                      change blockCheck caseLookup (64*769) Case1578.rowBlock00769=true
                      exact block_00769
                    ·
                      have he : b=770 := by omega
                      subst b
                      change blockCheck caseLookup (64*770) Case1578.rowBlock00770=true
                      exact block_00770
                  ·
                    by_cases h772 : b<772
                    ·
                      have he : b=771 := by omega
                      subst b
                      change blockCheck caseLookup (64*771) Case1578.rowBlock00771=true
                      exact block_00771
                    ·
                      by_cases h773 : b<773
                      ·
                        have he : b=772 := by omega
                        subst b
                        change blockCheck caseLookup (64*772) Case1578.rowBlock00772=true
                        exact block_00772
                      ·
                        have he : b=773 := by omega
                        subst b
                        change blockCheck caseLookup (64*773) Case1578.rowBlock00773=true
                        exact block_00773
                ·
                  by_cases h777 : b<777
                  ·
                    by_cases h775 : b<775
                    ·
                      have he : b=774 := by omega
                      subst b
                      change blockCheck caseLookup (64*774) Case1578.rowBlock00774=true
                      exact block_00774
                    ·
                      by_cases h776 : b<776
                      ·
                        have he : b=775 := by omega
                        subst b
                        change blockCheck caseLookup (64*775) Case1578.rowBlock00775=true
                        exact block_00775
                      ·
                        have he : b=776 := by omega
                        subst b
                        change blockCheck caseLookup (64*776) Case1578.rowBlock00776=true
                        exact block_00776
                  ·
                    by_cases h778 : b<778
                    ·
                      have he : b=777 := by omega
                      subst b
                      change blockCheck caseLookup (64*777) Case1578.rowBlock00777=true
                      exact block_00777
                    ·
                      by_cases h779 : b<779
                      ·
                        have he : b=778 := by omega
                        subst b
                        change blockCheck caseLookup (64*778) Case1578.rowBlock00778=true
                        exact block_00778
                      ·
                        have he : b=779 := by omega
                        subst b
                        change blockCheck caseLookup (64*779) Case1578.rowBlock00779=true
                        exact block_00779
        ·
          by_cases h823 : b<823
          ·
            by_cases h801 : b<801
            ·
              by_cases h790 : b<790
              ·
                by_cases h785 : b<785
                ·
                  by_cases h782 : b<782
                  ·
                    by_cases h781 : b<781
                    ·
                      have he : b=780 := by omega
                      subst b
                      change blockCheck caseLookup (64*780) Case1578.rowBlock00780=true
                      exact block_00780
                    ·
                      have he : b=781 := by omega
                      subst b
                      change blockCheck caseLookup (64*781) Case1578.rowBlock00781=true
                      exact block_00781
                  ·
                    by_cases h783 : b<783
                    ·
                      have he : b=782 := by omega
                      subst b
                      change blockCheck caseLookup (64*782) Case1578.rowBlock00782=true
                      exact block_00782
                    ·
                      by_cases h784 : b<784
                      ·
                        have he : b=783 := by omega
                        subst b
                        change blockCheck caseLookup (64*783) Case1578.rowBlock00783=true
                        exact block_00783
                      ·
                        have he : b=784 := by omega
                        subst b
                        change blockCheck caseLookup (64*784) Case1578.rowBlock00784=true
                        exact block_00784
                ·
                  by_cases h787 : b<787
                  ·
                    by_cases h786 : b<786
                    ·
                      have he : b=785 := by omega
                      subst b
                      change blockCheck caseLookup (64*785) Case1578.rowBlock00785=true
                      exact block_00785
                    ·
                      have he : b=786 := by omega
                      subst b
                      change blockCheck caseLookup (64*786) Case1578.rowBlock00786=true
                      exact block_00786
                  ·
                    by_cases h788 : b<788
                    ·
                      have he : b=787 := by omega
                      subst b
                      change blockCheck caseLookup (64*787) Case1578.rowBlock00787=true
                      exact block_00787
                    ·
                      by_cases h789 : b<789
                      ·
                        have he : b=788 := by omega
                        subst b
                        change blockCheck caseLookup (64*788) Case1578.rowBlock00788=true
                        exact block_00788
                      ·
                        have he : b=789 := by omega
                        subst b
                        change blockCheck caseLookup (64*789) Case1578.rowBlock00789=true
                        exact block_00789
              ·
                by_cases h795 : b<795
                ·
                  by_cases h792 : b<792
                  ·
                    by_cases h791 : b<791
                    ·
                      have he : b=790 := by omega
                      subst b
                      change blockCheck caseLookup (64*790) Case1578.rowBlock00790=true
                      exact block_00790
                    ·
                      have he : b=791 := by omega
                      subst b
                      change blockCheck caseLookup (64*791) Case1578.rowBlock00791=true
                      exact block_00791
                  ·
                    by_cases h793 : b<793
                    ·
                      have he : b=792 := by omega
                      subst b
                      change blockCheck caseLookup (64*792) Case1578.rowBlock00792=true
                      exact block_00792
                    ·
                      by_cases h794 : b<794
                      ·
                        have he : b=793 := by omega
                        subst b
                        change blockCheck caseLookup (64*793) Case1578.rowBlock00793=true
                        exact block_00793
                      ·
                        have he : b=794 := by omega
                        subst b
                        change blockCheck caseLookup (64*794) Case1578.rowBlock00794=true
                        exact block_00794
                ·
                  by_cases h798 : b<798
                  ·
                    by_cases h796 : b<796
                    ·
                      have he : b=795 := by omega
                      subst b
                      change blockCheck caseLookup (64*795) Case1578.rowBlock00795=true
                      exact block_00795
                    ·
                      by_cases h797 : b<797
                      ·
                        have he : b=796 := by omega
                        subst b
                        change blockCheck caseLookup (64*796) Case1578.rowBlock00796=true
                        exact block_00796
                      ·
                        have he : b=797 := by omega
                        subst b
                        change blockCheck caseLookup (64*797) Case1578.rowBlock00797=true
                        exact block_00797
                  ·
                    by_cases h799 : b<799
                    ·
                      have he : b=798 := by omega
                      subst b
                      change blockCheck caseLookup (64*798) Case1578.rowBlock00798=true
                      exact block_00798
                    ·
                      by_cases h800 : b<800
                      ·
                        have he : b=799 := by omega
                        subst b
                        change blockCheck caseLookup (64*799) Case1578.rowBlock00799=true
                        exact block_00799
                      ·
                        have he : b=800 := by omega
                        subst b
                        change blockCheck caseLookup (64*800) Case1578.rowBlock00800=true
                        exact block_00800
            ·
              by_cases h812 : b<812
              ·
                by_cases h806 : b<806
                ·
                  by_cases h803 : b<803
                  ·
                    by_cases h802 : b<802
                    ·
                      have he : b=801 := by omega
                      subst b
                      change blockCheck caseLookup (64*801) Case1578.rowBlock00801=true
                      exact block_00801
                    ·
                      have he : b=802 := by omega
                      subst b
                      change blockCheck caseLookup (64*802) Case1578.rowBlock00802=true
                      exact block_00802
                  ·
                    by_cases h804 : b<804
                    ·
                      have he : b=803 := by omega
                      subst b
                      change blockCheck caseLookup (64*803) Case1578.rowBlock00803=true
                      exact block_00803
                    ·
                      by_cases h805 : b<805
                      ·
                        have he : b=804 := by omega
                        subst b
                        change blockCheck caseLookup (64*804) Case1578.rowBlock00804=true
                        exact block_00804
                      ·
                        have he : b=805 := by omega
                        subst b
                        change blockCheck caseLookup (64*805) Case1578.rowBlock00805=true
                        exact block_00805
                ·
                  by_cases h809 : b<809
                  ·
                    by_cases h807 : b<807
                    ·
                      have he : b=806 := by omega
                      subst b
                      change blockCheck caseLookup (64*806) Case1578.rowBlock00806=true
                      exact block_00806
                    ·
                      by_cases h808 : b<808
                      ·
                        have he : b=807 := by omega
                        subst b
                        change blockCheck caseLookup (64*807) Case1578.rowBlock00807=true
                        exact block_00807
                      ·
                        have he : b=808 := by omega
                        subst b
                        change blockCheck caseLookup (64*808) Case1578.rowBlock00808=true
                        exact block_00808
                  ·
                    by_cases h810 : b<810
                    ·
                      have he : b=809 := by omega
                      subst b
                      change blockCheck caseLookup (64*809) Case1578.rowBlock00809=true
                      exact block_00809
                    ·
                      by_cases h811 : b<811
                      ·
                        have he : b=810 := by omega
                        subst b
                        change blockCheck caseLookup (64*810) Case1578.rowBlock00810=true
                        exact block_00810
                      ·
                        have he : b=811 := by omega
                        subst b
                        change blockCheck caseLookup (64*811) Case1578.rowBlock00811=true
                        exact block_00811
              ·
                by_cases h817 : b<817
                ·
                  by_cases h814 : b<814
                  ·
                    by_cases h813 : b<813
                    ·
                      have he : b=812 := by omega
                      subst b
                      change blockCheck caseLookup (64*812) Case1578.rowBlock00812=true
                      exact block_00812
                    ·
                      have he : b=813 := by omega
                      subst b
                      change blockCheck caseLookup (64*813) Case1578.rowBlock00813=true
                      exact block_00813
                  ·
                    by_cases h815 : b<815
                    ·
                      have he : b=814 := by omega
                      subst b
                      change blockCheck caseLookup (64*814) Case1578.rowBlock00814=true
                      exact block_00814
                    ·
                      by_cases h816 : b<816
                      ·
                        have he : b=815 := by omega
                        subst b
                        change blockCheck caseLookup (64*815) Case1578.rowBlock00815=true
                        exact block_00815
                      ·
                        have he : b=816 := by omega
                        subst b
                        change blockCheck caseLookup (64*816) Case1578.rowBlock00816=true
                        exact block_00816
                ·
                  by_cases h820 : b<820
                  ·
                    by_cases h818 : b<818
                    ·
                      have he : b=817 := by omega
                      subst b
                      change blockCheck caseLookup (64*817) Case1578.rowBlock00817=true
                      exact block_00817
                    ·
                      by_cases h819 : b<819
                      ·
                        have he : b=818 := by omega
                        subst b
                        change blockCheck caseLookup (64*818) Case1578.rowBlock00818=true
                        exact block_00818
                      ·
                        have he : b=819 := by omega
                        subst b
                        change blockCheck caseLookup (64*819) Case1578.rowBlock00819=true
                        exact block_00819
                  ·
                    by_cases h821 : b<821
                    ·
                      have he : b=820 := by omega
                      subst b
                      change blockCheck caseLookup (64*820) Case1578.rowBlock00820=true
                      exact block_00820
                    ·
                      by_cases h822 : b<822
                      ·
                        have he : b=821 := by omega
                        subst b
                        change blockCheck caseLookup (64*821) Case1578.rowBlock00821=true
                        exact block_00821
                      ·
                        have he : b=822 := by omega
                        subst b
                        change blockCheck caseLookup (64*822) Case1578.rowBlock00822=true
                        exact block_00822
          ·
            by_cases h845 : b<845
            ·
              by_cases h834 : b<834
              ·
                by_cases h828 : b<828
                ·
                  by_cases h825 : b<825
                  ·
                    by_cases h824 : b<824
                    ·
                      have he : b=823 := by omega
                      subst b
                      change blockCheck caseLookup (64*823) Case1578.rowBlock00823=true
                      exact block_00823
                    ·
                      have he : b=824 := by omega
                      subst b
                      change blockCheck caseLookup (64*824) Case1578.rowBlock00824=true
                      exact block_00824
                  ·
                    by_cases h826 : b<826
                    ·
                      have he : b=825 := by omega
                      subst b
                      change blockCheck caseLookup (64*825) Case1578.rowBlock00825=true
                      exact block_00825
                    ·
                      by_cases h827 : b<827
                      ·
                        have he : b=826 := by omega
                        subst b
                        change blockCheck caseLookup (64*826) Case1578.rowBlock00826=true
                        exact block_00826
                      ·
                        have he : b=827 := by omega
                        subst b
                        change blockCheck caseLookup (64*827) Case1578.rowBlock00827=true
                        exact block_00827
                ·
                  by_cases h831 : b<831
                  ·
                    by_cases h829 : b<829
                    ·
                      have he : b=828 := by omega
                      subst b
                      change blockCheck caseLookup (64*828) Case1578.rowBlock00828=true
                      exact block_00828
                    ·
                      by_cases h830 : b<830
                      ·
                        have he : b=829 := by omega
                        subst b
                        change blockCheck caseLookup (64*829) Case1578.rowBlock00829=true
                        exact block_00829
                      ·
                        have he : b=830 := by omega
                        subst b
                        change blockCheck caseLookup (64*830) Case1578.rowBlock00830=true
                        exact block_00830
                  ·
                    by_cases h832 : b<832
                    ·
                      have he : b=831 := by omega
                      subst b
                      change blockCheck caseLookup (64*831) Case1578.rowBlock00831=true
                      exact block_00831
                    ·
                      by_cases h833 : b<833
                      ·
                        have he : b=832 := by omega
                        subst b
                        change blockCheck caseLookup (64*832) Case1578.rowBlock00832=true
                        exact block_00832
                      ·
                        have he : b=833 := by omega
                        subst b
                        change blockCheck caseLookup (64*833) Case1578.rowBlock00833=true
                        exact block_00833
              ·
                by_cases h839 : b<839
                ·
                  by_cases h836 : b<836
                  ·
                    by_cases h835 : b<835
                    ·
                      have he : b=834 := by omega
                      subst b
                      change blockCheck caseLookup (64*834) Case1578.rowBlock00834=true
                      exact block_00834
                    ·
                      have he : b=835 := by omega
                      subst b
                      change blockCheck caseLookup (64*835) Case1578.rowBlock00835=true
                      exact block_00835
                  ·
                    by_cases h837 : b<837
                    ·
                      have he : b=836 := by omega
                      subst b
                      change blockCheck caseLookup (64*836) Case1578.rowBlock00836=true
                      exact block_00836
                    ·
                      by_cases h838 : b<838
                      ·
                        have he : b=837 := by omega
                        subst b
                        change blockCheck caseLookup (64*837) Case1578.rowBlock00837=true
                        exact block_00837
                      ·
                        have he : b=838 := by omega
                        subst b
                        change blockCheck caseLookup (64*838) Case1578.rowBlock00838=true
                        exact block_00838
                ·
                  by_cases h842 : b<842
                  ·
                    by_cases h840 : b<840
                    ·
                      have he : b=839 := by omega
                      subst b
                      change blockCheck caseLookup (64*839) Case1578.rowBlock00839=true
                      exact block_00839
                    ·
                      by_cases h841 : b<841
                      ·
                        have he : b=840 := by omega
                        subst b
                        change blockCheck caseLookup (64*840) Case1578.rowBlock00840=true
                        exact block_00840
                      ·
                        have he : b=841 := by omega
                        subst b
                        change blockCheck caseLookup (64*841) Case1578.rowBlock00841=true
                        exact block_00841
                  ·
                    by_cases h843 : b<843
                    ·
                      have he : b=842 := by omega
                      subst b
                      change blockCheck caseLookup (64*842) Case1578.rowBlock00842=true
                      exact block_00842
                    ·
                      by_cases h844 : b<844
                      ·
                        have he : b=843 := by omega
                        subst b
                        change blockCheck caseLookup (64*843) Case1578.rowBlock00843=true
                        exact block_00843
                      ·
                        have he : b=844 := by omega
                        subst b
                        change blockCheck caseLookup (64*844) Case1578.rowBlock00844=true
                        exact block_00844
            ·
              by_cases h856 : b<856
              ·
                by_cases h850 : b<850
                ·
                  by_cases h847 : b<847
                  ·
                    by_cases h846 : b<846
                    ·
                      have he : b=845 := by omega
                      subst b
                      change blockCheck caseLookup (64*845) Case1578.rowBlock00845=true
                      exact block_00845
                    ·
                      have he : b=846 := by omega
                      subst b
                      change blockCheck caseLookup (64*846) Case1578.rowBlock00846=true
                      exact block_00846
                  ·
                    by_cases h848 : b<848
                    ·
                      have he : b=847 := by omega
                      subst b
                      change blockCheck caseLookup (64*847) Case1578.rowBlock00847=true
                      exact block_00847
                    ·
                      by_cases h849 : b<849
                      ·
                        have he : b=848 := by omega
                        subst b
                        change blockCheck caseLookup (64*848) Case1578.rowBlock00848=true
                        exact block_00848
                      ·
                        have he : b=849 := by omega
                        subst b
                        change blockCheck caseLookup (64*849) Case1578.rowBlock00849=true
                        exact block_00849
                ·
                  by_cases h853 : b<853
                  ·
                    by_cases h851 : b<851
                    ·
                      have he : b=850 := by omega
                      subst b
                      change blockCheck caseLookup (64*850) Case1578.rowBlock00850=true
                      exact block_00850
                    ·
                      by_cases h852 : b<852
                      ·
                        have he : b=851 := by omega
                        subst b
                        change blockCheck caseLookup (64*851) Case1578.rowBlock00851=true
                        exact block_00851
                      ·
                        have he : b=852 := by omega
                        subst b
                        change blockCheck caseLookup (64*852) Case1578.rowBlock00852=true
                        exact block_00852
                  ·
                    by_cases h854 : b<854
                    ·
                      have he : b=853 := by omega
                      subst b
                      change blockCheck caseLookup (64*853) Case1578.rowBlock00853=true
                      exact block_00853
                    ·
                      by_cases h855 : b<855
                      ·
                        have he : b=854 := by omega
                        subst b
                        change blockCheck caseLookup (64*854) Case1578.rowBlock00854=true
                        exact block_00854
                      ·
                        have he : b=855 := by omega
                        subst b
                        change blockCheck caseLookup (64*855) Case1578.rowBlock00855=true
                        exact block_00855
              ·
                by_cases h861 : b<861
                ·
                  by_cases h858 : b<858
                  ·
                    by_cases h857 : b<857
                    ·
                      have he : b=856 := by omega
                      subst b
                      change blockCheck caseLookup (64*856) Case1578.rowBlock00856=true
                      exact block_00856
                    ·
                      have he : b=857 := by omega
                      subst b
                      change blockCheck caseLookup (64*857) Case1578.rowBlock00857=true
                      exact block_00857
                  ·
                    by_cases h859 : b<859
                    ·
                      have he : b=858 := by omega
                      subst b
                      change blockCheck caseLookup (64*858) Case1578.rowBlock00858=true
                      exact block_00858
                    ·
                      by_cases h860 : b<860
                      ·
                        have he : b=859 := by omega
                        subst b
                        change blockCheck caseLookup (64*859) Case1578.rowBlock00859=true
                        exact block_00859
                      ·
                        have he : b=860 := by omega
                        subst b
                        change blockCheck caseLookup (64*860) Case1578.rowBlock00860=true
                        exact block_00860
                ·
                  by_cases h864 : b<864
                  ·
                    by_cases h862 : b<862
                    ·
                      have he : b=861 := by omega
                      subst b
                      change blockCheck caseLookup (64*861) Case1578.rowBlock00861=true
                      exact block_00861
                    ·
                      by_cases h863 : b<863
                      ·
                        have he : b=862 := by omega
                        subst b
                        change blockCheck caseLookup (64*862) Case1578.rowBlock00862=true
                        exact block_00862
                      ·
                        have he : b=863 := by omega
                        subst b
                        change blockCheck caseLookup (64*863) Case1578.rowBlock00863=true
                        exact block_00863
                  ·
                    by_cases h865 : b<865
                    ·
                      have he : b=864 := by omega
                      subst b
                      change blockCheck caseLookup (64*864) Case1578.rowBlock00864=true
                      exact block_00864
                    ·
                      by_cases h866 : b<866
                      ·
                        have he : b=865 := by omega
                        subst b
                        change blockCheck caseLookup (64*865) Case1578.rowBlock00865=true
                        exact block_00865
                      ·
                        have he : b=866 := by omega
                        subst b
                        change blockCheck caseLookup (64*866) Case1578.rowBlock00866=true
                        exact block_00866
      ·
        by_cases h954 : b<954
        ·
          by_cases h910 : b<910
          ·
            by_cases h888 : b<888
            ·
              by_cases h877 : b<877
              ·
                by_cases h872 : b<872
                ·
                  by_cases h869 : b<869
                  ·
                    by_cases h868 : b<868
                    ·
                      have he : b=867 := by omega
                      subst b
                      change blockCheck caseLookup (64*867) Case1578.rowBlock00867=true
                      exact block_00867
                    ·
                      have he : b=868 := by omega
                      subst b
                      change blockCheck caseLookup (64*868) Case1578.rowBlock00868=true
                      exact block_00868
                  ·
                    by_cases h870 : b<870
                    ·
                      have he : b=869 := by omega
                      subst b
                      change blockCheck caseLookup (64*869) Case1578.rowBlock00869=true
                      exact block_00869
                    ·
                      by_cases h871 : b<871
                      ·
                        have he : b=870 := by omega
                        subst b
                        change blockCheck caseLookup (64*870) Case1578.rowBlock00870=true
                        exact block_00870
                      ·
                        have he : b=871 := by omega
                        subst b
                        change blockCheck caseLookup (64*871) Case1578.rowBlock00871=true
                        exact block_00871
                ·
                  by_cases h874 : b<874
                  ·
                    by_cases h873 : b<873
                    ·
                      have he : b=872 := by omega
                      subst b
                      change blockCheck caseLookup (64*872) Case1578.rowBlock00872=true
                      exact block_00872
                    ·
                      have he : b=873 := by omega
                      subst b
                      change blockCheck caseLookup (64*873) Case1578.rowBlock00873=true
                      exact block_00873
                  ·
                    by_cases h875 : b<875
                    ·
                      have he : b=874 := by omega
                      subst b
                      change blockCheck caseLookup (64*874) Case1578.rowBlock00874=true
                      exact block_00874
                    ·
                      by_cases h876 : b<876
                      ·
                        have he : b=875 := by omega
                        subst b
                        change blockCheck caseLookup (64*875) Case1578.rowBlock00875=true
                        exact block_00875
                      ·
                        have he : b=876 := by omega
                        subst b
                        change blockCheck caseLookup (64*876) Case1578.rowBlock00876=true
                        exact block_00876
              ·
                by_cases h882 : b<882
                ·
                  by_cases h879 : b<879
                  ·
                    by_cases h878 : b<878
                    ·
                      have he : b=877 := by omega
                      subst b
                      change blockCheck caseLookup (64*877) Case1578.rowBlock00877=true
                      exact block_00877
                    ·
                      have he : b=878 := by omega
                      subst b
                      change blockCheck caseLookup (64*878) Case1578.rowBlock00878=true
                      exact block_00878
                  ·
                    by_cases h880 : b<880
                    ·
                      have he : b=879 := by omega
                      subst b
                      change blockCheck caseLookup (64*879) Case1578.rowBlock00879=true
                      exact block_00879
                    ·
                      by_cases h881 : b<881
                      ·
                        have he : b=880 := by omega
                        subst b
                        change blockCheck caseLookup (64*880) Case1578.rowBlock00880=true
                        exact block_00880
                      ·
                        have he : b=881 := by omega
                        subst b
                        change blockCheck caseLookup (64*881) Case1578.rowBlock00881=true
                        exact block_00881
                ·
                  by_cases h885 : b<885
                  ·
                    by_cases h883 : b<883
                    ·
                      have he : b=882 := by omega
                      subst b
                      change blockCheck caseLookup (64*882) Case1578.rowBlock00882=true
                      exact block_00882
                    ·
                      by_cases h884 : b<884
                      ·
                        have he : b=883 := by omega
                        subst b
                        change blockCheck caseLookup (64*883) Case1578.rowBlock00883=true
                        exact block_00883
                      ·
                        have he : b=884 := by omega
                        subst b
                        change blockCheck caseLookup (64*884) Case1578.rowBlock00884=true
                        exact block_00884
                  ·
                    by_cases h886 : b<886
                    ·
                      have he : b=885 := by omega
                      subst b
                      change blockCheck caseLookup (64*885) Case1578.rowBlock00885=true
                      exact block_00885
                    ·
                      by_cases h887 : b<887
                      ·
                        have he : b=886 := by omega
                        subst b
                        change blockCheck caseLookup (64*886) Case1578.rowBlock00886=true
                        exact block_00886
                      ·
                        have he : b=887 := by omega
                        subst b
                        change blockCheck caseLookup (64*887) Case1578.rowBlock00887=true
                        exact block_00887
            ·
              by_cases h899 : b<899
              ·
                by_cases h893 : b<893
                ·
                  by_cases h890 : b<890
                  ·
                    by_cases h889 : b<889
                    ·
                      have he : b=888 := by omega
                      subst b
                      change blockCheck caseLookup (64*888) Case1578.rowBlock00888=true
                      exact block_00888
                    ·
                      have he : b=889 := by omega
                      subst b
                      change blockCheck caseLookup (64*889) Case1578.rowBlock00889=true
                      exact block_00889
                  ·
                    by_cases h891 : b<891
                    ·
                      have he : b=890 := by omega
                      subst b
                      change blockCheck caseLookup (64*890) Case1578.rowBlock00890=true
                      exact block_00890
                    ·
                      by_cases h892 : b<892
                      ·
                        have he : b=891 := by omega
                        subst b
                        change blockCheck caseLookup (64*891) Case1578.rowBlock00891=true
                        exact block_00891
                      ·
                        have he : b=892 := by omega
                        subst b
                        change blockCheck caseLookup (64*892) Case1578.rowBlock00892=true
                        exact block_00892
                ·
                  by_cases h896 : b<896
                  ·
                    by_cases h894 : b<894
                    ·
                      have he : b=893 := by omega
                      subst b
                      change blockCheck caseLookup (64*893) Case1578.rowBlock00893=true
                      exact block_00893
                    ·
                      by_cases h895 : b<895
                      ·
                        have he : b=894 := by omega
                        subst b
                        change blockCheck caseLookup (64*894) Case1578.rowBlock00894=true
                        exact block_00894
                      ·
                        have he : b=895 := by omega
                        subst b
                        change blockCheck caseLookup (64*895) Case1578.rowBlock00895=true
                        exact block_00895
                  ·
                    by_cases h897 : b<897
                    ·
                      have he : b=896 := by omega
                      subst b
                      change blockCheck caseLookup (64*896) Case1578.rowBlock00896=true
                      exact block_00896
                    ·
                      by_cases h898 : b<898
                      ·
                        have he : b=897 := by omega
                        subst b
                        change blockCheck caseLookup (64*897) Case1578.rowBlock00897=true
                        exact block_00897
                      ·
                        have he : b=898 := by omega
                        subst b
                        change blockCheck caseLookup (64*898) Case1578.rowBlock00898=true
                        exact block_00898
              ·
                by_cases h904 : b<904
                ·
                  by_cases h901 : b<901
                  ·
                    by_cases h900 : b<900
                    ·
                      have he : b=899 := by omega
                      subst b
                      change blockCheck caseLookup (64*899) Case1578.rowBlock00899=true
                      exact block_00899
                    ·
                      have he : b=900 := by omega
                      subst b
                      change blockCheck caseLookup (64*900) Case1578.rowBlock00900=true
                      exact block_00900
                  ·
                    by_cases h902 : b<902
                    ·
                      have he : b=901 := by omega
                      subst b
                      change blockCheck caseLookup (64*901) Case1578.rowBlock00901=true
                      exact block_00901
                    ·
                      by_cases h903 : b<903
                      ·
                        have he : b=902 := by omega
                        subst b
                        change blockCheck caseLookup (64*902) Case1578.rowBlock00902=true
                        exact block_00902
                      ·
                        have he : b=903 := by omega
                        subst b
                        change blockCheck caseLookup (64*903) Case1578.rowBlock00903=true
                        exact block_00903
                ·
                  by_cases h907 : b<907
                  ·
                    by_cases h905 : b<905
                    ·
                      have he : b=904 := by omega
                      subst b
                      change blockCheck caseLookup (64*904) Case1578.rowBlock00904=true
                      exact block_00904
                    ·
                      by_cases h906 : b<906
                      ·
                        have he : b=905 := by omega
                        subst b
                        change blockCheck caseLookup (64*905) Case1578.rowBlock00905=true
                        exact block_00905
                      ·
                        have he : b=906 := by omega
                        subst b
                        change blockCheck caseLookup (64*906) Case1578.rowBlock00906=true
                        exact block_00906
                  ·
                    by_cases h908 : b<908
                    ·
                      have he : b=907 := by omega
                      subst b
                      change blockCheck caseLookup (64*907) Case1578.rowBlock00907=true
                      exact block_00907
                    ·
                      by_cases h909 : b<909
                      ·
                        have he : b=908 := by omega
                        subst b
                        change blockCheck caseLookup (64*908) Case1578.rowBlock00908=true
                        exact block_00908
                      ·
                        have he : b=909 := by omega
                        subst b
                        change blockCheck caseLookup (64*909) Case1578.rowBlock00909=true
                        exact block_00909
          ·
            by_cases h932 : b<932
            ·
              by_cases h921 : b<921
              ·
                by_cases h915 : b<915
                ·
                  by_cases h912 : b<912
                  ·
                    by_cases h911 : b<911
                    ·
                      have he : b=910 := by omega
                      subst b
                      change blockCheck caseLookup (64*910) Case1578.rowBlock00910=true
                      exact block_00910
                    ·
                      have he : b=911 := by omega
                      subst b
                      change blockCheck caseLookup (64*911) Case1578.rowBlock00911=true
                      exact block_00911
                  ·
                    by_cases h913 : b<913
                    ·
                      have he : b=912 := by omega
                      subst b
                      change blockCheck caseLookup (64*912) Case1578.rowBlock00912=true
                      exact block_00912
                    ·
                      by_cases h914 : b<914
                      ·
                        have he : b=913 := by omega
                        subst b
                        change blockCheck caseLookup (64*913) Case1578.rowBlock00913=true
                        exact block_00913
                      ·
                        have he : b=914 := by omega
                        subst b
                        change blockCheck caseLookup (64*914) Case1578.rowBlock00914=true
                        exact block_00914
                ·
                  by_cases h918 : b<918
                  ·
                    by_cases h916 : b<916
                    ·
                      have he : b=915 := by omega
                      subst b
                      change blockCheck caseLookup (64*915) Case1578.rowBlock00915=true
                      exact block_00915
                    ·
                      by_cases h917 : b<917
                      ·
                        have he : b=916 := by omega
                        subst b
                        change blockCheck caseLookup (64*916) Case1578.rowBlock00916=true
                        exact block_00916
                      ·
                        have he : b=917 := by omega
                        subst b
                        change blockCheck caseLookup (64*917) Case1578.rowBlock00917=true
                        exact block_00917
                  ·
                    by_cases h919 : b<919
                    ·
                      have he : b=918 := by omega
                      subst b
                      change blockCheck caseLookup (64*918) Case1578.rowBlock00918=true
                      exact block_00918
                    ·
                      by_cases h920 : b<920
                      ·
                        have he : b=919 := by omega
                        subst b
                        change blockCheck caseLookup (64*919) Case1578.rowBlock00919=true
                        exact block_00919
                      ·
                        have he : b=920 := by omega
                        subst b
                        change blockCheck caseLookup (64*920) Case1578.rowBlock00920=true
                        exact block_00920
              ·
                by_cases h926 : b<926
                ·
                  by_cases h923 : b<923
                  ·
                    by_cases h922 : b<922
                    ·
                      have he : b=921 := by omega
                      subst b
                      change blockCheck caseLookup (64*921) Case1578.rowBlock00921=true
                      exact block_00921
                    ·
                      have he : b=922 := by omega
                      subst b
                      change blockCheck caseLookup (64*922) Case1578.rowBlock00922=true
                      exact block_00922
                  ·
                    by_cases h924 : b<924
                    ·
                      have he : b=923 := by omega
                      subst b
                      change blockCheck caseLookup (64*923) Case1578.rowBlock00923=true
                      exact block_00923
                    ·
                      by_cases h925 : b<925
                      ·
                        have he : b=924 := by omega
                        subst b
                        change blockCheck caseLookup (64*924) Case1578.rowBlock00924=true
                        exact block_00924
                      ·
                        have he : b=925 := by omega
                        subst b
                        change blockCheck caseLookup (64*925) Case1578.rowBlock00925=true
                        exact block_00925
                ·
                  by_cases h929 : b<929
                  ·
                    by_cases h927 : b<927
                    ·
                      have he : b=926 := by omega
                      subst b
                      change blockCheck caseLookup (64*926) Case1578.rowBlock00926=true
                      exact block_00926
                    ·
                      by_cases h928 : b<928
                      ·
                        have he : b=927 := by omega
                        subst b
                        change blockCheck caseLookup (64*927) Case1578.rowBlock00927=true
                        exact block_00927
                      ·
                        have he : b=928 := by omega
                        subst b
                        change blockCheck caseLookup (64*928) Case1578.rowBlock00928=true
                        exact block_00928
                  ·
                    by_cases h930 : b<930
                    ·
                      have he : b=929 := by omega
                      subst b
                      change blockCheck caseLookup (64*929) Case1578.rowBlock00929=true
                      exact block_00929
                    ·
                      by_cases h931 : b<931
                      ·
                        have he : b=930 := by omega
                        subst b
                        change blockCheck caseLookup (64*930) Case1578.rowBlock00930=true
                        exact block_00930
                      ·
                        have he : b=931 := by omega
                        subst b
                        change blockCheck caseLookup (64*931) Case1578.rowBlock00931=true
                        exact block_00931
            ·
              by_cases h943 : b<943
              ·
                by_cases h937 : b<937
                ·
                  by_cases h934 : b<934
                  ·
                    by_cases h933 : b<933
                    ·
                      have he : b=932 := by omega
                      subst b
                      change blockCheck caseLookup (64*932) Case1578.rowBlock00932=true
                      exact block_00932
                    ·
                      have he : b=933 := by omega
                      subst b
                      change blockCheck caseLookup (64*933) Case1578.rowBlock00933=true
                      exact block_00933
                  ·
                    by_cases h935 : b<935
                    ·
                      have he : b=934 := by omega
                      subst b
                      change blockCheck caseLookup (64*934) Case1578.rowBlock00934=true
                      exact block_00934
                    ·
                      by_cases h936 : b<936
                      ·
                        have he : b=935 := by omega
                        subst b
                        change blockCheck caseLookup (64*935) Case1578.rowBlock00935=true
                        exact block_00935
                      ·
                        have he : b=936 := by omega
                        subst b
                        change blockCheck caseLookup (64*936) Case1578.rowBlock00936=true
                        exact block_00936
                ·
                  by_cases h940 : b<940
                  ·
                    by_cases h938 : b<938
                    ·
                      have he : b=937 := by omega
                      subst b
                      change blockCheck caseLookup (64*937) Case1578.rowBlock00937=true
                      exact block_00937
                    ·
                      by_cases h939 : b<939
                      ·
                        have he : b=938 := by omega
                        subst b
                        change blockCheck caseLookup (64*938) Case1578.rowBlock00938=true
                        exact block_00938
                      ·
                        have he : b=939 := by omega
                        subst b
                        change blockCheck caseLookup (64*939) Case1578.rowBlock00939=true
                        exact block_00939
                  ·
                    by_cases h941 : b<941
                    ·
                      have he : b=940 := by omega
                      subst b
                      change blockCheck caseLookup (64*940) Case1578.rowBlock00940=true
                      exact block_00940
                    ·
                      by_cases h942 : b<942
                      ·
                        have he : b=941 := by omega
                        subst b
                        change blockCheck caseLookup (64*941) Case1578.rowBlock00941=true
                        exact block_00941
                      ·
                        have he : b=942 := by omega
                        subst b
                        change blockCheck caseLookup (64*942) Case1578.rowBlock00942=true
                        exact block_00942
              ·
                by_cases h948 : b<948
                ·
                  by_cases h945 : b<945
                  ·
                    by_cases h944 : b<944
                    ·
                      have he : b=943 := by omega
                      subst b
                      change blockCheck caseLookup (64*943) Case1578.rowBlock00943=true
                      exact block_00943
                    ·
                      have he : b=944 := by omega
                      subst b
                      change blockCheck caseLookup (64*944) Case1578.rowBlock00944=true
                      exact block_00944
                  ·
                    by_cases h946 : b<946
                    ·
                      have he : b=945 := by omega
                      subst b
                      change blockCheck caseLookup (64*945) Case1578.rowBlock00945=true
                      exact block_00945
                    ·
                      by_cases h947 : b<947
                      ·
                        have he : b=946 := by omega
                        subst b
                        change blockCheck caseLookup (64*946) Case1578.rowBlock00946=true
                        exact block_00946
                      ·
                        have he : b=947 := by omega
                        subst b
                        change blockCheck caseLookup (64*947) Case1578.rowBlock00947=true
                        exact block_00947
                ·
                  by_cases h951 : b<951
                  ·
                    by_cases h949 : b<949
                    ·
                      have he : b=948 := by omega
                      subst b
                      change blockCheck caseLookup (64*948) Case1578.rowBlock00948=true
                      exact block_00948
                    ·
                      by_cases h950 : b<950
                      ·
                        have he : b=949 := by omega
                        subst b
                        change blockCheck caseLookup (64*949) Case1578.rowBlock00949=true
                        exact block_00949
                      ·
                        have he : b=950 := by omega
                        subst b
                        change blockCheck caseLookup (64*950) Case1578.rowBlock00950=true
                        exact block_00950
                  ·
                    by_cases h952 : b<952
                    ·
                      have he : b=951 := by omega
                      subst b
                      change blockCheck caseLookup (64*951) Case1578.rowBlock00951=true
                      exact block_00951
                    ·
                      by_cases h953 : b<953
                      ·
                        have he : b=952 := by omega
                        subst b
                        change blockCheck caseLookup (64*952) Case1578.rowBlock00952=true
                        exact block_00952
                      ·
                        have he : b=953 := by omega
                        subst b
                        change blockCheck caseLookup (64*953) Case1578.rowBlock00953=true
                        exact block_00953
        ·
          by_cases h997 : b<997
          ·
            by_cases h975 : b<975
            ·
              by_cases h964 : b<964
              ·
                by_cases h959 : b<959
                ·
                  by_cases h956 : b<956
                  ·
                    by_cases h955 : b<955
                    ·
                      have he : b=954 := by omega
                      subst b
                      change blockCheck caseLookup (64*954) Case1578.rowBlock00954=true
                      exact block_00954
                    ·
                      have he : b=955 := by omega
                      subst b
                      change blockCheck caseLookup (64*955) Case1578.rowBlock00955=true
                      exact block_00955
                  ·
                    by_cases h957 : b<957
                    ·
                      have he : b=956 := by omega
                      subst b
                      change blockCheck caseLookup (64*956) Case1578.rowBlock00956=true
                      exact block_00956
                    ·
                      by_cases h958 : b<958
                      ·
                        have he : b=957 := by omega
                        subst b
                        change blockCheck caseLookup (64*957) Case1578.rowBlock00957=true
                        exact block_00957
                      ·
                        have he : b=958 := by omega
                        subst b
                        change blockCheck caseLookup (64*958) Case1578.rowBlock00958=true
                        exact block_00958
                ·
                  by_cases h961 : b<961
                  ·
                    by_cases h960 : b<960
                    ·
                      have he : b=959 := by omega
                      subst b
                      change blockCheck caseLookup (64*959) Case1578.rowBlock00959=true
                      exact block_00959
                    ·
                      have he : b=960 := by omega
                      subst b
                      change blockCheck caseLookup (64*960) Case1578.rowBlock00960=true
                      exact block_00960
                  ·
                    by_cases h962 : b<962
                    ·
                      have he : b=961 := by omega
                      subst b
                      change blockCheck caseLookup (64*961) Case1578.rowBlock00961=true
                      exact block_00961
                    ·
                      by_cases h963 : b<963
                      ·
                        have he : b=962 := by omega
                        subst b
                        change blockCheck caseLookup (64*962) Case1578.rowBlock00962=true
                        exact block_00962
                      ·
                        have he : b=963 := by omega
                        subst b
                        change blockCheck caseLookup (64*963) Case1578.rowBlock00963=true
                        exact block_00963
              ·
                by_cases h969 : b<969
                ·
                  by_cases h966 : b<966
                  ·
                    by_cases h965 : b<965
                    ·
                      have he : b=964 := by omega
                      subst b
                      change blockCheck caseLookup (64*964) Case1578.rowBlock00964=true
                      exact block_00964
                    ·
                      have he : b=965 := by omega
                      subst b
                      change blockCheck caseLookup (64*965) Case1578.rowBlock00965=true
                      exact block_00965
                  ·
                    by_cases h967 : b<967
                    ·
                      have he : b=966 := by omega
                      subst b
                      change blockCheck caseLookup (64*966) Case1578.rowBlock00966=true
                      exact block_00966
                    ·
                      by_cases h968 : b<968
                      ·
                        have he : b=967 := by omega
                        subst b
                        change blockCheck caseLookup (64*967) Case1578.rowBlock00967=true
                        exact block_00967
                      ·
                        have he : b=968 := by omega
                        subst b
                        change blockCheck caseLookup (64*968) Case1578.rowBlock00968=true
                        exact block_00968
                ·
                  by_cases h972 : b<972
                  ·
                    by_cases h970 : b<970
                    ·
                      have he : b=969 := by omega
                      subst b
                      change blockCheck caseLookup (64*969) Case1578.rowBlock00969=true
                      exact block_00969
                    ·
                      by_cases h971 : b<971
                      ·
                        have he : b=970 := by omega
                        subst b
                        change blockCheck caseLookup (64*970) Case1578.rowBlock00970=true
                        exact block_00970
                      ·
                        have he : b=971 := by omega
                        subst b
                        change blockCheck caseLookup (64*971) Case1578.rowBlock00971=true
                        exact block_00971
                  ·
                    by_cases h973 : b<973
                    ·
                      have he : b=972 := by omega
                      subst b
                      change blockCheck caseLookup (64*972) Case1578.rowBlock00972=true
                      exact block_00972
                    ·
                      by_cases h974 : b<974
                      ·
                        have he : b=973 := by omega
                        subst b
                        change blockCheck caseLookup (64*973) Case1578.rowBlock00973=true
                        exact block_00973
                      ·
                        have he : b=974 := by omega
                        subst b
                        change blockCheck caseLookup (64*974) Case1578.rowBlock00974=true
                        exact block_00974
            ·
              by_cases h986 : b<986
              ·
                by_cases h980 : b<980
                ·
                  by_cases h977 : b<977
                  ·
                    by_cases h976 : b<976
                    ·
                      have he : b=975 := by omega
                      subst b
                      change blockCheck caseLookup (64*975) Case1578.rowBlock00975=true
                      exact block_00975
                    ·
                      have he : b=976 := by omega
                      subst b
                      change blockCheck caseLookup (64*976) Case1578.rowBlock00976=true
                      exact block_00976
                  ·
                    by_cases h978 : b<978
                    ·
                      have he : b=977 := by omega
                      subst b
                      change blockCheck caseLookup (64*977) Case1578.rowBlock00977=true
                      exact block_00977
                    ·
                      by_cases h979 : b<979
                      ·
                        have he : b=978 := by omega
                        subst b
                        change blockCheck caseLookup (64*978) Case1578.rowBlock00978=true
                        exact block_00978
                      ·
                        have he : b=979 := by omega
                        subst b
                        change blockCheck caseLookup (64*979) Case1578.rowBlock00979=true
                        exact block_00979
                ·
                  by_cases h983 : b<983
                  ·
                    by_cases h981 : b<981
                    ·
                      have he : b=980 := by omega
                      subst b
                      change blockCheck caseLookup (64*980) Case1578.rowBlock00980=true
                      exact block_00980
                    ·
                      by_cases h982 : b<982
                      ·
                        have he : b=981 := by omega
                        subst b
                        change blockCheck caseLookup (64*981) Case1578.rowBlock00981=true
                        exact block_00981
                      ·
                        have he : b=982 := by omega
                        subst b
                        change blockCheck caseLookup (64*982) Case1578.rowBlock00982=true
                        exact block_00982
                  ·
                    by_cases h984 : b<984
                    ·
                      have he : b=983 := by omega
                      subst b
                      change blockCheck caseLookup (64*983) Case1578.rowBlock00983=true
                      exact block_00983
                    ·
                      by_cases h985 : b<985
                      ·
                        have he : b=984 := by omega
                        subst b
                        change blockCheck caseLookup (64*984) Case1578.rowBlock00984=true
                        exact block_00984
                      ·
                        have he : b=985 := by omega
                        subst b
                        change blockCheck caseLookup (64*985) Case1578.rowBlock00985=true
                        exact block_00985
              ·
                by_cases h991 : b<991
                ·
                  by_cases h988 : b<988
                  ·
                    by_cases h987 : b<987
                    ·
                      have he : b=986 := by omega
                      subst b
                      change blockCheck caseLookup (64*986) Case1578.rowBlock00986=true
                      exact block_00986
                    ·
                      have he : b=987 := by omega
                      subst b
                      change blockCheck caseLookup (64*987) Case1578.rowBlock00987=true
                      exact block_00987
                  ·
                    by_cases h989 : b<989
                    ·
                      have he : b=988 := by omega
                      subst b
                      change blockCheck caseLookup (64*988) Case1578.rowBlock00988=true
                      exact block_00988
                    ·
                      by_cases h990 : b<990
                      ·
                        have he : b=989 := by omega
                        subst b
                        change blockCheck caseLookup (64*989) Case1578.rowBlock00989=true
                        exact block_00989
                      ·
                        have he : b=990 := by omega
                        subst b
                        change blockCheck caseLookup (64*990) Case1578.rowBlock00990=true
                        exact block_00990
                ·
                  by_cases h994 : b<994
                  ·
                    by_cases h992 : b<992
                    ·
                      have he : b=991 := by omega
                      subst b
                      change blockCheck caseLookup (64*991) Case1578.rowBlock00991=true
                      exact block_00991
                    ·
                      by_cases h993 : b<993
                      ·
                        have he : b=992 := by omega
                        subst b
                        change blockCheck caseLookup (64*992) Case1578.rowBlock00992=true
                        exact block_00992
                      ·
                        have he : b=993 := by omega
                        subst b
                        change blockCheck caseLookup (64*993) Case1578.rowBlock00993=true
                        exact block_00993
                  ·
                    by_cases h995 : b<995
                    ·
                      have he : b=994 := by omega
                      subst b
                      change blockCheck caseLookup (64*994) Case1578.rowBlock00994=true
                      exact block_00994
                    ·
                      by_cases h996 : b<996
                      ·
                        have he : b=995 := by omega
                        subst b
                        change blockCheck caseLookup (64*995) Case1578.rowBlock00995=true
                        exact block_00995
                      ·
                        have he : b=996 := by omega
                        subst b
                        change blockCheck caseLookup (64*996) Case1578.rowBlock00996=true
                        exact block_00996
          ·
            by_cases h1019 : b<1019
            ·
              by_cases h1008 : b<1008
              ·
                by_cases h1002 : b<1002
                ·
                  by_cases h999 : b<999
                  ·
                    by_cases h998 : b<998
                    ·
                      have he : b=997 := by omega
                      subst b
                      change blockCheck caseLookup (64*997) Case1578.rowBlock00997=true
                      exact block_00997
                    ·
                      have he : b=998 := by omega
                      subst b
                      change blockCheck caseLookup (64*998) Case1578.rowBlock00998=true
                      exact block_00998
                  ·
                    by_cases h1000 : b<1000
                    ·
                      have he : b=999 := by omega
                      subst b
                      change blockCheck caseLookup (64*999) Case1578.rowBlock00999=true
                      exact block_00999
                    ·
                      by_cases h1001 : b<1001
                      ·
                        have he : b=1000 := by omega
                        subst b
                        change blockCheck caseLookup (64*1000) Case1578.rowBlock01000=true
                        exact block_01000
                      ·
                        have he : b=1001 := by omega
                        subst b
                        change blockCheck caseLookup (64*1001) Case1578.rowBlock01001=true
                        exact block_01001
                ·
                  by_cases h1005 : b<1005
                  ·
                    by_cases h1003 : b<1003
                    ·
                      have he : b=1002 := by omega
                      subst b
                      change blockCheck caseLookup (64*1002) Case1578.rowBlock01002=true
                      exact block_01002
                    ·
                      by_cases h1004 : b<1004
                      ·
                        have he : b=1003 := by omega
                        subst b
                        change blockCheck caseLookup (64*1003) Case1578.rowBlock01003=true
                        exact block_01003
                      ·
                        have he : b=1004 := by omega
                        subst b
                        change blockCheck caseLookup (64*1004) Case1578.rowBlock01004=true
                        exact block_01004
                  ·
                    by_cases h1006 : b<1006
                    ·
                      have he : b=1005 := by omega
                      subst b
                      change blockCheck caseLookup (64*1005) Case1578.rowBlock01005=true
                      exact block_01005
                    ·
                      by_cases h1007 : b<1007
                      ·
                        have he : b=1006 := by omega
                        subst b
                        change blockCheck caseLookup (64*1006) Case1578.rowBlock01006=true
                        exact block_01006
                      ·
                        have he : b=1007 := by omega
                        subst b
                        change blockCheck caseLookup (64*1007) Case1578.rowBlock01007=true
                        exact block_01007
              ·
                by_cases h1013 : b<1013
                ·
                  by_cases h1010 : b<1010
                  ·
                    by_cases h1009 : b<1009
                    ·
                      have he : b=1008 := by omega
                      subst b
                      change blockCheck caseLookup (64*1008) Case1578.rowBlock01008=true
                      exact block_01008
                    ·
                      have he : b=1009 := by omega
                      subst b
                      change blockCheck caseLookup (64*1009) Case1578.rowBlock01009=true
                      exact block_01009
                  ·
                    by_cases h1011 : b<1011
                    ·
                      have he : b=1010 := by omega
                      subst b
                      change blockCheck caseLookup (64*1010) Case1578.rowBlock01010=true
                      exact block_01010
                    ·
                      by_cases h1012 : b<1012
                      ·
                        have he : b=1011 := by omega
                        subst b
                        change blockCheck caseLookup (64*1011) Case1578.rowBlock01011=true
                        exact block_01011
                      ·
                        have he : b=1012 := by omega
                        subst b
                        change blockCheck caseLookup (64*1012) Case1578.rowBlock01012=true
                        exact block_01012
                ·
                  by_cases h1016 : b<1016
                  ·
                    by_cases h1014 : b<1014
                    ·
                      have he : b=1013 := by omega
                      subst b
                      change blockCheck caseLookup (64*1013) Case1578.rowBlock01013=true
                      exact block_01013
                    ·
                      by_cases h1015 : b<1015
                      ·
                        have he : b=1014 := by omega
                        subst b
                        change blockCheck caseLookup (64*1014) Case1578.rowBlock01014=true
                        exact block_01014
                      ·
                        have he : b=1015 := by omega
                        subst b
                        change blockCheck caseLookup (64*1015) Case1578.rowBlock01015=true
                        exact block_01015
                  ·
                    by_cases h1017 : b<1017
                    ·
                      have he : b=1016 := by omega
                      subst b
                      change blockCheck caseLookup (64*1016) Case1578.rowBlock01016=true
                      exact block_01016
                    ·
                      by_cases h1018 : b<1018
                      ·
                        have he : b=1017 := by omega
                        subst b
                        change blockCheck caseLookup (64*1017) Case1578.rowBlock01017=true
                        exact block_01017
                      ·
                        have he : b=1018 := by omega
                        subst b
                        change blockCheck caseLookup (64*1018) Case1578.rowBlock01018=true
                        exact block_01018
            ·
              by_cases h1030 : b<1030
              ·
                by_cases h1024 : b<1024
                ·
                  by_cases h1021 : b<1021
                  ·
                    by_cases h1020 : b<1020
                    ·
                      have he : b=1019 := by omega
                      subst b
                      change blockCheck caseLookup (64*1019) Case1578.rowBlock01019=true
                      exact block_01019
                    ·
                      have he : b=1020 := by omega
                      subst b
                      change blockCheck caseLookup (64*1020) Case1578.rowBlock01020=true
                      exact block_01020
                  ·
                    by_cases h1022 : b<1022
                    ·
                      have he : b=1021 := by omega
                      subst b
                      change blockCheck caseLookup (64*1021) Case1578.rowBlock01021=true
                      exact block_01021
                    ·
                      by_cases h1023 : b<1023
                      ·
                        have he : b=1022 := by omega
                        subst b
                        change blockCheck caseLookup (64*1022) Case1578.rowBlock01022=true
                        exact block_01022
                      ·
                        have he : b=1023 := by omega
                        subst b
                        change blockCheck caseLookup (64*1023) Case1578.rowBlock01023=true
                        exact block_01023
                ·
                  by_cases h1027 : b<1027
                  ·
                    by_cases h1025 : b<1025
                    ·
                      have he : b=1024 := by omega
                      subst b
                      change blockCheck caseLookup (64*1024) Case1578.rowBlock01024=true
                      exact block_01024
                    ·
                      by_cases h1026 : b<1026
                      ·
                        have he : b=1025 := by omega
                        subst b
                        change blockCheck caseLookup (64*1025) Case1578.rowBlock01025=true
                        exact block_01025
                      ·
                        have he : b=1026 := by omega
                        subst b
                        change blockCheck caseLookup (64*1026) Case1578.rowBlock01026=true
                        exact block_01026
                  ·
                    by_cases h1028 : b<1028
                    ·
                      have he : b=1027 := by omega
                      subst b
                      change blockCheck caseLookup (64*1027) Case1578.rowBlock01027=true
                      exact block_01027
                    ·
                      by_cases h1029 : b<1029
                      ·
                        have he : b=1028 := by omega
                        subst b
                        change blockCheck caseLookup (64*1028) Case1578.rowBlock01028=true
                        exact block_01028
                      ·
                        have he : b=1029 := by omega
                        subst b
                        change blockCheck caseLookup (64*1029) Case1578.rowBlock01029=true
                        exact block_01029
              ·
                by_cases h1035 : b<1035
                ·
                  by_cases h1032 : b<1032
                  ·
                    by_cases h1031 : b<1031
                    ·
                      have he : b=1030 := by omega
                      subst b
                      change blockCheck caseLookup (64*1030) Case1578.rowBlock01030=true
                      exact block_01030
                    ·
                      have he : b=1031 := by omega
                      subst b
                      change blockCheck caseLookup (64*1031) Case1578.rowBlock01031=true
                      exact block_01031
                  ·
                    by_cases h1033 : b<1033
                    ·
                      have he : b=1032 := by omega
                      subst b
                      change blockCheck caseLookup (64*1032) Case1578.rowBlock01032=true
                      exact block_01032
                    ·
                      by_cases h1034 : b<1034
                      ·
                        have he : b=1033 := by omega
                        subst b
                        change blockCheck caseLookup (64*1033) Case1578.rowBlock01033=true
                        exact block_01033
                      ·
                        have he : b=1034 := by omega
                        subst b
                        change blockCheck caseLookup (64*1034) Case1578.rowBlock01034=true
                        exact block_01034
                ·
                  by_cases h1038 : b<1038
                  ·
                    by_cases h1036 : b<1036
                    ·
                      have he : b=1035 := by omega
                      subst b
                      change blockCheck caseLookup (64*1035) Case1578.rowBlock01035=true
                      exact block_01035
                    ·
                      by_cases h1037 : b<1037
                      ·
                        have he : b=1036 := by omega
                        subst b
                        change blockCheck caseLookup (64*1036) Case1578.rowBlock01036=true
                        exact block_01036
                      ·
                        have he : b=1037 := by omega
                        subst b
                        change blockCheck caseLookup (64*1037) Case1578.rowBlock01037=true
                        exact block_01037
                  ·
                    by_cases h1039 : b<1039
                    ·
                      have he : b=1038 := by omega
                      subst b
                      change blockCheck caseLookup (64*1038) Case1578.rowBlock01038=true
                      exact block_01038
                    ·
                      by_cases h1040 : b<1040
                      ·
                        have he : b=1039 := by omega
                        subst b
                        change blockCheck caseLookup (64*1039) Case1578.rowBlock01039=true
                        exact block_01039
                      ·
                        have he : b=1040 := by omega
                        subst b
                        change blockCheck caseLookup (64*1040) Case1578.rowBlock01040=true
                        exact block_01040
    ·
      by_cases h1215 : b<1215
      ·
        by_cases h1128 : b<1128
        ·
          by_cases h1084 : b<1084
          ·
            by_cases h1062 : b<1062
            ·
              by_cases h1051 : b<1051
              ·
                by_cases h1046 : b<1046
                ·
                  by_cases h1043 : b<1043
                  ·
                    by_cases h1042 : b<1042
                    ·
                      have he : b=1041 := by omega
                      subst b
                      change blockCheck caseLookup (64*1041) Case1578.rowBlock01041=true
                      exact block_01041
                    ·
                      have he : b=1042 := by omega
                      subst b
                      change blockCheck caseLookup (64*1042) Case1578.rowBlock01042=true
                      exact block_01042
                  ·
                    by_cases h1044 : b<1044
                    ·
                      have he : b=1043 := by omega
                      subst b
                      change blockCheck caseLookup (64*1043) Case1578.rowBlock01043=true
                      exact block_01043
                    ·
                      by_cases h1045 : b<1045
                      ·
                        have he : b=1044 := by omega
                        subst b
                        change blockCheck caseLookup (64*1044) Case1578.rowBlock01044=true
                        exact block_01044
                      ·
                        have he : b=1045 := by omega
                        subst b
                        change blockCheck caseLookup (64*1045) Case1578.rowBlock01045=true
                        exact block_01045
                ·
                  by_cases h1048 : b<1048
                  ·
                    by_cases h1047 : b<1047
                    ·
                      have he : b=1046 := by omega
                      subst b
                      change blockCheck caseLookup (64*1046) Case1578.rowBlock01046=true
                      exact block_01046
                    ·
                      have he : b=1047 := by omega
                      subst b
                      change blockCheck caseLookup (64*1047) Case1578.rowBlock01047=true
                      exact block_01047
                  ·
                    by_cases h1049 : b<1049
                    ·
                      have he : b=1048 := by omega
                      subst b
                      change blockCheck caseLookup (64*1048) Case1578.rowBlock01048=true
                      exact block_01048
                    ·
                      by_cases h1050 : b<1050
                      ·
                        have he : b=1049 := by omega
                        subst b
                        change blockCheck caseLookup (64*1049) Case1578.rowBlock01049=true
                        exact block_01049
                      ·
                        have he : b=1050 := by omega
                        subst b
                        change blockCheck caseLookup (64*1050) Case1578.rowBlock01050=true
                        exact block_01050
              ·
                by_cases h1056 : b<1056
                ·
                  by_cases h1053 : b<1053
                  ·
                    by_cases h1052 : b<1052
                    ·
                      have he : b=1051 := by omega
                      subst b
                      change blockCheck caseLookup (64*1051) Case1578.rowBlock01051=true
                      exact block_01051
                    ·
                      have he : b=1052 := by omega
                      subst b
                      change blockCheck caseLookup (64*1052) Case1578.rowBlock01052=true
                      exact block_01052
                  ·
                    by_cases h1054 : b<1054
                    ·
                      have he : b=1053 := by omega
                      subst b
                      change blockCheck caseLookup (64*1053) Case1578.rowBlock01053=true
                      exact block_01053
                    ·
                      by_cases h1055 : b<1055
                      ·
                        have he : b=1054 := by omega
                        subst b
                        change blockCheck caseLookup (64*1054) Case1578.rowBlock01054=true
                        exact block_01054
                      ·
                        have he : b=1055 := by omega
                        subst b
                        change blockCheck caseLookup (64*1055) Case1578.rowBlock01055=true
                        exact block_01055
                ·
                  by_cases h1059 : b<1059
                  ·
                    by_cases h1057 : b<1057
                    ·
                      have he : b=1056 := by omega
                      subst b
                      change blockCheck caseLookup (64*1056) Case1578.rowBlock01056=true
                      exact block_01056
                    ·
                      by_cases h1058 : b<1058
                      ·
                        have he : b=1057 := by omega
                        subst b
                        change blockCheck caseLookup (64*1057) Case1578.rowBlock01057=true
                        exact block_01057
                      ·
                        have he : b=1058 := by omega
                        subst b
                        change blockCheck caseLookup (64*1058) Case1578.rowBlock01058=true
                        exact block_01058
                  ·
                    by_cases h1060 : b<1060
                    ·
                      have he : b=1059 := by omega
                      subst b
                      change blockCheck caseLookup (64*1059) Case1578.rowBlock01059=true
                      exact block_01059
                    ·
                      by_cases h1061 : b<1061
                      ·
                        have he : b=1060 := by omega
                        subst b
                        change blockCheck caseLookup (64*1060) Case1578.rowBlock01060=true
                        exact block_01060
                      ·
                        have he : b=1061 := by omega
                        subst b
                        change blockCheck caseLookup (64*1061) Case1578.rowBlock01061=true
                        exact block_01061
            ·
              by_cases h1073 : b<1073
              ·
                by_cases h1067 : b<1067
                ·
                  by_cases h1064 : b<1064
                  ·
                    by_cases h1063 : b<1063
                    ·
                      have he : b=1062 := by omega
                      subst b
                      change blockCheck caseLookup (64*1062) Case1578.rowBlock01062=true
                      exact block_01062
                    ·
                      have he : b=1063 := by omega
                      subst b
                      change blockCheck caseLookup (64*1063) Case1578.rowBlock01063=true
                      exact block_01063
                  ·
                    by_cases h1065 : b<1065
                    ·
                      have he : b=1064 := by omega
                      subst b
                      change blockCheck caseLookup (64*1064) Case1578.rowBlock01064=true
                      exact block_01064
                    ·
                      by_cases h1066 : b<1066
                      ·
                        have he : b=1065 := by omega
                        subst b
                        change blockCheck caseLookup (64*1065) Case1578.rowBlock01065=true
                        exact block_01065
                      ·
                        have he : b=1066 := by omega
                        subst b
                        change blockCheck caseLookup (64*1066) Case1578.rowBlock01066=true
                        exact block_01066
                ·
                  by_cases h1070 : b<1070
                  ·
                    by_cases h1068 : b<1068
                    ·
                      have he : b=1067 := by omega
                      subst b
                      change blockCheck caseLookup (64*1067) Case1578.rowBlock01067=true
                      exact block_01067
                    ·
                      by_cases h1069 : b<1069
                      ·
                        have he : b=1068 := by omega
                        subst b
                        change blockCheck caseLookup (64*1068) Case1578.rowBlock01068=true
                        exact block_01068
                      ·
                        have he : b=1069 := by omega
                        subst b
                        change blockCheck caseLookup (64*1069) Case1578.rowBlock01069=true
                        exact block_01069
                  ·
                    by_cases h1071 : b<1071
                    ·
                      have he : b=1070 := by omega
                      subst b
                      change blockCheck caseLookup (64*1070) Case1578.rowBlock01070=true
                      exact block_01070
                    ·
                      by_cases h1072 : b<1072
                      ·
                        have he : b=1071 := by omega
                        subst b
                        change blockCheck caseLookup (64*1071) Case1578.rowBlock01071=true
                        exact block_01071
                      ·
                        have he : b=1072 := by omega
                        subst b
                        change blockCheck caseLookup (64*1072) Case1578.rowBlock01072=true
                        exact block_01072
              ·
                by_cases h1078 : b<1078
                ·
                  by_cases h1075 : b<1075
                  ·
                    by_cases h1074 : b<1074
                    ·
                      have he : b=1073 := by omega
                      subst b
                      change blockCheck caseLookup (64*1073) Case1578.rowBlock01073=true
                      exact block_01073
                    ·
                      have he : b=1074 := by omega
                      subst b
                      change blockCheck caseLookup (64*1074) Case1578.rowBlock01074=true
                      exact block_01074
                  ·
                    by_cases h1076 : b<1076
                    ·
                      have he : b=1075 := by omega
                      subst b
                      change blockCheck caseLookup (64*1075) Case1578.rowBlock01075=true
                      exact block_01075
                    ·
                      by_cases h1077 : b<1077
                      ·
                        have he : b=1076 := by omega
                        subst b
                        change blockCheck caseLookup (64*1076) Case1578.rowBlock01076=true
                        exact block_01076
                      ·
                        have he : b=1077 := by omega
                        subst b
                        change blockCheck caseLookup (64*1077) Case1578.rowBlock01077=true
                        exact block_01077
                ·
                  by_cases h1081 : b<1081
                  ·
                    by_cases h1079 : b<1079
                    ·
                      have he : b=1078 := by omega
                      subst b
                      change blockCheck caseLookup (64*1078) Case1578.rowBlock01078=true
                      exact block_01078
                    ·
                      by_cases h1080 : b<1080
                      ·
                        have he : b=1079 := by omega
                        subst b
                        change blockCheck caseLookup (64*1079) Case1578.rowBlock01079=true
                        exact block_01079
                      ·
                        have he : b=1080 := by omega
                        subst b
                        change blockCheck caseLookup (64*1080) Case1578.rowBlock01080=true
                        exact block_01080
                  ·
                    by_cases h1082 : b<1082
                    ·
                      have he : b=1081 := by omega
                      subst b
                      change blockCheck caseLookup (64*1081) Case1578.rowBlock01081=true
                      exact block_01081
                    ·
                      by_cases h1083 : b<1083
                      ·
                        have he : b=1082 := by omega
                        subst b
                        change blockCheck caseLookup (64*1082) Case1578.rowBlock01082=true
                        exact block_01082
                      ·
                        have he : b=1083 := by omega
                        subst b
                        change blockCheck caseLookup (64*1083) Case1578.rowBlock01083=true
                        exact block_01083
          ·
            by_cases h1106 : b<1106
            ·
              by_cases h1095 : b<1095
              ·
                by_cases h1089 : b<1089
                ·
                  by_cases h1086 : b<1086
                  ·
                    by_cases h1085 : b<1085
                    ·
                      have he : b=1084 := by omega
                      subst b
                      change blockCheck caseLookup (64*1084) Case1578.rowBlock01084=true
                      exact block_01084
                    ·
                      have he : b=1085 := by omega
                      subst b
                      change blockCheck caseLookup (64*1085) Case1578.rowBlock01085=true
                      exact block_01085
                  ·
                    by_cases h1087 : b<1087
                    ·
                      have he : b=1086 := by omega
                      subst b
                      change blockCheck caseLookup (64*1086) Case1578.rowBlock01086=true
                      exact block_01086
                    ·
                      by_cases h1088 : b<1088
                      ·
                        have he : b=1087 := by omega
                        subst b
                        change blockCheck caseLookup (64*1087) Case1578.rowBlock01087=true
                        exact block_01087
                      ·
                        have he : b=1088 := by omega
                        subst b
                        change blockCheck caseLookup (64*1088) Case1578.rowBlock01088=true
                        exact block_01088
                ·
                  by_cases h1092 : b<1092
                  ·
                    by_cases h1090 : b<1090
                    ·
                      have he : b=1089 := by omega
                      subst b
                      change blockCheck caseLookup (64*1089) Case1578.rowBlock01089=true
                      exact block_01089
                    ·
                      by_cases h1091 : b<1091
                      ·
                        have he : b=1090 := by omega
                        subst b
                        change blockCheck caseLookup (64*1090) Case1578.rowBlock01090=true
                        exact block_01090
                      ·
                        have he : b=1091 := by omega
                        subst b
                        change blockCheck caseLookup (64*1091) Case1578.rowBlock01091=true
                        exact block_01091
                  ·
                    by_cases h1093 : b<1093
                    ·
                      have he : b=1092 := by omega
                      subst b
                      change blockCheck caseLookup (64*1092) Case1578.rowBlock01092=true
                      exact block_01092
                    ·
                      by_cases h1094 : b<1094
                      ·
                        have he : b=1093 := by omega
                        subst b
                        change blockCheck caseLookup (64*1093) Case1578.rowBlock01093=true
                        exact block_01093
                      ·
                        have he : b=1094 := by omega
                        subst b
                        change blockCheck caseLookup (64*1094) Case1578.rowBlock01094=true
                        exact block_01094
              ·
                by_cases h1100 : b<1100
                ·
                  by_cases h1097 : b<1097
                  ·
                    by_cases h1096 : b<1096
                    ·
                      have he : b=1095 := by omega
                      subst b
                      change blockCheck caseLookup (64*1095) Case1578.rowBlock01095=true
                      exact block_01095
                    ·
                      have he : b=1096 := by omega
                      subst b
                      change blockCheck caseLookup (64*1096) Case1578.rowBlock01096=true
                      exact block_01096
                  ·
                    by_cases h1098 : b<1098
                    ·
                      have he : b=1097 := by omega
                      subst b
                      change blockCheck caseLookup (64*1097) Case1578.rowBlock01097=true
                      exact block_01097
                    ·
                      by_cases h1099 : b<1099
                      ·
                        have he : b=1098 := by omega
                        subst b
                        change blockCheck caseLookup (64*1098) Case1578.rowBlock01098=true
                        exact block_01098
                      ·
                        have he : b=1099 := by omega
                        subst b
                        change blockCheck caseLookup (64*1099) Case1578.rowBlock01099=true
                        exact block_01099
                ·
                  by_cases h1103 : b<1103
                  ·
                    by_cases h1101 : b<1101
                    ·
                      have he : b=1100 := by omega
                      subst b
                      change blockCheck caseLookup (64*1100) Case1578.rowBlock01100=true
                      exact block_01100
                    ·
                      by_cases h1102 : b<1102
                      ·
                        have he : b=1101 := by omega
                        subst b
                        change blockCheck caseLookup (64*1101) Case1578.rowBlock01101=true
                        exact block_01101
                      ·
                        have he : b=1102 := by omega
                        subst b
                        change blockCheck caseLookup (64*1102) Case1578.rowBlock01102=true
                        exact block_01102
                  ·
                    by_cases h1104 : b<1104
                    ·
                      have he : b=1103 := by omega
                      subst b
                      change blockCheck caseLookup (64*1103) Case1578.rowBlock01103=true
                      exact block_01103
                    ·
                      by_cases h1105 : b<1105
                      ·
                        have he : b=1104 := by omega
                        subst b
                        change blockCheck caseLookup (64*1104) Case1578.rowBlock01104=true
                        exact block_01104
                      ·
                        have he : b=1105 := by omega
                        subst b
                        change blockCheck caseLookup (64*1105) Case1578.rowBlock01105=true
                        exact block_01105
            ·
              by_cases h1117 : b<1117
              ·
                by_cases h1111 : b<1111
                ·
                  by_cases h1108 : b<1108
                  ·
                    by_cases h1107 : b<1107
                    ·
                      have he : b=1106 := by omega
                      subst b
                      change blockCheck caseLookup (64*1106) Case1578.rowBlock01106=true
                      exact block_01106
                    ·
                      have he : b=1107 := by omega
                      subst b
                      change blockCheck caseLookup (64*1107) Case1578.rowBlock01107=true
                      exact block_01107
                  ·
                    by_cases h1109 : b<1109
                    ·
                      have he : b=1108 := by omega
                      subst b
                      change blockCheck caseLookup (64*1108) Case1578.rowBlock01108=true
                      exact block_01108
                    ·
                      by_cases h1110 : b<1110
                      ·
                        have he : b=1109 := by omega
                        subst b
                        change blockCheck caseLookup (64*1109) Case1578.rowBlock01109=true
                        exact block_01109
                      ·
                        have he : b=1110 := by omega
                        subst b
                        change blockCheck caseLookup (64*1110) Case1578.rowBlock01110=true
                        exact block_01110
                ·
                  by_cases h1114 : b<1114
                  ·
                    by_cases h1112 : b<1112
                    ·
                      have he : b=1111 := by omega
                      subst b
                      change blockCheck caseLookup (64*1111) Case1578.rowBlock01111=true
                      exact block_01111
                    ·
                      by_cases h1113 : b<1113
                      ·
                        have he : b=1112 := by omega
                        subst b
                        change blockCheck caseLookup (64*1112) Case1578.rowBlock01112=true
                        exact block_01112
                      ·
                        have he : b=1113 := by omega
                        subst b
                        change blockCheck caseLookup (64*1113) Case1578.rowBlock01113=true
                        exact block_01113
                  ·
                    by_cases h1115 : b<1115
                    ·
                      have he : b=1114 := by omega
                      subst b
                      change blockCheck caseLookup (64*1114) Case1578.rowBlock01114=true
                      exact block_01114
                    ·
                      by_cases h1116 : b<1116
                      ·
                        have he : b=1115 := by omega
                        subst b
                        change blockCheck caseLookup (64*1115) Case1578.rowBlock01115=true
                        exact block_01115
                      ·
                        have he : b=1116 := by omega
                        subst b
                        change blockCheck caseLookup (64*1116) Case1578.rowBlock01116=true
                        exact block_01116
              ·
                by_cases h1122 : b<1122
                ·
                  by_cases h1119 : b<1119
                  ·
                    by_cases h1118 : b<1118
                    ·
                      have he : b=1117 := by omega
                      subst b
                      change blockCheck caseLookup (64*1117) Case1578.rowBlock01117=true
                      exact block_01117
                    ·
                      have he : b=1118 := by omega
                      subst b
                      change blockCheck caseLookup (64*1118) Case1578.rowBlock01118=true
                      exact block_01118
                  ·
                    by_cases h1120 : b<1120
                    ·
                      have he : b=1119 := by omega
                      subst b
                      change blockCheck caseLookup (64*1119) Case1578.rowBlock01119=true
                      exact block_01119
                    ·
                      by_cases h1121 : b<1121
                      ·
                        have he : b=1120 := by omega
                        subst b
                        change blockCheck caseLookup (64*1120) Case1578.rowBlock01120=true
                        exact block_01120
                      ·
                        have he : b=1121 := by omega
                        subst b
                        change blockCheck caseLookup (64*1121) Case1578.rowBlock01121=true
                        exact block_01121
                ·
                  by_cases h1125 : b<1125
                  ·
                    by_cases h1123 : b<1123
                    ·
                      have he : b=1122 := by omega
                      subst b
                      change blockCheck caseLookup (64*1122) Case1578.rowBlock01122=true
                      exact block_01122
                    ·
                      by_cases h1124 : b<1124
                      ·
                        have he : b=1123 := by omega
                        subst b
                        change blockCheck caseLookup (64*1123) Case1578.rowBlock01123=true
                        exact block_01123
                      ·
                        have he : b=1124 := by omega
                        subst b
                        change blockCheck caseLookup (64*1124) Case1578.rowBlock01124=true
                        exact block_01124
                  ·
                    by_cases h1126 : b<1126
                    ·
                      have he : b=1125 := by omega
                      subst b
                      change blockCheck caseLookup (64*1125) Case1578.rowBlock01125=true
                      exact block_01125
                    ·
                      by_cases h1127 : b<1127
                      ·
                        have he : b=1126 := by omega
                        subst b
                        change blockCheck caseLookup (64*1126) Case1578.rowBlock01126=true
                        exact block_01126
                      ·
                        have he : b=1127 := by omega
                        subst b
                        change blockCheck caseLookup (64*1127) Case1578.rowBlock01127=true
                        exact block_01127
        ·
          by_cases h1171 : b<1171
          ·
            by_cases h1149 : b<1149
            ·
              by_cases h1138 : b<1138
              ·
                by_cases h1133 : b<1133
                ·
                  by_cases h1130 : b<1130
                  ·
                    by_cases h1129 : b<1129
                    ·
                      have he : b=1128 := by omega
                      subst b
                      change blockCheck caseLookup (64*1128) Case1578.rowBlock01128=true
                      exact block_01128
                    ·
                      have he : b=1129 := by omega
                      subst b
                      change blockCheck caseLookup (64*1129) Case1578.rowBlock01129=true
                      exact block_01129
                  ·
                    by_cases h1131 : b<1131
                    ·
                      have he : b=1130 := by omega
                      subst b
                      change blockCheck caseLookup (64*1130) Case1578.rowBlock01130=true
                      exact block_01130
                    ·
                      by_cases h1132 : b<1132
                      ·
                        have he : b=1131 := by omega
                        subst b
                        change blockCheck caseLookup (64*1131) Case1578.rowBlock01131=true
                        exact block_01131
                      ·
                        have he : b=1132 := by omega
                        subst b
                        change blockCheck caseLookup (64*1132) Case1578.rowBlock01132=true
                        exact block_01132
                ·
                  by_cases h1135 : b<1135
                  ·
                    by_cases h1134 : b<1134
                    ·
                      have he : b=1133 := by omega
                      subst b
                      change blockCheck caseLookup (64*1133) Case1578.rowBlock01133=true
                      exact block_01133
                    ·
                      have he : b=1134 := by omega
                      subst b
                      change blockCheck caseLookup (64*1134) Case1578.rowBlock01134=true
                      exact block_01134
                  ·
                    by_cases h1136 : b<1136
                    ·
                      have he : b=1135 := by omega
                      subst b
                      change blockCheck caseLookup (64*1135) Case1578.rowBlock01135=true
                      exact block_01135
                    ·
                      by_cases h1137 : b<1137
                      ·
                        have he : b=1136 := by omega
                        subst b
                        change blockCheck caseLookup (64*1136) Case1578.rowBlock01136=true
                        exact block_01136
                      ·
                        have he : b=1137 := by omega
                        subst b
                        change blockCheck caseLookup (64*1137) Case1578.rowBlock01137=true
                        exact block_01137
              ·
                by_cases h1143 : b<1143
                ·
                  by_cases h1140 : b<1140
                  ·
                    by_cases h1139 : b<1139
                    ·
                      have he : b=1138 := by omega
                      subst b
                      change blockCheck caseLookup (64*1138) Case1578.rowBlock01138=true
                      exact block_01138
                    ·
                      have he : b=1139 := by omega
                      subst b
                      change blockCheck caseLookup (64*1139) Case1578.rowBlock01139=true
                      exact block_01139
                  ·
                    by_cases h1141 : b<1141
                    ·
                      have he : b=1140 := by omega
                      subst b
                      change blockCheck caseLookup (64*1140) Case1578.rowBlock01140=true
                      exact block_01140
                    ·
                      by_cases h1142 : b<1142
                      ·
                        have he : b=1141 := by omega
                        subst b
                        change blockCheck caseLookup (64*1141) Case1578.rowBlock01141=true
                        exact block_01141
                      ·
                        have he : b=1142 := by omega
                        subst b
                        change blockCheck caseLookup (64*1142) Case1578.rowBlock01142=true
                        exact block_01142
                ·
                  by_cases h1146 : b<1146
                  ·
                    by_cases h1144 : b<1144
                    ·
                      have he : b=1143 := by omega
                      subst b
                      change blockCheck caseLookup (64*1143) Case1578.rowBlock01143=true
                      exact block_01143
                    ·
                      by_cases h1145 : b<1145
                      ·
                        have he : b=1144 := by omega
                        subst b
                        change blockCheck caseLookup (64*1144) Case1578.rowBlock01144=true
                        exact block_01144
                      ·
                        have he : b=1145 := by omega
                        subst b
                        change blockCheck caseLookup (64*1145) Case1578.rowBlock01145=true
                        exact block_01145
                  ·
                    by_cases h1147 : b<1147
                    ·
                      have he : b=1146 := by omega
                      subst b
                      change blockCheck caseLookup (64*1146) Case1578.rowBlock01146=true
                      exact block_01146
                    ·
                      by_cases h1148 : b<1148
                      ·
                        have he : b=1147 := by omega
                        subst b
                        change blockCheck caseLookup (64*1147) Case1578.rowBlock01147=true
                        exact block_01147
                      ·
                        have he : b=1148 := by omega
                        subst b
                        change blockCheck caseLookup (64*1148) Case1578.rowBlock01148=true
                        exact block_01148
            ·
              by_cases h1160 : b<1160
              ·
                by_cases h1154 : b<1154
                ·
                  by_cases h1151 : b<1151
                  ·
                    by_cases h1150 : b<1150
                    ·
                      have he : b=1149 := by omega
                      subst b
                      change blockCheck caseLookup (64*1149) Case1578.rowBlock01149=true
                      exact block_01149
                    ·
                      have he : b=1150 := by omega
                      subst b
                      change blockCheck caseLookup (64*1150) Case1578.rowBlock01150=true
                      exact block_01150
                  ·
                    by_cases h1152 : b<1152
                    ·
                      have he : b=1151 := by omega
                      subst b
                      change blockCheck caseLookup (64*1151) Case1578.rowBlock01151=true
                      exact block_01151
                    ·
                      by_cases h1153 : b<1153
                      ·
                        have he : b=1152 := by omega
                        subst b
                        change blockCheck caseLookup (64*1152) Case1578.rowBlock01152=true
                        exact block_01152
                      ·
                        have he : b=1153 := by omega
                        subst b
                        change blockCheck caseLookup (64*1153) Case1578.rowBlock01153=true
                        exact block_01153
                ·
                  by_cases h1157 : b<1157
                  ·
                    by_cases h1155 : b<1155
                    ·
                      have he : b=1154 := by omega
                      subst b
                      change blockCheck caseLookup (64*1154) Case1578.rowBlock01154=true
                      exact block_01154
                    ·
                      by_cases h1156 : b<1156
                      ·
                        have he : b=1155 := by omega
                        subst b
                        change blockCheck caseLookup (64*1155) Case1578.rowBlock01155=true
                        exact block_01155
                      ·
                        have he : b=1156 := by omega
                        subst b
                        change blockCheck caseLookup (64*1156) Case1578.rowBlock01156=true
                        exact block_01156
                  ·
                    by_cases h1158 : b<1158
                    ·
                      have he : b=1157 := by omega
                      subst b
                      change blockCheck caseLookup (64*1157) Case1578.rowBlock01157=true
                      exact block_01157
                    ·
                      by_cases h1159 : b<1159
                      ·
                        have he : b=1158 := by omega
                        subst b
                        change blockCheck caseLookup (64*1158) Case1578.rowBlock01158=true
                        exact block_01158
                      ·
                        have he : b=1159 := by omega
                        subst b
                        change blockCheck caseLookup (64*1159) Case1578.rowBlock01159=true
                        exact block_01159
              ·
                by_cases h1165 : b<1165
                ·
                  by_cases h1162 : b<1162
                  ·
                    by_cases h1161 : b<1161
                    ·
                      have he : b=1160 := by omega
                      subst b
                      change blockCheck caseLookup (64*1160) Case1578.rowBlock01160=true
                      exact block_01160
                    ·
                      have he : b=1161 := by omega
                      subst b
                      change blockCheck caseLookup (64*1161) Case1578.rowBlock01161=true
                      exact block_01161
                  ·
                    by_cases h1163 : b<1163
                    ·
                      have he : b=1162 := by omega
                      subst b
                      change blockCheck caseLookup (64*1162) Case1578.rowBlock01162=true
                      exact block_01162
                    ·
                      by_cases h1164 : b<1164
                      ·
                        have he : b=1163 := by omega
                        subst b
                        change blockCheck caseLookup (64*1163) Case1578.rowBlock01163=true
                        exact block_01163
                      ·
                        have he : b=1164 := by omega
                        subst b
                        change blockCheck caseLookup (64*1164) Case1578.rowBlock01164=true
                        exact block_01164
                ·
                  by_cases h1168 : b<1168
                  ·
                    by_cases h1166 : b<1166
                    ·
                      have he : b=1165 := by omega
                      subst b
                      change blockCheck caseLookup (64*1165) Case1578.rowBlock01165=true
                      exact block_01165
                    ·
                      by_cases h1167 : b<1167
                      ·
                        have he : b=1166 := by omega
                        subst b
                        change blockCheck caseLookup (64*1166) Case1578.rowBlock01166=true
                        exact block_01166
                      ·
                        have he : b=1167 := by omega
                        subst b
                        change blockCheck caseLookup (64*1167) Case1578.rowBlock01167=true
                        exact block_01167
                  ·
                    by_cases h1169 : b<1169
                    ·
                      have he : b=1168 := by omega
                      subst b
                      change blockCheck caseLookup (64*1168) Case1578.rowBlock01168=true
                      exact block_01168
                    ·
                      by_cases h1170 : b<1170
                      ·
                        have he : b=1169 := by omega
                        subst b
                        change blockCheck caseLookup (64*1169) Case1578.rowBlock01169=true
                        exact block_01169
                      ·
                        have he : b=1170 := by omega
                        subst b
                        change blockCheck caseLookup (64*1170) Case1578.rowBlock01170=true
                        exact block_01170
          ·
            by_cases h1193 : b<1193
            ·
              by_cases h1182 : b<1182
              ·
                by_cases h1176 : b<1176
                ·
                  by_cases h1173 : b<1173
                  ·
                    by_cases h1172 : b<1172
                    ·
                      have he : b=1171 := by omega
                      subst b
                      change blockCheck caseLookup (64*1171) Case1578.rowBlock01171=true
                      exact block_01171
                    ·
                      have he : b=1172 := by omega
                      subst b
                      change blockCheck caseLookup (64*1172) Case1578.rowBlock01172=true
                      exact block_01172
                  ·
                    by_cases h1174 : b<1174
                    ·
                      have he : b=1173 := by omega
                      subst b
                      change blockCheck caseLookup (64*1173) Case1578.rowBlock01173=true
                      exact block_01173
                    ·
                      by_cases h1175 : b<1175
                      ·
                        have he : b=1174 := by omega
                        subst b
                        change blockCheck caseLookup (64*1174) Case1578.rowBlock01174=true
                        exact block_01174
                      ·
                        have he : b=1175 := by omega
                        subst b
                        change blockCheck caseLookup (64*1175) Case1578.rowBlock01175=true
                        exact block_01175
                ·
                  by_cases h1179 : b<1179
                  ·
                    by_cases h1177 : b<1177
                    ·
                      have he : b=1176 := by omega
                      subst b
                      change blockCheck caseLookup (64*1176) Case1578.rowBlock01176=true
                      exact block_01176
                    ·
                      by_cases h1178 : b<1178
                      ·
                        have he : b=1177 := by omega
                        subst b
                        change blockCheck caseLookup (64*1177) Case1578.rowBlock01177=true
                        exact block_01177
                      ·
                        have he : b=1178 := by omega
                        subst b
                        change blockCheck caseLookup (64*1178) Case1578.rowBlock01178=true
                        exact block_01178
                  ·
                    by_cases h1180 : b<1180
                    ·
                      have he : b=1179 := by omega
                      subst b
                      change blockCheck caseLookup (64*1179) Case1578.rowBlock01179=true
                      exact block_01179
                    ·
                      by_cases h1181 : b<1181
                      ·
                        have he : b=1180 := by omega
                        subst b
                        change blockCheck caseLookup (64*1180) Case1578.rowBlock01180=true
                        exact block_01180
                      ·
                        have he : b=1181 := by omega
                        subst b
                        change blockCheck caseLookup (64*1181) Case1578.rowBlock01181=true
                        exact block_01181
              ·
                by_cases h1187 : b<1187
                ·
                  by_cases h1184 : b<1184
                  ·
                    by_cases h1183 : b<1183
                    ·
                      have he : b=1182 := by omega
                      subst b
                      change blockCheck caseLookup (64*1182) Case1578.rowBlock01182=true
                      exact block_01182
                    ·
                      have he : b=1183 := by omega
                      subst b
                      change blockCheck caseLookup (64*1183) Case1578.rowBlock01183=true
                      exact block_01183
                  ·
                    by_cases h1185 : b<1185
                    ·
                      have he : b=1184 := by omega
                      subst b
                      change blockCheck caseLookup (64*1184) Case1578.rowBlock01184=true
                      exact block_01184
                    ·
                      by_cases h1186 : b<1186
                      ·
                        have he : b=1185 := by omega
                        subst b
                        change blockCheck caseLookup (64*1185) Case1578.rowBlock01185=true
                        exact block_01185
                      ·
                        have he : b=1186 := by omega
                        subst b
                        change blockCheck caseLookup (64*1186) Case1578.rowBlock01186=true
                        exact block_01186
                ·
                  by_cases h1190 : b<1190
                  ·
                    by_cases h1188 : b<1188
                    ·
                      have he : b=1187 := by omega
                      subst b
                      change blockCheck caseLookup (64*1187) Case1578.rowBlock01187=true
                      exact block_01187
                    ·
                      by_cases h1189 : b<1189
                      ·
                        have he : b=1188 := by omega
                        subst b
                        change blockCheck caseLookup (64*1188) Case1578.rowBlock01188=true
                        exact block_01188
                      ·
                        have he : b=1189 := by omega
                        subst b
                        change blockCheck caseLookup (64*1189) Case1578.rowBlock01189=true
                        exact block_01189
                  ·
                    by_cases h1191 : b<1191
                    ·
                      have he : b=1190 := by omega
                      subst b
                      change blockCheck caseLookup (64*1190) Case1578.rowBlock01190=true
                      exact block_01190
                    ·
                      by_cases h1192 : b<1192
                      ·
                        have he : b=1191 := by omega
                        subst b
                        change blockCheck caseLookup (64*1191) Case1578.rowBlock01191=true
                        exact block_01191
                      ·
                        have he : b=1192 := by omega
                        subst b
                        change blockCheck caseLookup (64*1192) Case1578.rowBlock01192=true
                        exact block_01192
            ·
              by_cases h1204 : b<1204
              ·
                by_cases h1198 : b<1198
                ·
                  by_cases h1195 : b<1195
                  ·
                    by_cases h1194 : b<1194
                    ·
                      have he : b=1193 := by omega
                      subst b
                      change blockCheck caseLookup (64*1193) Case1578.rowBlock01193=true
                      exact block_01193
                    ·
                      have he : b=1194 := by omega
                      subst b
                      change blockCheck caseLookup (64*1194) Case1578.rowBlock01194=true
                      exact block_01194
                  ·
                    by_cases h1196 : b<1196
                    ·
                      have he : b=1195 := by omega
                      subst b
                      change blockCheck caseLookup (64*1195) Case1578.rowBlock01195=true
                      exact block_01195
                    ·
                      by_cases h1197 : b<1197
                      ·
                        have he : b=1196 := by omega
                        subst b
                        change blockCheck caseLookup (64*1196) Case1578.rowBlock01196=true
                        exact block_01196
                      ·
                        have he : b=1197 := by omega
                        subst b
                        change blockCheck caseLookup (64*1197) Case1578.rowBlock01197=true
                        exact block_01197
                ·
                  by_cases h1201 : b<1201
                  ·
                    by_cases h1199 : b<1199
                    ·
                      have he : b=1198 := by omega
                      subst b
                      change blockCheck caseLookup (64*1198) Case1578.rowBlock01198=true
                      exact block_01198
                    ·
                      by_cases h1200 : b<1200
                      ·
                        have he : b=1199 := by omega
                        subst b
                        change blockCheck caseLookup (64*1199) Case1578.rowBlock01199=true
                        exact block_01199
                      ·
                        have he : b=1200 := by omega
                        subst b
                        change blockCheck caseLookup (64*1200) Case1578.rowBlock01200=true
                        exact block_01200
                  ·
                    by_cases h1202 : b<1202
                    ·
                      have he : b=1201 := by omega
                      subst b
                      change blockCheck caseLookup (64*1201) Case1578.rowBlock01201=true
                      exact block_01201
                    ·
                      by_cases h1203 : b<1203
                      ·
                        have he : b=1202 := by omega
                        subst b
                        change blockCheck caseLookup (64*1202) Case1578.rowBlock01202=true
                        exact block_01202
                      ·
                        have he : b=1203 := by omega
                        subst b
                        change blockCheck caseLookup (64*1203) Case1578.rowBlock01203=true
                        exact block_01203
              ·
                by_cases h1209 : b<1209
                ·
                  by_cases h1206 : b<1206
                  ·
                    by_cases h1205 : b<1205
                    ·
                      have he : b=1204 := by omega
                      subst b
                      change blockCheck caseLookup (64*1204) Case1578.rowBlock01204=true
                      exact block_01204
                    ·
                      have he : b=1205 := by omega
                      subst b
                      change blockCheck caseLookup (64*1205) Case1578.rowBlock01205=true
                      exact block_01205
                  ·
                    by_cases h1207 : b<1207
                    ·
                      have he : b=1206 := by omega
                      subst b
                      change blockCheck caseLookup (64*1206) Case1578.rowBlock01206=true
                      exact block_01206
                    ·
                      by_cases h1208 : b<1208
                      ·
                        have he : b=1207 := by omega
                        subst b
                        change blockCheck caseLookup (64*1207) Case1578.rowBlock01207=true
                        exact block_01207
                      ·
                        have he : b=1208 := by omega
                        subst b
                        change blockCheck caseLookup (64*1208) Case1578.rowBlock01208=true
                        exact block_01208
                ·
                  by_cases h1212 : b<1212
                  ·
                    by_cases h1210 : b<1210
                    ·
                      have he : b=1209 := by omega
                      subst b
                      change blockCheck caseLookup (64*1209) Case1578.rowBlock01209=true
                      exact block_01209
                    ·
                      by_cases h1211 : b<1211
                      ·
                        have he : b=1210 := by omega
                        subst b
                        change blockCheck caseLookup (64*1210) Case1578.rowBlock01210=true
                        exact block_01210
                      ·
                        have he : b=1211 := by omega
                        subst b
                        change blockCheck caseLookup (64*1211) Case1578.rowBlock01211=true
                        exact block_01211
                  ·
                    by_cases h1213 : b<1213
                    ·
                      have he : b=1212 := by omega
                      subst b
                      change blockCheck caseLookup (64*1212) Case1578.rowBlock01212=true
                      exact block_01212
                    ·
                      by_cases h1214 : b<1214
                      ·
                        have he : b=1213 := by omega
                        subst b
                        change blockCheck caseLookup (64*1213) Case1578.rowBlock01213=true
                        exact block_01213
                      ·
                        have he : b=1214 := by omega
                        subst b
                        change blockCheck caseLookup (64*1214) Case1578.rowBlock01214=true
                        exact block_01214
      ·
        by_cases h1302 : b<1302
        ·
          by_cases h1258 : b<1258
          ·
            by_cases h1236 : b<1236
            ·
              by_cases h1225 : b<1225
              ·
                by_cases h1220 : b<1220
                ·
                  by_cases h1217 : b<1217
                  ·
                    by_cases h1216 : b<1216
                    ·
                      have he : b=1215 := by omega
                      subst b
                      change blockCheck caseLookup (64*1215) Case1578.rowBlock01215=true
                      exact block_01215
                    ·
                      have he : b=1216 := by omega
                      subst b
                      change blockCheck caseLookup (64*1216) Case1578.rowBlock01216=true
                      exact block_01216
                  ·
                    by_cases h1218 : b<1218
                    ·
                      have he : b=1217 := by omega
                      subst b
                      change blockCheck caseLookup (64*1217) Case1578.rowBlock01217=true
                      exact block_01217
                    ·
                      by_cases h1219 : b<1219
                      ·
                        have he : b=1218 := by omega
                        subst b
                        change blockCheck caseLookup (64*1218) Case1578.rowBlock01218=true
                        exact block_01218
                      ·
                        have he : b=1219 := by omega
                        subst b
                        change blockCheck caseLookup (64*1219) Case1578.rowBlock01219=true
                        exact block_01219
                ·
                  by_cases h1222 : b<1222
                  ·
                    by_cases h1221 : b<1221
                    ·
                      have he : b=1220 := by omega
                      subst b
                      change blockCheck caseLookup (64*1220) Case1578.rowBlock01220=true
                      exact block_01220
                    ·
                      have he : b=1221 := by omega
                      subst b
                      change blockCheck caseLookup (64*1221) Case1578.rowBlock01221=true
                      exact block_01221
                  ·
                    by_cases h1223 : b<1223
                    ·
                      have he : b=1222 := by omega
                      subst b
                      change blockCheck caseLookup (64*1222) Case1578.rowBlock01222=true
                      exact block_01222
                    ·
                      by_cases h1224 : b<1224
                      ·
                        have he : b=1223 := by omega
                        subst b
                        change blockCheck caseLookup (64*1223) Case1578.rowBlock01223=true
                        exact block_01223
                      ·
                        have he : b=1224 := by omega
                        subst b
                        change blockCheck caseLookup (64*1224) Case1578.rowBlock01224=true
                        exact block_01224
              ·
                by_cases h1230 : b<1230
                ·
                  by_cases h1227 : b<1227
                  ·
                    by_cases h1226 : b<1226
                    ·
                      have he : b=1225 := by omega
                      subst b
                      change blockCheck caseLookup (64*1225) Case1578.rowBlock01225=true
                      exact block_01225
                    ·
                      have he : b=1226 := by omega
                      subst b
                      change blockCheck caseLookup (64*1226) Case1578.rowBlock01226=true
                      exact block_01226
                  ·
                    by_cases h1228 : b<1228
                    ·
                      have he : b=1227 := by omega
                      subst b
                      change blockCheck caseLookup (64*1227) Case1578.rowBlock01227=true
                      exact block_01227
                    ·
                      by_cases h1229 : b<1229
                      ·
                        have he : b=1228 := by omega
                        subst b
                        change blockCheck caseLookup (64*1228) Case1578.rowBlock01228=true
                        exact block_01228
                      ·
                        have he : b=1229 := by omega
                        subst b
                        change blockCheck caseLookup (64*1229) Case1578.rowBlock01229=true
                        exact block_01229
                ·
                  by_cases h1233 : b<1233
                  ·
                    by_cases h1231 : b<1231
                    ·
                      have he : b=1230 := by omega
                      subst b
                      change blockCheck caseLookup (64*1230) Case1578.rowBlock01230=true
                      exact block_01230
                    ·
                      by_cases h1232 : b<1232
                      ·
                        have he : b=1231 := by omega
                        subst b
                        change blockCheck caseLookup (64*1231) Case1578.rowBlock01231=true
                        exact block_01231
                      ·
                        have he : b=1232 := by omega
                        subst b
                        change blockCheck caseLookup (64*1232) Case1578.rowBlock01232=true
                        exact block_01232
                  ·
                    by_cases h1234 : b<1234
                    ·
                      have he : b=1233 := by omega
                      subst b
                      change blockCheck caseLookup (64*1233) Case1578.rowBlock01233=true
                      exact block_01233
                    ·
                      by_cases h1235 : b<1235
                      ·
                        have he : b=1234 := by omega
                        subst b
                        change blockCheck caseLookup (64*1234) Case1578.rowBlock01234=true
                        exact block_01234
                      ·
                        have he : b=1235 := by omega
                        subst b
                        change blockCheck caseLookup (64*1235) Case1578.rowBlock01235=true
                        exact block_01235
            ·
              by_cases h1247 : b<1247
              ·
                by_cases h1241 : b<1241
                ·
                  by_cases h1238 : b<1238
                  ·
                    by_cases h1237 : b<1237
                    ·
                      have he : b=1236 := by omega
                      subst b
                      change blockCheck caseLookup (64*1236) Case1578.rowBlock01236=true
                      exact block_01236
                    ·
                      have he : b=1237 := by omega
                      subst b
                      change blockCheck caseLookup (64*1237) Case1578.rowBlock01237=true
                      exact block_01237
                  ·
                    by_cases h1239 : b<1239
                    ·
                      have he : b=1238 := by omega
                      subst b
                      change blockCheck caseLookup (64*1238) Case1578.rowBlock01238=true
                      exact block_01238
                    ·
                      by_cases h1240 : b<1240
                      ·
                        have he : b=1239 := by omega
                        subst b
                        change blockCheck caseLookup (64*1239) Case1578.rowBlock01239=true
                        exact block_01239
                      ·
                        have he : b=1240 := by omega
                        subst b
                        change blockCheck caseLookup (64*1240) Case1578.rowBlock01240=true
                        exact block_01240
                ·
                  by_cases h1244 : b<1244
                  ·
                    by_cases h1242 : b<1242
                    ·
                      have he : b=1241 := by omega
                      subst b
                      change blockCheck caseLookup (64*1241) Case1578.rowBlock01241=true
                      exact block_01241
                    ·
                      by_cases h1243 : b<1243
                      ·
                        have he : b=1242 := by omega
                        subst b
                        change blockCheck caseLookup (64*1242) Case1578.rowBlock01242=true
                        exact block_01242
                      ·
                        have he : b=1243 := by omega
                        subst b
                        change blockCheck caseLookup (64*1243) Case1578.rowBlock01243=true
                        exact block_01243
                  ·
                    by_cases h1245 : b<1245
                    ·
                      have he : b=1244 := by omega
                      subst b
                      change blockCheck caseLookup (64*1244) Case1578.rowBlock01244=true
                      exact block_01244
                    ·
                      by_cases h1246 : b<1246
                      ·
                        have he : b=1245 := by omega
                        subst b
                        change blockCheck caseLookup (64*1245) Case1578.rowBlock01245=true
                        exact block_01245
                      ·
                        have he : b=1246 := by omega
                        subst b
                        change blockCheck caseLookup (64*1246) Case1578.rowBlock01246=true
                        exact block_01246
              ·
                by_cases h1252 : b<1252
                ·
                  by_cases h1249 : b<1249
                  ·
                    by_cases h1248 : b<1248
                    ·
                      have he : b=1247 := by omega
                      subst b
                      change blockCheck caseLookup (64*1247) Case1578.rowBlock01247=true
                      exact block_01247
                    ·
                      have he : b=1248 := by omega
                      subst b
                      change blockCheck caseLookup (64*1248) Case1578.rowBlock01248=true
                      exact block_01248
                  ·
                    by_cases h1250 : b<1250
                    ·
                      have he : b=1249 := by omega
                      subst b
                      change blockCheck caseLookup (64*1249) Case1578.rowBlock01249=true
                      exact block_01249
                    ·
                      by_cases h1251 : b<1251
                      ·
                        have he : b=1250 := by omega
                        subst b
                        change blockCheck caseLookup (64*1250) Case1578.rowBlock01250=true
                        exact block_01250
                      ·
                        have he : b=1251 := by omega
                        subst b
                        change blockCheck caseLookup (64*1251) Case1578.rowBlock01251=true
                        exact block_01251
                ·
                  by_cases h1255 : b<1255
                  ·
                    by_cases h1253 : b<1253
                    ·
                      have he : b=1252 := by omega
                      subst b
                      change blockCheck caseLookup (64*1252) Case1578.rowBlock01252=true
                      exact block_01252
                    ·
                      by_cases h1254 : b<1254
                      ·
                        have he : b=1253 := by omega
                        subst b
                        change blockCheck caseLookup (64*1253) Case1578.rowBlock01253=true
                        exact block_01253
                      ·
                        have he : b=1254 := by omega
                        subst b
                        change blockCheck caseLookup (64*1254) Case1578.rowBlock01254=true
                        exact block_01254
                  ·
                    by_cases h1256 : b<1256
                    ·
                      have he : b=1255 := by omega
                      subst b
                      change blockCheck caseLookup (64*1255) Case1578.rowBlock01255=true
                      exact block_01255
                    ·
                      by_cases h1257 : b<1257
                      ·
                        have he : b=1256 := by omega
                        subst b
                        change blockCheck caseLookup (64*1256) Case1578.rowBlock01256=true
                        exact block_01256
                      ·
                        have he : b=1257 := by omega
                        subst b
                        change blockCheck caseLookup (64*1257) Case1578.rowBlock01257=true
                        exact block_01257
          ·
            by_cases h1280 : b<1280
            ·
              by_cases h1269 : b<1269
              ·
                by_cases h1263 : b<1263
                ·
                  by_cases h1260 : b<1260
                  ·
                    by_cases h1259 : b<1259
                    ·
                      have he : b=1258 := by omega
                      subst b
                      change blockCheck caseLookup (64*1258) Case1578.rowBlock01258=true
                      exact block_01258
                    ·
                      have he : b=1259 := by omega
                      subst b
                      change blockCheck caseLookup (64*1259) Case1578.rowBlock01259=true
                      exact block_01259
                  ·
                    by_cases h1261 : b<1261
                    ·
                      have he : b=1260 := by omega
                      subst b
                      change blockCheck caseLookup (64*1260) Case1578.rowBlock01260=true
                      exact block_01260
                    ·
                      by_cases h1262 : b<1262
                      ·
                        have he : b=1261 := by omega
                        subst b
                        change blockCheck caseLookup (64*1261) Case1578.rowBlock01261=true
                        exact block_01261
                      ·
                        have he : b=1262 := by omega
                        subst b
                        change blockCheck caseLookup (64*1262) Case1578.rowBlock01262=true
                        exact block_01262
                ·
                  by_cases h1266 : b<1266
                  ·
                    by_cases h1264 : b<1264
                    ·
                      have he : b=1263 := by omega
                      subst b
                      change blockCheck caseLookup (64*1263) Case1578.rowBlock01263=true
                      exact block_01263
                    ·
                      by_cases h1265 : b<1265
                      ·
                        have he : b=1264 := by omega
                        subst b
                        change blockCheck caseLookup (64*1264) Case1578.rowBlock01264=true
                        exact block_01264
                      ·
                        have he : b=1265 := by omega
                        subst b
                        change blockCheck caseLookup (64*1265) Case1578.rowBlock01265=true
                        exact block_01265
                  ·
                    by_cases h1267 : b<1267
                    ·
                      have he : b=1266 := by omega
                      subst b
                      change blockCheck caseLookup (64*1266) Case1578.rowBlock01266=true
                      exact block_01266
                    ·
                      by_cases h1268 : b<1268
                      ·
                        have he : b=1267 := by omega
                        subst b
                        change blockCheck caseLookup (64*1267) Case1578.rowBlock01267=true
                        exact block_01267
                      ·
                        have he : b=1268 := by omega
                        subst b
                        change blockCheck caseLookup (64*1268) Case1578.rowBlock01268=true
                        exact block_01268
              ·
                by_cases h1274 : b<1274
                ·
                  by_cases h1271 : b<1271
                  ·
                    by_cases h1270 : b<1270
                    ·
                      have he : b=1269 := by omega
                      subst b
                      change blockCheck caseLookup (64*1269) Case1578.rowBlock01269=true
                      exact block_01269
                    ·
                      have he : b=1270 := by omega
                      subst b
                      change blockCheck caseLookup (64*1270) Case1578.rowBlock01270=true
                      exact block_01270
                  ·
                    by_cases h1272 : b<1272
                    ·
                      have he : b=1271 := by omega
                      subst b
                      change blockCheck caseLookup (64*1271) Case1578.rowBlock01271=true
                      exact block_01271
                    ·
                      by_cases h1273 : b<1273
                      ·
                        have he : b=1272 := by omega
                        subst b
                        change blockCheck caseLookup (64*1272) Case1578.rowBlock01272=true
                        exact block_01272
                      ·
                        have he : b=1273 := by omega
                        subst b
                        change blockCheck caseLookup (64*1273) Case1578.rowBlock01273=true
                        exact block_01273
                ·
                  by_cases h1277 : b<1277
                  ·
                    by_cases h1275 : b<1275
                    ·
                      have he : b=1274 := by omega
                      subst b
                      change blockCheck caseLookup (64*1274) Case1578.rowBlock01274=true
                      exact block_01274
                    ·
                      by_cases h1276 : b<1276
                      ·
                        have he : b=1275 := by omega
                        subst b
                        change blockCheck caseLookup (64*1275) Case1578.rowBlock01275=true
                        exact block_01275
                      ·
                        have he : b=1276 := by omega
                        subst b
                        change blockCheck caseLookup (64*1276) Case1578.rowBlock01276=true
                        exact block_01276
                  ·
                    by_cases h1278 : b<1278
                    ·
                      have he : b=1277 := by omega
                      subst b
                      change blockCheck caseLookup (64*1277) Case1578.rowBlock01277=true
                      exact block_01277
                    ·
                      by_cases h1279 : b<1279
                      ·
                        have he : b=1278 := by omega
                        subst b
                        change blockCheck caseLookup (64*1278) Case1578.rowBlock01278=true
                        exact block_01278
                      ·
                        have he : b=1279 := by omega
                        subst b
                        change blockCheck caseLookup (64*1279) Case1578.rowBlock01279=true
                        exact block_01279
            ·
              by_cases h1291 : b<1291
              ·
                by_cases h1285 : b<1285
                ·
                  by_cases h1282 : b<1282
                  ·
                    by_cases h1281 : b<1281
                    ·
                      have he : b=1280 := by omega
                      subst b
                      change blockCheck caseLookup (64*1280) Case1578.rowBlock01280=true
                      exact block_01280
                    ·
                      have he : b=1281 := by omega
                      subst b
                      change blockCheck caseLookup (64*1281) Case1578.rowBlock01281=true
                      exact block_01281
                  ·
                    by_cases h1283 : b<1283
                    ·
                      have he : b=1282 := by omega
                      subst b
                      change blockCheck caseLookup (64*1282) Case1578.rowBlock01282=true
                      exact block_01282
                    ·
                      by_cases h1284 : b<1284
                      ·
                        have he : b=1283 := by omega
                        subst b
                        change blockCheck caseLookup (64*1283) Case1578.rowBlock01283=true
                        exact block_01283
                      ·
                        have he : b=1284 := by omega
                        subst b
                        change blockCheck caseLookup (64*1284) Case1578.rowBlock01284=true
                        exact block_01284
                ·
                  by_cases h1288 : b<1288
                  ·
                    by_cases h1286 : b<1286
                    ·
                      have he : b=1285 := by omega
                      subst b
                      change blockCheck caseLookup (64*1285) Case1578.rowBlock01285=true
                      exact block_01285
                    ·
                      by_cases h1287 : b<1287
                      ·
                        have he : b=1286 := by omega
                        subst b
                        change blockCheck caseLookup (64*1286) Case1578.rowBlock01286=true
                        exact block_01286
                      ·
                        have he : b=1287 := by omega
                        subst b
                        change blockCheck caseLookup (64*1287) Case1578.rowBlock01287=true
                        exact block_01287
                  ·
                    by_cases h1289 : b<1289
                    ·
                      have he : b=1288 := by omega
                      subst b
                      change blockCheck caseLookup (64*1288) Case1578.rowBlock01288=true
                      exact block_01288
                    ·
                      by_cases h1290 : b<1290
                      ·
                        have he : b=1289 := by omega
                        subst b
                        change blockCheck caseLookup (64*1289) Case1578.rowBlock01289=true
                        exact block_01289
                      ·
                        have he : b=1290 := by omega
                        subst b
                        change blockCheck caseLookup (64*1290) Case1578.rowBlock01290=true
                        exact block_01290
              ·
                by_cases h1296 : b<1296
                ·
                  by_cases h1293 : b<1293
                  ·
                    by_cases h1292 : b<1292
                    ·
                      have he : b=1291 := by omega
                      subst b
                      change blockCheck caseLookup (64*1291) Case1578.rowBlock01291=true
                      exact block_01291
                    ·
                      have he : b=1292 := by omega
                      subst b
                      change blockCheck caseLookup (64*1292) Case1578.rowBlock01292=true
                      exact block_01292
                  ·
                    by_cases h1294 : b<1294
                    ·
                      have he : b=1293 := by omega
                      subst b
                      change blockCheck caseLookup (64*1293) Case1578.rowBlock01293=true
                      exact block_01293
                    ·
                      by_cases h1295 : b<1295
                      ·
                        have he : b=1294 := by omega
                        subst b
                        change blockCheck caseLookup (64*1294) Case1578.rowBlock01294=true
                        exact block_01294
                      ·
                        have he : b=1295 := by omega
                        subst b
                        change blockCheck caseLookup (64*1295) Case1578.rowBlock01295=true
                        exact block_01295
                ·
                  by_cases h1299 : b<1299
                  ·
                    by_cases h1297 : b<1297
                    ·
                      have he : b=1296 := by omega
                      subst b
                      change blockCheck caseLookup (64*1296) Case1578.rowBlock01296=true
                      exact block_01296
                    ·
                      by_cases h1298 : b<1298
                      ·
                        have he : b=1297 := by omega
                        subst b
                        change blockCheck caseLookup (64*1297) Case1578.rowBlock01297=true
                        exact block_01297
                      ·
                        have he : b=1298 := by omega
                        subst b
                        change blockCheck caseLookup (64*1298) Case1578.rowBlock01298=true
                        exact block_01298
                  ·
                    by_cases h1300 : b<1300
                    ·
                      have he : b=1299 := by omega
                      subst b
                      change blockCheck caseLookup (64*1299) Case1578.rowBlock01299=true
                      exact block_01299
                    ·
                      by_cases h1301 : b<1301
                      ·
                        have he : b=1300 := by omega
                        subst b
                        change blockCheck caseLookup (64*1300) Case1578.rowBlock01300=true
                        exact block_01300
                      ·
                        have he : b=1301 := by omega
                        subst b
                        change blockCheck caseLookup (64*1301) Case1578.rowBlock01301=true
                        exact block_01301
        ·
          by_cases h1345 : b<1345
          ·
            by_cases h1323 : b<1323
            ·
              by_cases h1312 : b<1312
              ·
                by_cases h1307 : b<1307
                ·
                  by_cases h1304 : b<1304
                  ·
                    by_cases h1303 : b<1303
                    ·
                      have he : b=1302 := by omega
                      subst b
                      change blockCheck caseLookup (64*1302) Case1578.rowBlock01302=true
                      exact block_01302
                    ·
                      have he : b=1303 := by omega
                      subst b
                      change blockCheck caseLookup (64*1303) Case1578.rowBlock01303=true
                      exact block_01303
                  ·
                    by_cases h1305 : b<1305
                    ·
                      have he : b=1304 := by omega
                      subst b
                      change blockCheck caseLookup (64*1304) Case1578.rowBlock01304=true
                      exact block_01304
                    ·
                      by_cases h1306 : b<1306
                      ·
                        have he : b=1305 := by omega
                        subst b
                        change blockCheck caseLookup (64*1305) Case1578.rowBlock01305=true
                        exact block_01305
                      ·
                        have he : b=1306 := by omega
                        subst b
                        change blockCheck caseLookup (64*1306) Case1578.rowBlock01306=true
                        exact block_01306
                ·
                  by_cases h1309 : b<1309
                  ·
                    by_cases h1308 : b<1308
                    ·
                      have he : b=1307 := by omega
                      subst b
                      change blockCheck caseLookup (64*1307) Case1578.rowBlock01307=true
                      exact block_01307
                    ·
                      have he : b=1308 := by omega
                      subst b
                      change blockCheck caseLookup (64*1308) Case1578.rowBlock01308=true
                      exact block_01308
                  ·
                    by_cases h1310 : b<1310
                    ·
                      have he : b=1309 := by omega
                      subst b
                      change blockCheck caseLookup (64*1309) Case1578.rowBlock01309=true
                      exact block_01309
                    ·
                      by_cases h1311 : b<1311
                      ·
                        have he : b=1310 := by omega
                        subst b
                        change blockCheck caseLookup (64*1310) Case1578.rowBlock01310=true
                        exact block_01310
                      ·
                        have he : b=1311 := by omega
                        subst b
                        change blockCheck caseLookup (64*1311) Case1578.rowBlock01311=true
                        exact block_01311
              ·
                by_cases h1317 : b<1317
                ·
                  by_cases h1314 : b<1314
                  ·
                    by_cases h1313 : b<1313
                    ·
                      have he : b=1312 := by omega
                      subst b
                      change blockCheck caseLookup (64*1312) Case1578.rowBlock01312=true
                      exact block_01312
                    ·
                      have he : b=1313 := by omega
                      subst b
                      change blockCheck caseLookup (64*1313) Case1578.rowBlock01313=true
                      exact block_01313
                  ·
                    by_cases h1315 : b<1315
                    ·
                      have he : b=1314 := by omega
                      subst b
                      change blockCheck caseLookup (64*1314) Case1578.rowBlock01314=true
                      exact block_01314
                    ·
                      by_cases h1316 : b<1316
                      ·
                        have he : b=1315 := by omega
                        subst b
                        change blockCheck caseLookup (64*1315) Case1578.rowBlock01315=true
                        exact block_01315
                      ·
                        have he : b=1316 := by omega
                        subst b
                        change blockCheck caseLookup (64*1316) Case1578.rowBlock01316=true
                        exact block_01316
                ·
                  by_cases h1320 : b<1320
                  ·
                    by_cases h1318 : b<1318
                    ·
                      have he : b=1317 := by omega
                      subst b
                      change blockCheck caseLookup (64*1317) Case1578.rowBlock01317=true
                      exact block_01317
                    ·
                      by_cases h1319 : b<1319
                      ·
                        have he : b=1318 := by omega
                        subst b
                        change blockCheck caseLookup (64*1318) Case1578.rowBlock01318=true
                        exact block_01318
                      ·
                        have he : b=1319 := by omega
                        subst b
                        change blockCheck caseLookup (64*1319) Case1578.rowBlock01319=true
                        exact block_01319
                  ·
                    by_cases h1321 : b<1321
                    ·
                      have he : b=1320 := by omega
                      subst b
                      change blockCheck caseLookup (64*1320) Case1578.rowBlock01320=true
                      exact block_01320
                    ·
                      by_cases h1322 : b<1322
                      ·
                        have he : b=1321 := by omega
                        subst b
                        change blockCheck caseLookup (64*1321) Case1578.rowBlock01321=true
                        exact block_01321
                      ·
                        have he : b=1322 := by omega
                        subst b
                        change blockCheck caseLookup (64*1322) Case1578.rowBlock01322=true
                        exact block_01322
            ·
              by_cases h1334 : b<1334
              ·
                by_cases h1328 : b<1328
                ·
                  by_cases h1325 : b<1325
                  ·
                    by_cases h1324 : b<1324
                    ·
                      have he : b=1323 := by omega
                      subst b
                      change blockCheck caseLookup (64*1323) Case1578.rowBlock01323=true
                      exact block_01323
                    ·
                      have he : b=1324 := by omega
                      subst b
                      change blockCheck caseLookup (64*1324) Case1578.rowBlock01324=true
                      exact block_01324
                  ·
                    by_cases h1326 : b<1326
                    ·
                      have he : b=1325 := by omega
                      subst b
                      change blockCheck caseLookup (64*1325) Case1578.rowBlock01325=true
                      exact block_01325
                    ·
                      by_cases h1327 : b<1327
                      ·
                        have he : b=1326 := by omega
                        subst b
                        change blockCheck caseLookup (64*1326) Case1578.rowBlock01326=true
                        exact block_01326
                      ·
                        have he : b=1327 := by omega
                        subst b
                        change blockCheck caseLookup (64*1327) Case1578.rowBlock01327=true
                        exact block_01327
                ·
                  by_cases h1331 : b<1331
                  ·
                    by_cases h1329 : b<1329
                    ·
                      have he : b=1328 := by omega
                      subst b
                      change blockCheck caseLookup (64*1328) Case1578.rowBlock01328=true
                      exact block_01328
                    ·
                      by_cases h1330 : b<1330
                      ·
                        have he : b=1329 := by omega
                        subst b
                        change blockCheck caseLookup (64*1329) Case1578.rowBlock01329=true
                        exact block_01329
                      ·
                        have he : b=1330 := by omega
                        subst b
                        change blockCheck caseLookup (64*1330) Case1578.rowBlock01330=true
                        exact block_01330
                  ·
                    by_cases h1332 : b<1332
                    ·
                      have he : b=1331 := by omega
                      subst b
                      change blockCheck caseLookup (64*1331) Case1578.rowBlock01331=true
                      exact block_01331
                    ·
                      by_cases h1333 : b<1333
                      ·
                        have he : b=1332 := by omega
                        subst b
                        change blockCheck caseLookup (64*1332) Case1578.rowBlock01332=true
                        exact block_01332
                      ·
                        have he : b=1333 := by omega
                        subst b
                        change blockCheck caseLookup (64*1333) Case1578.rowBlock01333=true
                        exact block_01333
              ·
                by_cases h1339 : b<1339
                ·
                  by_cases h1336 : b<1336
                  ·
                    by_cases h1335 : b<1335
                    ·
                      have he : b=1334 := by omega
                      subst b
                      change blockCheck caseLookup (64*1334) Case1578.rowBlock01334=true
                      exact block_01334
                    ·
                      have he : b=1335 := by omega
                      subst b
                      change blockCheck caseLookup (64*1335) Case1578.rowBlock01335=true
                      exact block_01335
                  ·
                    by_cases h1337 : b<1337
                    ·
                      have he : b=1336 := by omega
                      subst b
                      change blockCheck caseLookup (64*1336) Case1578.rowBlock01336=true
                      exact block_01336
                    ·
                      by_cases h1338 : b<1338
                      ·
                        have he : b=1337 := by omega
                        subst b
                        change blockCheck caseLookup (64*1337) Case1578.rowBlock01337=true
                        exact block_01337
                      ·
                        have he : b=1338 := by omega
                        subst b
                        change blockCheck caseLookup (64*1338) Case1578.rowBlock01338=true
                        exact block_01338
                ·
                  by_cases h1342 : b<1342
                  ·
                    by_cases h1340 : b<1340
                    ·
                      have he : b=1339 := by omega
                      subst b
                      change blockCheck caseLookup (64*1339) Case1578.rowBlock01339=true
                      exact block_01339
                    ·
                      by_cases h1341 : b<1341
                      ·
                        have he : b=1340 := by omega
                        subst b
                        change blockCheck caseLookup (64*1340) Case1578.rowBlock01340=true
                        exact block_01340
                      ·
                        have he : b=1341 := by omega
                        subst b
                        change blockCheck caseLookup (64*1341) Case1578.rowBlock01341=true
                        exact block_01341
                  ·
                    by_cases h1343 : b<1343
                    ·
                      have he : b=1342 := by omega
                      subst b
                      change blockCheck caseLookup (64*1342) Case1578.rowBlock01342=true
                      exact block_01342
                    ·
                      by_cases h1344 : b<1344
                      ·
                        have he : b=1343 := by omega
                        subst b
                        change blockCheck caseLookup (64*1343) Case1578.rowBlock01343=true
                        exact block_01343
                      ·
                        have he : b=1344 := by omega
                        subst b
                        change blockCheck caseLookup (64*1344) Case1578.rowBlock01344=true
                        exact block_01344
          ·
            by_cases h1367 : b<1367
            ·
              by_cases h1356 : b<1356
              ·
                by_cases h1350 : b<1350
                ·
                  by_cases h1347 : b<1347
                  ·
                    by_cases h1346 : b<1346
                    ·
                      have he : b=1345 := by omega
                      subst b
                      change blockCheck caseLookup (64*1345) Case1578.rowBlock01345=true
                      exact block_01345
                    ·
                      have he : b=1346 := by omega
                      subst b
                      change blockCheck caseLookup (64*1346) Case1578.rowBlock01346=true
                      exact block_01346
                  ·
                    by_cases h1348 : b<1348
                    ·
                      have he : b=1347 := by omega
                      subst b
                      change blockCheck caseLookup (64*1347) Case1578.rowBlock01347=true
                      exact block_01347
                    ·
                      by_cases h1349 : b<1349
                      ·
                        have he : b=1348 := by omega
                        subst b
                        change blockCheck caseLookup (64*1348) Case1578.rowBlock01348=true
                        exact block_01348
                      ·
                        have he : b=1349 := by omega
                        subst b
                        change blockCheck caseLookup (64*1349) Case1578.rowBlock01349=true
                        exact block_01349
                ·
                  by_cases h1353 : b<1353
                  ·
                    by_cases h1351 : b<1351
                    ·
                      have he : b=1350 := by omega
                      subst b
                      change blockCheck caseLookup (64*1350) Case1578.rowBlock01350=true
                      exact block_01350
                    ·
                      by_cases h1352 : b<1352
                      ·
                        have he : b=1351 := by omega
                        subst b
                        change blockCheck caseLookup (64*1351) Case1578.rowBlock01351=true
                        exact block_01351
                      ·
                        have he : b=1352 := by omega
                        subst b
                        change blockCheck caseLookup (64*1352) Case1578.rowBlock01352=true
                        exact block_01352
                  ·
                    by_cases h1354 : b<1354
                    ·
                      have he : b=1353 := by omega
                      subst b
                      change blockCheck caseLookup (64*1353) Case1578.rowBlock01353=true
                      exact block_01353
                    ·
                      by_cases h1355 : b<1355
                      ·
                        have he : b=1354 := by omega
                        subst b
                        change blockCheck caseLookup (64*1354) Case1578.rowBlock01354=true
                        exact block_01354
                      ·
                        have he : b=1355 := by omega
                        subst b
                        change blockCheck caseLookup (64*1355) Case1578.rowBlock01355=true
                        exact block_01355
              ·
                by_cases h1361 : b<1361
                ·
                  by_cases h1358 : b<1358
                  ·
                    by_cases h1357 : b<1357
                    ·
                      have he : b=1356 := by omega
                      subst b
                      change blockCheck caseLookup (64*1356) Case1578.rowBlock01356=true
                      exact block_01356
                    ·
                      have he : b=1357 := by omega
                      subst b
                      change blockCheck caseLookup (64*1357) Case1578.rowBlock01357=true
                      exact block_01357
                  ·
                    by_cases h1359 : b<1359
                    ·
                      have he : b=1358 := by omega
                      subst b
                      change blockCheck caseLookup (64*1358) Case1578.rowBlock01358=true
                      exact block_01358
                    ·
                      by_cases h1360 : b<1360
                      ·
                        have he : b=1359 := by omega
                        subst b
                        change blockCheck caseLookup (64*1359) Case1578.rowBlock01359=true
                        exact block_01359
                      ·
                        have he : b=1360 := by omega
                        subst b
                        change blockCheck caseLookup (64*1360) Case1578.rowBlock01360=true
                        exact block_01360
                ·
                  by_cases h1364 : b<1364
                  ·
                    by_cases h1362 : b<1362
                    ·
                      have he : b=1361 := by omega
                      subst b
                      change blockCheck caseLookup (64*1361) Case1578.rowBlock01361=true
                      exact block_01361
                    ·
                      by_cases h1363 : b<1363
                      ·
                        have he : b=1362 := by omega
                        subst b
                        change blockCheck caseLookup (64*1362) Case1578.rowBlock01362=true
                        exact block_01362
                      ·
                        have he : b=1363 := by omega
                        subst b
                        change blockCheck caseLookup (64*1363) Case1578.rowBlock01363=true
                        exact block_01363
                  ·
                    by_cases h1365 : b<1365
                    ·
                      have he : b=1364 := by omega
                      subst b
                      change blockCheck caseLookup (64*1364) Case1578.rowBlock01364=true
                      exact block_01364
                    ·
                      by_cases h1366 : b<1366
                      ·
                        have he : b=1365 := by omega
                        subst b
                        change blockCheck caseLookup (64*1365) Case1578.rowBlock01365=true
                        exact block_01365
                      ·
                        have he : b=1366 := by omega
                        subst b
                        change blockCheck caseLookup (64*1366) Case1578.rowBlock01366=true
                        exact block_01366
            ·
              by_cases h1378 : b<1378
              ·
                by_cases h1372 : b<1372
                ·
                  by_cases h1369 : b<1369
                  ·
                    by_cases h1368 : b<1368
                    ·
                      have he : b=1367 := by omega
                      subst b
                      change blockCheck caseLookup (64*1367) Case1578.rowBlock01367=true
                      exact block_01367
                    ·
                      have he : b=1368 := by omega
                      subst b
                      change blockCheck caseLookup (64*1368) Case1578.rowBlock01368=true
                      exact block_01368
                  ·
                    by_cases h1370 : b<1370
                    ·
                      have he : b=1369 := by omega
                      subst b
                      change blockCheck caseLookup (64*1369) Case1578.rowBlock01369=true
                      exact block_01369
                    ·
                      by_cases h1371 : b<1371
                      ·
                        have he : b=1370 := by omega
                        subst b
                        change blockCheck caseLookup (64*1370) Case1578.rowBlock01370=true
                        exact block_01370
                      ·
                        have he : b=1371 := by omega
                        subst b
                        change blockCheck caseLookup (64*1371) Case1578.rowBlock01371=true
                        exact block_01371
                ·
                  by_cases h1375 : b<1375
                  ·
                    by_cases h1373 : b<1373
                    ·
                      have he : b=1372 := by omega
                      subst b
                      change blockCheck caseLookup (64*1372) Case1578.rowBlock01372=true
                      exact block_01372
                    ·
                      by_cases h1374 : b<1374
                      ·
                        have he : b=1373 := by omega
                        subst b
                        change blockCheck caseLookup (64*1373) Case1578.rowBlock01373=true
                        exact block_01373
                      ·
                        have he : b=1374 := by omega
                        subst b
                        change blockCheck caseLookup (64*1374) Case1578.rowBlock01374=true
                        exact block_01374
                  ·
                    by_cases h1376 : b<1376
                    ·
                      have he : b=1375 := by omega
                      subst b
                      change blockCheck caseLookup (64*1375) Case1578.rowBlock01375=true
                      exact block_01375
                    ·
                      by_cases h1377 : b<1377
                      ·
                        have he : b=1376 := by omega
                        subst b
                        change blockCheck caseLookup (64*1376) Case1578.rowBlock01376=true
                        exact block_01376
                      ·
                        have he : b=1377 := by omega
                        subst b
                        change blockCheck caseLookup (64*1377) Case1578.rowBlock01377=true
                        exact block_01377
              ·
                by_cases h1383 : b<1383
                ·
                  by_cases h1380 : b<1380
                  ·
                    by_cases h1379 : b<1379
                    ·
                      have he : b=1378 := by omega
                      subst b
                      change blockCheck caseLookup (64*1378) Case1578.rowBlock01378=true
                      exact block_01378
                    ·
                      have he : b=1379 := by omega
                      subst b
                      change blockCheck caseLookup (64*1379) Case1578.rowBlock01379=true
                      exact block_01379
                  ·
                    by_cases h1381 : b<1381
                    ·
                      have he : b=1380 := by omega
                      subst b
                      change blockCheck caseLookup (64*1380) Case1578.rowBlock01380=true
                      exact block_01380
                    ·
                      by_cases h1382 : b<1382
                      ·
                        have he : b=1381 := by omega
                        subst b
                        change blockCheck caseLookup (64*1381) Case1578.rowBlock01381=true
                        exact block_01381
                      ·
                        have he : b=1382 := by omega
                        subst b
                        change blockCheck caseLookup (64*1382) Case1578.rowBlock01382=true
                        exact block_01382
                ·
                  by_cases h1386 : b<1386
                  ·
                    by_cases h1384 : b<1384
                    ·
                      have he : b=1383 := by omega
                      subst b
                      change blockCheck caseLookup (64*1383) Case1578.rowBlock01383=true
                      exact block_01383
                    ·
                      by_cases h1385 : b<1385
                      ·
                        have he : b=1384 := by omega
                        subst b
                        change blockCheck caseLookup (64*1384) Case1578.rowBlock01384=true
                        exact block_01384
                      ·
                        have he : b=1385 := by omega
                        subst b
                        change blockCheck caseLookup (64*1385) Case1578.rowBlock01385=true
                        exact block_01385
                  ·
                    by_cases h1387 : b<1387
                    ·
                      have he : b=1386 := by omega
                      subst b
                      change blockCheck caseLookup (64*1386) Case1578.rowBlock01386=true
                      exact block_01386
                    ·
                      by_cases h1388 : b<1388
                      ·
                        have he : b=1387 := by omega
                        subst b
                        change blockCheck caseLookup (64*1387) Case1578.rowBlock01387=true
                        exact block_01387
                      ·
                        have he : b=1388 := by omega
                        subst b
                        change blockCheck caseLookup (64*1388) Case1578.rowBlock01388=true
                        exact block_01388
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1578.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1578.nodeCount Case1578.getRow Case1578.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1578.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1578.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1578.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1578
namespace TanukiP62.OutputGraphBranchCover.SplitCase1579
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1579.nodeCount Case1579.getRow Case1579.getWeight
theorem root_bound : Case1579.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1579.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1579.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1579.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1579.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1579.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1579.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1579.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1579.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1579.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1579.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1579.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case1579.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case1579.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case1579.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case1579.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case1579.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case1579.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case1579.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case1579.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case1579.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case1579.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case1579.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case1579.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case1579.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case1579.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case1579.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case1579.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case1579.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case1579.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case1579.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case1579.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case1579.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case1579.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case1579.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case1579.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case1579.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem block_00031 : blockCheck caseLookup 1984 Case1579.rowBlock00031=true := by decide +kernel
#print axioms block_00031
theorem block_00032 : blockCheck caseLookup 2048 Case1579.rowBlock00032=true := by decide +kernel
#print axioms block_00032
theorem block_00033 : blockCheck caseLookup 2112 Case1579.rowBlock00033=true := by decide +kernel
#print axioms block_00033
theorem block_00034 : blockCheck caseLookup 2176 Case1579.rowBlock00034=true := by decide +kernel
#print axioms block_00034
theorem block_00035 : blockCheck caseLookup 2240 Case1579.rowBlock00035=true := by decide +kernel
#print axioms block_00035
theorem block_00036 : blockCheck caseLookup 2304 Case1579.rowBlock00036=true := by decide +kernel
#print axioms block_00036
theorem block_00037 : blockCheck caseLookup 2368 Case1579.rowBlock00037=true := by decide +kernel
#print axioms block_00037
theorem block_00038 : blockCheck caseLookup 2432 Case1579.rowBlock00038=true := by decide +kernel
#print axioms block_00038
theorem block_00039 : blockCheck caseLookup 2496 Case1579.rowBlock00039=true := by decide +kernel
#print axioms block_00039
theorem block_00040 : blockCheck caseLookup 2560 Case1579.rowBlock00040=true := by decide +kernel
#print axioms block_00040
theorem block_00041 : blockCheck caseLookup 2624 Case1579.rowBlock00041=true := by decide +kernel
#print axioms block_00041
theorem block_00042 : blockCheck caseLookup 2688 Case1579.rowBlock00042=true := by decide +kernel
#print axioms block_00042
theorem block_00043 : blockCheck caseLookup 2752 Case1579.rowBlock00043=true := by decide +kernel
#print axioms block_00043
theorem block_00044 : blockCheck caseLookup 2816 Case1579.rowBlock00044=true := by decide +kernel
#print axioms block_00044
theorem block_00045 : blockCheck caseLookup 2880 Case1579.rowBlock00045=true := by decide +kernel
#print axioms block_00045
theorem block_00046 : blockCheck caseLookup 2944 Case1579.rowBlock00046=true := by decide +kernel
#print axioms block_00046
theorem block_00047 : blockCheck caseLookup 3008 Case1579.rowBlock00047=true := by decide +kernel
#print axioms block_00047
theorem block_00048 : blockCheck caseLookup 3072 Case1579.rowBlock00048=true := by decide +kernel
#print axioms block_00048
theorem block_00049 : blockCheck caseLookup 3136 Case1579.rowBlock00049=true := by decide +kernel
#print axioms block_00049
theorem block_00050 : blockCheck caseLookup 3200 Case1579.rowBlock00050=true := by decide +kernel
#print axioms block_00050
theorem block_00051 : blockCheck caseLookup 3264 Case1579.rowBlock00051=true := by decide +kernel
#print axioms block_00051
theorem block_00052 : blockCheck caseLookup 3328 Case1579.rowBlock00052=true := by decide +kernel
#print axioms block_00052
theorem block_00053 : blockCheck caseLookup 3392 Case1579.rowBlock00053=true := by decide +kernel
#print axioms block_00053
theorem block_00054 : blockCheck caseLookup 3456 Case1579.rowBlock00054=true := by decide +kernel
#print axioms block_00054
theorem block_00055 : blockCheck caseLookup 3520 Case1579.rowBlock00055=true := by decide +kernel
#print axioms block_00055
theorem block_00056 : blockCheck caseLookup 3584 Case1579.rowBlock00056=true := by decide +kernel
#print axioms block_00056
theorem block_00057 : blockCheck caseLookup 3648 Case1579.rowBlock00057=true := by decide +kernel
#print axioms block_00057
theorem block_00058 : blockCheck caseLookup 3712 Case1579.rowBlock00058=true := by decide +kernel
#print axioms block_00058
theorem block_00059 : blockCheck caseLookup 3776 Case1579.rowBlock00059=true := by decide +kernel
#print axioms block_00059
theorem block_00060 : blockCheck caseLookup 3840 Case1579.rowBlock00060=true := by decide +kernel
#print axioms block_00060
theorem block_00061 : blockCheck caseLookup 3904 Case1579.rowBlock00061=true := by decide +kernel
#print axioms block_00061
theorem block_00062 : blockCheck caseLookup 3968 Case1579.rowBlock00062=true := by decide +kernel
#print axioms block_00062
theorem block_00063 : blockCheck caseLookup 4032 Case1579.rowBlock00063=true := by decide +kernel
#print axioms block_00063
theorem block_00064 : blockCheck caseLookup 4096 Case1579.rowBlock00064=true := by decide +kernel
#print axioms block_00064
theorem block_00065 : blockCheck caseLookup 4160 Case1579.rowBlock00065=true := by decide +kernel
#print axioms block_00065
theorem block_00066 : blockCheck caseLookup 4224 Case1579.rowBlock00066=true := by decide +kernel
#print axioms block_00066
theorem block_00067 : blockCheck caseLookup 4288 Case1579.rowBlock00067=true := by decide +kernel
#print axioms block_00067
theorem block_00068 : blockCheck caseLookup 4352 Case1579.rowBlock00068=true := by decide +kernel
#print axioms block_00068
theorem block_00069 : blockCheck caseLookup 4416 Case1579.rowBlock00069=true := by decide +kernel
#print axioms block_00069
theorem block_00070 : blockCheck caseLookup 4480 Case1579.rowBlock00070=true := by decide +kernel
#print axioms block_00070
theorem block_00071 : blockCheck caseLookup 4544 Case1579.rowBlock00071=true := by decide +kernel
#print axioms block_00071
theorem block_00072 : blockCheck caseLookup 4608 Case1579.rowBlock00072=true := by decide +kernel
#print axioms block_00072
theorem block_00073 : blockCheck caseLookup 4672 Case1579.rowBlock00073=true := by decide +kernel
#print axioms block_00073
theorem block_00074 : blockCheck caseLookup 4736 Case1579.rowBlock00074=true := by decide +kernel
#print axioms block_00074
theorem block_00075 : blockCheck caseLookup 4800 Case1579.rowBlock00075=true := by decide +kernel
#print axioms block_00075
theorem block_00076 : blockCheck caseLookup 4864 Case1579.rowBlock00076=true := by decide +kernel
#print axioms block_00076
theorem block_00077 : blockCheck caseLookup 4928 Case1579.rowBlock00077=true := by decide +kernel
#print axioms block_00077
theorem block_00078 : blockCheck caseLookup 4992 Case1579.rowBlock00078=true := by decide +kernel
#print axioms block_00078
theorem block_00079 : blockCheck caseLookup 5056 Case1579.rowBlock00079=true := by decide +kernel
#print axioms block_00079
theorem block_00080 : blockCheck caseLookup 5120 Case1579.rowBlock00080=true := by decide +kernel
#print axioms block_00080
theorem block_00081 : blockCheck caseLookup 5184 Case1579.rowBlock00081=true := by decide +kernel
#print axioms block_00081
theorem block_00082 : blockCheck caseLookup 5248 Case1579.rowBlock00082=true := by decide +kernel
#print axioms block_00082
theorem block_00083 : blockCheck caseLookup 5312 Case1579.rowBlock00083=true := by decide +kernel
#print axioms block_00083
theorem block_00084 : blockCheck caseLookup 5376 Case1579.rowBlock00084=true := by decide +kernel
#print axioms block_00084
theorem block_00085 : blockCheck caseLookup 5440 Case1579.rowBlock00085=true := by decide +kernel
#print axioms block_00085
theorem block_00086 : blockCheck caseLookup 5504 Case1579.rowBlock00086=true := by decide +kernel
#print axioms block_00086
theorem block_00087 : blockCheck caseLookup 5568 Case1579.rowBlock00087=true := by decide +kernel
#print axioms block_00087
theorem block_00088 : blockCheck caseLookup 5632 Case1579.rowBlock00088=true := by decide +kernel
#print axioms block_00088
theorem block_00089 : blockCheck caseLookup 5696 Case1579.rowBlock00089=true := by decide +kernel
#print axioms block_00089
theorem block_00090 : blockCheck caseLookup 5760 Case1579.rowBlock00090=true := by decide +kernel
#print axioms block_00090
theorem block_00091 : blockCheck caseLookup 5824 Case1579.rowBlock00091=true := by decide +kernel
#print axioms block_00091
theorem block_00092 : blockCheck caseLookup 5888 Case1579.rowBlock00092=true := by decide +kernel
#print axioms block_00092
theorem block_00093 : blockCheck caseLookup 5952 Case1579.rowBlock00093=true := by decide +kernel
#print axioms block_00093
theorem block_00094 : blockCheck caseLookup 6016 Case1579.rowBlock00094=true := by decide +kernel
#print axioms block_00094
theorem block_00095 : blockCheck caseLookup 6080 Case1579.rowBlock00095=true := by decide +kernel
#print axioms block_00095
theorem block_00096 : blockCheck caseLookup 6144 Case1579.rowBlock00096=true := by decide +kernel
#print axioms block_00096
theorem block_00097 : blockCheck caseLookup 6208 Case1579.rowBlock00097=true := by decide +kernel
#print axioms block_00097
theorem block_00098 : blockCheck caseLookup 6272 Case1579.rowBlock00098=true := by decide +kernel
#print axioms block_00098
theorem block_00099 : blockCheck caseLookup 6336 Case1579.rowBlock00099=true := by decide +kernel
#print axioms block_00099
theorem block_00100 : blockCheck caseLookup 6400 Case1579.rowBlock00100=true := by decide +kernel
#print axioms block_00100
theorem block_00101 : blockCheck caseLookup 6464 Case1579.rowBlock00101=true := by decide +kernel
#print axioms block_00101
theorem block_00102 : blockCheck caseLookup 6528 Case1579.rowBlock00102=true := by decide +kernel
#print axioms block_00102
theorem block_00103 : blockCheck caseLookup 6592 Case1579.rowBlock00103=true := by decide +kernel
#print axioms block_00103
theorem block_00104 : blockCheck caseLookup 6656 Case1579.rowBlock00104=true := by decide +kernel
#print axioms block_00104
theorem block_00105 : blockCheck caseLookup 6720 Case1579.rowBlock00105=true := by decide +kernel
#print axioms block_00105
theorem block_00106 : blockCheck caseLookup 6784 Case1579.rowBlock00106=true := by decide +kernel
#print axioms block_00106
theorem block_00107 : blockCheck caseLookup 6848 Case1579.rowBlock00107=true := by decide +kernel
#print axioms block_00107
theorem block_00108 : blockCheck caseLookup 6912 Case1579.rowBlock00108=true := by decide +kernel
#print axioms block_00108
theorem block_00109 : blockCheck caseLookup 6976 Case1579.rowBlock00109=true := by decide +kernel
#print axioms block_00109
theorem block_00110 : blockCheck caseLookup 7040 Case1579.rowBlock00110=true := by decide +kernel
#print axioms block_00110
theorem block_00111 : blockCheck caseLookup 7104 Case1579.rowBlock00111=true := by decide +kernel
#print axioms block_00111
theorem block_00112 : blockCheck caseLookup 7168 Case1579.rowBlock00112=true := by decide +kernel
#print axioms block_00112
theorem block_00113 : blockCheck caseLookup 7232 Case1579.rowBlock00113=true := by decide +kernel
#print axioms block_00113
theorem block_00114 : blockCheck caseLookup 7296 Case1579.rowBlock00114=true := by decide +kernel
#print axioms block_00114
theorem block_00115 : blockCheck caseLookup 7360 Case1579.rowBlock00115=true := by decide +kernel
#print axioms block_00115
theorem block_00116 : blockCheck caseLookup 7424 Case1579.rowBlock00116=true := by decide +kernel
#print axioms block_00116
theorem block_00117 : blockCheck caseLookup 7488 Case1579.rowBlock00117=true := by decide +kernel
#print axioms block_00117
theorem block_00118 : blockCheck caseLookup 7552 Case1579.rowBlock00118=true := by decide +kernel
#print axioms block_00118
theorem block_00119 : blockCheck caseLookup 7616 Case1579.rowBlock00119=true := by decide +kernel
#print axioms block_00119
theorem block_00120 : blockCheck caseLookup 7680 Case1579.rowBlock00120=true := by decide +kernel
#print axioms block_00120
theorem block_00121 : blockCheck caseLookup 7744 Case1579.rowBlock00121=true := by decide +kernel
#print axioms block_00121
theorem block_00122 : blockCheck caseLookup 7808 Case1579.rowBlock00122=true := by decide +kernel
#print axioms block_00122
theorem block_00123 : blockCheck caseLookup 7872 Case1579.rowBlock00123=true := by decide +kernel
#print axioms block_00123
theorem block_00124 : blockCheck caseLookup 7936 Case1579.rowBlock00124=true := by decide +kernel
#print axioms block_00124
theorem block_00125 : blockCheck caseLookup 8000 Case1579.rowBlock00125=true := by decide +kernel
#print axioms block_00125
theorem block_00126 : blockCheck caseLookup 8064 Case1579.rowBlock00126=true := by decide +kernel
#print axioms block_00126
theorem block_00127 : blockCheck caseLookup 8128 Case1579.rowBlock00127=true := by decide +kernel
#print axioms block_00127
theorem block_00128 : blockCheck caseLookup 8192 Case1579.rowBlock00128=true := by decide +kernel
#print axioms block_00128
theorem block_00129 : blockCheck caseLookup 8256 Case1579.rowBlock00129=true := by decide +kernel
#print axioms block_00129
theorem block_00130 : blockCheck caseLookup 8320 Case1579.rowBlock00130=true := by decide +kernel
#print axioms block_00130
theorem block_00131 : blockCheck caseLookup 8384 Case1579.rowBlock00131=true := by decide +kernel
#print axioms block_00131
theorem block_00132 : blockCheck caseLookup 8448 Case1579.rowBlock00132=true := by decide +kernel
#print axioms block_00132
theorem block_00133 : blockCheck caseLookup 8512 Case1579.rowBlock00133=true := by decide +kernel
#print axioms block_00133
theorem block_00134 : blockCheck caseLookup 8576 Case1579.rowBlock00134=true := by decide +kernel
#print axioms block_00134
theorem block_00135 : blockCheck caseLookup 8640 Case1579.rowBlock00135=true := by decide +kernel
#print axioms block_00135
theorem block_00136 : blockCheck caseLookup 8704 Case1579.rowBlock00136=true := by decide +kernel
#print axioms block_00136
theorem block_00137 : blockCheck caseLookup 8768 Case1579.rowBlock00137=true := by decide +kernel
#print axioms block_00137
theorem block_00138 : blockCheck caseLookup 8832 Case1579.rowBlock00138=true := by decide +kernel
#print axioms block_00138
theorem block_00139 : blockCheck caseLookup 8896 Case1579.rowBlock00139=true := by decide +kernel
#print axioms block_00139
theorem block_00140 : blockCheck caseLookup 8960 Case1579.rowBlock00140=true := by decide +kernel
#print axioms block_00140
theorem block_00141 : blockCheck caseLookup 9024 Case1579.rowBlock00141=true := by decide +kernel
#print axioms block_00141
theorem block_00142 : blockCheck caseLookup 9088 Case1579.rowBlock00142=true := by decide +kernel
#print axioms block_00142
theorem block_00143 : blockCheck caseLookup 9152 Case1579.rowBlock00143=true := by decide +kernel
#print axioms block_00143
theorem block_00144 : blockCheck caseLookup 9216 Case1579.rowBlock00144=true := by decide +kernel
#print axioms block_00144
theorem block_00145 : blockCheck caseLookup 9280 Case1579.rowBlock00145=true := by decide +kernel
#print axioms block_00145
theorem block_00146 : blockCheck caseLookup 9344 Case1579.rowBlock00146=true := by decide +kernel
#print axioms block_00146
theorem block_00147 : blockCheck caseLookup 9408 Case1579.rowBlock00147=true := by decide +kernel
#print axioms block_00147
theorem block_00148 : blockCheck caseLookup 9472 Case1579.rowBlock00148=true := by decide +kernel
#print axioms block_00148
theorem block_00149 : blockCheck caseLookup 9536 Case1579.rowBlock00149=true := by decide +kernel
#print axioms block_00149
theorem block_00150 : blockCheck caseLookup 9600 Case1579.rowBlock00150=true := by decide +kernel
#print axioms block_00150
theorem block_00151 : blockCheck caseLookup 9664 Case1579.rowBlock00151=true := by decide +kernel
#print axioms block_00151
theorem block_00152 : blockCheck caseLookup 9728 Case1579.rowBlock00152=true := by decide +kernel
#print axioms block_00152
theorem block_00153 : blockCheck caseLookup 9792 Case1579.rowBlock00153=true := by decide +kernel
#print axioms block_00153
theorem block_00154 : blockCheck caseLookup 9856 Case1579.rowBlock00154=true := by decide +kernel
#print axioms block_00154
theorem block_00155 : blockCheck caseLookup 9920 Case1579.rowBlock00155=true := by decide +kernel
#print axioms block_00155
theorem block_00156 : blockCheck caseLookup 9984 Case1579.rowBlock00156=true := by decide +kernel
#print axioms block_00156
theorem block_00157 : blockCheck caseLookup 10048 Case1579.rowBlock00157=true := by decide +kernel
#print axioms block_00157
theorem block_00158 : blockCheck caseLookup 10112 Case1579.rowBlock00158=true := by decide +kernel
#print axioms block_00158
theorem block_00159 : blockCheck caseLookup 10176 Case1579.rowBlock00159=true := by decide +kernel
#print axioms block_00159
theorem block_00160 : blockCheck caseLookup 10240 Case1579.rowBlock00160=true := by decide +kernel
#print axioms block_00160
theorem block_00161 : blockCheck caseLookup 10304 Case1579.rowBlock00161=true := by decide +kernel
#print axioms block_00161
theorem block_00162 : blockCheck caseLookup 10368 Case1579.rowBlock00162=true := by decide +kernel
#print axioms block_00162
theorem block_00163 : blockCheck caseLookup 10432 Case1579.rowBlock00163=true := by decide +kernel
#print axioms block_00163
theorem block_00164 : blockCheck caseLookup 10496 Case1579.rowBlock00164=true := by decide +kernel
#print axioms block_00164
theorem block_00165 : blockCheck caseLookup 10560 Case1579.rowBlock00165=true := by decide +kernel
#print axioms block_00165
theorem block_00166 : blockCheck caseLookup 10624 Case1579.rowBlock00166=true := by decide +kernel
#print axioms block_00166
theorem block_00167 : blockCheck caseLookup 10688 Case1579.rowBlock00167=true := by decide +kernel
#print axioms block_00167
theorem block_00168 : blockCheck caseLookup 10752 Case1579.rowBlock00168=true := by decide +kernel
#print axioms block_00168
theorem block_00169 : blockCheck caseLookup 10816 Case1579.rowBlock00169=true := by decide +kernel
#print axioms block_00169
theorem block_00170 : blockCheck caseLookup 10880 Case1579.rowBlock00170=true := by decide +kernel
#print axioms block_00170
theorem block_00171 : blockCheck caseLookup 10944 Case1579.rowBlock00171=true := by decide +kernel
#print axioms block_00171
theorem block_00172 : blockCheck caseLookup 11008 Case1579.rowBlock00172=true := by decide +kernel
#print axioms block_00172
theorem block_00173 : blockCheck caseLookup 11072 Case1579.rowBlock00173=true := by decide +kernel
#print axioms block_00173
theorem block_00174 : blockCheck caseLookup 11136 Case1579.rowBlock00174=true := by decide +kernel
#print axioms block_00174
theorem block_00175 : blockCheck caseLookup 11200 Case1579.rowBlock00175=true := by decide +kernel
#print axioms block_00175
theorem block_00176 : blockCheck caseLookup 11264 Case1579.rowBlock00176=true := by decide +kernel
#print axioms block_00176
theorem block_00177 : blockCheck caseLookup 11328 Case1579.rowBlock00177=true := by decide +kernel
#print axioms block_00177
theorem block_00178 : blockCheck caseLookup 11392 Case1579.rowBlock00178=true := by decide +kernel
#print axioms block_00178
theorem block_00179 : blockCheck caseLookup 11456 Case1579.rowBlock00179=true := by decide +kernel
#print axioms block_00179
theorem block_00180 : blockCheck caseLookup 11520 Case1579.rowBlock00180=true := by decide +kernel
#print axioms block_00180
theorem block_00181 : blockCheck caseLookup 11584 Case1579.rowBlock00181=true := by decide +kernel
#print axioms block_00181
theorem block_00182 : blockCheck caseLookup 11648 Case1579.rowBlock00182=true := by decide +kernel
#print axioms block_00182
theorem block_00183 : blockCheck caseLookup 11712 Case1579.rowBlock00183=true := by decide +kernel
#print axioms block_00183
theorem block_00184 : blockCheck caseLookup 11776 Case1579.rowBlock00184=true := by decide +kernel
#print axioms block_00184
theorem block_00185 : blockCheck caseLookup 11840 Case1579.rowBlock00185=true := by decide +kernel
#print axioms block_00185
theorem block_00186 : blockCheck caseLookup 11904 Case1579.rowBlock00186=true := by decide +kernel
#print axioms block_00186
theorem block_00187 : blockCheck caseLookup 11968 Case1579.rowBlock00187=true := by decide +kernel
#print axioms block_00187
theorem block_00188 : blockCheck caseLookup 12032 Case1579.rowBlock00188=true := by decide +kernel
#print axioms block_00188
theorem block_00189 : blockCheck caseLookup 12096 Case1579.rowBlock00189=true := by decide +kernel
#print axioms block_00189
theorem block_00190 : blockCheck caseLookup 12160 Case1579.rowBlock00190=true := by decide +kernel
#print axioms block_00190
theorem block_00191 : blockCheck caseLookup 12224 Case1579.rowBlock00191=true := by decide +kernel
#print axioms block_00191
theorem block_00192 : blockCheck caseLookup 12288 Case1579.rowBlock00192=true := by decide +kernel
#print axioms block_00192
theorem block_00193 : blockCheck caseLookup 12352 Case1579.rowBlock00193=true := by decide +kernel
#print axioms block_00193
theorem block_00194 : blockCheck caseLookup 12416 Case1579.rowBlock00194=true := by decide +kernel
#print axioms block_00194
theorem block_00195 : blockCheck caseLookup 12480 Case1579.rowBlock00195=true := by decide +kernel
#print axioms block_00195
theorem block_00196 : blockCheck caseLookup 12544 Case1579.rowBlock00196=true := by decide +kernel
#print axioms block_00196
theorem block_00197 : blockCheck caseLookup 12608 Case1579.rowBlock00197=true := by decide +kernel
#print axioms block_00197
theorem block_00198 : blockCheck caseLookup 12672 Case1579.rowBlock00198=true := by decide +kernel
#print axioms block_00198
theorem block_00199 : blockCheck caseLookup 12736 Case1579.rowBlock00199=true := by decide +kernel
#print axioms block_00199
theorem block_00200 : blockCheck caseLookup 12800 Case1579.rowBlock00200=true := by decide +kernel
#print axioms block_00200
theorem block_00201 : blockCheck caseLookup 12864 Case1579.rowBlock00201=true := by decide +kernel
#print axioms block_00201
theorem block_00202 : blockCheck caseLookup 12928 Case1579.rowBlock00202=true := by decide +kernel
#print axioms block_00202
theorem block_00203 : blockCheck caseLookup 12992 Case1579.rowBlock00203=true := by decide +kernel
#print axioms block_00203
theorem block_00204 : blockCheck caseLookup 13056 Case1579.rowBlock00204=true := by decide +kernel
#print axioms block_00204
theorem block_00205 : blockCheck caseLookup 13120 Case1579.rowBlock00205=true := by decide +kernel
#print axioms block_00205
theorem block_00206 : blockCheck caseLookup 13184 Case1579.rowBlock00206=true := by decide +kernel
#print axioms block_00206
theorem block_00207 : blockCheck caseLookup 13248 Case1579.rowBlock00207=true := by decide +kernel
#print axioms block_00207
theorem block_00208 : blockCheck caseLookup 13312 Case1579.rowBlock00208=true := by decide +kernel
#print axioms block_00208
theorem block_00209 : blockCheck caseLookup 13376 Case1579.rowBlock00209=true := by decide +kernel
#print axioms block_00209
theorem block_00210 : blockCheck caseLookup 13440 Case1579.rowBlock00210=true := by decide +kernel
#print axioms block_00210
theorem block_00211 : blockCheck caseLookup 13504 Case1579.rowBlock00211=true := by decide +kernel
#print axioms block_00211
theorem block_00212 : blockCheck caseLookup 13568 Case1579.rowBlock00212=true := by decide +kernel
#print axioms block_00212
theorem block_00213 : blockCheck caseLookup 13632 Case1579.rowBlock00213=true := by decide +kernel
#print axioms block_00213
theorem block_00214 : blockCheck caseLookup 13696 Case1579.rowBlock00214=true := by decide +kernel
#print axioms block_00214
theorem block_00215 : blockCheck caseLookup 13760 Case1579.rowBlock00215=true := by decide +kernel
#print axioms block_00215
theorem block_00216 : blockCheck caseLookup 13824 Case1579.rowBlock00216=true := by decide +kernel
#print axioms block_00216
theorem block_00217 : blockCheck caseLookup 13888 Case1579.rowBlock00217=true := by decide +kernel
#print axioms block_00217
theorem block_00218 : blockCheck caseLookup 13952 Case1579.rowBlock00218=true := by decide +kernel
#print axioms block_00218
theorem block_00219 : blockCheck caseLookup 14016 Case1579.rowBlock00219=true := by decide +kernel
#print axioms block_00219
theorem block_00220 : blockCheck caseLookup 14080 Case1579.rowBlock00220=true := by decide +kernel
#print axioms block_00220
theorem block_00221 : blockCheck caseLookup 14144 Case1579.rowBlock00221=true := by decide +kernel
#print axioms block_00221
theorem block_00222 : blockCheck caseLookup 14208 Case1579.rowBlock00222=true := by decide +kernel
#print axioms block_00222
theorem block_00223 : blockCheck caseLookup 14272 Case1579.rowBlock00223=true := by decide +kernel
#print axioms block_00223
theorem block_00224 : blockCheck caseLookup 14336 Case1579.rowBlock00224=true := by decide +kernel
#print axioms block_00224
theorem block_00225 : blockCheck caseLookup 14400 Case1579.rowBlock00225=true := by decide +kernel
#print axioms block_00225
theorem block_00226 : blockCheck caseLookup 14464 Case1579.rowBlock00226=true := by decide +kernel
#print axioms block_00226
theorem block_00227 : blockCheck caseLookup 14528 Case1579.rowBlock00227=true := by decide +kernel
#print axioms block_00227
theorem block_00228 : blockCheck caseLookup 14592 Case1579.rowBlock00228=true := by decide +kernel
#print axioms block_00228
theorem block_00229 : blockCheck caseLookup 14656 Case1579.rowBlock00229=true := by decide +kernel
#print axioms block_00229
theorem block_00230 : blockCheck caseLookup 14720 Case1579.rowBlock00230=true := by decide +kernel
#print axioms block_00230
theorem block_00231 : blockCheck caseLookup 14784 Case1579.rowBlock00231=true := by decide +kernel
#print axioms block_00231
theorem block_00232 : blockCheck caseLookup 14848 Case1579.rowBlock00232=true := by decide +kernel
#print axioms block_00232
theorem block_00233 : blockCheck caseLookup 14912 Case1579.rowBlock00233=true := by decide +kernel
#print axioms block_00233
theorem block_00234 : blockCheck caseLookup 14976 Case1579.rowBlock00234=true := by decide +kernel
#print axioms block_00234
theorem block_00235 : blockCheck caseLookup 15040 Case1579.rowBlock00235=true := by decide +kernel
#print axioms block_00235
theorem block_00236 : blockCheck caseLookup 15104 Case1579.rowBlock00236=true := by decide +kernel
#print axioms block_00236
theorem block_00237 : blockCheck caseLookup 15168 Case1579.rowBlock00237=true := by decide +kernel
#print axioms block_00237
theorem block_00238 : blockCheck caseLookup 15232 Case1579.rowBlock00238=true := by decide +kernel
#print axioms block_00238
theorem block_00239 : blockCheck caseLookup 15296 Case1579.rowBlock00239=true := by decide +kernel
#print axioms block_00239
theorem block_00240 : blockCheck caseLookup 15360 Case1579.rowBlock00240=true := by decide +kernel
#print axioms block_00240
theorem block_00241 : blockCheck caseLookup 15424 Case1579.rowBlock00241=true := by decide +kernel
#print axioms block_00241
theorem block_00242 : blockCheck caseLookup 15488 Case1579.rowBlock00242=true := by decide +kernel
#print axioms block_00242
theorem block_00243 : blockCheck caseLookup 15552 Case1579.rowBlock00243=true := by decide +kernel
#print axioms block_00243
theorem block_00244 : blockCheck caseLookup 15616 Case1579.rowBlock00244=true := by decide +kernel
#print axioms block_00244
theorem block_00245 : blockCheck caseLookup 15680 Case1579.rowBlock00245=true := by decide +kernel
#print axioms block_00245
theorem block_00246 : blockCheck caseLookup 15744 Case1579.rowBlock00246=true := by decide +kernel
#print axioms block_00246
theorem block_00247 : blockCheck caseLookup 15808 Case1579.rowBlock00247=true := by decide +kernel
#print axioms block_00247
theorem block_00248 : blockCheck caseLookup 15872 Case1579.rowBlock00248=true := by decide +kernel
#print axioms block_00248
theorem block_00249 : blockCheck caseLookup 15936 Case1579.rowBlock00249=true := by decide +kernel
#print axioms block_00249
theorem block_00250 : blockCheck caseLookup 16000 Case1579.rowBlock00250=true := by decide +kernel
#print axioms block_00250
theorem block_00251 : blockCheck caseLookup 16064 Case1579.rowBlock00251=true := by decide +kernel
#print axioms block_00251
theorem block_00252 : blockCheck caseLookup 16128 Case1579.rowBlock00252=true := by decide +kernel
#print axioms block_00252
theorem block_00253 : blockCheck caseLookup 16192 Case1579.rowBlock00253=true := by decide +kernel
#print axioms block_00253
theorem block_00254 : blockCheck caseLookup 16256 Case1579.rowBlock00254=true := by decide +kernel
#print axioms block_00254
theorem block_00255 : blockCheck caseLookup 16320 Case1579.rowBlock00255=true := by decide +kernel
#print axioms block_00255
theorem block_00256 : blockCheck caseLookup 16384 Case1579.rowBlock00256=true := by decide +kernel
#print axioms block_00256
theorem block_00257 : blockCheck caseLookup 16448 Case1579.rowBlock00257=true := by decide +kernel
#print axioms block_00257
theorem block_00258 : blockCheck caseLookup 16512 Case1579.rowBlock00258=true := by decide +kernel
#print axioms block_00258
theorem block_00259 : blockCheck caseLookup 16576 Case1579.rowBlock00259=true := by decide +kernel
#print axioms block_00259
theorem block_00260 : blockCheck caseLookup 16640 Case1579.rowBlock00260=true := by decide +kernel
#print axioms block_00260
theorem block_00261 : blockCheck caseLookup 16704 Case1579.rowBlock00261=true := by decide +kernel
#print axioms block_00261
theorem block_00262 : blockCheck caseLookup 16768 Case1579.rowBlock00262=true := by decide +kernel
#print axioms block_00262
theorem block_00263 : blockCheck caseLookup 16832 Case1579.rowBlock00263=true := by decide +kernel
#print axioms block_00263
theorem block_00264 : blockCheck caseLookup 16896 Case1579.rowBlock00264=true := by decide +kernel
#print axioms block_00264
theorem block_00265 : blockCheck caseLookup 16960 Case1579.rowBlock00265=true := by decide +kernel
#print axioms block_00265
theorem block_00266 : blockCheck caseLookup 17024 Case1579.rowBlock00266=true := by decide +kernel
#print axioms block_00266
theorem block_00267 : blockCheck caseLookup 17088 Case1579.rowBlock00267=true := by decide +kernel
#print axioms block_00267
theorem block_00268 : blockCheck caseLookup 17152 Case1579.rowBlock00268=true := by decide +kernel
#print axioms block_00268
theorem block_00269 : blockCheck caseLookup 17216 Case1579.rowBlock00269=true := by decide +kernel
#print axioms block_00269
theorem block_00270 : blockCheck caseLookup 17280 Case1579.rowBlock00270=true := by decide +kernel
#print axioms block_00270
theorem block_00271 : blockCheck caseLookup 17344 Case1579.rowBlock00271=true := by decide +kernel
#print axioms block_00271
theorem block_00272 : blockCheck caseLookup 17408 Case1579.rowBlock00272=true := by decide +kernel
#print axioms block_00272
theorem block_00273 : blockCheck caseLookup 17472 Case1579.rowBlock00273=true := by decide +kernel
#print axioms block_00273
theorem block_00274 : blockCheck caseLookup 17536 Case1579.rowBlock00274=true := by decide +kernel
#print axioms block_00274
theorem block_00275 : blockCheck caseLookup 17600 Case1579.rowBlock00275=true := by decide +kernel
#print axioms block_00275
theorem block_00276 : blockCheck caseLookup 17664 Case1579.rowBlock00276=true := by decide +kernel
#print axioms block_00276
theorem block_00277 : blockCheck caseLookup 17728 Case1579.rowBlock00277=true := by decide +kernel
#print axioms block_00277
theorem block_00278 : blockCheck caseLookup 17792 Case1579.rowBlock00278=true := by decide +kernel
#print axioms block_00278
theorem block_00279 : blockCheck caseLookup 17856 Case1579.rowBlock00279=true := by decide +kernel
#print axioms block_00279
theorem block_00280 : blockCheck caseLookup 17920 Case1579.rowBlock00280=true := by decide +kernel
#print axioms block_00280
theorem block_00281 : blockCheck caseLookup 17984 Case1579.rowBlock00281=true := by decide +kernel
#print axioms block_00281
theorem block_00282 : blockCheck caseLookup 18048 Case1579.rowBlock00282=true := by decide +kernel
#print axioms block_00282
theorem block_00283 : blockCheck caseLookup 18112 Case1579.rowBlock00283=true := by decide +kernel
#print axioms block_00283
theorem block_00284 : blockCheck caseLookup 18176 Case1579.rowBlock00284=true := by decide +kernel
#print axioms block_00284
theorem block_00285 : blockCheck caseLookup 18240 Case1579.rowBlock00285=true := by decide +kernel
#print axioms block_00285
theorem block_00286 : blockCheck caseLookup 18304 Case1579.rowBlock00286=true := by decide +kernel
#print axioms block_00286
theorem block_00287 : blockCheck caseLookup 18368 Case1579.rowBlock00287=true := by decide +kernel
#print axioms block_00287
theorem block_00288 : blockCheck caseLookup 18432 Case1579.rowBlock00288=true := by decide +kernel
#print axioms block_00288
theorem block_00289 : blockCheck caseLookup 18496 Case1579.rowBlock00289=true := by decide +kernel
#print axioms block_00289
theorem block_00290 : blockCheck caseLookup 18560 Case1579.rowBlock00290=true := by decide +kernel
#print axioms block_00290
theorem block_00291 : blockCheck caseLookup 18624 Case1579.rowBlock00291=true := by decide +kernel
#print axioms block_00291
theorem block_00292 : blockCheck caseLookup 18688 Case1579.rowBlock00292=true := by decide +kernel
#print axioms block_00292
theorem block_00293 : blockCheck caseLookup 18752 Case1579.rowBlock00293=true := by decide +kernel
#print axioms block_00293
theorem block_00294 : blockCheck caseLookup 18816 Case1579.rowBlock00294=true := by decide +kernel
#print axioms block_00294
theorem block_00295 : blockCheck caseLookup 18880 Case1579.rowBlock00295=true := by decide +kernel
#print axioms block_00295
theorem block_00296 : blockCheck caseLookup 18944 Case1579.rowBlock00296=true := by decide +kernel
#print axioms block_00296
theorem block_00297 : blockCheck caseLookup 19008 Case1579.rowBlock00297=true := by decide +kernel
#print axioms block_00297
theorem block_00298 : blockCheck caseLookup 19072 Case1579.rowBlock00298=true := by decide +kernel
#print axioms block_00298
theorem block_00299 : blockCheck caseLookup 19136 Case1579.rowBlock00299=true := by decide +kernel
#print axioms block_00299
theorem block_00300 : blockCheck caseLookup 19200 Case1579.rowBlock00300=true := by decide +kernel
#print axioms block_00300
theorem block_00301 : blockCheck caseLookup 19264 Case1579.rowBlock00301=true := by decide +kernel
#print axioms block_00301
theorem block_00302 : blockCheck caseLookup 19328 Case1579.rowBlock00302=true := by decide +kernel
#print axioms block_00302
theorem block_00303 : blockCheck caseLookup 19392 Case1579.rowBlock00303=true := by decide +kernel
#print axioms block_00303
theorem block_00304 : blockCheck caseLookup 19456 Case1579.rowBlock00304=true := by decide +kernel
#print axioms block_00304
theorem block_00305 : blockCheck caseLookup 19520 Case1579.rowBlock00305=true := by decide +kernel
#print axioms block_00305
theorem block_00306 : blockCheck caseLookup 19584 Case1579.rowBlock00306=true := by decide +kernel
#print axioms block_00306
theorem block_00307 : blockCheck caseLookup 19648 Case1579.rowBlock00307=true := by decide +kernel
#print axioms block_00307
theorem block_00308 : blockCheck caseLookup 19712 Case1579.rowBlock00308=true := by decide +kernel
#print axioms block_00308
theorem block_00309 : blockCheck caseLookup 19776 Case1579.rowBlock00309=true := by decide +kernel
#print axioms block_00309
theorem block_00310 : blockCheck caseLookup 19840 Case1579.rowBlock00310=true := by decide +kernel
#print axioms block_00310
theorem block_00311 : blockCheck caseLookup 19904 Case1579.rowBlock00311=true := by decide +kernel
#print axioms block_00311
theorem block_00312 : blockCheck caseLookup 19968 Case1579.rowBlock00312=true := by decide +kernel
#print axioms block_00312
theorem block_00313 : blockCheck caseLookup 20032 Case1579.rowBlock00313=true := by decide +kernel
#print axioms block_00313
theorem block_00314 : blockCheck caseLookup 20096 Case1579.rowBlock00314=true := by decide +kernel
#print axioms block_00314
theorem block_00315 : blockCheck caseLookup 20160 Case1579.rowBlock00315=true := by decide +kernel
#print axioms block_00315
theorem block_00316 : blockCheck caseLookup 20224 Case1579.rowBlock00316=true := by decide +kernel
#print axioms block_00316
theorem block_00317 : blockCheck caseLookup 20288 Case1579.rowBlock00317=true := by decide +kernel
#print axioms block_00317
theorem block_00318 : blockCheck caseLookup 20352 Case1579.rowBlock00318=true := by decide +kernel
#print axioms block_00318
theorem block_00319 : blockCheck caseLookup 20416 Case1579.rowBlock00319=true := by decide +kernel
#print axioms block_00319
theorem block_00320 : blockCheck caseLookup 20480 Case1579.rowBlock00320=true := by decide +kernel
#print axioms block_00320
theorem block_00321 : blockCheck caseLookup 20544 Case1579.rowBlock00321=true := by decide +kernel
#print axioms block_00321
theorem block_00322 : blockCheck caseLookup 20608 Case1579.rowBlock00322=true := by decide +kernel
#print axioms block_00322
theorem block_00323 : blockCheck caseLookup 20672 Case1579.rowBlock00323=true := by decide +kernel
#print axioms block_00323
theorem block_00324 : blockCheck caseLookup 20736 Case1579.rowBlock00324=true := by decide +kernel
#print axioms block_00324
theorem block_00325 : blockCheck caseLookup 20800 Case1579.rowBlock00325=true := by decide +kernel
#print axioms block_00325
theorem block_00326 : blockCheck caseLookup 20864 Case1579.rowBlock00326=true := by decide +kernel
#print axioms block_00326
theorem block_00327 : blockCheck caseLookup 20928 Case1579.rowBlock00327=true := by decide +kernel
#print axioms block_00327
theorem block_00328 : blockCheck caseLookup 20992 Case1579.rowBlock00328=true := by decide +kernel
#print axioms block_00328
theorem block_00329 : blockCheck caseLookup 21056 Case1579.rowBlock00329=true := by decide +kernel
#print axioms block_00329
theorem block_00330 : blockCheck caseLookup 21120 Case1579.rowBlock00330=true := by decide +kernel
#print axioms block_00330
theorem block_00331 : blockCheck caseLookup 21184 Case1579.rowBlock00331=true := by decide +kernel
#print axioms block_00331
theorem block_00332 : blockCheck caseLookup 21248 Case1579.rowBlock00332=true := by decide +kernel
#print axioms block_00332
theorem block_00333 : blockCheck caseLookup 21312 Case1579.rowBlock00333=true := by decide +kernel
#print axioms block_00333
theorem block_00334 : blockCheck caseLookup 21376 Case1579.rowBlock00334=true := by decide +kernel
#print axioms block_00334
theorem block_00335 : blockCheck caseLookup 21440 Case1579.rowBlock00335=true := by decide +kernel
#print axioms block_00335
theorem block_00336 : blockCheck caseLookup 21504 Case1579.rowBlock00336=true := by decide +kernel
#print axioms block_00336
theorem block_00337 : blockCheck caseLookup 21568 Case1579.rowBlock00337=true := by decide +kernel
#print axioms block_00337
theorem block_00338 : blockCheck caseLookup 21632 Case1579.rowBlock00338=true := by decide +kernel
#print axioms block_00338
theorem block_00339 : blockCheck caseLookup 21696 Case1579.rowBlock00339=true := by decide +kernel
#print axioms block_00339
theorem block_00340 : blockCheck caseLookup 21760 Case1579.rowBlock00340=true := by decide +kernel
#print axioms block_00340
theorem block_00341 : blockCheck caseLookup 21824 Case1579.rowBlock00341=true := by decide +kernel
#print axioms block_00341
theorem block_00342 : blockCheck caseLookup 21888 Case1579.rowBlock00342=true := by decide +kernel
#print axioms block_00342
theorem block_00343 : blockCheck caseLookup 21952 Case1579.rowBlock00343=true := by decide +kernel
#print axioms block_00343
theorem block_00344 : blockCheck caseLookup 22016 Case1579.rowBlock00344=true := by decide +kernel
#print axioms block_00344
theorem block_00345 : blockCheck caseLookup 22080 Case1579.rowBlock00345=true := by decide +kernel
#print axioms block_00345
theorem block_00346 : blockCheck caseLookup 22144 Case1579.rowBlock00346=true := by decide +kernel
#print axioms block_00346
theorem block_00347 : blockCheck caseLookup 22208 Case1579.rowBlock00347=true := by decide +kernel
#print axioms block_00347
theorem block_00348 : blockCheck caseLookup 22272 Case1579.rowBlock00348=true := by decide +kernel
#print axioms block_00348
theorem block_00349 : blockCheck caseLookup 22336 Case1579.rowBlock00349=true := by decide +kernel
#print axioms block_00349
theorem block_00350 : blockCheck caseLookup 22400 Case1579.rowBlock00350=true := by decide +kernel
#print axioms block_00350
theorem block_00351 : blockCheck caseLookup 22464 Case1579.rowBlock00351=true := by decide +kernel
#print axioms block_00351
theorem block_00352 : blockCheck caseLookup 22528 Case1579.rowBlock00352=true := by decide +kernel
#print axioms block_00352
theorem block_00353 : blockCheck caseLookup 22592 Case1579.rowBlock00353=true := by decide +kernel
#print axioms block_00353
theorem block_00354 : blockCheck caseLookup 22656 Case1579.rowBlock00354=true := by decide +kernel
#print axioms block_00354
theorem block_00355 : blockCheck caseLookup 22720 Case1579.rowBlock00355=true := by decide +kernel
#print axioms block_00355
theorem block_00356 : blockCheck caseLookup 22784 Case1579.rowBlock00356=true := by decide +kernel
#print axioms block_00356
theorem block_00357 : blockCheck caseLookup 22848 Case1579.rowBlock00357=true := by decide +kernel
#print axioms block_00357
theorem block_00358 : blockCheck caseLookup 22912 Case1579.rowBlock00358=true := by decide +kernel
#print axioms block_00358
theorem block_00359 : blockCheck caseLookup 22976 Case1579.rowBlock00359=true := by decide +kernel
#print axioms block_00359
theorem block_00360 : blockCheck caseLookup 23040 Case1579.rowBlock00360=true := by decide +kernel
#print axioms block_00360
theorem block_00361 : blockCheck caseLookup 23104 Case1579.rowBlock00361=true := by decide +kernel
#print axioms block_00361
theorem block_00362 : blockCheck caseLookup 23168 Case1579.rowBlock00362=true := by decide +kernel
#print axioms block_00362
theorem block_00363 : blockCheck caseLookup 23232 Case1579.rowBlock00363=true := by decide +kernel
#print axioms block_00363
theorem block_00364 : blockCheck caseLookup 23296 Case1579.rowBlock00364=true := by decide +kernel
#print axioms block_00364
theorem block_00365 : blockCheck caseLookup 23360 Case1579.rowBlock00365=true := by decide +kernel
#print axioms block_00365
theorem block_00366 : blockCheck caseLookup 23424 Case1579.rowBlock00366=true := by decide +kernel
#print axioms block_00366
theorem block_00367 : blockCheck caseLookup 23488 Case1579.rowBlock00367=true := by decide +kernel
#print axioms block_00367
theorem block_00368 : blockCheck caseLookup 23552 Case1579.rowBlock00368=true := by decide +kernel
#print axioms block_00368
theorem block_00369 : blockCheck caseLookup 23616 Case1579.rowBlock00369=true := by decide +kernel
#print axioms block_00369
theorem block_00370 : blockCheck caseLookup 23680 Case1579.rowBlock00370=true := by decide +kernel
#print axioms block_00370
theorem block_00371 : blockCheck caseLookup 23744 Case1579.rowBlock00371=true := by decide +kernel
#print axioms block_00371
theorem block_00372 : blockCheck caseLookup 23808 Case1579.rowBlock00372=true := by decide +kernel
#print axioms block_00372
theorem block_00373 : blockCheck caseLookup 23872 Case1579.rowBlock00373=true := by decide +kernel
#print axioms block_00373
theorem block_00374 : blockCheck caseLookup 23936 Case1579.rowBlock00374=true := by decide +kernel
#print axioms block_00374
theorem block_00375 : blockCheck caseLookup 24000 Case1579.rowBlock00375=true := by decide +kernel
#print axioms block_00375
theorem block_00376 : blockCheck caseLookup 24064 Case1579.rowBlock00376=true := by decide +kernel
#print axioms block_00376
theorem block_00377 : blockCheck caseLookup 24128 Case1579.rowBlock00377=true := by decide +kernel
#print axioms block_00377
theorem block_00378 : blockCheck caseLookup 24192 Case1579.rowBlock00378=true := by decide +kernel
#print axioms block_00378
theorem block_00379 : blockCheck caseLookup 24256 Case1579.rowBlock00379=true := by decide +kernel
#print axioms block_00379
theorem block_00380 : blockCheck caseLookup 24320 Case1579.rowBlock00380=true := by decide +kernel
#print axioms block_00380
theorem block_00381 : blockCheck caseLookup 24384 Case1579.rowBlock00381=true := by decide +kernel
#print axioms block_00381
theorem block_00382 : blockCheck caseLookup 24448 Case1579.rowBlock00382=true := by decide +kernel
#print axioms block_00382
theorem block_00383 : blockCheck caseLookup 24512 Case1579.rowBlock00383=true := by decide +kernel
#print axioms block_00383
theorem block_00384 : blockCheck caseLookup 24576 Case1579.rowBlock00384=true := by decide +kernel
#print axioms block_00384
theorem block_00385 : blockCheck caseLookup 24640 Case1579.rowBlock00385=true := by decide +kernel
#print axioms block_00385
theorem block_00386 : blockCheck caseLookup 24704 Case1579.rowBlock00386=true := by decide +kernel
#print axioms block_00386
theorem block_00387 : blockCheck caseLookup 24768 Case1579.rowBlock00387=true := by decide +kernel
#print axioms block_00387
theorem block_00388 : blockCheck caseLookup 24832 Case1579.rowBlock00388=true := by decide +kernel
#print axioms block_00388
theorem block_00389 : blockCheck caseLookup 24896 Case1579.rowBlock00389=true := by decide +kernel
#print axioms block_00389
theorem block_00390 : blockCheck caseLookup 24960 Case1579.rowBlock00390=true := by decide +kernel
#print axioms block_00390
theorem block_00391 : blockCheck caseLookup 25024 Case1579.rowBlock00391=true := by decide +kernel
#print axioms block_00391
theorem block_00392 : blockCheck caseLookup 25088 Case1579.rowBlock00392=true := by decide +kernel
#print axioms block_00392
theorem block_00393 : blockCheck caseLookup 25152 Case1579.rowBlock00393=true := by decide +kernel
#print axioms block_00393
theorem block_00394 : blockCheck caseLookup 25216 Case1579.rowBlock00394=true := by decide +kernel
#print axioms block_00394
theorem block_00395 : blockCheck caseLookup 25280 Case1579.rowBlock00395=true := by decide +kernel
#print axioms block_00395
theorem block_00396 : blockCheck caseLookup 25344 Case1579.rowBlock00396=true := by decide +kernel
#print axioms block_00396
theorem block_00397 : blockCheck caseLookup 25408 Case1579.rowBlock00397=true := by decide +kernel
#print axioms block_00397
theorem block_00398 : blockCheck caseLookup 25472 Case1579.rowBlock00398=true := by decide +kernel
#print axioms block_00398
theorem block_00399 : blockCheck caseLookup 25536 Case1579.rowBlock00399=true := by decide +kernel
#print axioms block_00399
theorem block_00400 : blockCheck caseLookup 25600 Case1579.rowBlock00400=true := by decide +kernel
#print axioms block_00400
theorem block_00401 : blockCheck caseLookup 25664 Case1579.rowBlock00401=true := by decide +kernel
#print axioms block_00401
theorem block_00402 : blockCheck caseLookup 25728 Case1579.rowBlock00402=true := by decide +kernel
#print axioms block_00402
theorem block_00403 : blockCheck caseLookup 25792 Case1579.rowBlock00403=true := by decide +kernel
#print axioms block_00403
theorem block_00404 : blockCheck caseLookup 25856 Case1579.rowBlock00404=true := by decide +kernel
#print axioms block_00404
theorem block_00405 : blockCheck caseLookup 25920 Case1579.rowBlock00405=true := by decide +kernel
#print axioms block_00405
theorem block_00406 : blockCheck caseLookup 25984 Case1579.rowBlock00406=true := by decide +kernel
#print axioms block_00406
theorem block_00407 : blockCheck caseLookup 26048 Case1579.rowBlock00407=true := by decide +kernel
#print axioms block_00407
theorem block_00408 : blockCheck caseLookup 26112 Case1579.rowBlock00408=true := by decide +kernel
#print axioms block_00408
theorem block_00409 : blockCheck caseLookup 26176 Case1579.rowBlock00409=true := by decide +kernel
#print axioms block_00409
theorem block_00410 : blockCheck caseLookup 26240 Case1579.rowBlock00410=true := by decide +kernel
#print axioms block_00410
theorem block_00411 : blockCheck caseLookup 26304 Case1579.rowBlock00411=true := by decide +kernel
#print axioms block_00411
theorem block_00412 : blockCheck caseLookup 26368 Case1579.rowBlock00412=true := by decide +kernel
#print axioms block_00412
theorem block_00413 : blockCheck caseLookup 26432 Case1579.rowBlock00413=true := by decide +kernel
#print axioms block_00413
theorem block_00414 : blockCheck caseLookup 26496 Case1579.rowBlock00414=true := by decide +kernel
#print axioms block_00414
theorem block_00415 : blockCheck caseLookup 26560 Case1579.rowBlock00415=true := by decide +kernel
#print axioms block_00415
theorem block_00416 : blockCheck caseLookup 26624 Case1579.rowBlock00416=true := by decide +kernel
#print axioms block_00416
theorem block_00417 : blockCheck caseLookup 26688 Case1579.rowBlock00417=true := by decide +kernel
#print axioms block_00417
theorem block_00418 : blockCheck caseLookup 26752 Case1579.rowBlock00418=true := by decide +kernel
#print axioms block_00418
theorem block_00419 : blockCheck caseLookup 26816 Case1579.rowBlock00419=true := by decide +kernel
#print axioms block_00419
theorem block_00420 : blockCheck caseLookup 26880 Case1579.rowBlock00420=true := by decide +kernel
#print axioms block_00420
theorem block_00421 : blockCheck caseLookup 26944 Case1579.rowBlock00421=true := by decide +kernel
#print axioms block_00421
theorem block_00422 : blockCheck caseLookup 27008 Case1579.rowBlock00422=true := by decide +kernel
#print axioms block_00422
theorem block_00423 : blockCheck caseLookup 27072 Case1579.rowBlock00423=true := by decide +kernel
#print axioms block_00423
theorem block_00424 : blockCheck caseLookup 27136 Case1579.rowBlock00424=true := by decide +kernel
#print axioms block_00424
theorem block_00425 : blockCheck caseLookup 27200 Case1579.rowBlock00425=true := by decide +kernel
#print axioms block_00425
theorem block_00426 : blockCheck caseLookup 27264 Case1579.rowBlock00426=true := by decide +kernel
#print axioms block_00426
theorem block_00427 : blockCheck caseLookup 27328 Case1579.rowBlock00427=true := by decide +kernel
#print axioms block_00427
theorem block_00428 : blockCheck caseLookup 27392 Case1579.rowBlock00428=true := by decide +kernel
#print axioms block_00428
theorem block_00429 : blockCheck caseLookup 27456 Case1579.rowBlock00429=true := by decide +kernel
#print axioms block_00429
theorem block_00430 : blockCheck caseLookup 27520 Case1579.rowBlock00430=true := by decide +kernel
#print axioms block_00430
theorem block_00431 : blockCheck caseLookup 27584 Case1579.rowBlock00431=true := by decide +kernel
#print axioms block_00431
theorem block_00432 : blockCheck caseLookup 27648 Case1579.rowBlock00432=true := by decide +kernel
#print axioms block_00432
theorem block_00433 : blockCheck caseLookup 27712 Case1579.rowBlock00433=true := by decide +kernel
#print axioms block_00433
theorem block_00434 : blockCheck caseLookup 27776 Case1579.rowBlock00434=true := by decide +kernel
#print axioms block_00434
theorem block_00435 : blockCheck caseLookup 27840 Case1579.rowBlock00435=true := by decide +kernel
#print axioms block_00435
theorem block_00436 : blockCheck caseLookup 27904 Case1579.rowBlock00436=true := by decide +kernel
#print axioms block_00436
theorem block_00437 : blockCheck caseLookup 27968 Case1579.rowBlock00437=true := by decide +kernel
#print axioms block_00437
theorem block_00438 : blockCheck caseLookup 28032 Case1579.rowBlock00438=true := by decide +kernel
#print axioms block_00438
theorem block_00439 : blockCheck caseLookup 28096 Case1579.rowBlock00439=true := by decide +kernel
#print axioms block_00439
theorem block_00440 : blockCheck caseLookup 28160 Case1579.rowBlock00440=true := by decide +kernel
#print axioms block_00440
theorem block_00441 : blockCheck caseLookup 28224 Case1579.rowBlock00441=true := by decide +kernel
#print axioms block_00441
theorem block_00442 : blockCheck caseLookup 28288 Case1579.rowBlock00442=true := by decide +kernel
#print axioms block_00442
theorem block_00443 : blockCheck caseLookup 28352 Case1579.rowBlock00443=true := by decide +kernel
#print axioms block_00443
theorem block_00444 : blockCheck caseLookup 28416 Case1579.rowBlock00444=true := by decide +kernel
#print axioms block_00444
theorem block_00445 : blockCheck caseLookup 28480 Case1579.rowBlock00445=true := by decide +kernel
#print axioms block_00445
theorem block_00446 : blockCheck caseLookup 28544 Case1579.rowBlock00446=true := by decide +kernel
#print axioms block_00446
theorem block_00447 : blockCheck caseLookup 28608 Case1579.rowBlock00447=true := by decide +kernel
#print axioms block_00447
theorem block_00448 : blockCheck caseLookup 28672 Case1579.rowBlock00448=true := by decide +kernel
#print axioms block_00448
theorem block_00449 : blockCheck caseLookup 28736 Case1579.rowBlock00449=true := by decide +kernel
#print axioms block_00449
theorem block_00450 : blockCheck caseLookup 28800 Case1579.rowBlock00450=true := by decide +kernel
#print axioms block_00450
theorem block_00451 : blockCheck caseLookup 28864 Case1579.rowBlock00451=true := by decide +kernel
#print axioms block_00451
theorem block_00452 : blockCheck caseLookup 28928 Case1579.rowBlock00452=true := by decide +kernel
#print axioms block_00452
theorem block_00453 : blockCheck caseLookup 28992 Case1579.rowBlock00453=true := by decide +kernel
#print axioms block_00453
theorem block_00454 : blockCheck caseLookup 29056 Case1579.rowBlock00454=true := by decide +kernel
#print axioms block_00454
theorem block_00455 : blockCheck caseLookup 29120 Case1579.rowBlock00455=true := by decide +kernel
#print axioms block_00455
theorem block_00456 : blockCheck caseLookup 29184 Case1579.rowBlock00456=true := by decide +kernel
#print axioms block_00456
theorem block_00457 : blockCheck caseLookup 29248 Case1579.rowBlock00457=true := by decide +kernel
#print axioms block_00457
theorem block_00458 : blockCheck caseLookup 29312 Case1579.rowBlock00458=true := by decide +kernel
#print axioms block_00458
theorem block_00459 : blockCheck caseLookup 29376 Case1579.rowBlock00459=true := by decide +kernel
#print axioms block_00459
theorem block_00460 : blockCheck caseLookup 29440 Case1579.rowBlock00460=true := by decide +kernel
#print axioms block_00460
theorem block_00461 : blockCheck caseLookup 29504 Case1579.rowBlock00461=true := by decide +kernel
#print axioms block_00461
theorem block_00462 : blockCheck caseLookup 29568 Case1579.rowBlock00462=true := by decide +kernel
#print axioms block_00462
theorem block_00463 : blockCheck caseLookup 29632 Case1579.rowBlock00463=true := by decide +kernel
#print axioms block_00463
theorem block_00464 : blockCheck caseLookup 29696 Case1579.rowBlock00464=true := by decide +kernel
#print axioms block_00464
theorem block_00465 : blockCheck caseLookup 29760 Case1579.rowBlock00465=true := by decide +kernel
#print axioms block_00465
theorem block_00466 : blockCheck caseLookup 29824 Case1579.rowBlock00466=true := by decide +kernel
#print axioms block_00466
theorem block_00467 : blockCheck caseLookup 29888 Case1579.rowBlock00467=true := by decide +kernel
#print axioms block_00467
theorem block_00468 : blockCheck caseLookup 29952 Case1579.rowBlock00468=true := by decide +kernel
#print axioms block_00468
theorem block_00469 : blockCheck caseLookup 30016 Case1579.rowBlock00469=true := by decide +kernel
#print axioms block_00469
theorem block_00470 : blockCheck caseLookup 30080 Case1579.rowBlock00470=true := by decide +kernel
#print axioms block_00470
theorem block_00471 : blockCheck caseLookup 30144 Case1579.rowBlock00471=true := by decide +kernel
#print axioms block_00471
theorem block_00472 : blockCheck caseLookup 30208 Case1579.rowBlock00472=true := by decide +kernel
#print axioms block_00472
theorem block_00473 : blockCheck caseLookup 30272 Case1579.rowBlock00473=true := by decide +kernel
#print axioms block_00473
theorem block_00474 : blockCheck caseLookup 30336 Case1579.rowBlock00474=true := by decide +kernel
#print axioms block_00474
theorem block_00475 : blockCheck caseLookup 30400 Case1579.rowBlock00475=true := by decide +kernel
#print axioms block_00475
theorem block_00476 : blockCheck caseLookup 30464 Case1579.rowBlock00476=true := by decide +kernel
#print axioms block_00476
theorem block_00477 : blockCheck caseLookup 30528 Case1579.rowBlock00477=true := by decide +kernel
#print axioms block_00477
theorem block_00478 : blockCheck caseLookup 30592 Case1579.rowBlock00478=true := by decide +kernel
#print axioms block_00478
theorem block_00479 : blockCheck caseLookup 30656 Case1579.rowBlock00479=true := by decide +kernel
#print axioms block_00479
theorem block_00480 : blockCheck caseLookup 30720 Case1579.rowBlock00480=true := by decide +kernel
#print axioms block_00480
theorem block_00481 : blockCheck caseLookup 30784 Case1579.rowBlock00481=true := by decide +kernel
#print axioms block_00481
theorem block_00482 : blockCheck caseLookup 30848 Case1579.rowBlock00482=true := by decide +kernel
#print axioms block_00482
theorem block_00483 : blockCheck caseLookup 30912 Case1579.rowBlock00483=true := by decide +kernel
#print axioms block_00483
theorem block_00484 : blockCheck caseLookup 30976 Case1579.rowBlock00484=true := by decide +kernel
#print axioms block_00484
theorem block_00485 : blockCheck caseLookup 31040 Case1579.rowBlock00485=true := by decide +kernel
#print axioms block_00485
theorem block_00486 : blockCheck caseLookup 31104 Case1579.rowBlock00486=true := by decide +kernel
#print axioms block_00486
theorem block_00487 : blockCheck caseLookup 31168 Case1579.rowBlock00487=true := by decide +kernel
#print axioms block_00487
theorem block_00488 : blockCheck caseLookup 31232 Case1579.rowBlock00488=true := by decide +kernel
#print axioms block_00488
theorem block_00489 : blockCheck caseLookup 31296 Case1579.rowBlock00489=true := by decide +kernel
#print axioms block_00489
theorem block_00490 : blockCheck caseLookup 31360 Case1579.rowBlock00490=true := by decide +kernel
#print axioms block_00490
theorem block_00491 : blockCheck caseLookup 31424 Case1579.rowBlock00491=true := by decide +kernel
#print axioms block_00491
theorem block_00492 : blockCheck caseLookup 31488 Case1579.rowBlock00492=true := by decide +kernel
#print axioms block_00492
theorem block_00493 : blockCheck caseLookup 31552 Case1579.rowBlock00493=true := by decide +kernel
#print axioms block_00493
theorem block_00494 : blockCheck caseLookup 31616 Case1579.rowBlock00494=true := by decide +kernel
#print axioms block_00494
theorem block_00495 : blockCheck caseLookup 31680 Case1579.rowBlock00495=true := by decide +kernel
#print axioms block_00495
theorem block_00496 : blockCheck caseLookup 31744 Case1579.rowBlock00496=true := by decide +kernel
#print axioms block_00496
theorem block_00497 : blockCheck caseLookup 31808 Case1579.rowBlock00497=true := by decide +kernel
#print axioms block_00497
theorem block_00498 : blockCheck caseLookup 31872 Case1579.rowBlock00498=true := by decide +kernel
#print axioms block_00498
theorem block_00499 : blockCheck caseLookup 31936 Case1579.rowBlock00499=true := by decide +kernel
#print axioms block_00499
theorem block_00500 : blockCheck caseLookup 32000 Case1579.rowBlock00500=true := by decide +kernel
#print axioms block_00500
theorem block_00501 : blockCheck caseLookup 32064 Case1579.rowBlock00501=true := by decide +kernel
#print axioms block_00501
theorem block_00502 : blockCheck caseLookup 32128 Case1579.rowBlock00502=true := by decide +kernel
#print axioms block_00502
theorem block_00503 : blockCheck caseLookup 32192 Case1579.rowBlock00503=true := by decide +kernel
#print axioms block_00503
theorem block_00504 : blockCheck caseLookup 32256 Case1579.rowBlock00504=true := by decide +kernel
#print axioms block_00504
theorem block_00505 : blockCheck caseLookup 32320 Case1579.rowBlock00505=true := by decide +kernel
#print axioms block_00505
theorem block_00506 : blockCheck caseLookup 32384 Case1579.rowBlock00506=true := by decide +kernel
#print axioms block_00506
theorem block_00507 : blockCheck caseLookup 32448 Case1579.rowBlock00507=true := by decide +kernel
#print axioms block_00507
theorem block_00508 : blockCheck caseLookup 32512 Case1579.rowBlock00508=true := by decide +kernel
#print axioms block_00508
theorem block_00509 : blockCheck caseLookup 32576 Case1579.rowBlock00509=true := by decide +kernel
#print axioms block_00509
theorem block_00510 : blockCheck caseLookup 32640 Case1579.rowBlock00510=true := by decide +kernel
#print axioms block_00510
theorem block_00511 : blockCheck caseLookup 32704 Case1579.rowBlock00511=true := by decide +kernel
#print axioms block_00511
theorem block_00512 : blockCheck caseLookup 32768 Case1579.rowBlock00512=true := by decide +kernel
#print axioms block_00512
theorem block_00513 : blockCheck caseLookup 32832 Case1579.rowBlock00513=true := by decide +kernel
#print axioms block_00513
theorem block_00514 : blockCheck caseLookup 32896 Case1579.rowBlock00514=true := by decide +kernel
#print axioms block_00514
theorem block_00515 : blockCheck caseLookup 32960 Case1579.rowBlock00515=true := by decide +kernel
#print axioms block_00515
theorem block_00516 : blockCheck caseLookup 33024 Case1579.rowBlock00516=true := by decide +kernel
#print axioms block_00516
theorem block_00517 : blockCheck caseLookup 33088 Case1579.rowBlock00517=true := by decide +kernel
#print axioms block_00517
theorem block_00518 : blockCheck caseLookup 33152 Case1579.rowBlock00518=true := by decide +kernel
#print axioms block_00518
theorem block_00519 : blockCheck caseLookup 33216 Case1579.rowBlock00519=true := by decide +kernel
#print axioms block_00519
theorem block_00520 : blockCheck caseLookup 33280 Case1579.rowBlock00520=true := by decide +kernel
#print axioms block_00520
theorem block_00521 : blockCheck caseLookup 33344 Case1579.rowBlock00521=true := by decide +kernel
#print axioms block_00521
theorem block_00522 : blockCheck caseLookup 33408 Case1579.rowBlock00522=true := by decide +kernel
#print axioms block_00522
theorem block_00523 : blockCheck caseLookup 33472 Case1579.rowBlock00523=true := by decide +kernel
#print axioms block_00523
theorem block_00524 : blockCheck caseLookup 33536 Case1579.rowBlock00524=true := by decide +kernel
#print axioms block_00524
theorem block_00525 : blockCheck caseLookup 33600 Case1579.rowBlock00525=true := by decide +kernel
#print axioms block_00525
theorem block_00526 : blockCheck caseLookup 33664 Case1579.rowBlock00526=true := by decide +kernel
#print axioms block_00526
theorem block_00527 : blockCheck caseLookup 33728 Case1579.rowBlock00527=true := by decide +kernel
#print axioms block_00527
theorem block_00528 : blockCheck caseLookup 33792 Case1579.rowBlock00528=true := by decide +kernel
#print axioms block_00528
theorem block_00529 : blockCheck caseLookup 33856 Case1579.rowBlock00529=true := by decide +kernel
#print axioms block_00529
theorem block_00530 : blockCheck caseLookup 33920 Case1579.rowBlock00530=true := by decide +kernel
#print axioms block_00530
theorem block_00531 : blockCheck caseLookup 33984 Case1579.rowBlock00531=true := by decide +kernel
#print axioms block_00531
theorem block_00532 : blockCheck caseLookup 34048 Case1579.rowBlock00532=true := by decide +kernel
#print axioms block_00532
theorem block_00533 : blockCheck caseLookup 34112 Case1579.rowBlock00533=true := by decide +kernel
#print axioms block_00533
theorem block_00534 : blockCheck caseLookup 34176 Case1579.rowBlock00534=true := by decide +kernel
#print axioms block_00534
theorem block_00535 : blockCheck caseLookup 34240 Case1579.rowBlock00535=true := by decide +kernel
#print axioms block_00535
theorem block_00536 : blockCheck caseLookup 34304 Case1579.rowBlock00536=true := by decide +kernel
#print axioms block_00536
theorem block_00537 : blockCheck caseLookup 34368 Case1579.rowBlock00537=true := by decide +kernel
#print axioms block_00537
theorem block_00538 : blockCheck caseLookup 34432 Case1579.rowBlock00538=true := by decide +kernel
#print axioms block_00538
theorem block_00539 : blockCheck caseLookup 34496 Case1579.rowBlock00539=true := by decide +kernel
#print axioms block_00539
theorem block_00540 : blockCheck caseLookup 34560 Case1579.rowBlock00540=true := by decide +kernel
#print axioms block_00540
theorem block_00541 : blockCheck caseLookup 34624 Case1579.rowBlock00541=true := by decide +kernel
#print axioms block_00541
theorem block_00542 : blockCheck caseLookup 34688 Case1579.rowBlock00542=true := by decide +kernel
#print axioms block_00542
theorem block_00543 : blockCheck caseLookup 34752 Case1579.rowBlock00543=true := by decide +kernel
#print axioms block_00543
theorem block_00544 : blockCheck caseLookup 34816 Case1579.rowBlock00544=true := by decide +kernel
#print axioms block_00544
theorem block_00545 : blockCheck caseLookup 34880 Case1579.rowBlock00545=true := by decide +kernel
#print axioms block_00545
theorem block_00546 : blockCheck caseLookup 34944 Case1579.rowBlock00546=true := by decide +kernel
#print axioms block_00546
theorem block_00547 : blockCheck caseLookup 35008 Case1579.rowBlock00547=true := by decide +kernel
#print axioms block_00547
theorem block_00548 : blockCheck caseLookup 35072 Case1579.rowBlock00548=true := by decide +kernel
#print axioms block_00548
theorem block_00549 : blockCheck caseLookup 35136 Case1579.rowBlock00549=true := by decide +kernel
#print axioms block_00549
theorem block_00550 : blockCheck caseLookup 35200 Case1579.rowBlock00550=true := by decide +kernel
#print axioms block_00550
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1579.rowBlock b)=true := by
  change b<551 at hb
  by_cases h275 : b<275
  ·
    by_cases h137 : b<137
    ·
      by_cases h68 : b<68
      ·
        by_cases h34 : b<34
        ·
          by_cases h17 : b<17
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
                    change blockCheck caseLookup (64*0) Case1579.rowBlock00000=true
                    exact block_00000
                  ·
                    have he : b=1 := by omega
                    subst b
                    change blockCheck caseLookup (64*1) Case1579.rowBlock00001=true
                    exact block_00001
                ·
                  by_cases h3 : b<3
                  ·
                    have he : b=2 := by omega
                    subst b
                    change blockCheck caseLookup (64*2) Case1579.rowBlock00002=true
                    exact block_00002
                  ·
                    have he : b=3 := by omega
                    subst b
                    change blockCheck caseLookup (64*3) Case1579.rowBlock00003=true
                    exact block_00003
              ·
                by_cases h6 : b<6
                ·
                  by_cases h5 : b<5
                  ·
                    have he : b=4 := by omega
                    subst b
                    change blockCheck caseLookup (64*4) Case1579.rowBlock00004=true
                    exact block_00004
                  ·
                    have he : b=5 := by omega
                    subst b
                    change blockCheck caseLookup (64*5) Case1579.rowBlock00005=true
                    exact block_00005
                ·
                  by_cases h7 : b<7
                  ·
                    have he : b=6 := by omega
                    subst b
                    change blockCheck caseLookup (64*6) Case1579.rowBlock00006=true
                    exact block_00006
                  ·
                    have he : b=7 := by omega
                    subst b
                    change blockCheck caseLookup (64*7) Case1579.rowBlock00007=true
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
                    change blockCheck caseLookup (64*8) Case1579.rowBlock00008=true
                    exact block_00008
                  ·
                    have he : b=9 := by omega
                    subst b
                    change blockCheck caseLookup (64*9) Case1579.rowBlock00009=true
                    exact block_00009
                ·
                  by_cases h11 : b<11
                  ·
                    have he : b=10 := by omega
                    subst b
                    change blockCheck caseLookup (64*10) Case1579.rowBlock00010=true
                    exact block_00010
                  ·
                    have he : b=11 := by omega
                    subst b
                    change blockCheck caseLookup (64*11) Case1579.rowBlock00011=true
                    exact block_00011
              ·
                by_cases h14 : b<14
                ·
                  by_cases h13 : b<13
                  ·
                    have he : b=12 := by omega
                    subst b
                    change blockCheck caseLookup (64*12) Case1579.rowBlock00012=true
                    exact block_00012
                  ·
                    have he : b=13 := by omega
                    subst b
                    change blockCheck caseLookup (64*13) Case1579.rowBlock00013=true
                    exact block_00013
                ·
                  by_cases h15 : b<15
                  ·
                    have he : b=14 := by omega
                    subst b
                    change blockCheck caseLookup (64*14) Case1579.rowBlock00014=true
                    exact block_00014
                  ·
                    by_cases h16 : b<16
                    ·
                      have he : b=15 := by omega
                      subst b
                      change blockCheck caseLookup (64*15) Case1579.rowBlock00015=true
                      exact block_00015
                    ·
                      have he : b=16 := by omega
                      subst b
                      change blockCheck caseLookup (64*16) Case1579.rowBlock00016=true
                      exact block_00016
          ·
            by_cases h25 : b<25
            ·
              by_cases h21 : b<21
              ·
                by_cases h19 : b<19
                ·
                  by_cases h18 : b<18
                  ·
                    have he : b=17 := by omega
                    subst b
                    change blockCheck caseLookup (64*17) Case1579.rowBlock00017=true
                    exact block_00017
                  ·
                    have he : b=18 := by omega
                    subst b
                    change blockCheck caseLookup (64*18) Case1579.rowBlock00018=true
                    exact block_00018
                ·
                  by_cases h20 : b<20
                  ·
                    have he : b=19 := by omega
                    subst b
                    change blockCheck caseLookup (64*19) Case1579.rowBlock00019=true
                    exact block_00019
                  ·
                    have he : b=20 := by omega
                    subst b
                    change blockCheck caseLookup (64*20) Case1579.rowBlock00020=true
                    exact block_00020
              ·
                by_cases h23 : b<23
                ·
                  by_cases h22 : b<22
                  ·
                    have he : b=21 := by omega
                    subst b
                    change blockCheck caseLookup (64*21) Case1579.rowBlock00021=true
                    exact block_00021
                  ·
                    have he : b=22 := by omega
                    subst b
                    change blockCheck caseLookup (64*22) Case1579.rowBlock00022=true
                    exact block_00022
                ·
                  by_cases h24 : b<24
                  ·
                    have he : b=23 := by omega
                    subst b
                    change blockCheck caseLookup (64*23) Case1579.rowBlock00023=true
                    exact block_00023
                  ·
                    have he : b=24 := by omega
                    subst b
                    change blockCheck caseLookup (64*24) Case1579.rowBlock00024=true
                    exact block_00024
            ·
              by_cases h29 : b<29
              ·
                by_cases h27 : b<27
                ·
                  by_cases h26 : b<26
                  ·
                    have he : b=25 := by omega
                    subst b
                    change blockCheck caseLookup (64*25) Case1579.rowBlock00025=true
                    exact block_00025
                  ·
                    have he : b=26 := by omega
                    subst b
                    change blockCheck caseLookup (64*26) Case1579.rowBlock00026=true
                    exact block_00026
                ·
                  by_cases h28 : b<28
                  ·
                    have he : b=27 := by omega
                    subst b
                    change blockCheck caseLookup (64*27) Case1579.rowBlock00027=true
                    exact block_00027
                  ·
                    have he : b=28 := by omega
                    subst b
                    change blockCheck caseLookup (64*28) Case1579.rowBlock00028=true
                    exact block_00028
              ·
                by_cases h31 : b<31
                ·
                  by_cases h30 : b<30
                  ·
                    have he : b=29 := by omega
                    subst b
                    change blockCheck caseLookup (64*29) Case1579.rowBlock00029=true
                    exact block_00029
                  ·
                    have he : b=30 := by omega
                    subst b
                    change blockCheck caseLookup (64*30) Case1579.rowBlock00030=true
                    exact block_00030
                ·
                  by_cases h32 : b<32
                  ·
                    have he : b=31 := by omega
                    subst b
                    change blockCheck caseLookup (64*31) Case1579.rowBlock00031=true
                    exact block_00031
                  ·
                    by_cases h33 : b<33
                    ·
                      have he : b=32 := by omega
                      subst b
                      change blockCheck caseLookup (64*32) Case1579.rowBlock00032=true
                      exact block_00032
                    ·
                      have he : b=33 := by omega
                      subst b
                      change blockCheck caseLookup (64*33) Case1579.rowBlock00033=true
                      exact block_00033
        ·
          by_cases h51 : b<51
          ·
            by_cases h42 : b<42
            ·
              by_cases h38 : b<38
              ·
                by_cases h36 : b<36
                ·
                  by_cases h35 : b<35
                  ·
                    have he : b=34 := by omega
                    subst b
                    change blockCheck caseLookup (64*34) Case1579.rowBlock00034=true
                    exact block_00034
                  ·
                    have he : b=35 := by omega
                    subst b
                    change blockCheck caseLookup (64*35) Case1579.rowBlock00035=true
                    exact block_00035
                ·
                  by_cases h37 : b<37
                  ·
                    have he : b=36 := by omega
                    subst b
                    change blockCheck caseLookup (64*36) Case1579.rowBlock00036=true
                    exact block_00036
                  ·
                    have he : b=37 := by omega
                    subst b
                    change blockCheck caseLookup (64*37) Case1579.rowBlock00037=true
                    exact block_00037
              ·
                by_cases h40 : b<40
                ·
                  by_cases h39 : b<39
                  ·
                    have he : b=38 := by omega
                    subst b
                    change blockCheck caseLookup (64*38) Case1579.rowBlock00038=true
                    exact block_00038
                  ·
                    have he : b=39 := by omega
                    subst b
                    change blockCheck caseLookup (64*39) Case1579.rowBlock00039=true
                    exact block_00039
                ·
                  by_cases h41 : b<41
                  ·
                    have he : b=40 := by omega
                    subst b
                    change blockCheck caseLookup (64*40) Case1579.rowBlock00040=true
                    exact block_00040
                  ·
                    have he : b=41 := by omega
                    subst b
                    change blockCheck caseLookup (64*41) Case1579.rowBlock00041=true
                    exact block_00041
            ·
              by_cases h46 : b<46
              ·
                by_cases h44 : b<44
                ·
                  by_cases h43 : b<43
                  ·
                    have he : b=42 := by omega
                    subst b
                    change blockCheck caseLookup (64*42) Case1579.rowBlock00042=true
                    exact block_00042
                  ·
                    have he : b=43 := by omega
                    subst b
                    change blockCheck caseLookup (64*43) Case1579.rowBlock00043=true
                    exact block_00043
                ·
                  by_cases h45 : b<45
                  ·
                    have he : b=44 := by omega
                    subst b
                    change blockCheck caseLookup (64*44) Case1579.rowBlock00044=true
                    exact block_00044
                  ·
                    have he : b=45 := by omega
                    subst b
                    change blockCheck caseLookup (64*45) Case1579.rowBlock00045=true
                    exact block_00045
              ·
                by_cases h48 : b<48
                ·
                  by_cases h47 : b<47
                  ·
                    have he : b=46 := by omega
                    subst b
                    change blockCheck caseLookup (64*46) Case1579.rowBlock00046=true
                    exact block_00046
                  ·
                    have he : b=47 := by omega
                    subst b
                    change blockCheck caseLookup (64*47) Case1579.rowBlock00047=true
                    exact block_00047
                ·
                  by_cases h49 : b<49
                  ·
                    have he : b=48 := by omega
                    subst b
                    change blockCheck caseLookup (64*48) Case1579.rowBlock00048=true
                    exact block_00048
                  ·
                    by_cases h50 : b<50
                    ·
                      have he : b=49 := by omega
                      subst b
                      change blockCheck caseLookup (64*49) Case1579.rowBlock00049=true
                      exact block_00049
                    ·
                      have he : b=50 := by omega
                      subst b
                      change blockCheck caseLookup (64*50) Case1579.rowBlock00050=true
                      exact block_00050
          ·
            by_cases h59 : b<59
            ·
              by_cases h55 : b<55
              ·
                by_cases h53 : b<53
                ·
                  by_cases h52 : b<52
                  ·
                    have he : b=51 := by omega
                    subst b
                    change blockCheck caseLookup (64*51) Case1579.rowBlock00051=true
                    exact block_00051
                  ·
                    have he : b=52 := by omega
                    subst b
                    change blockCheck caseLookup (64*52) Case1579.rowBlock00052=true
                    exact block_00052
                ·
                  by_cases h54 : b<54
                  ·
                    have he : b=53 := by omega
                    subst b
                    change blockCheck caseLookup (64*53) Case1579.rowBlock00053=true
                    exact block_00053
                  ·
                    have he : b=54 := by omega
                    subst b
                    change blockCheck caseLookup (64*54) Case1579.rowBlock00054=true
                    exact block_00054
              ·
                by_cases h57 : b<57
                ·
                  by_cases h56 : b<56
                  ·
                    have he : b=55 := by omega
                    subst b
                    change blockCheck caseLookup (64*55) Case1579.rowBlock00055=true
                    exact block_00055
                  ·
                    have he : b=56 := by omega
                    subst b
                    change blockCheck caseLookup (64*56) Case1579.rowBlock00056=true
                    exact block_00056
                ·
                  by_cases h58 : b<58
                  ·
                    have he : b=57 := by omega
                    subst b
                    change blockCheck caseLookup (64*57) Case1579.rowBlock00057=true
                    exact block_00057
                  ·
                    have he : b=58 := by omega
                    subst b
                    change blockCheck caseLookup (64*58) Case1579.rowBlock00058=true
                    exact block_00058
            ·
              by_cases h63 : b<63
              ·
                by_cases h61 : b<61
                ·
                  by_cases h60 : b<60
                  ·
                    have he : b=59 := by omega
                    subst b
                    change blockCheck caseLookup (64*59) Case1579.rowBlock00059=true
                    exact block_00059
                  ·
                    have he : b=60 := by omega
                    subst b
                    change blockCheck caseLookup (64*60) Case1579.rowBlock00060=true
                    exact block_00060
                ·
                  by_cases h62 : b<62
                  ·
                    have he : b=61 := by omega
                    subst b
                    change blockCheck caseLookup (64*61) Case1579.rowBlock00061=true
                    exact block_00061
                  ·
                    have he : b=62 := by omega
                    subst b
                    change blockCheck caseLookup (64*62) Case1579.rowBlock00062=true
                    exact block_00062
              ·
                by_cases h65 : b<65
                ·
                  by_cases h64 : b<64
                  ·
                    have he : b=63 := by omega
                    subst b
                    change blockCheck caseLookup (64*63) Case1579.rowBlock00063=true
                    exact block_00063
                  ·
                    have he : b=64 := by omega
                    subst b
                    change blockCheck caseLookup (64*64) Case1579.rowBlock00064=true
                    exact block_00064
                ·
                  by_cases h66 : b<66
                  ·
                    have he : b=65 := by omega
                    subst b
                    change blockCheck caseLookup (64*65) Case1579.rowBlock00065=true
                    exact block_00065
                  ·
                    by_cases h67 : b<67
                    ·
                      have he : b=66 := by omega
                      subst b
                      change blockCheck caseLookup (64*66) Case1579.rowBlock00066=true
                      exact block_00066
                    ·
                      have he : b=67 := by omega
                      subst b
                      change blockCheck caseLookup (64*67) Case1579.rowBlock00067=true
                      exact block_00067
      ·
        by_cases h102 : b<102
        ·
          by_cases h85 : b<85
          ·
            by_cases h76 : b<76
            ·
              by_cases h72 : b<72
              ·
                by_cases h70 : b<70
                ·
                  by_cases h69 : b<69
                  ·
                    have he : b=68 := by omega
                    subst b
                    change blockCheck caseLookup (64*68) Case1579.rowBlock00068=true
                    exact block_00068
                  ·
                    have he : b=69 := by omega
                    subst b
                    change blockCheck caseLookup (64*69) Case1579.rowBlock00069=true
                    exact block_00069
                ·
                  by_cases h71 : b<71
                  ·
                    have he : b=70 := by omega
                    subst b
                    change blockCheck caseLookup (64*70) Case1579.rowBlock00070=true
                    exact block_00070
                  ·
                    have he : b=71 := by omega
                    subst b
                    change blockCheck caseLookup (64*71) Case1579.rowBlock00071=true
                    exact block_00071
              ·
                by_cases h74 : b<74
                ·
                  by_cases h73 : b<73
                  ·
                    have he : b=72 := by omega
                    subst b
                    change blockCheck caseLookup (64*72) Case1579.rowBlock00072=true
                    exact block_00072
                  ·
                    have he : b=73 := by omega
                    subst b
                    change blockCheck caseLookup (64*73) Case1579.rowBlock00073=true
                    exact block_00073
                ·
                  by_cases h75 : b<75
                  ·
                    have he : b=74 := by omega
                    subst b
                    change blockCheck caseLookup (64*74) Case1579.rowBlock00074=true
                    exact block_00074
                  ·
                    have he : b=75 := by omega
                    subst b
                    change blockCheck caseLookup (64*75) Case1579.rowBlock00075=true
                    exact block_00075
            ·
              by_cases h80 : b<80
              ·
                by_cases h78 : b<78
                ·
                  by_cases h77 : b<77
                  ·
                    have he : b=76 := by omega
                    subst b
                    change blockCheck caseLookup (64*76) Case1579.rowBlock00076=true
                    exact block_00076
                  ·
                    have he : b=77 := by omega
                    subst b
                    change blockCheck caseLookup (64*77) Case1579.rowBlock00077=true
                    exact block_00077
                ·
                  by_cases h79 : b<79
                  ·
                    have he : b=78 := by omega
                    subst b
                    change blockCheck caseLookup (64*78) Case1579.rowBlock00078=true
                    exact block_00078
                  ·
                    have he : b=79 := by omega
                    subst b
                    change blockCheck caseLookup (64*79) Case1579.rowBlock00079=true
                    exact block_00079
              ·
                by_cases h82 : b<82
                ·
                  by_cases h81 : b<81
                  ·
                    have he : b=80 := by omega
                    subst b
                    change blockCheck caseLookup (64*80) Case1579.rowBlock00080=true
                    exact block_00080
                  ·
                    have he : b=81 := by omega
                    subst b
                    change blockCheck caseLookup (64*81) Case1579.rowBlock00081=true
                    exact block_00081
                ·
                  by_cases h83 : b<83
                  ·
                    have he : b=82 := by omega
                    subst b
                    change blockCheck caseLookup (64*82) Case1579.rowBlock00082=true
                    exact block_00082
                  ·
                    by_cases h84 : b<84
                    ·
                      have he : b=83 := by omega
                      subst b
                      change blockCheck caseLookup (64*83) Case1579.rowBlock00083=true
                      exact block_00083
                    ·
                      have he : b=84 := by omega
                      subst b
                      change blockCheck caseLookup (64*84) Case1579.rowBlock00084=true
                      exact block_00084
          ·
            by_cases h93 : b<93
            ·
              by_cases h89 : b<89
              ·
                by_cases h87 : b<87
                ·
                  by_cases h86 : b<86
                  ·
                    have he : b=85 := by omega
                    subst b
                    change blockCheck caseLookup (64*85) Case1579.rowBlock00085=true
                    exact block_00085
                  ·
                    have he : b=86 := by omega
                    subst b
                    change blockCheck caseLookup (64*86) Case1579.rowBlock00086=true
                    exact block_00086
                ·
                  by_cases h88 : b<88
                  ·
                    have he : b=87 := by omega
                    subst b
                    change blockCheck caseLookup (64*87) Case1579.rowBlock00087=true
                    exact block_00087
                  ·
                    have he : b=88 := by omega
                    subst b
                    change blockCheck caseLookup (64*88) Case1579.rowBlock00088=true
                    exact block_00088
              ·
                by_cases h91 : b<91
                ·
                  by_cases h90 : b<90
                  ·
                    have he : b=89 := by omega
                    subst b
                    change blockCheck caseLookup (64*89) Case1579.rowBlock00089=true
                    exact block_00089
                  ·
                    have he : b=90 := by omega
                    subst b
                    change blockCheck caseLookup (64*90) Case1579.rowBlock00090=true
                    exact block_00090
                ·
                  by_cases h92 : b<92
                  ·
                    have he : b=91 := by omega
                    subst b
                    change blockCheck caseLookup (64*91) Case1579.rowBlock00091=true
                    exact block_00091
                  ·
                    have he : b=92 := by omega
                    subst b
                    change blockCheck caseLookup (64*92) Case1579.rowBlock00092=true
                    exact block_00092
            ·
              by_cases h97 : b<97
              ·
                by_cases h95 : b<95
                ·
                  by_cases h94 : b<94
                  ·
                    have he : b=93 := by omega
                    subst b
                    change blockCheck caseLookup (64*93) Case1579.rowBlock00093=true
                    exact block_00093
                  ·
                    have he : b=94 := by omega
                    subst b
                    change blockCheck caseLookup (64*94) Case1579.rowBlock00094=true
                    exact block_00094
                ·
                  by_cases h96 : b<96
                  ·
                    have he : b=95 := by omega
                    subst b
                    change blockCheck caseLookup (64*95) Case1579.rowBlock00095=true
                    exact block_00095
                  ·
                    have he : b=96 := by omega
                    subst b
                    change blockCheck caseLookup (64*96) Case1579.rowBlock00096=true
                    exact block_00096
              ·
                by_cases h99 : b<99
                ·
                  by_cases h98 : b<98
                  ·
                    have he : b=97 := by omega
                    subst b
                    change blockCheck caseLookup (64*97) Case1579.rowBlock00097=true
                    exact block_00097
                  ·
                    have he : b=98 := by omega
                    subst b
                    change blockCheck caseLookup (64*98) Case1579.rowBlock00098=true
                    exact block_00098
                ·
                  by_cases h100 : b<100
                  ·
                    have he : b=99 := by omega
                    subst b
                    change blockCheck caseLookup (64*99) Case1579.rowBlock00099=true
                    exact block_00099
                  ·
                    by_cases h101 : b<101
                    ·
                      have he : b=100 := by omega
                      subst b
                      change blockCheck caseLookup (64*100) Case1579.rowBlock00100=true
                      exact block_00100
                    ·
                      have he : b=101 := by omega
                      subst b
                      change blockCheck caseLookup (64*101) Case1579.rowBlock00101=true
                      exact block_00101
        ·
          by_cases h119 : b<119
          ·
            by_cases h110 : b<110
            ·
              by_cases h106 : b<106
              ·
                by_cases h104 : b<104
                ·
                  by_cases h103 : b<103
                  ·
                    have he : b=102 := by omega
                    subst b
                    change blockCheck caseLookup (64*102) Case1579.rowBlock00102=true
                    exact block_00102
                  ·
                    have he : b=103 := by omega
                    subst b
                    change blockCheck caseLookup (64*103) Case1579.rowBlock00103=true
                    exact block_00103
                ·
                  by_cases h105 : b<105
                  ·
                    have he : b=104 := by omega
                    subst b
                    change blockCheck caseLookup (64*104) Case1579.rowBlock00104=true
                    exact block_00104
                  ·
                    have he : b=105 := by omega
                    subst b
                    change blockCheck caseLookup (64*105) Case1579.rowBlock00105=true
                    exact block_00105
              ·
                by_cases h108 : b<108
                ·
                  by_cases h107 : b<107
                  ·
                    have he : b=106 := by omega
                    subst b
                    change blockCheck caseLookup (64*106) Case1579.rowBlock00106=true
                    exact block_00106
                  ·
                    have he : b=107 := by omega
                    subst b
                    change blockCheck caseLookup (64*107) Case1579.rowBlock00107=true
                    exact block_00107
                ·
                  by_cases h109 : b<109
                  ·
                    have he : b=108 := by omega
                    subst b
                    change blockCheck caseLookup (64*108) Case1579.rowBlock00108=true
                    exact block_00108
                  ·
                    have he : b=109 := by omega
                    subst b
                    change blockCheck caseLookup (64*109) Case1579.rowBlock00109=true
                    exact block_00109
            ·
              by_cases h114 : b<114
              ·
                by_cases h112 : b<112
                ·
                  by_cases h111 : b<111
                  ·
                    have he : b=110 := by omega
                    subst b
                    change blockCheck caseLookup (64*110) Case1579.rowBlock00110=true
                    exact block_00110
                  ·
                    have he : b=111 := by omega
                    subst b
                    change blockCheck caseLookup (64*111) Case1579.rowBlock00111=true
                    exact block_00111
                ·
                  by_cases h113 : b<113
                  ·
                    have he : b=112 := by omega
                    subst b
                    change blockCheck caseLookup (64*112) Case1579.rowBlock00112=true
                    exact block_00112
                  ·
                    have he : b=113 := by omega
                    subst b
                    change blockCheck caseLookup (64*113) Case1579.rowBlock00113=true
                    exact block_00113
              ·
                by_cases h116 : b<116
                ·
                  by_cases h115 : b<115
                  ·
                    have he : b=114 := by omega
                    subst b
                    change blockCheck caseLookup (64*114) Case1579.rowBlock00114=true
                    exact block_00114
                  ·
                    have he : b=115 := by omega
                    subst b
                    change blockCheck caseLookup (64*115) Case1579.rowBlock00115=true
                    exact block_00115
                ·
                  by_cases h117 : b<117
                  ·
                    have he : b=116 := by omega
                    subst b
                    change blockCheck caseLookup (64*116) Case1579.rowBlock00116=true
                    exact block_00116
                  ·
                    by_cases h118 : b<118
                    ·
                      have he : b=117 := by omega
                      subst b
                      change blockCheck caseLookup (64*117) Case1579.rowBlock00117=true
                      exact block_00117
                    ·
                      have he : b=118 := by omega
                      subst b
                      change blockCheck caseLookup (64*118) Case1579.rowBlock00118=true
                      exact block_00118
          ·
            by_cases h128 : b<128
            ·
              by_cases h123 : b<123
              ·
                by_cases h121 : b<121
                ·
                  by_cases h120 : b<120
                  ·
                    have he : b=119 := by omega
                    subst b
                    change blockCheck caseLookup (64*119) Case1579.rowBlock00119=true
                    exact block_00119
                  ·
                    have he : b=120 := by omega
                    subst b
                    change blockCheck caseLookup (64*120) Case1579.rowBlock00120=true
                    exact block_00120
                ·
                  by_cases h122 : b<122
                  ·
                    have he : b=121 := by omega
                    subst b
                    change blockCheck caseLookup (64*121) Case1579.rowBlock00121=true
                    exact block_00121
                  ·
                    have he : b=122 := by omega
                    subst b
                    change blockCheck caseLookup (64*122) Case1579.rowBlock00122=true
                    exact block_00122
              ·
                by_cases h125 : b<125
                ·
                  by_cases h124 : b<124
                  ·
                    have he : b=123 := by omega
                    subst b
                    change blockCheck caseLookup (64*123) Case1579.rowBlock00123=true
                    exact block_00123
                  ·
                    have he : b=124 := by omega
                    subst b
                    change blockCheck caseLookup (64*124) Case1579.rowBlock00124=true
                    exact block_00124
                ·
                  by_cases h126 : b<126
                  ·
                    have he : b=125 := by omega
                    subst b
                    change blockCheck caseLookup (64*125) Case1579.rowBlock00125=true
                    exact block_00125
                  ·
                    by_cases h127 : b<127
                    ·
                      have he : b=126 := by omega
                      subst b
                      change blockCheck caseLookup (64*126) Case1579.rowBlock00126=true
                      exact block_00126
                    ·
                      have he : b=127 := by omega
                      subst b
                      change blockCheck caseLookup (64*127) Case1579.rowBlock00127=true
                      exact block_00127
            ·
              by_cases h132 : b<132
              ·
                by_cases h130 : b<130
                ·
                  by_cases h129 : b<129
                  ·
                    have he : b=128 := by omega
                    subst b
                    change blockCheck caseLookup (64*128) Case1579.rowBlock00128=true
                    exact block_00128
                  ·
                    have he : b=129 := by omega
                    subst b
                    change blockCheck caseLookup (64*129) Case1579.rowBlock00129=true
                    exact block_00129
                ·
                  by_cases h131 : b<131
                  ·
                    have he : b=130 := by omega
                    subst b
                    change blockCheck caseLookup (64*130) Case1579.rowBlock00130=true
                    exact block_00130
                  ·
                    have he : b=131 := by omega
                    subst b
                    change blockCheck caseLookup (64*131) Case1579.rowBlock00131=true
                    exact block_00131
              ·
                by_cases h134 : b<134
                ·
                  by_cases h133 : b<133
                  ·
                    have he : b=132 := by omega
                    subst b
                    change blockCheck caseLookup (64*132) Case1579.rowBlock00132=true
                    exact block_00132
                  ·
                    have he : b=133 := by omega
                    subst b
                    change blockCheck caseLookup (64*133) Case1579.rowBlock00133=true
                    exact block_00133
                ·
                  by_cases h135 : b<135
                  ·
                    have he : b=134 := by omega
                    subst b
                    change blockCheck caseLookup (64*134) Case1579.rowBlock00134=true
                    exact block_00134
                  ·
                    by_cases h136 : b<136
                    ·
                      have he : b=135 := by omega
                      subst b
                      change blockCheck caseLookup (64*135) Case1579.rowBlock00135=true
                      exact block_00135
                    ·
                      have he : b=136 := by omega
                      subst b
                      change blockCheck caseLookup (64*136) Case1579.rowBlock00136=true
                      exact block_00136
    ·
      by_cases h206 : b<206
      ·
        by_cases h171 : b<171
        ·
          by_cases h154 : b<154
          ·
            by_cases h145 : b<145
            ·
              by_cases h141 : b<141
              ·
                by_cases h139 : b<139
                ·
                  by_cases h138 : b<138
                  ·
                    have he : b=137 := by omega
                    subst b
                    change blockCheck caseLookup (64*137) Case1579.rowBlock00137=true
                    exact block_00137
                  ·
                    have he : b=138 := by omega
                    subst b
                    change blockCheck caseLookup (64*138) Case1579.rowBlock00138=true
                    exact block_00138
                ·
                  by_cases h140 : b<140
                  ·
                    have he : b=139 := by omega
                    subst b
                    change blockCheck caseLookup (64*139) Case1579.rowBlock00139=true
                    exact block_00139
                  ·
                    have he : b=140 := by omega
                    subst b
                    change blockCheck caseLookup (64*140) Case1579.rowBlock00140=true
                    exact block_00140
              ·
                by_cases h143 : b<143
                ·
                  by_cases h142 : b<142
                  ·
                    have he : b=141 := by omega
                    subst b
                    change blockCheck caseLookup (64*141) Case1579.rowBlock00141=true
                    exact block_00141
                  ·
                    have he : b=142 := by omega
                    subst b
                    change blockCheck caseLookup (64*142) Case1579.rowBlock00142=true
                    exact block_00142
                ·
                  by_cases h144 : b<144
                  ·
                    have he : b=143 := by omega
                    subst b
                    change blockCheck caseLookup (64*143) Case1579.rowBlock00143=true
                    exact block_00143
                  ·
                    have he : b=144 := by omega
                    subst b
                    change blockCheck caseLookup (64*144) Case1579.rowBlock00144=true
                    exact block_00144
            ·
              by_cases h149 : b<149
              ·
                by_cases h147 : b<147
                ·
                  by_cases h146 : b<146
                  ·
                    have he : b=145 := by omega
                    subst b
                    change blockCheck caseLookup (64*145) Case1579.rowBlock00145=true
                    exact block_00145
                  ·
                    have he : b=146 := by omega
                    subst b
                    change blockCheck caseLookup (64*146) Case1579.rowBlock00146=true
                    exact block_00146
                ·
                  by_cases h148 : b<148
                  ·
                    have he : b=147 := by omega
                    subst b
                    change blockCheck caseLookup (64*147) Case1579.rowBlock00147=true
                    exact block_00147
                  ·
                    have he : b=148 := by omega
                    subst b
                    change blockCheck caseLookup (64*148) Case1579.rowBlock00148=true
                    exact block_00148
              ·
                by_cases h151 : b<151
                ·
                  by_cases h150 : b<150
                  ·
                    have he : b=149 := by omega
                    subst b
                    change blockCheck caseLookup (64*149) Case1579.rowBlock00149=true
                    exact block_00149
                  ·
                    have he : b=150 := by omega
                    subst b
                    change blockCheck caseLookup (64*150) Case1579.rowBlock00150=true
                    exact block_00150
                ·
                  by_cases h152 : b<152
                  ·
                    have he : b=151 := by omega
                    subst b
                    change blockCheck caseLookup (64*151) Case1579.rowBlock00151=true
                    exact block_00151
                  ·
                    by_cases h153 : b<153
                    ·
                      have he : b=152 := by omega
                      subst b
                      change blockCheck caseLookup (64*152) Case1579.rowBlock00152=true
                      exact block_00152
                    ·
                      have he : b=153 := by omega
                      subst b
                      change blockCheck caseLookup (64*153) Case1579.rowBlock00153=true
                      exact block_00153
          ·
            by_cases h162 : b<162
            ·
              by_cases h158 : b<158
              ·
                by_cases h156 : b<156
                ·
                  by_cases h155 : b<155
                  ·
                    have he : b=154 := by omega
                    subst b
                    change blockCheck caseLookup (64*154) Case1579.rowBlock00154=true
                    exact block_00154
                  ·
                    have he : b=155 := by omega
                    subst b
                    change blockCheck caseLookup (64*155) Case1579.rowBlock00155=true
                    exact block_00155
                ·
                  by_cases h157 : b<157
                  ·
                    have he : b=156 := by omega
                    subst b
                    change blockCheck caseLookup (64*156) Case1579.rowBlock00156=true
                    exact block_00156
                  ·
                    have he : b=157 := by omega
                    subst b
                    change blockCheck caseLookup (64*157) Case1579.rowBlock00157=true
                    exact block_00157
              ·
                by_cases h160 : b<160
                ·
                  by_cases h159 : b<159
                  ·
                    have he : b=158 := by omega
                    subst b
                    change blockCheck caseLookup (64*158) Case1579.rowBlock00158=true
                    exact block_00158
                  ·
                    have he : b=159 := by omega
                    subst b
                    change blockCheck caseLookup (64*159) Case1579.rowBlock00159=true
                    exact block_00159
                ·
                  by_cases h161 : b<161
                  ·
                    have he : b=160 := by omega
                    subst b
                    change blockCheck caseLookup (64*160) Case1579.rowBlock00160=true
                    exact block_00160
                  ·
                    have he : b=161 := by omega
                    subst b
                    change blockCheck caseLookup (64*161) Case1579.rowBlock00161=true
                    exact block_00161
            ·
              by_cases h166 : b<166
              ·
                by_cases h164 : b<164
                ·
                  by_cases h163 : b<163
                  ·
                    have he : b=162 := by omega
                    subst b
                    change blockCheck caseLookup (64*162) Case1579.rowBlock00162=true
                    exact block_00162
                  ·
                    have he : b=163 := by omega
                    subst b
                    change blockCheck caseLookup (64*163) Case1579.rowBlock00163=true
                    exact block_00163
                ·
                  by_cases h165 : b<165
                  ·
                    have he : b=164 := by omega
                    subst b
                    change blockCheck caseLookup (64*164) Case1579.rowBlock00164=true
                    exact block_00164
                  ·
                    have he : b=165 := by omega
                    subst b
                    change blockCheck caseLookup (64*165) Case1579.rowBlock00165=true
                    exact block_00165
              ·
                by_cases h168 : b<168
                ·
                  by_cases h167 : b<167
                  ·
                    have he : b=166 := by omega
                    subst b
                    change blockCheck caseLookup (64*166) Case1579.rowBlock00166=true
                    exact block_00166
                  ·
                    have he : b=167 := by omega
                    subst b
                    change blockCheck caseLookup (64*167) Case1579.rowBlock00167=true
                    exact block_00167
                ·
                  by_cases h169 : b<169
                  ·
                    have he : b=168 := by omega
                    subst b
                    change blockCheck caseLookup (64*168) Case1579.rowBlock00168=true
                    exact block_00168
                  ·
                    by_cases h170 : b<170
                    ·
                      have he : b=169 := by omega
                      subst b
                      change blockCheck caseLookup (64*169) Case1579.rowBlock00169=true
                      exact block_00169
                    ·
                      have he : b=170 := by omega
                      subst b
                      change blockCheck caseLookup (64*170) Case1579.rowBlock00170=true
                      exact block_00170
        ·
          by_cases h188 : b<188
          ·
            by_cases h179 : b<179
            ·
              by_cases h175 : b<175
              ·
                by_cases h173 : b<173
                ·
                  by_cases h172 : b<172
                  ·
                    have he : b=171 := by omega
                    subst b
                    change blockCheck caseLookup (64*171) Case1579.rowBlock00171=true
                    exact block_00171
                  ·
                    have he : b=172 := by omega
                    subst b
                    change blockCheck caseLookup (64*172) Case1579.rowBlock00172=true
                    exact block_00172
                ·
                  by_cases h174 : b<174
                  ·
                    have he : b=173 := by omega
                    subst b
                    change blockCheck caseLookup (64*173) Case1579.rowBlock00173=true
                    exact block_00173
                  ·
                    have he : b=174 := by omega
                    subst b
                    change blockCheck caseLookup (64*174) Case1579.rowBlock00174=true
                    exact block_00174
              ·
                by_cases h177 : b<177
                ·
                  by_cases h176 : b<176
                  ·
                    have he : b=175 := by omega
                    subst b
                    change blockCheck caseLookup (64*175) Case1579.rowBlock00175=true
                    exact block_00175
                  ·
                    have he : b=176 := by omega
                    subst b
                    change blockCheck caseLookup (64*176) Case1579.rowBlock00176=true
                    exact block_00176
                ·
                  by_cases h178 : b<178
                  ·
                    have he : b=177 := by omega
                    subst b
                    change blockCheck caseLookup (64*177) Case1579.rowBlock00177=true
                    exact block_00177
                  ·
                    have he : b=178 := by omega
                    subst b
                    change blockCheck caseLookup (64*178) Case1579.rowBlock00178=true
                    exact block_00178
            ·
              by_cases h183 : b<183
              ·
                by_cases h181 : b<181
                ·
                  by_cases h180 : b<180
                  ·
                    have he : b=179 := by omega
                    subst b
                    change blockCheck caseLookup (64*179) Case1579.rowBlock00179=true
                    exact block_00179
                  ·
                    have he : b=180 := by omega
                    subst b
                    change blockCheck caseLookup (64*180) Case1579.rowBlock00180=true
                    exact block_00180
                ·
                  by_cases h182 : b<182
                  ·
                    have he : b=181 := by omega
                    subst b
                    change blockCheck caseLookup (64*181) Case1579.rowBlock00181=true
                    exact block_00181
                  ·
                    have he : b=182 := by omega
                    subst b
                    change blockCheck caseLookup (64*182) Case1579.rowBlock00182=true
                    exact block_00182
              ·
                by_cases h185 : b<185
                ·
                  by_cases h184 : b<184
                  ·
                    have he : b=183 := by omega
                    subst b
                    change blockCheck caseLookup (64*183) Case1579.rowBlock00183=true
                    exact block_00183
                  ·
                    have he : b=184 := by omega
                    subst b
                    change blockCheck caseLookup (64*184) Case1579.rowBlock00184=true
                    exact block_00184
                ·
                  by_cases h186 : b<186
                  ·
                    have he : b=185 := by omega
                    subst b
                    change blockCheck caseLookup (64*185) Case1579.rowBlock00185=true
                    exact block_00185
                  ·
                    by_cases h187 : b<187
                    ·
                      have he : b=186 := by omega
                      subst b
                      change blockCheck caseLookup (64*186) Case1579.rowBlock00186=true
                      exact block_00186
                    ·
                      have he : b=187 := by omega
                      subst b
                      change blockCheck caseLookup (64*187) Case1579.rowBlock00187=true
                      exact block_00187
          ·
            by_cases h197 : b<197
            ·
              by_cases h192 : b<192
              ·
                by_cases h190 : b<190
                ·
                  by_cases h189 : b<189
                  ·
                    have he : b=188 := by omega
                    subst b
                    change blockCheck caseLookup (64*188) Case1579.rowBlock00188=true
                    exact block_00188
                  ·
                    have he : b=189 := by omega
                    subst b
                    change blockCheck caseLookup (64*189) Case1579.rowBlock00189=true
                    exact block_00189
                ·
                  by_cases h191 : b<191
                  ·
                    have he : b=190 := by omega
                    subst b
                    change blockCheck caseLookup (64*190) Case1579.rowBlock00190=true
                    exact block_00190
                  ·
                    have he : b=191 := by omega
                    subst b
                    change blockCheck caseLookup (64*191) Case1579.rowBlock00191=true
                    exact block_00191
              ·
                by_cases h194 : b<194
                ·
                  by_cases h193 : b<193
                  ·
                    have he : b=192 := by omega
                    subst b
                    change blockCheck caseLookup (64*192) Case1579.rowBlock00192=true
                    exact block_00192
                  ·
                    have he : b=193 := by omega
                    subst b
                    change blockCheck caseLookup (64*193) Case1579.rowBlock00193=true
                    exact block_00193
                ·
                  by_cases h195 : b<195
                  ·
                    have he : b=194 := by omega
                    subst b
                    change blockCheck caseLookup (64*194) Case1579.rowBlock00194=true
                    exact block_00194
                  ·
                    by_cases h196 : b<196
                    ·
                      have he : b=195 := by omega
                      subst b
                      change blockCheck caseLookup (64*195) Case1579.rowBlock00195=true
                      exact block_00195
                    ·
                      have he : b=196 := by omega
                      subst b
                      change blockCheck caseLookup (64*196) Case1579.rowBlock00196=true
                      exact block_00196
            ·
              by_cases h201 : b<201
              ·
                by_cases h199 : b<199
                ·
                  by_cases h198 : b<198
                  ·
                    have he : b=197 := by omega
                    subst b
                    change blockCheck caseLookup (64*197) Case1579.rowBlock00197=true
                    exact block_00197
                  ·
                    have he : b=198 := by omega
                    subst b
                    change blockCheck caseLookup (64*198) Case1579.rowBlock00198=true
                    exact block_00198
                ·
                  by_cases h200 : b<200
                  ·
                    have he : b=199 := by omega
                    subst b
                    change blockCheck caseLookup (64*199) Case1579.rowBlock00199=true
                    exact block_00199
                  ·
                    have he : b=200 := by omega
                    subst b
                    change blockCheck caseLookup (64*200) Case1579.rowBlock00200=true
                    exact block_00200
              ·
                by_cases h203 : b<203
                ·
                  by_cases h202 : b<202
                  ·
                    have he : b=201 := by omega
                    subst b
                    change blockCheck caseLookup (64*201) Case1579.rowBlock00201=true
                    exact block_00201
                  ·
                    have he : b=202 := by omega
                    subst b
                    change blockCheck caseLookup (64*202) Case1579.rowBlock00202=true
                    exact block_00202
                ·
                  by_cases h204 : b<204
                  ·
                    have he : b=203 := by omega
                    subst b
                    change blockCheck caseLookup (64*203) Case1579.rowBlock00203=true
                    exact block_00203
                  ·
                    by_cases h205 : b<205
                    ·
                      have he : b=204 := by omega
                      subst b
                      change blockCheck caseLookup (64*204) Case1579.rowBlock00204=true
                      exact block_00204
                    ·
                      have he : b=205 := by omega
                      subst b
                      change blockCheck caseLookup (64*205) Case1579.rowBlock00205=true
                      exact block_00205
      ·
        by_cases h240 : b<240
        ·
          by_cases h223 : b<223
          ·
            by_cases h214 : b<214
            ·
              by_cases h210 : b<210
              ·
                by_cases h208 : b<208
                ·
                  by_cases h207 : b<207
                  ·
                    have he : b=206 := by omega
                    subst b
                    change blockCheck caseLookup (64*206) Case1579.rowBlock00206=true
                    exact block_00206
                  ·
                    have he : b=207 := by omega
                    subst b
                    change blockCheck caseLookup (64*207) Case1579.rowBlock00207=true
                    exact block_00207
                ·
                  by_cases h209 : b<209
                  ·
                    have he : b=208 := by omega
                    subst b
                    change blockCheck caseLookup (64*208) Case1579.rowBlock00208=true
                    exact block_00208
                  ·
                    have he : b=209 := by omega
                    subst b
                    change blockCheck caseLookup (64*209) Case1579.rowBlock00209=true
                    exact block_00209
              ·
                by_cases h212 : b<212
                ·
                  by_cases h211 : b<211
                  ·
                    have he : b=210 := by omega
                    subst b
                    change blockCheck caseLookup (64*210) Case1579.rowBlock00210=true
                    exact block_00210
                  ·
                    have he : b=211 := by omega
                    subst b
                    change blockCheck caseLookup (64*211) Case1579.rowBlock00211=true
                    exact block_00211
                ·
                  by_cases h213 : b<213
                  ·
                    have he : b=212 := by omega
                    subst b
                    change blockCheck caseLookup (64*212) Case1579.rowBlock00212=true
                    exact block_00212
                  ·
                    have he : b=213 := by omega
                    subst b
                    change blockCheck caseLookup (64*213) Case1579.rowBlock00213=true
                    exact block_00213
            ·
              by_cases h218 : b<218
              ·
                by_cases h216 : b<216
                ·
                  by_cases h215 : b<215
                  ·
                    have he : b=214 := by omega
                    subst b
                    change blockCheck caseLookup (64*214) Case1579.rowBlock00214=true
                    exact block_00214
                  ·
                    have he : b=215 := by omega
                    subst b
                    change blockCheck caseLookup (64*215) Case1579.rowBlock00215=true
                    exact block_00215
                ·
                  by_cases h217 : b<217
                  ·
                    have he : b=216 := by omega
                    subst b
                    change blockCheck caseLookup (64*216) Case1579.rowBlock00216=true
                    exact block_00216
                  ·
                    have he : b=217 := by omega
                    subst b
                    change blockCheck caseLookup (64*217) Case1579.rowBlock00217=true
                    exact block_00217
              ·
                by_cases h220 : b<220
                ·
                  by_cases h219 : b<219
                  ·
                    have he : b=218 := by omega
                    subst b
                    change blockCheck caseLookup (64*218) Case1579.rowBlock00218=true
                    exact block_00218
                  ·
                    have he : b=219 := by omega
                    subst b
                    change blockCheck caseLookup (64*219) Case1579.rowBlock00219=true
                    exact block_00219
                ·
                  by_cases h221 : b<221
                  ·
                    have he : b=220 := by omega
                    subst b
                    change blockCheck caseLookup (64*220) Case1579.rowBlock00220=true
                    exact block_00220
                  ·
                    by_cases h222 : b<222
                    ·
                      have he : b=221 := by omega
                      subst b
                      change blockCheck caseLookup (64*221) Case1579.rowBlock00221=true
                      exact block_00221
                    ·
                      have he : b=222 := by omega
                      subst b
                      change blockCheck caseLookup (64*222) Case1579.rowBlock00222=true
                      exact block_00222
          ·
            by_cases h231 : b<231
            ·
              by_cases h227 : b<227
              ·
                by_cases h225 : b<225
                ·
                  by_cases h224 : b<224
                  ·
                    have he : b=223 := by omega
                    subst b
                    change blockCheck caseLookup (64*223) Case1579.rowBlock00223=true
                    exact block_00223
                  ·
                    have he : b=224 := by omega
                    subst b
                    change blockCheck caseLookup (64*224) Case1579.rowBlock00224=true
                    exact block_00224
                ·
                  by_cases h226 : b<226
                  ·
                    have he : b=225 := by omega
                    subst b
                    change blockCheck caseLookup (64*225) Case1579.rowBlock00225=true
                    exact block_00225
                  ·
                    have he : b=226 := by omega
                    subst b
                    change blockCheck caseLookup (64*226) Case1579.rowBlock00226=true
                    exact block_00226
              ·
                by_cases h229 : b<229
                ·
                  by_cases h228 : b<228
                  ·
                    have he : b=227 := by omega
                    subst b
                    change blockCheck caseLookup (64*227) Case1579.rowBlock00227=true
                    exact block_00227
                  ·
                    have he : b=228 := by omega
                    subst b
                    change blockCheck caseLookup (64*228) Case1579.rowBlock00228=true
                    exact block_00228
                ·
                  by_cases h230 : b<230
                  ·
                    have he : b=229 := by omega
                    subst b
                    change blockCheck caseLookup (64*229) Case1579.rowBlock00229=true
                    exact block_00229
                  ·
                    have he : b=230 := by omega
                    subst b
                    change blockCheck caseLookup (64*230) Case1579.rowBlock00230=true
                    exact block_00230
            ·
              by_cases h235 : b<235
              ·
                by_cases h233 : b<233
                ·
                  by_cases h232 : b<232
                  ·
                    have he : b=231 := by omega
                    subst b
                    change blockCheck caseLookup (64*231) Case1579.rowBlock00231=true
                    exact block_00231
                  ·
                    have he : b=232 := by omega
                    subst b
                    change blockCheck caseLookup (64*232) Case1579.rowBlock00232=true
                    exact block_00232
                ·
                  by_cases h234 : b<234
                  ·
                    have he : b=233 := by omega
                    subst b
                    change blockCheck caseLookup (64*233) Case1579.rowBlock00233=true
                    exact block_00233
                  ·
                    have he : b=234 := by omega
                    subst b
                    change blockCheck caseLookup (64*234) Case1579.rowBlock00234=true
                    exact block_00234
              ·
                by_cases h237 : b<237
                ·
                  by_cases h236 : b<236
                  ·
                    have he : b=235 := by omega
                    subst b
                    change blockCheck caseLookup (64*235) Case1579.rowBlock00235=true
                    exact block_00235
                  ·
                    have he : b=236 := by omega
                    subst b
                    change blockCheck caseLookup (64*236) Case1579.rowBlock00236=true
                    exact block_00236
                ·
                  by_cases h238 : b<238
                  ·
                    have he : b=237 := by omega
                    subst b
                    change blockCheck caseLookup (64*237) Case1579.rowBlock00237=true
                    exact block_00237
                  ·
                    by_cases h239 : b<239
                    ·
                      have he : b=238 := by omega
                      subst b
                      change blockCheck caseLookup (64*238) Case1579.rowBlock00238=true
                      exact block_00238
                    ·
                      have he : b=239 := by omega
                      subst b
                      change blockCheck caseLookup (64*239) Case1579.rowBlock00239=true
                      exact block_00239
        ·
          by_cases h257 : b<257
          ·
            by_cases h248 : b<248
            ·
              by_cases h244 : b<244
              ·
                by_cases h242 : b<242
                ·
                  by_cases h241 : b<241
                  ·
                    have he : b=240 := by omega
                    subst b
                    change blockCheck caseLookup (64*240) Case1579.rowBlock00240=true
                    exact block_00240
                  ·
                    have he : b=241 := by omega
                    subst b
                    change blockCheck caseLookup (64*241) Case1579.rowBlock00241=true
                    exact block_00241
                ·
                  by_cases h243 : b<243
                  ·
                    have he : b=242 := by omega
                    subst b
                    change blockCheck caseLookup (64*242) Case1579.rowBlock00242=true
                    exact block_00242
                  ·
                    have he : b=243 := by omega
                    subst b
                    change blockCheck caseLookup (64*243) Case1579.rowBlock00243=true
                    exact block_00243
              ·
                by_cases h246 : b<246
                ·
                  by_cases h245 : b<245
                  ·
                    have he : b=244 := by omega
                    subst b
                    change blockCheck caseLookup (64*244) Case1579.rowBlock00244=true
                    exact block_00244
                  ·
                    have he : b=245 := by omega
                    subst b
                    change blockCheck caseLookup (64*245) Case1579.rowBlock00245=true
                    exact block_00245
                ·
                  by_cases h247 : b<247
                  ·
                    have he : b=246 := by omega
                    subst b
                    change blockCheck caseLookup (64*246) Case1579.rowBlock00246=true
                    exact block_00246
                  ·
                    have he : b=247 := by omega
                    subst b
                    change blockCheck caseLookup (64*247) Case1579.rowBlock00247=true
                    exact block_00247
            ·
              by_cases h252 : b<252
              ·
                by_cases h250 : b<250
                ·
                  by_cases h249 : b<249
                  ·
                    have he : b=248 := by omega
                    subst b
                    change blockCheck caseLookup (64*248) Case1579.rowBlock00248=true
                    exact block_00248
                  ·
                    have he : b=249 := by omega
                    subst b
                    change blockCheck caseLookup (64*249) Case1579.rowBlock00249=true
                    exact block_00249
                ·
                  by_cases h251 : b<251
                  ·
                    have he : b=250 := by omega
                    subst b
                    change blockCheck caseLookup (64*250) Case1579.rowBlock00250=true
                    exact block_00250
                  ·
                    have he : b=251 := by omega
                    subst b
                    change blockCheck caseLookup (64*251) Case1579.rowBlock00251=true
                    exact block_00251
              ·
                by_cases h254 : b<254
                ·
                  by_cases h253 : b<253
                  ·
                    have he : b=252 := by omega
                    subst b
                    change blockCheck caseLookup (64*252) Case1579.rowBlock00252=true
                    exact block_00252
                  ·
                    have he : b=253 := by omega
                    subst b
                    change blockCheck caseLookup (64*253) Case1579.rowBlock00253=true
                    exact block_00253
                ·
                  by_cases h255 : b<255
                  ·
                    have he : b=254 := by omega
                    subst b
                    change blockCheck caseLookup (64*254) Case1579.rowBlock00254=true
                    exact block_00254
                  ·
                    by_cases h256 : b<256
                    ·
                      have he : b=255 := by omega
                      subst b
                      change blockCheck caseLookup (64*255) Case1579.rowBlock00255=true
                      exact block_00255
                    ·
                      have he : b=256 := by omega
                      subst b
                      change blockCheck caseLookup (64*256) Case1579.rowBlock00256=true
                      exact block_00256
          ·
            by_cases h266 : b<266
            ·
              by_cases h261 : b<261
              ·
                by_cases h259 : b<259
                ·
                  by_cases h258 : b<258
                  ·
                    have he : b=257 := by omega
                    subst b
                    change blockCheck caseLookup (64*257) Case1579.rowBlock00257=true
                    exact block_00257
                  ·
                    have he : b=258 := by omega
                    subst b
                    change blockCheck caseLookup (64*258) Case1579.rowBlock00258=true
                    exact block_00258
                ·
                  by_cases h260 : b<260
                  ·
                    have he : b=259 := by omega
                    subst b
                    change blockCheck caseLookup (64*259) Case1579.rowBlock00259=true
                    exact block_00259
                  ·
                    have he : b=260 := by omega
                    subst b
                    change blockCheck caseLookup (64*260) Case1579.rowBlock00260=true
                    exact block_00260
              ·
                by_cases h263 : b<263
                ·
                  by_cases h262 : b<262
                  ·
                    have he : b=261 := by omega
                    subst b
                    change blockCheck caseLookup (64*261) Case1579.rowBlock00261=true
                    exact block_00261
                  ·
                    have he : b=262 := by omega
                    subst b
                    change blockCheck caseLookup (64*262) Case1579.rowBlock00262=true
                    exact block_00262
                ·
                  by_cases h264 : b<264
                  ·
                    have he : b=263 := by omega
                    subst b
                    change blockCheck caseLookup (64*263) Case1579.rowBlock00263=true
                    exact block_00263
                  ·
                    by_cases h265 : b<265
                    ·
                      have he : b=264 := by omega
                      subst b
                      change blockCheck caseLookup (64*264) Case1579.rowBlock00264=true
                      exact block_00264
                    ·
                      have he : b=265 := by omega
                      subst b
                      change blockCheck caseLookup (64*265) Case1579.rowBlock00265=true
                      exact block_00265
            ·
              by_cases h270 : b<270
              ·
                by_cases h268 : b<268
                ·
                  by_cases h267 : b<267
                  ·
                    have he : b=266 := by omega
                    subst b
                    change blockCheck caseLookup (64*266) Case1579.rowBlock00266=true
                    exact block_00266
                  ·
                    have he : b=267 := by omega
                    subst b
                    change blockCheck caseLookup (64*267) Case1579.rowBlock00267=true
                    exact block_00267
                ·
                  by_cases h269 : b<269
                  ·
                    have he : b=268 := by omega
                    subst b
                    change blockCheck caseLookup (64*268) Case1579.rowBlock00268=true
                    exact block_00268
                  ·
                    have he : b=269 := by omega
                    subst b
                    change blockCheck caseLookup (64*269) Case1579.rowBlock00269=true
                    exact block_00269
              ·
                by_cases h272 : b<272
                ·
                  by_cases h271 : b<271
                  ·
                    have he : b=270 := by omega
                    subst b
                    change blockCheck caseLookup (64*270) Case1579.rowBlock00270=true
                    exact block_00270
                  ·
                    have he : b=271 := by omega
                    subst b
                    change blockCheck caseLookup (64*271) Case1579.rowBlock00271=true
                    exact block_00271
                ·
                  by_cases h273 : b<273
                  ·
                    have he : b=272 := by omega
                    subst b
                    change blockCheck caseLookup (64*272) Case1579.rowBlock00272=true
                    exact block_00272
                  ·
                    by_cases h274 : b<274
                    ·
                      have he : b=273 := by omega
                      subst b
                      change blockCheck caseLookup (64*273) Case1579.rowBlock00273=true
                      exact block_00273
                    ·
                      have he : b=274 := by omega
                      subst b
                      change blockCheck caseLookup (64*274) Case1579.rowBlock00274=true
                      exact block_00274
  ·
    by_cases h413 : b<413
    ·
      by_cases h344 : b<344
      ·
        by_cases h309 : b<309
        ·
          by_cases h292 : b<292
          ·
            by_cases h283 : b<283
            ·
              by_cases h279 : b<279
              ·
                by_cases h277 : b<277
                ·
                  by_cases h276 : b<276
                  ·
                    have he : b=275 := by omega
                    subst b
                    change blockCheck caseLookup (64*275) Case1579.rowBlock00275=true
                    exact block_00275
                  ·
                    have he : b=276 := by omega
                    subst b
                    change blockCheck caseLookup (64*276) Case1579.rowBlock00276=true
                    exact block_00276
                ·
                  by_cases h278 : b<278
                  ·
                    have he : b=277 := by omega
                    subst b
                    change blockCheck caseLookup (64*277) Case1579.rowBlock00277=true
                    exact block_00277
                  ·
                    have he : b=278 := by omega
                    subst b
                    change blockCheck caseLookup (64*278) Case1579.rowBlock00278=true
                    exact block_00278
              ·
                by_cases h281 : b<281
                ·
                  by_cases h280 : b<280
                  ·
                    have he : b=279 := by omega
                    subst b
                    change blockCheck caseLookup (64*279) Case1579.rowBlock00279=true
                    exact block_00279
                  ·
                    have he : b=280 := by omega
                    subst b
                    change blockCheck caseLookup (64*280) Case1579.rowBlock00280=true
                    exact block_00280
                ·
                  by_cases h282 : b<282
                  ·
                    have he : b=281 := by omega
                    subst b
                    change blockCheck caseLookup (64*281) Case1579.rowBlock00281=true
                    exact block_00281
                  ·
                    have he : b=282 := by omega
                    subst b
                    change blockCheck caseLookup (64*282) Case1579.rowBlock00282=true
                    exact block_00282
            ·
              by_cases h287 : b<287
              ·
                by_cases h285 : b<285
                ·
                  by_cases h284 : b<284
                  ·
                    have he : b=283 := by omega
                    subst b
                    change blockCheck caseLookup (64*283) Case1579.rowBlock00283=true
                    exact block_00283
                  ·
                    have he : b=284 := by omega
                    subst b
                    change blockCheck caseLookup (64*284) Case1579.rowBlock00284=true
                    exact block_00284
                ·
                  by_cases h286 : b<286
                  ·
                    have he : b=285 := by omega
                    subst b
                    change blockCheck caseLookup (64*285) Case1579.rowBlock00285=true
                    exact block_00285
                  ·
                    have he : b=286 := by omega
                    subst b
                    change blockCheck caseLookup (64*286) Case1579.rowBlock00286=true
                    exact block_00286
              ·
                by_cases h289 : b<289
                ·
                  by_cases h288 : b<288
                  ·
                    have he : b=287 := by omega
                    subst b
                    change blockCheck caseLookup (64*287) Case1579.rowBlock00287=true
                    exact block_00287
                  ·
                    have he : b=288 := by omega
                    subst b
                    change blockCheck caseLookup (64*288) Case1579.rowBlock00288=true
                    exact block_00288
                ·
                  by_cases h290 : b<290
                  ·
                    have he : b=289 := by omega
                    subst b
                    change blockCheck caseLookup (64*289) Case1579.rowBlock00289=true
                    exact block_00289
                  ·
                    by_cases h291 : b<291
                    ·
                      have he : b=290 := by omega
                      subst b
                      change blockCheck caseLookup (64*290) Case1579.rowBlock00290=true
                      exact block_00290
                    ·
                      have he : b=291 := by omega
                      subst b
                      change blockCheck caseLookup (64*291) Case1579.rowBlock00291=true
                      exact block_00291
          ·
            by_cases h300 : b<300
            ·
              by_cases h296 : b<296
              ·
                by_cases h294 : b<294
                ·
                  by_cases h293 : b<293
                  ·
                    have he : b=292 := by omega
                    subst b
                    change blockCheck caseLookup (64*292) Case1579.rowBlock00292=true
                    exact block_00292
                  ·
                    have he : b=293 := by omega
                    subst b
                    change blockCheck caseLookup (64*293) Case1579.rowBlock00293=true
                    exact block_00293
                ·
                  by_cases h295 : b<295
                  ·
                    have he : b=294 := by omega
                    subst b
                    change blockCheck caseLookup (64*294) Case1579.rowBlock00294=true
                    exact block_00294
                  ·
                    have he : b=295 := by omega
                    subst b
                    change blockCheck caseLookup (64*295) Case1579.rowBlock00295=true
                    exact block_00295
              ·
                by_cases h298 : b<298
                ·
                  by_cases h297 : b<297
                  ·
                    have he : b=296 := by omega
                    subst b
                    change blockCheck caseLookup (64*296) Case1579.rowBlock00296=true
                    exact block_00296
                  ·
                    have he : b=297 := by omega
                    subst b
                    change blockCheck caseLookup (64*297) Case1579.rowBlock00297=true
                    exact block_00297
                ·
                  by_cases h299 : b<299
                  ·
                    have he : b=298 := by omega
                    subst b
                    change blockCheck caseLookup (64*298) Case1579.rowBlock00298=true
                    exact block_00298
                  ·
                    have he : b=299 := by omega
                    subst b
                    change blockCheck caseLookup (64*299) Case1579.rowBlock00299=true
                    exact block_00299
            ·
              by_cases h304 : b<304
              ·
                by_cases h302 : b<302
                ·
                  by_cases h301 : b<301
                  ·
                    have he : b=300 := by omega
                    subst b
                    change blockCheck caseLookup (64*300) Case1579.rowBlock00300=true
                    exact block_00300
                  ·
                    have he : b=301 := by omega
                    subst b
                    change blockCheck caseLookup (64*301) Case1579.rowBlock00301=true
                    exact block_00301
                ·
                  by_cases h303 : b<303
                  ·
                    have he : b=302 := by omega
                    subst b
                    change blockCheck caseLookup (64*302) Case1579.rowBlock00302=true
                    exact block_00302
                  ·
                    have he : b=303 := by omega
                    subst b
                    change blockCheck caseLookup (64*303) Case1579.rowBlock00303=true
                    exact block_00303
              ·
                by_cases h306 : b<306
                ·
                  by_cases h305 : b<305
                  ·
                    have he : b=304 := by omega
                    subst b
                    change blockCheck caseLookup (64*304) Case1579.rowBlock00304=true
                    exact block_00304
                  ·
                    have he : b=305 := by omega
                    subst b
                    change blockCheck caseLookup (64*305) Case1579.rowBlock00305=true
                    exact block_00305
                ·
                  by_cases h307 : b<307
                  ·
                    have he : b=306 := by omega
                    subst b
                    change blockCheck caseLookup (64*306) Case1579.rowBlock00306=true
                    exact block_00306
                  ·
                    by_cases h308 : b<308
                    ·
                      have he : b=307 := by omega
                      subst b
                      change blockCheck caseLookup (64*307) Case1579.rowBlock00307=true
                      exact block_00307
                    ·
                      have he : b=308 := by omega
                      subst b
                      change blockCheck caseLookup (64*308) Case1579.rowBlock00308=true
                      exact block_00308
        ·
          by_cases h326 : b<326
          ·
            by_cases h317 : b<317
            ·
              by_cases h313 : b<313
              ·
                by_cases h311 : b<311
                ·
                  by_cases h310 : b<310
                  ·
                    have he : b=309 := by omega
                    subst b
                    change blockCheck caseLookup (64*309) Case1579.rowBlock00309=true
                    exact block_00309
                  ·
                    have he : b=310 := by omega
                    subst b
                    change blockCheck caseLookup (64*310) Case1579.rowBlock00310=true
                    exact block_00310
                ·
                  by_cases h312 : b<312
                  ·
                    have he : b=311 := by omega
                    subst b
                    change blockCheck caseLookup (64*311) Case1579.rowBlock00311=true
                    exact block_00311
                  ·
                    have he : b=312 := by omega
                    subst b
                    change blockCheck caseLookup (64*312) Case1579.rowBlock00312=true
                    exact block_00312
              ·
                by_cases h315 : b<315
                ·
                  by_cases h314 : b<314
                  ·
                    have he : b=313 := by omega
                    subst b
                    change blockCheck caseLookup (64*313) Case1579.rowBlock00313=true
                    exact block_00313
                  ·
                    have he : b=314 := by omega
                    subst b
                    change blockCheck caseLookup (64*314) Case1579.rowBlock00314=true
                    exact block_00314
                ·
                  by_cases h316 : b<316
                  ·
                    have he : b=315 := by omega
                    subst b
                    change blockCheck caseLookup (64*315) Case1579.rowBlock00315=true
                    exact block_00315
                  ·
                    have he : b=316 := by omega
                    subst b
                    change blockCheck caseLookup (64*316) Case1579.rowBlock00316=true
                    exact block_00316
            ·
              by_cases h321 : b<321
              ·
                by_cases h319 : b<319
                ·
                  by_cases h318 : b<318
                  ·
                    have he : b=317 := by omega
                    subst b
                    change blockCheck caseLookup (64*317) Case1579.rowBlock00317=true
                    exact block_00317
                  ·
                    have he : b=318 := by omega
                    subst b
                    change blockCheck caseLookup (64*318) Case1579.rowBlock00318=true
                    exact block_00318
                ·
                  by_cases h320 : b<320
                  ·
                    have he : b=319 := by omega
                    subst b
                    change blockCheck caseLookup (64*319) Case1579.rowBlock00319=true
                    exact block_00319
                  ·
                    have he : b=320 := by omega
                    subst b
                    change blockCheck caseLookup (64*320) Case1579.rowBlock00320=true
                    exact block_00320
              ·
                by_cases h323 : b<323
                ·
                  by_cases h322 : b<322
                  ·
                    have he : b=321 := by omega
                    subst b
                    change blockCheck caseLookup (64*321) Case1579.rowBlock00321=true
                    exact block_00321
                  ·
                    have he : b=322 := by omega
                    subst b
                    change blockCheck caseLookup (64*322) Case1579.rowBlock00322=true
                    exact block_00322
                ·
                  by_cases h324 : b<324
                  ·
                    have he : b=323 := by omega
                    subst b
                    change blockCheck caseLookup (64*323) Case1579.rowBlock00323=true
                    exact block_00323
                  ·
                    by_cases h325 : b<325
                    ·
                      have he : b=324 := by omega
                      subst b
                      change blockCheck caseLookup (64*324) Case1579.rowBlock00324=true
                      exact block_00324
                    ·
                      have he : b=325 := by omega
                      subst b
                      change blockCheck caseLookup (64*325) Case1579.rowBlock00325=true
                      exact block_00325
          ·
            by_cases h335 : b<335
            ·
              by_cases h330 : b<330
              ·
                by_cases h328 : b<328
                ·
                  by_cases h327 : b<327
                  ·
                    have he : b=326 := by omega
                    subst b
                    change blockCheck caseLookup (64*326) Case1579.rowBlock00326=true
                    exact block_00326
                  ·
                    have he : b=327 := by omega
                    subst b
                    change blockCheck caseLookup (64*327) Case1579.rowBlock00327=true
                    exact block_00327
                ·
                  by_cases h329 : b<329
                  ·
                    have he : b=328 := by omega
                    subst b
                    change blockCheck caseLookup (64*328) Case1579.rowBlock00328=true
                    exact block_00328
                  ·
                    have he : b=329 := by omega
                    subst b
                    change blockCheck caseLookup (64*329) Case1579.rowBlock00329=true
                    exact block_00329
              ·
                by_cases h332 : b<332
                ·
                  by_cases h331 : b<331
                  ·
                    have he : b=330 := by omega
                    subst b
                    change blockCheck caseLookup (64*330) Case1579.rowBlock00330=true
                    exact block_00330
                  ·
                    have he : b=331 := by omega
                    subst b
                    change blockCheck caseLookup (64*331) Case1579.rowBlock00331=true
                    exact block_00331
                ·
                  by_cases h333 : b<333
                  ·
                    have he : b=332 := by omega
                    subst b
                    change blockCheck caseLookup (64*332) Case1579.rowBlock00332=true
                    exact block_00332
                  ·
                    by_cases h334 : b<334
                    ·
                      have he : b=333 := by omega
                      subst b
                      change blockCheck caseLookup (64*333) Case1579.rowBlock00333=true
                      exact block_00333
                    ·
                      have he : b=334 := by omega
                      subst b
                      change blockCheck caseLookup (64*334) Case1579.rowBlock00334=true
                      exact block_00334
            ·
              by_cases h339 : b<339
              ·
                by_cases h337 : b<337
                ·
                  by_cases h336 : b<336
                  ·
                    have he : b=335 := by omega
                    subst b
                    change blockCheck caseLookup (64*335) Case1579.rowBlock00335=true
                    exact block_00335
                  ·
                    have he : b=336 := by omega
                    subst b
                    change blockCheck caseLookup (64*336) Case1579.rowBlock00336=true
                    exact block_00336
                ·
                  by_cases h338 : b<338
                  ·
                    have he : b=337 := by omega
                    subst b
                    change blockCheck caseLookup (64*337) Case1579.rowBlock00337=true
                    exact block_00337
                  ·
                    have he : b=338 := by omega
                    subst b
                    change blockCheck caseLookup (64*338) Case1579.rowBlock00338=true
                    exact block_00338
              ·
                by_cases h341 : b<341
                ·
                  by_cases h340 : b<340
                  ·
                    have he : b=339 := by omega
                    subst b
                    change blockCheck caseLookup (64*339) Case1579.rowBlock00339=true
                    exact block_00339
                  ·
                    have he : b=340 := by omega
                    subst b
                    change blockCheck caseLookup (64*340) Case1579.rowBlock00340=true
                    exact block_00340
                ·
                  by_cases h342 : b<342
                  ·
                    have he : b=341 := by omega
                    subst b
                    change blockCheck caseLookup (64*341) Case1579.rowBlock00341=true
                    exact block_00341
                  ·
                    by_cases h343 : b<343
                    ·
                      have he : b=342 := by omega
                      subst b
                      change blockCheck caseLookup (64*342) Case1579.rowBlock00342=true
                      exact block_00342
                    ·
                      have he : b=343 := by omega
                      subst b
                      change blockCheck caseLookup (64*343) Case1579.rowBlock00343=true
                      exact block_00343
      ·
        by_cases h378 : b<378
        ·
          by_cases h361 : b<361
          ·
            by_cases h352 : b<352
            ·
              by_cases h348 : b<348
              ·
                by_cases h346 : b<346
                ·
                  by_cases h345 : b<345
                  ·
                    have he : b=344 := by omega
                    subst b
                    change blockCheck caseLookup (64*344) Case1579.rowBlock00344=true
                    exact block_00344
                  ·
                    have he : b=345 := by omega
                    subst b
                    change blockCheck caseLookup (64*345) Case1579.rowBlock00345=true
                    exact block_00345
                ·
                  by_cases h347 : b<347
                  ·
                    have he : b=346 := by omega
                    subst b
                    change blockCheck caseLookup (64*346) Case1579.rowBlock00346=true
                    exact block_00346
                  ·
                    have he : b=347 := by omega
                    subst b
                    change blockCheck caseLookup (64*347) Case1579.rowBlock00347=true
                    exact block_00347
              ·
                by_cases h350 : b<350
                ·
                  by_cases h349 : b<349
                  ·
                    have he : b=348 := by omega
                    subst b
                    change blockCheck caseLookup (64*348) Case1579.rowBlock00348=true
                    exact block_00348
                  ·
                    have he : b=349 := by omega
                    subst b
                    change blockCheck caseLookup (64*349) Case1579.rowBlock00349=true
                    exact block_00349
                ·
                  by_cases h351 : b<351
                  ·
                    have he : b=350 := by omega
                    subst b
                    change blockCheck caseLookup (64*350) Case1579.rowBlock00350=true
                    exact block_00350
                  ·
                    have he : b=351 := by omega
                    subst b
                    change blockCheck caseLookup (64*351) Case1579.rowBlock00351=true
                    exact block_00351
            ·
              by_cases h356 : b<356
              ·
                by_cases h354 : b<354
                ·
                  by_cases h353 : b<353
                  ·
                    have he : b=352 := by omega
                    subst b
                    change blockCheck caseLookup (64*352) Case1579.rowBlock00352=true
                    exact block_00352
                  ·
                    have he : b=353 := by omega
                    subst b
                    change blockCheck caseLookup (64*353) Case1579.rowBlock00353=true
                    exact block_00353
                ·
                  by_cases h355 : b<355
                  ·
                    have he : b=354 := by omega
                    subst b
                    change blockCheck caseLookup (64*354) Case1579.rowBlock00354=true
                    exact block_00354
                  ·
                    have he : b=355 := by omega
                    subst b
                    change blockCheck caseLookup (64*355) Case1579.rowBlock00355=true
                    exact block_00355
              ·
                by_cases h358 : b<358
                ·
                  by_cases h357 : b<357
                  ·
                    have he : b=356 := by omega
                    subst b
                    change blockCheck caseLookup (64*356) Case1579.rowBlock00356=true
                    exact block_00356
                  ·
                    have he : b=357 := by omega
                    subst b
                    change blockCheck caseLookup (64*357) Case1579.rowBlock00357=true
                    exact block_00357
                ·
                  by_cases h359 : b<359
                  ·
                    have he : b=358 := by omega
                    subst b
                    change blockCheck caseLookup (64*358) Case1579.rowBlock00358=true
                    exact block_00358
                  ·
                    by_cases h360 : b<360
                    ·
                      have he : b=359 := by omega
                      subst b
                      change blockCheck caseLookup (64*359) Case1579.rowBlock00359=true
                      exact block_00359
                    ·
                      have he : b=360 := by omega
                      subst b
                      change blockCheck caseLookup (64*360) Case1579.rowBlock00360=true
                      exact block_00360
          ·
            by_cases h369 : b<369
            ·
              by_cases h365 : b<365
              ·
                by_cases h363 : b<363
                ·
                  by_cases h362 : b<362
                  ·
                    have he : b=361 := by omega
                    subst b
                    change blockCheck caseLookup (64*361) Case1579.rowBlock00361=true
                    exact block_00361
                  ·
                    have he : b=362 := by omega
                    subst b
                    change blockCheck caseLookup (64*362) Case1579.rowBlock00362=true
                    exact block_00362
                ·
                  by_cases h364 : b<364
                  ·
                    have he : b=363 := by omega
                    subst b
                    change blockCheck caseLookup (64*363) Case1579.rowBlock00363=true
                    exact block_00363
                  ·
                    have he : b=364 := by omega
                    subst b
                    change blockCheck caseLookup (64*364) Case1579.rowBlock00364=true
                    exact block_00364
              ·
                by_cases h367 : b<367
                ·
                  by_cases h366 : b<366
                  ·
                    have he : b=365 := by omega
                    subst b
                    change blockCheck caseLookup (64*365) Case1579.rowBlock00365=true
                    exact block_00365
                  ·
                    have he : b=366 := by omega
                    subst b
                    change blockCheck caseLookup (64*366) Case1579.rowBlock00366=true
                    exact block_00366
                ·
                  by_cases h368 : b<368
                  ·
                    have he : b=367 := by omega
                    subst b
                    change blockCheck caseLookup (64*367) Case1579.rowBlock00367=true
                    exact block_00367
                  ·
                    have he : b=368 := by omega
                    subst b
                    change blockCheck caseLookup (64*368) Case1579.rowBlock00368=true
                    exact block_00368
            ·
              by_cases h373 : b<373
              ·
                by_cases h371 : b<371
                ·
                  by_cases h370 : b<370
                  ·
                    have he : b=369 := by omega
                    subst b
                    change blockCheck caseLookup (64*369) Case1579.rowBlock00369=true
                    exact block_00369
                  ·
                    have he : b=370 := by omega
                    subst b
                    change blockCheck caseLookup (64*370) Case1579.rowBlock00370=true
                    exact block_00370
                ·
                  by_cases h372 : b<372
                  ·
                    have he : b=371 := by omega
                    subst b
                    change blockCheck caseLookup (64*371) Case1579.rowBlock00371=true
                    exact block_00371
                  ·
                    have he : b=372 := by omega
                    subst b
                    change blockCheck caseLookup (64*372) Case1579.rowBlock00372=true
                    exact block_00372
              ·
                by_cases h375 : b<375
                ·
                  by_cases h374 : b<374
                  ·
                    have he : b=373 := by omega
                    subst b
                    change blockCheck caseLookup (64*373) Case1579.rowBlock00373=true
                    exact block_00373
                  ·
                    have he : b=374 := by omega
                    subst b
                    change blockCheck caseLookup (64*374) Case1579.rowBlock00374=true
                    exact block_00374
                ·
                  by_cases h376 : b<376
                  ·
                    have he : b=375 := by omega
                    subst b
                    change blockCheck caseLookup (64*375) Case1579.rowBlock00375=true
                    exact block_00375
                  ·
                    by_cases h377 : b<377
                    ·
                      have he : b=376 := by omega
                      subst b
                      change blockCheck caseLookup (64*376) Case1579.rowBlock00376=true
                      exact block_00376
                    ·
                      have he : b=377 := by omega
                      subst b
                      change blockCheck caseLookup (64*377) Case1579.rowBlock00377=true
                      exact block_00377
        ·
          by_cases h395 : b<395
          ·
            by_cases h386 : b<386
            ·
              by_cases h382 : b<382
              ·
                by_cases h380 : b<380
                ·
                  by_cases h379 : b<379
                  ·
                    have he : b=378 := by omega
                    subst b
                    change blockCheck caseLookup (64*378) Case1579.rowBlock00378=true
                    exact block_00378
                  ·
                    have he : b=379 := by omega
                    subst b
                    change blockCheck caseLookup (64*379) Case1579.rowBlock00379=true
                    exact block_00379
                ·
                  by_cases h381 : b<381
                  ·
                    have he : b=380 := by omega
                    subst b
                    change blockCheck caseLookup (64*380) Case1579.rowBlock00380=true
                    exact block_00380
                  ·
                    have he : b=381 := by omega
                    subst b
                    change blockCheck caseLookup (64*381) Case1579.rowBlock00381=true
                    exact block_00381
              ·
                by_cases h384 : b<384
                ·
                  by_cases h383 : b<383
                  ·
                    have he : b=382 := by omega
                    subst b
                    change blockCheck caseLookup (64*382) Case1579.rowBlock00382=true
                    exact block_00382
                  ·
                    have he : b=383 := by omega
                    subst b
                    change blockCheck caseLookup (64*383) Case1579.rowBlock00383=true
                    exact block_00383
                ·
                  by_cases h385 : b<385
                  ·
                    have he : b=384 := by omega
                    subst b
                    change blockCheck caseLookup (64*384) Case1579.rowBlock00384=true
                    exact block_00384
                  ·
                    have he : b=385 := by omega
                    subst b
                    change blockCheck caseLookup (64*385) Case1579.rowBlock00385=true
                    exact block_00385
            ·
              by_cases h390 : b<390
              ·
                by_cases h388 : b<388
                ·
                  by_cases h387 : b<387
                  ·
                    have he : b=386 := by omega
                    subst b
                    change blockCheck caseLookup (64*386) Case1579.rowBlock00386=true
                    exact block_00386
                  ·
                    have he : b=387 := by omega
                    subst b
                    change blockCheck caseLookup (64*387) Case1579.rowBlock00387=true
                    exact block_00387
                ·
                  by_cases h389 : b<389
                  ·
                    have he : b=388 := by omega
                    subst b
                    change blockCheck caseLookup (64*388) Case1579.rowBlock00388=true
                    exact block_00388
                  ·
                    have he : b=389 := by omega
                    subst b
                    change blockCheck caseLookup (64*389) Case1579.rowBlock00389=true
                    exact block_00389
              ·
                by_cases h392 : b<392
                ·
                  by_cases h391 : b<391
                  ·
                    have he : b=390 := by omega
                    subst b
                    change blockCheck caseLookup (64*390) Case1579.rowBlock00390=true
                    exact block_00390
                  ·
                    have he : b=391 := by omega
                    subst b
                    change blockCheck caseLookup (64*391) Case1579.rowBlock00391=true
                    exact block_00391
                ·
                  by_cases h393 : b<393
                  ·
                    have he : b=392 := by omega
                    subst b
                    change blockCheck caseLookup (64*392) Case1579.rowBlock00392=true
                    exact block_00392
                  ·
                    by_cases h394 : b<394
                    ·
                      have he : b=393 := by omega
                      subst b
                      change blockCheck caseLookup (64*393) Case1579.rowBlock00393=true
                      exact block_00393
                    ·
                      have he : b=394 := by omega
                      subst b
                      change blockCheck caseLookup (64*394) Case1579.rowBlock00394=true
                      exact block_00394
          ·
            by_cases h404 : b<404
            ·
              by_cases h399 : b<399
              ·
                by_cases h397 : b<397
                ·
                  by_cases h396 : b<396
                  ·
                    have he : b=395 := by omega
                    subst b
                    change blockCheck caseLookup (64*395) Case1579.rowBlock00395=true
                    exact block_00395
                  ·
                    have he : b=396 := by omega
                    subst b
                    change blockCheck caseLookup (64*396) Case1579.rowBlock00396=true
                    exact block_00396
                ·
                  by_cases h398 : b<398
                  ·
                    have he : b=397 := by omega
                    subst b
                    change blockCheck caseLookup (64*397) Case1579.rowBlock00397=true
                    exact block_00397
                  ·
                    have he : b=398 := by omega
                    subst b
                    change blockCheck caseLookup (64*398) Case1579.rowBlock00398=true
                    exact block_00398
              ·
                by_cases h401 : b<401
                ·
                  by_cases h400 : b<400
                  ·
                    have he : b=399 := by omega
                    subst b
                    change blockCheck caseLookup (64*399) Case1579.rowBlock00399=true
                    exact block_00399
                  ·
                    have he : b=400 := by omega
                    subst b
                    change blockCheck caseLookup (64*400) Case1579.rowBlock00400=true
                    exact block_00400
                ·
                  by_cases h402 : b<402
                  ·
                    have he : b=401 := by omega
                    subst b
                    change blockCheck caseLookup (64*401) Case1579.rowBlock00401=true
                    exact block_00401
                  ·
                    by_cases h403 : b<403
                    ·
                      have he : b=402 := by omega
                      subst b
                      change blockCheck caseLookup (64*402) Case1579.rowBlock00402=true
                      exact block_00402
                    ·
                      have he : b=403 := by omega
                      subst b
                      change blockCheck caseLookup (64*403) Case1579.rowBlock00403=true
                      exact block_00403
            ·
              by_cases h408 : b<408
              ·
                by_cases h406 : b<406
                ·
                  by_cases h405 : b<405
                  ·
                    have he : b=404 := by omega
                    subst b
                    change blockCheck caseLookup (64*404) Case1579.rowBlock00404=true
                    exact block_00404
                  ·
                    have he : b=405 := by omega
                    subst b
                    change blockCheck caseLookup (64*405) Case1579.rowBlock00405=true
                    exact block_00405
                ·
                  by_cases h407 : b<407
                  ·
                    have he : b=406 := by omega
                    subst b
                    change blockCheck caseLookup (64*406) Case1579.rowBlock00406=true
                    exact block_00406
                  ·
                    have he : b=407 := by omega
                    subst b
                    change blockCheck caseLookup (64*407) Case1579.rowBlock00407=true
                    exact block_00407
              ·
                by_cases h410 : b<410
                ·
                  by_cases h409 : b<409
                  ·
                    have he : b=408 := by omega
                    subst b
                    change blockCheck caseLookup (64*408) Case1579.rowBlock00408=true
                    exact block_00408
                  ·
                    have he : b=409 := by omega
                    subst b
                    change blockCheck caseLookup (64*409) Case1579.rowBlock00409=true
                    exact block_00409
                ·
                  by_cases h411 : b<411
                  ·
                    have he : b=410 := by omega
                    subst b
                    change blockCheck caseLookup (64*410) Case1579.rowBlock00410=true
                    exact block_00410
                  ·
                    by_cases h412 : b<412
                    ·
                      have he : b=411 := by omega
                      subst b
                      change blockCheck caseLookup (64*411) Case1579.rowBlock00411=true
                      exact block_00411
                    ·
                      have he : b=412 := by omega
                      subst b
                      change blockCheck caseLookup (64*412) Case1579.rowBlock00412=true
                      exact block_00412
    ·
      by_cases h482 : b<482
      ·
        by_cases h447 : b<447
        ·
          by_cases h430 : b<430
          ·
            by_cases h421 : b<421
            ·
              by_cases h417 : b<417
              ·
                by_cases h415 : b<415
                ·
                  by_cases h414 : b<414
                  ·
                    have he : b=413 := by omega
                    subst b
                    change blockCheck caseLookup (64*413) Case1579.rowBlock00413=true
                    exact block_00413
                  ·
                    have he : b=414 := by omega
                    subst b
                    change blockCheck caseLookup (64*414) Case1579.rowBlock00414=true
                    exact block_00414
                ·
                  by_cases h416 : b<416
                  ·
                    have he : b=415 := by omega
                    subst b
                    change blockCheck caseLookup (64*415) Case1579.rowBlock00415=true
                    exact block_00415
                  ·
                    have he : b=416 := by omega
                    subst b
                    change blockCheck caseLookup (64*416) Case1579.rowBlock00416=true
                    exact block_00416
              ·
                by_cases h419 : b<419
                ·
                  by_cases h418 : b<418
                  ·
                    have he : b=417 := by omega
                    subst b
                    change blockCheck caseLookup (64*417) Case1579.rowBlock00417=true
                    exact block_00417
                  ·
                    have he : b=418 := by omega
                    subst b
                    change blockCheck caseLookup (64*418) Case1579.rowBlock00418=true
                    exact block_00418
                ·
                  by_cases h420 : b<420
                  ·
                    have he : b=419 := by omega
                    subst b
                    change blockCheck caseLookup (64*419) Case1579.rowBlock00419=true
                    exact block_00419
                  ·
                    have he : b=420 := by omega
                    subst b
                    change blockCheck caseLookup (64*420) Case1579.rowBlock00420=true
                    exact block_00420
            ·
              by_cases h425 : b<425
              ·
                by_cases h423 : b<423
                ·
                  by_cases h422 : b<422
                  ·
                    have he : b=421 := by omega
                    subst b
                    change blockCheck caseLookup (64*421) Case1579.rowBlock00421=true
                    exact block_00421
                  ·
                    have he : b=422 := by omega
                    subst b
                    change blockCheck caseLookup (64*422) Case1579.rowBlock00422=true
                    exact block_00422
                ·
                  by_cases h424 : b<424
                  ·
                    have he : b=423 := by omega
                    subst b
                    change blockCheck caseLookup (64*423) Case1579.rowBlock00423=true
                    exact block_00423
                  ·
                    have he : b=424 := by omega
                    subst b
                    change blockCheck caseLookup (64*424) Case1579.rowBlock00424=true
                    exact block_00424
              ·
                by_cases h427 : b<427
                ·
                  by_cases h426 : b<426
                  ·
                    have he : b=425 := by omega
                    subst b
                    change blockCheck caseLookup (64*425) Case1579.rowBlock00425=true
                    exact block_00425
                  ·
                    have he : b=426 := by omega
                    subst b
                    change blockCheck caseLookup (64*426) Case1579.rowBlock00426=true
                    exact block_00426
                ·
                  by_cases h428 : b<428
                  ·
                    have he : b=427 := by omega
                    subst b
                    change blockCheck caseLookup (64*427) Case1579.rowBlock00427=true
                    exact block_00427
                  ·
                    by_cases h429 : b<429
                    ·
                      have he : b=428 := by omega
                      subst b
                      change blockCheck caseLookup (64*428) Case1579.rowBlock00428=true
                      exact block_00428
                    ·
                      have he : b=429 := by omega
                      subst b
                      change blockCheck caseLookup (64*429) Case1579.rowBlock00429=true
                      exact block_00429
          ·
            by_cases h438 : b<438
            ·
              by_cases h434 : b<434
              ·
                by_cases h432 : b<432
                ·
                  by_cases h431 : b<431
                  ·
                    have he : b=430 := by omega
                    subst b
                    change blockCheck caseLookup (64*430) Case1579.rowBlock00430=true
                    exact block_00430
                  ·
                    have he : b=431 := by omega
                    subst b
                    change blockCheck caseLookup (64*431) Case1579.rowBlock00431=true
                    exact block_00431
                ·
                  by_cases h433 : b<433
                  ·
                    have he : b=432 := by omega
                    subst b
                    change blockCheck caseLookup (64*432) Case1579.rowBlock00432=true
                    exact block_00432
                  ·
                    have he : b=433 := by omega
                    subst b
                    change blockCheck caseLookup (64*433) Case1579.rowBlock00433=true
                    exact block_00433
              ·
                by_cases h436 : b<436
                ·
                  by_cases h435 : b<435
                  ·
                    have he : b=434 := by omega
                    subst b
                    change blockCheck caseLookup (64*434) Case1579.rowBlock00434=true
                    exact block_00434
                  ·
                    have he : b=435 := by omega
                    subst b
                    change blockCheck caseLookup (64*435) Case1579.rowBlock00435=true
                    exact block_00435
                ·
                  by_cases h437 : b<437
                  ·
                    have he : b=436 := by omega
                    subst b
                    change blockCheck caseLookup (64*436) Case1579.rowBlock00436=true
                    exact block_00436
                  ·
                    have he : b=437 := by omega
                    subst b
                    change blockCheck caseLookup (64*437) Case1579.rowBlock00437=true
                    exact block_00437
            ·
              by_cases h442 : b<442
              ·
                by_cases h440 : b<440
                ·
                  by_cases h439 : b<439
                  ·
                    have he : b=438 := by omega
                    subst b
                    change blockCheck caseLookup (64*438) Case1579.rowBlock00438=true
                    exact block_00438
                  ·
                    have he : b=439 := by omega
                    subst b
                    change blockCheck caseLookup (64*439) Case1579.rowBlock00439=true
                    exact block_00439
                ·
                  by_cases h441 : b<441
                  ·
                    have he : b=440 := by omega
                    subst b
                    change blockCheck caseLookup (64*440) Case1579.rowBlock00440=true
                    exact block_00440
                  ·
                    have he : b=441 := by omega
                    subst b
                    change blockCheck caseLookup (64*441) Case1579.rowBlock00441=true
                    exact block_00441
              ·
                by_cases h444 : b<444
                ·
                  by_cases h443 : b<443
                  ·
                    have he : b=442 := by omega
                    subst b
                    change blockCheck caseLookup (64*442) Case1579.rowBlock00442=true
                    exact block_00442
                  ·
                    have he : b=443 := by omega
                    subst b
                    change blockCheck caseLookup (64*443) Case1579.rowBlock00443=true
                    exact block_00443
                ·
                  by_cases h445 : b<445
                  ·
                    have he : b=444 := by omega
                    subst b
                    change blockCheck caseLookup (64*444) Case1579.rowBlock00444=true
                    exact block_00444
                  ·
                    by_cases h446 : b<446
                    ·
                      have he : b=445 := by omega
                      subst b
                      change blockCheck caseLookup (64*445) Case1579.rowBlock00445=true
                      exact block_00445
                    ·
                      have he : b=446 := by omega
                      subst b
                      change blockCheck caseLookup (64*446) Case1579.rowBlock00446=true
                      exact block_00446
        ·
          by_cases h464 : b<464
          ·
            by_cases h455 : b<455
            ·
              by_cases h451 : b<451
              ·
                by_cases h449 : b<449
                ·
                  by_cases h448 : b<448
                  ·
                    have he : b=447 := by omega
                    subst b
                    change blockCheck caseLookup (64*447) Case1579.rowBlock00447=true
                    exact block_00447
                  ·
                    have he : b=448 := by omega
                    subst b
                    change blockCheck caseLookup (64*448) Case1579.rowBlock00448=true
                    exact block_00448
                ·
                  by_cases h450 : b<450
                  ·
                    have he : b=449 := by omega
                    subst b
                    change blockCheck caseLookup (64*449) Case1579.rowBlock00449=true
                    exact block_00449
                  ·
                    have he : b=450 := by omega
                    subst b
                    change blockCheck caseLookup (64*450) Case1579.rowBlock00450=true
                    exact block_00450
              ·
                by_cases h453 : b<453
                ·
                  by_cases h452 : b<452
                  ·
                    have he : b=451 := by omega
                    subst b
                    change blockCheck caseLookup (64*451) Case1579.rowBlock00451=true
                    exact block_00451
                  ·
                    have he : b=452 := by omega
                    subst b
                    change blockCheck caseLookup (64*452) Case1579.rowBlock00452=true
                    exact block_00452
                ·
                  by_cases h454 : b<454
                  ·
                    have he : b=453 := by omega
                    subst b
                    change blockCheck caseLookup (64*453) Case1579.rowBlock00453=true
                    exact block_00453
                  ·
                    have he : b=454 := by omega
                    subst b
                    change blockCheck caseLookup (64*454) Case1579.rowBlock00454=true
                    exact block_00454
            ·
              by_cases h459 : b<459
              ·
                by_cases h457 : b<457
                ·
                  by_cases h456 : b<456
                  ·
                    have he : b=455 := by omega
                    subst b
                    change blockCheck caseLookup (64*455) Case1579.rowBlock00455=true
                    exact block_00455
                  ·
                    have he : b=456 := by omega
                    subst b
                    change blockCheck caseLookup (64*456) Case1579.rowBlock00456=true
                    exact block_00456
                ·
                  by_cases h458 : b<458
                  ·
                    have he : b=457 := by omega
                    subst b
                    change blockCheck caseLookup (64*457) Case1579.rowBlock00457=true
                    exact block_00457
                  ·
                    have he : b=458 := by omega
                    subst b
                    change blockCheck caseLookup (64*458) Case1579.rowBlock00458=true
                    exact block_00458
              ·
                by_cases h461 : b<461
                ·
                  by_cases h460 : b<460
                  ·
                    have he : b=459 := by omega
                    subst b
                    change blockCheck caseLookup (64*459) Case1579.rowBlock00459=true
                    exact block_00459
                  ·
                    have he : b=460 := by omega
                    subst b
                    change blockCheck caseLookup (64*460) Case1579.rowBlock00460=true
                    exact block_00460
                ·
                  by_cases h462 : b<462
                  ·
                    have he : b=461 := by omega
                    subst b
                    change blockCheck caseLookup (64*461) Case1579.rowBlock00461=true
                    exact block_00461
                  ·
                    by_cases h463 : b<463
                    ·
                      have he : b=462 := by omega
                      subst b
                      change blockCheck caseLookup (64*462) Case1579.rowBlock00462=true
                      exact block_00462
                    ·
                      have he : b=463 := by omega
                      subst b
                      change blockCheck caseLookup (64*463) Case1579.rowBlock00463=true
                      exact block_00463
          ·
            by_cases h473 : b<473
            ·
              by_cases h468 : b<468
              ·
                by_cases h466 : b<466
                ·
                  by_cases h465 : b<465
                  ·
                    have he : b=464 := by omega
                    subst b
                    change blockCheck caseLookup (64*464) Case1579.rowBlock00464=true
                    exact block_00464
                  ·
                    have he : b=465 := by omega
                    subst b
                    change blockCheck caseLookup (64*465) Case1579.rowBlock00465=true
                    exact block_00465
                ·
                  by_cases h467 : b<467
                  ·
                    have he : b=466 := by omega
                    subst b
                    change blockCheck caseLookup (64*466) Case1579.rowBlock00466=true
                    exact block_00466
                  ·
                    have he : b=467 := by omega
                    subst b
                    change blockCheck caseLookup (64*467) Case1579.rowBlock00467=true
                    exact block_00467
              ·
                by_cases h470 : b<470
                ·
                  by_cases h469 : b<469
                  ·
                    have he : b=468 := by omega
                    subst b
                    change blockCheck caseLookup (64*468) Case1579.rowBlock00468=true
                    exact block_00468
                  ·
                    have he : b=469 := by omega
                    subst b
                    change blockCheck caseLookup (64*469) Case1579.rowBlock00469=true
                    exact block_00469
                ·
                  by_cases h471 : b<471
                  ·
                    have he : b=470 := by omega
                    subst b
                    change blockCheck caseLookup (64*470) Case1579.rowBlock00470=true
                    exact block_00470
                  ·
                    by_cases h472 : b<472
                    ·
                      have he : b=471 := by omega
                      subst b
                      change blockCheck caseLookup (64*471) Case1579.rowBlock00471=true
                      exact block_00471
                    ·
                      have he : b=472 := by omega
                      subst b
                      change blockCheck caseLookup (64*472) Case1579.rowBlock00472=true
                      exact block_00472
            ·
              by_cases h477 : b<477
              ·
                by_cases h475 : b<475
                ·
                  by_cases h474 : b<474
                  ·
                    have he : b=473 := by omega
                    subst b
                    change blockCheck caseLookup (64*473) Case1579.rowBlock00473=true
                    exact block_00473
                  ·
                    have he : b=474 := by omega
                    subst b
                    change blockCheck caseLookup (64*474) Case1579.rowBlock00474=true
                    exact block_00474
                ·
                  by_cases h476 : b<476
                  ·
                    have he : b=475 := by omega
                    subst b
                    change blockCheck caseLookup (64*475) Case1579.rowBlock00475=true
                    exact block_00475
                  ·
                    have he : b=476 := by omega
                    subst b
                    change blockCheck caseLookup (64*476) Case1579.rowBlock00476=true
                    exact block_00476
              ·
                by_cases h479 : b<479
                ·
                  by_cases h478 : b<478
                  ·
                    have he : b=477 := by omega
                    subst b
                    change blockCheck caseLookup (64*477) Case1579.rowBlock00477=true
                    exact block_00477
                  ·
                    have he : b=478 := by omega
                    subst b
                    change blockCheck caseLookup (64*478) Case1579.rowBlock00478=true
                    exact block_00478
                ·
                  by_cases h480 : b<480
                  ·
                    have he : b=479 := by omega
                    subst b
                    change blockCheck caseLookup (64*479) Case1579.rowBlock00479=true
                    exact block_00479
                  ·
                    by_cases h481 : b<481
                    ·
                      have he : b=480 := by omega
                      subst b
                      change blockCheck caseLookup (64*480) Case1579.rowBlock00480=true
                      exact block_00480
                    ·
                      have he : b=481 := by omega
                      subst b
                      change blockCheck caseLookup (64*481) Case1579.rowBlock00481=true
                      exact block_00481
      ·
        by_cases h516 : b<516
        ·
          by_cases h499 : b<499
          ·
            by_cases h490 : b<490
            ·
              by_cases h486 : b<486
              ·
                by_cases h484 : b<484
                ·
                  by_cases h483 : b<483
                  ·
                    have he : b=482 := by omega
                    subst b
                    change blockCheck caseLookup (64*482) Case1579.rowBlock00482=true
                    exact block_00482
                  ·
                    have he : b=483 := by omega
                    subst b
                    change blockCheck caseLookup (64*483) Case1579.rowBlock00483=true
                    exact block_00483
                ·
                  by_cases h485 : b<485
                  ·
                    have he : b=484 := by omega
                    subst b
                    change blockCheck caseLookup (64*484) Case1579.rowBlock00484=true
                    exact block_00484
                  ·
                    have he : b=485 := by omega
                    subst b
                    change blockCheck caseLookup (64*485) Case1579.rowBlock00485=true
                    exact block_00485
              ·
                by_cases h488 : b<488
                ·
                  by_cases h487 : b<487
                  ·
                    have he : b=486 := by omega
                    subst b
                    change blockCheck caseLookup (64*486) Case1579.rowBlock00486=true
                    exact block_00486
                  ·
                    have he : b=487 := by omega
                    subst b
                    change blockCheck caseLookup (64*487) Case1579.rowBlock00487=true
                    exact block_00487
                ·
                  by_cases h489 : b<489
                  ·
                    have he : b=488 := by omega
                    subst b
                    change blockCheck caseLookup (64*488) Case1579.rowBlock00488=true
                    exact block_00488
                  ·
                    have he : b=489 := by omega
                    subst b
                    change blockCheck caseLookup (64*489) Case1579.rowBlock00489=true
                    exact block_00489
            ·
              by_cases h494 : b<494
              ·
                by_cases h492 : b<492
                ·
                  by_cases h491 : b<491
                  ·
                    have he : b=490 := by omega
                    subst b
                    change blockCheck caseLookup (64*490) Case1579.rowBlock00490=true
                    exact block_00490
                  ·
                    have he : b=491 := by omega
                    subst b
                    change blockCheck caseLookup (64*491) Case1579.rowBlock00491=true
                    exact block_00491
                ·
                  by_cases h493 : b<493
                  ·
                    have he : b=492 := by omega
                    subst b
                    change blockCheck caseLookup (64*492) Case1579.rowBlock00492=true
                    exact block_00492
                  ·
                    have he : b=493 := by omega
                    subst b
                    change blockCheck caseLookup (64*493) Case1579.rowBlock00493=true
                    exact block_00493
              ·
                by_cases h496 : b<496
                ·
                  by_cases h495 : b<495
                  ·
                    have he : b=494 := by omega
                    subst b
                    change blockCheck caseLookup (64*494) Case1579.rowBlock00494=true
                    exact block_00494
                  ·
                    have he : b=495 := by omega
                    subst b
                    change blockCheck caseLookup (64*495) Case1579.rowBlock00495=true
                    exact block_00495
                ·
                  by_cases h497 : b<497
                  ·
                    have he : b=496 := by omega
                    subst b
                    change blockCheck caseLookup (64*496) Case1579.rowBlock00496=true
                    exact block_00496
                  ·
                    by_cases h498 : b<498
                    ·
                      have he : b=497 := by omega
                      subst b
                      change blockCheck caseLookup (64*497) Case1579.rowBlock00497=true
                      exact block_00497
                    ·
                      have he : b=498 := by omega
                      subst b
                      change blockCheck caseLookup (64*498) Case1579.rowBlock00498=true
                      exact block_00498
          ·
            by_cases h507 : b<507
            ·
              by_cases h503 : b<503
              ·
                by_cases h501 : b<501
                ·
                  by_cases h500 : b<500
                  ·
                    have he : b=499 := by omega
                    subst b
                    change blockCheck caseLookup (64*499) Case1579.rowBlock00499=true
                    exact block_00499
                  ·
                    have he : b=500 := by omega
                    subst b
                    change blockCheck caseLookup (64*500) Case1579.rowBlock00500=true
                    exact block_00500
                ·
                  by_cases h502 : b<502
                  ·
                    have he : b=501 := by omega
                    subst b
                    change blockCheck caseLookup (64*501) Case1579.rowBlock00501=true
                    exact block_00501
                  ·
                    have he : b=502 := by omega
                    subst b
                    change blockCheck caseLookup (64*502) Case1579.rowBlock00502=true
                    exact block_00502
              ·
                by_cases h505 : b<505
                ·
                  by_cases h504 : b<504
                  ·
                    have he : b=503 := by omega
                    subst b
                    change blockCheck caseLookup (64*503) Case1579.rowBlock00503=true
                    exact block_00503
                  ·
                    have he : b=504 := by omega
                    subst b
                    change blockCheck caseLookup (64*504) Case1579.rowBlock00504=true
                    exact block_00504
                ·
                  by_cases h506 : b<506
                  ·
                    have he : b=505 := by omega
                    subst b
                    change blockCheck caseLookup (64*505) Case1579.rowBlock00505=true
                    exact block_00505
                  ·
                    have he : b=506 := by omega
                    subst b
                    change blockCheck caseLookup (64*506) Case1579.rowBlock00506=true
                    exact block_00506
            ·
              by_cases h511 : b<511
              ·
                by_cases h509 : b<509
                ·
                  by_cases h508 : b<508
                  ·
                    have he : b=507 := by omega
                    subst b
                    change blockCheck caseLookup (64*507) Case1579.rowBlock00507=true
                    exact block_00507
                  ·
                    have he : b=508 := by omega
                    subst b
                    change blockCheck caseLookup (64*508) Case1579.rowBlock00508=true
                    exact block_00508
                ·
                  by_cases h510 : b<510
                  ·
                    have he : b=509 := by omega
                    subst b
                    change blockCheck caseLookup (64*509) Case1579.rowBlock00509=true
                    exact block_00509
                  ·
                    have he : b=510 := by omega
                    subst b
                    change blockCheck caseLookup (64*510) Case1579.rowBlock00510=true
                    exact block_00510
              ·
                by_cases h513 : b<513
                ·
                  by_cases h512 : b<512
                  ·
                    have he : b=511 := by omega
                    subst b
                    change blockCheck caseLookup (64*511) Case1579.rowBlock00511=true
                    exact block_00511
                  ·
                    have he : b=512 := by omega
                    subst b
                    change blockCheck caseLookup (64*512) Case1579.rowBlock00512=true
                    exact block_00512
                ·
                  by_cases h514 : b<514
                  ·
                    have he : b=513 := by omega
                    subst b
                    change blockCheck caseLookup (64*513) Case1579.rowBlock00513=true
                    exact block_00513
                  ·
                    by_cases h515 : b<515
                    ·
                      have he : b=514 := by omega
                      subst b
                      change blockCheck caseLookup (64*514) Case1579.rowBlock00514=true
                      exact block_00514
                    ·
                      have he : b=515 := by omega
                      subst b
                      change blockCheck caseLookup (64*515) Case1579.rowBlock00515=true
                      exact block_00515
        ·
          by_cases h533 : b<533
          ·
            by_cases h524 : b<524
            ·
              by_cases h520 : b<520
              ·
                by_cases h518 : b<518
                ·
                  by_cases h517 : b<517
                  ·
                    have he : b=516 := by omega
                    subst b
                    change blockCheck caseLookup (64*516) Case1579.rowBlock00516=true
                    exact block_00516
                  ·
                    have he : b=517 := by omega
                    subst b
                    change blockCheck caseLookup (64*517) Case1579.rowBlock00517=true
                    exact block_00517
                ·
                  by_cases h519 : b<519
                  ·
                    have he : b=518 := by omega
                    subst b
                    change blockCheck caseLookup (64*518) Case1579.rowBlock00518=true
                    exact block_00518
                  ·
                    have he : b=519 := by omega
                    subst b
                    change blockCheck caseLookup (64*519) Case1579.rowBlock00519=true
                    exact block_00519
              ·
                by_cases h522 : b<522
                ·
                  by_cases h521 : b<521
                  ·
                    have he : b=520 := by omega
                    subst b
                    change blockCheck caseLookup (64*520) Case1579.rowBlock00520=true
                    exact block_00520
                  ·
                    have he : b=521 := by omega
                    subst b
                    change blockCheck caseLookup (64*521) Case1579.rowBlock00521=true
                    exact block_00521
                ·
                  by_cases h523 : b<523
                  ·
                    have he : b=522 := by omega
                    subst b
                    change blockCheck caseLookup (64*522) Case1579.rowBlock00522=true
                    exact block_00522
                  ·
                    have he : b=523 := by omega
                    subst b
                    change blockCheck caseLookup (64*523) Case1579.rowBlock00523=true
                    exact block_00523
            ·
              by_cases h528 : b<528
              ·
                by_cases h526 : b<526
                ·
                  by_cases h525 : b<525
                  ·
                    have he : b=524 := by omega
                    subst b
                    change blockCheck caseLookup (64*524) Case1579.rowBlock00524=true
                    exact block_00524
                  ·
                    have he : b=525 := by omega
                    subst b
                    change blockCheck caseLookup (64*525) Case1579.rowBlock00525=true
                    exact block_00525
                ·
                  by_cases h527 : b<527
                  ·
                    have he : b=526 := by omega
                    subst b
                    change blockCheck caseLookup (64*526) Case1579.rowBlock00526=true
                    exact block_00526
                  ·
                    have he : b=527 := by omega
                    subst b
                    change blockCheck caseLookup (64*527) Case1579.rowBlock00527=true
                    exact block_00527
              ·
                by_cases h530 : b<530
                ·
                  by_cases h529 : b<529
                  ·
                    have he : b=528 := by omega
                    subst b
                    change blockCheck caseLookup (64*528) Case1579.rowBlock00528=true
                    exact block_00528
                  ·
                    have he : b=529 := by omega
                    subst b
                    change blockCheck caseLookup (64*529) Case1579.rowBlock00529=true
                    exact block_00529
                ·
                  by_cases h531 : b<531
                  ·
                    have he : b=530 := by omega
                    subst b
                    change blockCheck caseLookup (64*530) Case1579.rowBlock00530=true
                    exact block_00530
                  ·
                    by_cases h532 : b<532
                    ·
                      have he : b=531 := by omega
                      subst b
                      change blockCheck caseLookup (64*531) Case1579.rowBlock00531=true
                      exact block_00531
                    ·
                      have he : b=532 := by omega
                      subst b
                      change blockCheck caseLookup (64*532) Case1579.rowBlock00532=true
                      exact block_00532
          ·
            by_cases h542 : b<542
            ·
              by_cases h537 : b<537
              ·
                by_cases h535 : b<535
                ·
                  by_cases h534 : b<534
                  ·
                    have he : b=533 := by omega
                    subst b
                    change blockCheck caseLookup (64*533) Case1579.rowBlock00533=true
                    exact block_00533
                  ·
                    have he : b=534 := by omega
                    subst b
                    change blockCheck caseLookup (64*534) Case1579.rowBlock00534=true
                    exact block_00534
                ·
                  by_cases h536 : b<536
                  ·
                    have he : b=535 := by omega
                    subst b
                    change blockCheck caseLookup (64*535) Case1579.rowBlock00535=true
                    exact block_00535
                  ·
                    have he : b=536 := by omega
                    subst b
                    change blockCheck caseLookup (64*536) Case1579.rowBlock00536=true
                    exact block_00536
              ·
                by_cases h539 : b<539
                ·
                  by_cases h538 : b<538
                  ·
                    have he : b=537 := by omega
                    subst b
                    change blockCheck caseLookup (64*537) Case1579.rowBlock00537=true
                    exact block_00537
                  ·
                    have he : b=538 := by omega
                    subst b
                    change blockCheck caseLookup (64*538) Case1579.rowBlock00538=true
                    exact block_00538
                ·
                  by_cases h540 : b<540
                  ·
                    have he : b=539 := by omega
                    subst b
                    change blockCheck caseLookup (64*539) Case1579.rowBlock00539=true
                    exact block_00539
                  ·
                    by_cases h541 : b<541
                    ·
                      have he : b=540 := by omega
                      subst b
                      change blockCheck caseLookup (64*540) Case1579.rowBlock00540=true
                      exact block_00540
                    ·
                      have he : b=541 := by omega
                      subst b
                      change blockCheck caseLookup (64*541) Case1579.rowBlock00541=true
                      exact block_00541
            ·
              by_cases h546 : b<546
              ·
                by_cases h544 : b<544
                ·
                  by_cases h543 : b<543
                  ·
                    have he : b=542 := by omega
                    subst b
                    change blockCheck caseLookup (64*542) Case1579.rowBlock00542=true
                    exact block_00542
                  ·
                    have he : b=543 := by omega
                    subst b
                    change blockCheck caseLookup (64*543) Case1579.rowBlock00543=true
                    exact block_00543
                ·
                  by_cases h545 : b<545
                  ·
                    have he : b=544 := by omega
                    subst b
                    change blockCheck caseLookup (64*544) Case1579.rowBlock00544=true
                    exact block_00544
                  ·
                    have he : b=545 := by omega
                    subst b
                    change blockCheck caseLookup (64*545) Case1579.rowBlock00545=true
                    exact block_00545
              ·
                by_cases h548 : b<548
                ·
                  by_cases h547 : b<547
                  ·
                    have he : b=546 := by omega
                    subst b
                    change blockCheck caseLookup (64*546) Case1579.rowBlock00546=true
                    exact block_00546
                  ·
                    have he : b=547 := by omega
                    subst b
                    change blockCheck caseLookup (64*547) Case1579.rowBlock00547=true
                    exact block_00547
                ·
                  by_cases h549 : b<549
                  ·
                    have he : b=548 := by omega
                    subst b
                    change blockCheck caseLookup (64*548) Case1579.rowBlock00548=true
                    exact block_00548
                  ·
                    by_cases h550 : b<550
                    ·
                      have he : b=549 := by omega
                      subst b
                      change blockCheck caseLookup (64*549) Case1579.rowBlock00549=true
                      exact block_00549
                    ·
                      have he : b=550 := by omega
                      subst b
                      change blockCheck caseLookup (64*550) Case1579.rowBlock00550=true
                      exact block_00550
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1579.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1579.nodeCount Case1579.getRow Case1579.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1579.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1579.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1579.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1579
namespace TanukiP62.OutputGraphBranchCover.SplitCase1580
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1580.nodeCount Case1580.getRow Case1580.getWeight
theorem root_bound : Case1580.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1580.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1580.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1580.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1580.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1580.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1580.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1580.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1580.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1580.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1580.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1580.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case1580.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case1580.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case1580.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case1580.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case1580.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case1580.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case1580.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case1580.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case1580.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case1580.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case1580.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case1580.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case1580.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case1580.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case1580.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1580.rowBlock b)=true := by
  change b<21 at hb
  by_cases h10 : b<10
  ·
    by_cases h5 : b<5
    ·
      by_cases h2 : b<2
      ·
        by_cases h1 : b<1
        ·
          have he : b=0 := by omega
          subst b
          change blockCheck caseLookup (64*0) Case1580.rowBlock00000=true
          exact block_00000
        ·
          have he : b=1 := by omega
          subst b
          change blockCheck caseLookup (64*1) Case1580.rowBlock00001=true
          exact block_00001
      ·
        by_cases h3 : b<3
        ·
          have he : b=2 := by omega
          subst b
          change blockCheck caseLookup (64*2) Case1580.rowBlock00002=true
          exact block_00002
        ·
          by_cases h4 : b<4
          ·
            have he : b=3 := by omega
            subst b
            change blockCheck caseLookup (64*3) Case1580.rowBlock00003=true
            exact block_00003
          ·
            have he : b=4 := by omega
            subst b
            change blockCheck caseLookup (64*4) Case1580.rowBlock00004=true
            exact block_00004
    ·
      by_cases h7 : b<7
      ·
        by_cases h6 : b<6
        ·
          have he : b=5 := by omega
          subst b
          change blockCheck caseLookup (64*5) Case1580.rowBlock00005=true
          exact block_00005
        ·
          have he : b=6 := by omega
          subst b
          change blockCheck caseLookup (64*6) Case1580.rowBlock00006=true
          exact block_00006
      ·
        by_cases h8 : b<8
        ·
          have he : b=7 := by omega
          subst b
          change blockCheck caseLookup (64*7) Case1580.rowBlock00007=true
          exact block_00007
        ·
          by_cases h9 : b<9
          ·
            have he : b=8 := by omega
            subst b
            change blockCheck caseLookup (64*8) Case1580.rowBlock00008=true
            exact block_00008
          ·
            have he : b=9 := by omega
            subst b
            change blockCheck caseLookup (64*9) Case1580.rowBlock00009=true
            exact block_00009
  ·
    by_cases h15 : b<15
    ·
      by_cases h12 : b<12
      ·
        by_cases h11 : b<11
        ·
          have he : b=10 := by omega
          subst b
          change blockCheck caseLookup (64*10) Case1580.rowBlock00010=true
          exact block_00010
        ·
          have he : b=11 := by omega
          subst b
          change blockCheck caseLookup (64*11) Case1580.rowBlock00011=true
          exact block_00011
      ·
        by_cases h13 : b<13
        ·
          have he : b=12 := by omega
          subst b
          change blockCheck caseLookup (64*12) Case1580.rowBlock00012=true
          exact block_00012
        ·
          by_cases h14 : b<14
          ·
            have he : b=13 := by omega
            subst b
            change blockCheck caseLookup (64*13) Case1580.rowBlock00013=true
            exact block_00013
          ·
            have he : b=14 := by omega
            subst b
            change blockCheck caseLookup (64*14) Case1580.rowBlock00014=true
            exact block_00014
    ·
      by_cases h18 : b<18
      ·
        by_cases h16 : b<16
        ·
          have he : b=15 := by omega
          subst b
          change blockCheck caseLookup (64*15) Case1580.rowBlock00015=true
          exact block_00015
        ·
          by_cases h17 : b<17
          ·
            have he : b=16 := by omega
            subst b
            change blockCheck caseLookup (64*16) Case1580.rowBlock00016=true
            exact block_00016
          ·
            have he : b=17 := by omega
            subst b
            change blockCheck caseLookup (64*17) Case1580.rowBlock00017=true
            exact block_00017
      ·
        by_cases h19 : b<19
        ·
          have he : b=18 := by omega
          subst b
          change blockCheck caseLookup (64*18) Case1580.rowBlock00018=true
          exact block_00018
        ·
          by_cases h20 : b<20
          ·
            have he : b=19 := by omega
            subst b
            change blockCheck caseLookup (64*19) Case1580.rowBlock00019=true
            exact block_00019
          ·
            have he : b=20 := by omega
            subst b
            change blockCheck caseLookup (64*20) Case1580.rowBlock00020=true
            exact block_00020
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1580.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1580.nodeCount Case1580.getRow Case1580.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1580.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1580.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1580.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1580
namespace TanukiP62.OutputGraphBranchCover.SplitCase1581
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1581.nodeCount Case1581.getRow Case1581.getWeight
theorem root_bound : Case1581.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1581.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1581.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1581.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1581.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1581.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1581.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1581.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1581.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1581.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1581.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1581.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1581.rowBlock b)=true := by
  change b<6 at hb
  by_cases h3 : b<3
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case1581.rowBlock00000=true
      exact block_00000
    ·
      by_cases h2 : b<2
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck caseLookup (64*1) Case1581.rowBlock00001=true
        exact block_00001
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck caseLookup (64*2) Case1581.rowBlock00002=true
        exact block_00002
  ·
    by_cases h4 : b<4
    ·
      have he : b=3 := by omega
      subst b
      change blockCheck caseLookup (64*3) Case1581.rowBlock00003=true
      exact block_00003
    ·
      by_cases h5 : b<5
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case1581.rowBlock00004=true
        exact block_00004
      ·
        have he : b=5 := by omega
        subst b
        change blockCheck caseLookup (64*5) Case1581.rowBlock00005=true
        exact block_00005
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1581.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1581.nodeCount Case1581.getRow Case1581.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1581.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1581.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1581.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1581
namespace TanukiP62.OutputGraphBranchCover.SplitCase1582
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1582.nodeCount Case1582.getRow Case1582.getWeight
theorem root_bound : Case1582.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1582.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1582.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1582.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1582.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1582.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1582.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1582.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1582.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1582.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1582.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1582.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1582.rowBlock b)=true := by
  change b<6 at hb
  by_cases h3 : b<3
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case1582.rowBlock00000=true
      exact block_00000
    ·
      by_cases h2 : b<2
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck caseLookup (64*1) Case1582.rowBlock00001=true
        exact block_00001
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck caseLookup (64*2) Case1582.rowBlock00002=true
        exact block_00002
  ·
    by_cases h4 : b<4
    ·
      have he : b=3 := by omega
      subst b
      change blockCheck caseLookup (64*3) Case1582.rowBlock00003=true
      exact block_00003
    ·
      by_cases h5 : b<5
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case1582.rowBlock00004=true
        exact block_00004
      ·
        have he : b=5 := by omega
        subst b
        change blockCheck caseLookup (64*5) Case1582.rowBlock00005=true
        exact block_00005
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1582.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1582.nodeCount Case1582.getRow Case1582.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1582.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1582.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1582.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1582
namespace TanukiP62.OutputGraphBranchCover.SplitCase1583
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1583.nodeCount Case1583.getRow Case1583.getWeight
theorem root_bound : Case1583.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1583.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1583.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1583.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1583.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1583.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1583.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1583.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1583.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1583.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1583.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1583.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1583.rowBlock b)=true := by
  change b<6 at hb
  by_cases h3 : b<3
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case1583.rowBlock00000=true
      exact block_00000
    ·
      by_cases h2 : b<2
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck caseLookup (64*1) Case1583.rowBlock00001=true
        exact block_00001
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck caseLookup (64*2) Case1583.rowBlock00002=true
        exact block_00002
  ·
    by_cases h4 : b<4
    ·
      have he : b=3 := by omega
      subst b
      change blockCheck caseLookup (64*3) Case1583.rowBlock00003=true
      exact block_00003
    ·
      by_cases h5 : b<5
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case1583.rowBlock00004=true
        exact block_00004
      ·
        have he : b=5 := by omega
        subst b
        change blockCheck caseLookup (64*5) Case1583.rowBlock00005=true
        exact block_00005
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1583.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1583.nodeCount Case1583.getRow Case1583.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1583.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1583.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1583.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1583
end
