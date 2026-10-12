import P_6_2.output_graph_branch_cover_verification.CaseExclusion
import P_6_2.output_graph_branch_cover_verification.Case2256
import P_6_2.output_graph_branch_cover_verification.Case2256WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2257
import P_6_2.output_graph_branch_cover_verification.Case2257WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2258
import P_6_2.output_graph_branch_cover_verification.Case2258WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2259
import P_6_2.output_graph_branch_cover_verification.Case2259WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2260
import P_6_2.output_graph_branch_cover_verification.Case2260WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2261
import P_6_2.output_graph_branch_cover_verification.Case2261WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2262
import P_6_2.output_graph_branch_cover_verification.Case2262WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2263
import P_6_2.output_graph_branch_cover_verification.Case2263WeightBinding
open TanukiP62.BooleanField TanukiP62.DistinctOutputProfile TanukiP62.OutputGraphSymmetry
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace TanukiP62.OutputGraphBranchCover.SplitCase2256
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2256.nodeCount Case2256.getRow Case2256.getWeight
theorem root_bound : Case2256.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2256.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2256.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2256.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2256.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2256.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2256.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2256.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2256.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2256.rowBlock b)=true := by
  change b<3 at hb
  by_cases h1 : b<1
  ·
    have he : b=0 := by omega
    subst b
    change blockCheck caseLookup (64*0) Case2256.rowBlock00000=true
    exact block_00000
  ·
    by_cases h2 : b<2
    ·
      have he : b=1 := by omega
      subst b
      change blockCheck caseLookup (64*1) Case2256.rowBlock00001=true
      exact block_00001
    ·
      have he : b=2 := by omega
      subst b
      change blockCheck caseLookup (64*2) Case2256.rowBlock00002=true
      exact block_00002
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2256.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2256.nodeCount Case2256.getRow Case2256.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2256.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2256.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2256.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2256
namespace TanukiP62.OutputGraphBranchCover.SplitCase2257
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2257.nodeCount Case2257.getRow Case2257.getWeight
theorem root_bound : Case2257.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2257.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2257.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2257.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2257.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2257.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2257.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2257.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2257.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2257.rowBlock b)=true := by
  change b<3 at hb
  by_cases h1 : b<1
  ·
    have he : b=0 := by omega
    subst b
    change blockCheck caseLookup (64*0) Case2257.rowBlock00000=true
    exact block_00000
  ·
    by_cases h2 : b<2
    ·
      have he : b=1 := by omega
      subst b
      change blockCheck caseLookup (64*1) Case2257.rowBlock00001=true
      exact block_00001
    ·
      have he : b=2 := by omega
      subst b
      change blockCheck caseLookup (64*2) Case2257.rowBlock00002=true
      exact block_00002
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2257.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2257.nodeCount Case2257.getRow Case2257.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2257.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2257.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2257.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2257
namespace TanukiP62.OutputGraphBranchCover.SplitCase2258
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2258.nodeCount Case2258.getRow Case2258.getWeight
theorem root_bound : Case2258.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2258.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2258.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2258.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2258.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2258.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2258.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2258.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2258.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2258.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case2258.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case2258.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case2258.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case2258.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case2258.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case2258.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case2258.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case2258.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case2258.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case2258.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case2258.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case2258.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case2258.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case2258.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case2258.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case2258.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case2258.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case2258.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case2258.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case2258.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case2258.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case2258.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case2258.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case2258.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case2258.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case2258.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case2258.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem block_00031 : blockCheck caseLookup 1984 Case2258.rowBlock00031=true := by decide +kernel
#print axioms block_00031
theorem block_00032 : blockCheck caseLookup 2048 Case2258.rowBlock00032=true := by decide +kernel
#print axioms block_00032
theorem block_00033 : blockCheck caseLookup 2112 Case2258.rowBlock00033=true := by decide +kernel
#print axioms block_00033
theorem block_00034 : blockCheck caseLookup 2176 Case2258.rowBlock00034=true := by decide +kernel
#print axioms block_00034
theorem block_00035 : blockCheck caseLookup 2240 Case2258.rowBlock00035=true := by decide +kernel
#print axioms block_00035
theorem block_00036 : blockCheck caseLookup 2304 Case2258.rowBlock00036=true := by decide +kernel
#print axioms block_00036
theorem block_00037 : blockCheck caseLookup 2368 Case2258.rowBlock00037=true := by decide +kernel
#print axioms block_00037
theorem block_00038 : blockCheck caseLookup 2432 Case2258.rowBlock00038=true := by decide +kernel
#print axioms block_00038
theorem block_00039 : blockCheck caseLookup 2496 Case2258.rowBlock00039=true := by decide +kernel
#print axioms block_00039
theorem block_00040 : blockCheck caseLookup 2560 Case2258.rowBlock00040=true := by decide +kernel
#print axioms block_00040
theorem block_00041 : blockCheck caseLookup 2624 Case2258.rowBlock00041=true := by decide +kernel
#print axioms block_00041
theorem block_00042 : blockCheck caseLookup 2688 Case2258.rowBlock00042=true := by decide +kernel
#print axioms block_00042
theorem block_00043 : blockCheck caseLookup 2752 Case2258.rowBlock00043=true := by decide +kernel
#print axioms block_00043
theorem block_00044 : blockCheck caseLookup 2816 Case2258.rowBlock00044=true := by decide +kernel
#print axioms block_00044
theorem block_00045 : blockCheck caseLookup 2880 Case2258.rowBlock00045=true := by decide +kernel
#print axioms block_00045
theorem block_00046 : blockCheck caseLookup 2944 Case2258.rowBlock00046=true := by decide +kernel
#print axioms block_00046
theorem block_00047 : blockCheck caseLookup 3008 Case2258.rowBlock00047=true := by decide +kernel
#print axioms block_00047
theorem block_00048 : blockCheck caseLookup 3072 Case2258.rowBlock00048=true := by decide +kernel
#print axioms block_00048
theorem block_00049 : blockCheck caseLookup 3136 Case2258.rowBlock00049=true := by decide +kernel
#print axioms block_00049
theorem block_00050 : blockCheck caseLookup 3200 Case2258.rowBlock00050=true := by decide +kernel
#print axioms block_00050
theorem block_00051 : blockCheck caseLookup 3264 Case2258.rowBlock00051=true := by decide +kernel
#print axioms block_00051
theorem block_00052 : blockCheck caseLookup 3328 Case2258.rowBlock00052=true := by decide +kernel
#print axioms block_00052
theorem block_00053 : blockCheck caseLookup 3392 Case2258.rowBlock00053=true := by decide +kernel
#print axioms block_00053
theorem block_00054 : blockCheck caseLookup 3456 Case2258.rowBlock00054=true := by decide +kernel
#print axioms block_00054
theorem block_00055 : blockCheck caseLookup 3520 Case2258.rowBlock00055=true := by decide +kernel
#print axioms block_00055
theorem block_00056 : blockCheck caseLookup 3584 Case2258.rowBlock00056=true := by decide +kernel
#print axioms block_00056
theorem block_00057 : blockCheck caseLookup 3648 Case2258.rowBlock00057=true := by decide +kernel
#print axioms block_00057
theorem block_00058 : blockCheck caseLookup 3712 Case2258.rowBlock00058=true := by decide +kernel
#print axioms block_00058
theorem block_00059 : blockCheck caseLookup 3776 Case2258.rowBlock00059=true := by decide +kernel
#print axioms block_00059
theorem block_00060 : blockCheck caseLookup 3840 Case2258.rowBlock00060=true := by decide +kernel
#print axioms block_00060
theorem block_00061 : blockCheck caseLookup 3904 Case2258.rowBlock00061=true := by decide +kernel
#print axioms block_00061
theorem block_00062 : blockCheck caseLookup 3968 Case2258.rowBlock00062=true := by decide +kernel
#print axioms block_00062
theorem block_00063 : blockCheck caseLookup 4032 Case2258.rowBlock00063=true := by decide +kernel
#print axioms block_00063
theorem block_00064 : blockCheck caseLookup 4096 Case2258.rowBlock00064=true := by decide +kernel
#print axioms block_00064
theorem block_00065 : blockCheck caseLookup 4160 Case2258.rowBlock00065=true := by decide +kernel
#print axioms block_00065
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2258.rowBlock b)=true := by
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
              change blockCheck caseLookup (64*0) Case2258.rowBlock00000=true
              exact block_00000
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck caseLookup (64*1) Case2258.rowBlock00001=true
              exact block_00001
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck caseLookup (64*2) Case2258.rowBlock00002=true
              exact block_00002
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck caseLookup (64*3) Case2258.rowBlock00003=true
              exact block_00003
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck caseLookup (64*4) Case2258.rowBlock00004=true
              exact block_00004
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck caseLookup (64*5) Case2258.rowBlock00005=true
              exact block_00005
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck caseLookup (64*6) Case2258.rowBlock00006=true
              exact block_00006
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck caseLookup (64*7) Case2258.rowBlock00007=true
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
              change blockCheck caseLookup (64*8) Case2258.rowBlock00008=true
              exact block_00008
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck caseLookup (64*9) Case2258.rowBlock00009=true
              exact block_00009
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck caseLookup (64*10) Case2258.rowBlock00010=true
              exact block_00010
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck caseLookup (64*11) Case2258.rowBlock00011=true
              exact block_00011
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck caseLookup (64*12) Case2258.rowBlock00012=true
              exact block_00012
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck caseLookup (64*13) Case2258.rowBlock00013=true
              exact block_00013
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck caseLookup (64*14) Case2258.rowBlock00014=true
              exact block_00014
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck caseLookup (64*15) Case2258.rowBlock00015=true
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
              change blockCheck caseLookup (64*16) Case2258.rowBlock00016=true
              exact block_00016
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck caseLookup (64*17) Case2258.rowBlock00017=true
              exact block_00017
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck caseLookup (64*18) Case2258.rowBlock00018=true
              exact block_00018
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck caseLookup (64*19) Case2258.rowBlock00019=true
              exact block_00019
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck caseLookup (64*20) Case2258.rowBlock00020=true
              exact block_00020
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck caseLookup (64*21) Case2258.rowBlock00021=true
              exact block_00021
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck caseLookup (64*22) Case2258.rowBlock00022=true
              exact block_00022
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck caseLookup (64*23) Case2258.rowBlock00023=true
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
              change blockCheck caseLookup (64*24) Case2258.rowBlock00024=true
              exact block_00024
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck caseLookup (64*25) Case2258.rowBlock00025=true
              exact block_00025
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck caseLookup (64*26) Case2258.rowBlock00026=true
              exact block_00026
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck caseLookup (64*27) Case2258.rowBlock00027=true
              exact block_00027
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck caseLookup (64*28) Case2258.rowBlock00028=true
              exact block_00028
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck caseLookup (64*29) Case2258.rowBlock00029=true
              exact block_00029
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck caseLookup (64*30) Case2258.rowBlock00030=true
              exact block_00030
            ·
              by_cases h32 : b<32
              ·
                have he : b=31 := by omega
                subst b
                change blockCheck caseLookup (64*31) Case2258.rowBlock00031=true
                exact block_00031
              ·
                have he : b=32 := by omega
                subst b
                change blockCheck caseLookup (64*32) Case2258.rowBlock00032=true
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
              change blockCheck caseLookup (64*33) Case2258.rowBlock00033=true
              exact block_00033
            ·
              have he : b=34 := by omega
              subst b
              change blockCheck caseLookup (64*34) Case2258.rowBlock00034=true
              exact block_00034
          ·
            by_cases h36 : b<36
            ·
              have he : b=35 := by omega
              subst b
              change blockCheck caseLookup (64*35) Case2258.rowBlock00035=true
              exact block_00035
            ·
              have he : b=36 := by omega
              subst b
              change blockCheck caseLookup (64*36) Case2258.rowBlock00036=true
              exact block_00036
        ·
          by_cases h39 : b<39
          ·
            by_cases h38 : b<38
            ·
              have he : b=37 := by omega
              subst b
              change blockCheck caseLookup (64*37) Case2258.rowBlock00037=true
              exact block_00037
            ·
              have he : b=38 := by omega
              subst b
              change blockCheck caseLookup (64*38) Case2258.rowBlock00038=true
              exact block_00038
          ·
            by_cases h40 : b<40
            ·
              have he : b=39 := by omega
              subst b
              change blockCheck caseLookup (64*39) Case2258.rowBlock00039=true
              exact block_00039
            ·
              have he : b=40 := by omega
              subst b
              change blockCheck caseLookup (64*40) Case2258.rowBlock00040=true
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
              change blockCheck caseLookup (64*41) Case2258.rowBlock00041=true
              exact block_00041
            ·
              have he : b=42 := by omega
              subst b
              change blockCheck caseLookup (64*42) Case2258.rowBlock00042=true
              exact block_00042
          ·
            by_cases h44 : b<44
            ·
              have he : b=43 := by omega
              subst b
              change blockCheck caseLookup (64*43) Case2258.rowBlock00043=true
              exact block_00043
            ·
              have he : b=44 := by omega
              subst b
              change blockCheck caseLookup (64*44) Case2258.rowBlock00044=true
              exact block_00044
        ·
          by_cases h47 : b<47
          ·
            by_cases h46 : b<46
            ·
              have he : b=45 := by omega
              subst b
              change blockCheck caseLookup (64*45) Case2258.rowBlock00045=true
              exact block_00045
            ·
              have he : b=46 := by omega
              subst b
              change blockCheck caseLookup (64*46) Case2258.rowBlock00046=true
              exact block_00046
          ·
            by_cases h48 : b<48
            ·
              have he : b=47 := by omega
              subst b
              change blockCheck caseLookup (64*47) Case2258.rowBlock00047=true
              exact block_00047
            ·
              have he : b=48 := by omega
              subst b
              change blockCheck caseLookup (64*48) Case2258.rowBlock00048=true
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
              change blockCheck caseLookup (64*49) Case2258.rowBlock00049=true
              exact block_00049
            ·
              have he : b=50 := by omega
              subst b
              change blockCheck caseLookup (64*50) Case2258.rowBlock00050=true
              exact block_00050
          ·
            by_cases h52 : b<52
            ·
              have he : b=51 := by omega
              subst b
              change blockCheck caseLookup (64*51) Case2258.rowBlock00051=true
              exact block_00051
            ·
              have he : b=52 := by omega
              subst b
              change blockCheck caseLookup (64*52) Case2258.rowBlock00052=true
              exact block_00052
        ·
          by_cases h55 : b<55
          ·
            by_cases h54 : b<54
            ·
              have he : b=53 := by omega
              subst b
              change blockCheck caseLookup (64*53) Case2258.rowBlock00053=true
              exact block_00053
            ·
              have he : b=54 := by omega
              subst b
              change blockCheck caseLookup (64*54) Case2258.rowBlock00054=true
              exact block_00054
          ·
            by_cases h56 : b<56
            ·
              have he : b=55 := by omega
              subst b
              change blockCheck caseLookup (64*55) Case2258.rowBlock00055=true
              exact block_00055
            ·
              have he : b=56 := by omega
              subst b
              change blockCheck caseLookup (64*56) Case2258.rowBlock00056=true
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
              change blockCheck caseLookup (64*57) Case2258.rowBlock00057=true
              exact block_00057
            ·
              have he : b=58 := by omega
              subst b
              change blockCheck caseLookup (64*58) Case2258.rowBlock00058=true
              exact block_00058
          ·
            by_cases h60 : b<60
            ·
              have he : b=59 := by omega
              subst b
              change blockCheck caseLookup (64*59) Case2258.rowBlock00059=true
              exact block_00059
            ·
              have he : b=60 := by omega
              subst b
              change blockCheck caseLookup (64*60) Case2258.rowBlock00060=true
              exact block_00060
        ·
          by_cases h63 : b<63
          ·
            by_cases h62 : b<62
            ·
              have he : b=61 := by omega
              subst b
              change blockCheck caseLookup (64*61) Case2258.rowBlock00061=true
              exact block_00061
            ·
              have he : b=62 := by omega
              subst b
              change blockCheck caseLookup (64*62) Case2258.rowBlock00062=true
              exact block_00062
          ·
            by_cases h64 : b<64
            ·
              have he : b=63 := by omega
              subst b
              change blockCheck caseLookup (64*63) Case2258.rowBlock00063=true
              exact block_00063
            ·
              by_cases h65 : b<65
              ·
                have he : b=64 := by omega
                subst b
                change blockCheck caseLookup (64*64) Case2258.rowBlock00064=true
                exact block_00064
              ·
                have he : b=65 := by omega
                subst b
                change blockCheck caseLookup (64*65) Case2258.rowBlock00065=true
                exact block_00065
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2258.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2258.nodeCount Case2258.getRow Case2258.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2258.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2258.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2258.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2258
namespace TanukiP62.OutputGraphBranchCover.SplitCase2259
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2259.nodeCount Case2259.getRow Case2259.getWeight
theorem root_bound : Case2259.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2259.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2259.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2259.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2259.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2259.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2259.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2259.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2259.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2259.rowBlock b)=true := by
  change b<3 at hb
  by_cases h1 : b<1
  ·
    have he : b=0 := by omega
    subst b
    change blockCheck caseLookup (64*0) Case2259.rowBlock00000=true
    exact block_00000
  ·
    by_cases h2 : b<2
    ·
      have he : b=1 := by omega
      subst b
      change blockCheck caseLookup (64*1) Case2259.rowBlock00001=true
      exact block_00001
    ·
      have he : b=2 := by omega
      subst b
      change blockCheck caseLookup (64*2) Case2259.rowBlock00002=true
      exact block_00002
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2259.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2259.nodeCount Case2259.getRow Case2259.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2259.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2259.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2259.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2259
namespace TanukiP62.OutputGraphBranchCover.SplitCase2260
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2260.nodeCount Case2260.getRow Case2260.getWeight
theorem root_bound : Case2260.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2260.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2260.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2260.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2260.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2260.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2260.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2260.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2260.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2260.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case2260.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case2260.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case2260.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case2260.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case2260.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case2260.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case2260.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case2260.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case2260.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2260.rowBlock b)=true := by
  change b<13 at hb
  by_cases h6 : b<6
  ·
    by_cases h3 : b<3
    ·
      by_cases h1 : b<1
      ·
        have he : b=0 := by omega
        subst b
        change blockCheck caseLookup (64*0) Case2260.rowBlock00000=true
        exact block_00000
      ·
        by_cases h2 : b<2
        ·
          have he : b=1 := by omega
          subst b
          change blockCheck caseLookup (64*1) Case2260.rowBlock00001=true
          exact block_00001
        ·
          have he : b=2 := by omega
          subst b
          change blockCheck caseLookup (64*2) Case2260.rowBlock00002=true
          exact block_00002
    ·
      by_cases h4 : b<4
      ·
        have he : b=3 := by omega
        subst b
        change blockCheck caseLookup (64*3) Case2260.rowBlock00003=true
        exact block_00003
      ·
        by_cases h5 : b<5
        ·
          have he : b=4 := by omega
          subst b
          change blockCheck caseLookup (64*4) Case2260.rowBlock00004=true
          exact block_00004
        ·
          have he : b=5 := by omega
          subst b
          change blockCheck caseLookup (64*5) Case2260.rowBlock00005=true
          exact block_00005
  ·
    by_cases h9 : b<9
    ·
      by_cases h7 : b<7
      ·
        have he : b=6 := by omega
        subst b
        change blockCheck caseLookup (64*6) Case2260.rowBlock00006=true
        exact block_00006
      ·
        by_cases h8 : b<8
        ·
          have he : b=7 := by omega
          subst b
          change blockCheck caseLookup (64*7) Case2260.rowBlock00007=true
          exact block_00007
        ·
          have he : b=8 := by omega
          subst b
          change blockCheck caseLookup (64*8) Case2260.rowBlock00008=true
          exact block_00008
    ·
      by_cases h11 : b<11
      ·
        by_cases h10 : b<10
        ·
          have he : b=9 := by omega
          subst b
          change blockCheck caseLookup (64*9) Case2260.rowBlock00009=true
          exact block_00009
        ·
          have he : b=10 := by omega
          subst b
          change blockCheck caseLookup (64*10) Case2260.rowBlock00010=true
          exact block_00010
      ·
        by_cases h12 : b<12
        ·
          have he : b=11 := by omega
          subst b
          change blockCheck caseLookup (64*11) Case2260.rowBlock00011=true
          exact block_00011
        ·
          have he : b=12 := by omega
          subst b
          change blockCheck caseLookup (64*12) Case2260.rowBlock00012=true
          exact block_00012
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2260.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2260.nodeCount Case2260.getRow Case2260.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2260.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2260.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2260.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2260
namespace TanukiP62.OutputGraphBranchCover.SplitCase2261
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2261.nodeCount Case2261.getRow Case2261.getWeight
theorem root_bound : Case2261.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2261.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2261.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2261.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2261.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2261.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2261.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2261.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2261.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2261.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case2261.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case2261.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case2261.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case2261.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case2261.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case2261.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case2261.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case2261.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case2261.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2261.rowBlock b)=true := by
  change b<13 at hb
  by_cases h6 : b<6
  ·
    by_cases h3 : b<3
    ·
      by_cases h1 : b<1
      ·
        have he : b=0 := by omega
        subst b
        change blockCheck caseLookup (64*0) Case2261.rowBlock00000=true
        exact block_00000
      ·
        by_cases h2 : b<2
        ·
          have he : b=1 := by omega
          subst b
          change blockCheck caseLookup (64*1) Case2261.rowBlock00001=true
          exact block_00001
        ·
          have he : b=2 := by omega
          subst b
          change blockCheck caseLookup (64*2) Case2261.rowBlock00002=true
          exact block_00002
    ·
      by_cases h4 : b<4
      ·
        have he : b=3 := by omega
        subst b
        change blockCheck caseLookup (64*3) Case2261.rowBlock00003=true
        exact block_00003
      ·
        by_cases h5 : b<5
        ·
          have he : b=4 := by omega
          subst b
          change blockCheck caseLookup (64*4) Case2261.rowBlock00004=true
          exact block_00004
        ·
          have he : b=5 := by omega
          subst b
          change blockCheck caseLookup (64*5) Case2261.rowBlock00005=true
          exact block_00005
  ·
    by_cases h9 : b<9
    ·
      by_cases h7 : b<7
      ·
        have he : b=6 := by omega
        subst b
        change blockCheck caseLookup (64*6) Case2261.rowBlock00006=true
        exact block_00006
      ·
        by_cases h8 : b<8
        ·
          have he : b=7 := by omega
          subst b
          change blockCheck caseLookup (64*7) Case2261.rowBlock00007=true
          exact block_00007
        ·
          have he : b=8 := by omega
          subst b
          change blockCheck caseLookup (64*8) Case2261.rowBlock00008=true
          exact block_00008
    ·
      by_cases h11 : b<11
      ·
        by_cases h10 : b<10
        ·
          have he : b=9 := by omega
          subst b
          change blockCheck caseLookup (64*9) Case2261.rowBlock00009=true
          exact block_00009
        ·
          have he : b=10 := by omega
          subst b
          change blockCheck caseLookup (64*10) Case2261.rowBlock00010=true
          exact block_00010
      ·
        by_cases h12 : b<12
        ·
          have he : b=11 := by omega
          subst b
          change blockCheck caseLookup (64*11) Case2261.rowBlock00011=true
          exact block_00011
        ·
          have he : b=12 := by omega
          subst b
          change blockCheck caseLookup (64*12) Case2261.rowBlock00012=true
          exact block_00012
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2261.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2261.nodeCount Case2261.getRow Case2261.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2261.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2261.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2261.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2261
namespace TanukiP62.OutputGraphBranchCover.SplitCase2262
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2262.nodeCount Case2262.getRow Case2262.getWeight
theorem root_bound : Case2262.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2262.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2262.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2262.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2262.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2262.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2262.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2262.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2262.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2262.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case2262.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case2262.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case2262.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case2262.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case2262.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case2262.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case2262.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case2262.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case2262.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2262.rowBlock b)=true := by
  change b<13 at hb
  by_cases h6 : b<6
  ·
    by_cases h3 : b<3
    ·
      by_cases h1 : b<1
      ·
        have he : b=0 := by omega
        subst b
        change blockCheck caseLookup (64*0) Case2262.rowBlock00000=true
        exact block_00000
      ·
        by_cases h2 : b<2
        ·
          have he : b=1 := by omega
          subst b
          change blockCheck caseLookup (64*1) Case2262.rowBlock00001=true
          exact block_00001
        ·
          have he : b=2 := by omega
          subst b
          change blockCheck caseLookup (64*2) Case2262.rowBlock00002=true
          exact block_00002
    ·
      by_cases h4 : b<4
      ·
        have he : b=3 := by omega
        subst b
        change blockCheck caseLookup (64*3) Case2262.rowBlock00003=true
        exact block_00003
      ·
        by_cases h5 : b<5
        ·
          have he : b=4 := by omega
          subst b
          change blockCheck caseLookup (64*4) Case2262.rowBlock00004=true
          exact block_00004
        ·
          have he : b=5 := by omega
          subst b
          change blockCheck caseLookup (64*5) Case2262.rowBlock00005=true
          exact block_00005
  ·
    by_cases h9 : b<9
    ·
      by_cases h7 : b<7
      ·
        have he : b=6 := by omega
        subst b
        change blockCheck caseLookup (64*6) Case2262.rowBlock00006=true
        exact block_00006
      ·
        by_cases h8 : b<8
        ·
          have he : b=7 := by omega
          subst b
          change blockCheck caseLookup (64*7) Case2262.rowBlock00007=true
          exact block_00007
        ·
          have he : b=8 := by omega
          subst b
          change blockCheck caseLookup (64*8) Case2262.rowBlock00008=true
          exact block_00008
    ·
      by_cases h11 : b<11
      ·
        by_cases h10 : b<10
        ·
          have he : b=9 := by omega
          subst b
          change blockCheck caseLookup (64*9) Case2262.rowBlock00009=true
          exact block_00009
        ·
          have he : b=10 := by omega
          subst b
          change blockCheck caseLookup (64*10) Case2262.rowBlock00010=true
          exact block_00010
      ·
        by_cases h12 : b<12
        ·
          have he : b=11 := by omega
          subst b
          change blockCheck caseLookup (64*11) Case2262.rowBlock00011=true
          exact block_00011
        ·
          have he : b=12 := by omega
          subst b
          change blockCheck caseLookup (64*12) Case2262.rowBlock00012=true
          exact block_00012
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2262.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2262.nodeCount Case2262.getRow Case2262.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2262.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2262.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2262.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2262
namespace TanukiP62.OutputGraphBranchCover.SplitCase2263
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2263.nodeCount Case2263.getRow Case2263.getWeight
theorem root_bound : Case2263.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2263.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2263.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2263.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2263.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2263.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2263.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2263.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2263.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2263.rowBlock b)=true := by
  change b<3 at hb
  by_cases h1 : b<1
  ·
    have he : b=0 := by omega
    subst b
    change blockCheck caseLookup (64*0) Case2263.rowBlock00000=true
    exact block_00000
  ·
    by_cases h2 : b<2
    ·
      have he : b=1 := by omega
      subst b
      change blockCheck caseLookup (64*1) Case2263.rowBlock00001=true
      exact block_00001
    ·
      have he : b=2 := by omega
      subst b
      change blockCheck caseLookup (64*2) Case2263.rowBlock00002=true
      exact block_00002
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2263.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2263.nodeCount Case2263.getRow Case2263.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2263.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2263.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2263.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2263
end
