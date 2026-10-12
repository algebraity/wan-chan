import P_6_2.output_graph_branch_cover_verification.CaseExclusion
import P_6_2.output_graph_branch_cover_verification.Case1776
import P_6_2.output_graph_branch_cover_verification.Case1776WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1777
import P_6_2.output_graph_branch_cover_verification.Case1777WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1778
import P_6_2.output_graph_branch_cover_verification.Case1778WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1779
import P_6_2.output_graph_branch_cover_verification.Case1779WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1780
import P_6_2.output_graph_branch_cover_verification.Case1780WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1781
import P_6_2.output_graph_branch_cover_verification.Case1781WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1782
import P_6_2.output_graph_branch_cover_verification.Case1782WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1783
import P_6_2.output_graph_branch_cover_verification.Case1783WeightBinding
open TanukiP62.BooleanField TanukiP62.DistinctOutputProfile TanukiP62.OutputGraphSymmetry
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace TanukiP62.OutputGraphBranchCover.SplitCase1776
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1776.nodeCount Case1776.getRow Case1776.getWeight
theorem root_bound : Case1776.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1776.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1776.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1776.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1776.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1776.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1776.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1776.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1776.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1776.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1776.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1776.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case1776.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case1776.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case1776.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case1776.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case1776.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case1776.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case1776.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case1776.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case1776.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case1776.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case1776.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1776.rowBlock b)=true := by
  change b<17 at hb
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
          change blockCheck caseLookup (64*0) Case1776.rowBlock00000=true
          exact block_00000
        ·
          have he : b=1 := by omega
          subst b
          change blockCheck caseLookup (64*1) Case1776.rowBlock00001=true
          exact block_00001
      ·
        by_cases h3 : b<3
        ·
          have he : b=2 := by omega
          subst b
          change blockCheck caseLookup (64*2) Case1776.rowBlock00002=true
          exact block_00002
        ·
          have he : b=3 := by omega
          subst b
          change blockCheck caseLookup (64*3) Case1776.rowBlock00003=true
          exact block_00003
    ·
      by_cases h6 : b<6
      ·
        by_cases h5 : b<5
        ·
          have he : b=4 := by omega
          subst b
          change blockCheck caseLookup (64*4) Case1776.rowBlock00004=true
          exact block_00004
        ·
          have he : b=5 := by omega
          subst b
          change blockCheck caseLookup (64*5) Case1776.rowBlock00005=true
          exact block_00005
      ·
        by_cases h7 : b<7
        ·
          have he : b=6 := by omega
          subst b
          change blockCheck caseLookup (64*6) Case1776.rowBlock00006=true
          exact block_00006
        ·
          have he : b=7 := by omega
          subst b
          change blockCheck caseLookup (64*7) Case1776.rowBlock00007=true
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
          change blockCheck caseLookup (64*8) Case1776.rowBlock00008=true
          exact block_00008
        ·
          have he : b=9 := by omega
          subst b
          change blockCheck caseLookup (64*9) Case1776.rowBlock00009=true
          exact block_00009
      ·
        by_cases h11 : b<11
        ·
          have he : b=10 := by omega
          subst b
          change blockCheck caseLookup (64*10) Case1776.rowBlock00010=true
          exact block_00010
        ·
          have he : b=11 := by omega
          subst b
          change blockCheck caseLookup (64*11) Case1776.rowBlock00011=true
          exact block_00011
    ·
      by_cases h14 : b<14
      ·
        by_cases h13 : b<13
        ·
          have he : b=12 := by omega
          subst b
          change blockCheck caseLookup (64*12) Case1776.rowBlock00012=true
          exact block_00012
        ·
          have he : b=13 := by omega
          subst b
          change blockCheck caseLookup (64*13) Case1776.rowBlock00013=true
          exact block_00013
      ·
        by_cases h15 : b<15
        ·
          have he : b=14 := by omega
          subst b
          change blockCheck caseLookup (64*14) Case1776.rowBlock00014=true
          exact block_00014
        ·
          by_cases h16 : b<16
          ·
            have he : b=15 := by omega
            subst b
            change blockCheck caseLookup (64*15) Case1776.rowBlock00015=true
            exact block_00015
          ·
            have he : b=16 := by omega
            subst b
            change blockCheck caseLookup (64*16) Case1776.rowBlock00016=true
            exact block_00016
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1776.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1776.nodeCount Case1776.getRow Case1776.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1776.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1776.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1776.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1776
namespace TanukiP62.OutputGraphBranchCover.SplitCase1777
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1777.nodeCount Case1777.getRow Case1777.getWeight
theorem root_bound : Case1777.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1777.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1777.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1777.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1777.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1777.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1777.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1777.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1777.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1777.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1777.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1777.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case1777.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case1777.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case1777.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case1777.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case1777.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case1777.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case1777.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case1777.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case1777.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case1777.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case1777.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1777.rowBlock b)=true := by
  change b<17 at hb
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
          change blockCheck caseLookup (64*0) Case1777.rowBlock00000=true
          exact block_00000
        ·
          have he : b=1 := by omega
          subst b
          change blockCheck caseLookup (64*1) Case1777.rowBlock00001=true
          exact block_00001
      ·
        by_cases h3 : b<3
        ·
          have he : b=2 := by omega
          subst b
          change blockCheck caseLookup (64*2) Case1777.rowBlock00002=true
          exact block_00002
        ·
          have he : b=3 := by omega
          subst b
          change blockCheck caseLookup (64*3) Case1777.rowBlock00003=true
          exact block_00003
    ·
      by_cases h6 : b<6
      ·
        by_cases h5 : b<5
        ·
          have he : b=4 := by omega
          subst b
          change blockCheck caseLookup (64*4) Case1777.rowBlock00004=true
          exact block_00004
        ·
          have he : b=5 := by omega
          subst b
          change blockCheck caseLookup (64*5) Case1777.rowBlock00005=true
          exact block_00005
      ·
        by_cases h7 : b<7
        ·
          have he : b=6 := by omega
          subst b
          change blockCheck caseLookup (64*6) Case1777.rowBlock00006=true
          exact block_00006
        ·
          have he : b=7 := by omega
          subst b
          change blockCheck caseLookup (64*7) Case1777.rowBlock00007=true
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
          change blockCheck caseLookup (64*8) Case1777.rowBlock00008=true
          exact block_00008
        ·
          have he : b=9 := by omega
          subst b
          change blockCheck caseLookup (64*9) Case1777.rowBlock00009=true
          exact block_00009
      ·
        by_cases h11 : b<11
        ·
          have he : b=10 := by omega
          subst b
          change blockCheck caseLookup (64*10) Case1777.rowBlock00010=true
          exact block_00010
        ·
          have he : b=11 := by omega
          subst b
          change blockCheck caseLookup (64*11) Case1777.rowBlock00011=true
          exact block_00011
    ·
      by_cases h14 : b<14
      ·
        by_cases h13 : b<13
        ·
          have he : b=12 := by omega
          subst b
          change blockCheck caseLookup (64*12) Case1777.rowBlock00012=true
          exact block_00012
        ·
          have he : b=13 := by omega
          subst b
          change blockCheck caseLookup (64*13) Case1777.rowBlock00013=true
          exact block_00013
      ·
        by_cases h15 : b<15
        ·
          have he : b=14 := by omega
          subst b
          change blockCheck caseLookup (64*14) Case1777.rowBlock00014=true
          exact block_00014
        ·
          by_cases h16 : b<16
          ·
            have he : b=15 := by omega
            subst b
            change blockCheck caseLookup (64*15) Case1777.rowBlock00015=true
            exact block_00015
          ·
            have he : b=16 := by omega
            subst b
            change blockCheck caseLookup (64*16) Case1777.rowBlock00016=true
            exact block_00016
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1777.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1777.nodeCount Case1777.getRow Case1777.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1777.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1777.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1777.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1777
namespace TanukiP62.OutputGraphBranchCover.SplitCase1778
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1778.nodeCount Case1778.getRow Case1778.getWeight
theorem root_bound : Case1778.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1778.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1778.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1778.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1778.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1778.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1778.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1778.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1778.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1778.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1778.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1778.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case1778.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case1778.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case1778.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case1778.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case1778.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case1778.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case1778.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case1778.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case1778.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case1778.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case1778.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case1778.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case1778.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case1778.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case1778.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case1778.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case1778.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case1778.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case1778.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case1778.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case1778.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case1778.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case1778.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case1778.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case1778.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem block_00031 : blockCheck caseLookup 1984 Case1778.rowBlock00031=true := by decide +kernel
#print axioms block_00031
theorem block_00032 : blockCheck caseLookup 2048 Case1778.rowBlock00032=true := by decide +kernel
#print axioms block_00032
theorem block_00033 : blockCheck caseLookup 2112 Case1778.rowBlock00033=true := by decide +kernel
#print axioms block_00033
theorem block_00034 : blockCheck caseLookup 2176 Case1778.rowBlock00034=true := by decide +kernel
#print axioms block_00034
theorem block_00035 : blockCheck caseLookup 2240 Case1778.rowBlock00035=true := by decide +kernel
#print axioms block_00035
theorem block_00036 : blockCheck caseLookup 2304 Case1778.rowBlock00036=true := by decide +kernel
#print axioms block_00036
theorem block_00037 : blockCheck caseLookup 2368 Case1778.rowBlock00037=true := by decide +kernel
#print axioms block_00037
theorem block_00038 : blockCheck caseLookup 2432 Case1778.rowBlock00038=true := by decide +kernel
#print axioms block_00038
theorem block_00039 : blockCheck caseLookup 2496 Case1778.rowBlock00039=true := by decide +kernel
#print axioms block_00039
theorem block_00040 : blockCheck caseLookup 2560 Case1778.rowBlock00040=true := by decide +kernel
#print axioms block_00040
theorem block_00041 : blockCheck caseLookup 2624 Case1778.rowBlock00041=true := by decide +kernel
#print axioms block_00041
theorem block_00042 : blockCheck caseLookup 2688 Case1778.rowBlock00042=true := by decide +kernel
#print axioms block_00042
theorem block_00043 : blockCheck caseLookup 2752 Case1778.rowBlock00043=true := by decide +kernel
#print axioms block_00043
theorem block_00044 : blockCheck caseLookup 2816 Case1778.rowBlock00044=true := by decide +kernel
#print axioms block_00044
theorem block_00045 : blockCheck caseLookup 2880 Case1778.rowBlock00045=true := by decide +kernel
#print axioms block_00045
theorem block_00046 : blockCheck caseLookup 2944 Case1778.rowBlock00046=true := by decide +kernel
#print axioms block_00046
theorem block_00047 : blockCheck caseLookup 3008 Case1778.rowBlock00047=true := by decide +kernel
#print axioms block_00047
theorem block_00048 : blockCheck caseLookup 3072 Case1778.rowBlock00048=true := by decide +kernel
#print axioms block_00048
theorem block_00049 : blockCheck caseLookup 3136 Case1778.rowBlock00049=true := by decide +kernel
#print axioms block_00049
theorem block_00050 : blockCheck caseLookup 3200 Case1778.rowBlock00050=true := by decide +kernel
#print axioms block_00050
theorem block_00051 : blockCheck caseLookup 3264 Case1778.rowBlock00051=true := by decide +kernel
#print axioms block_00051
theorem block_00052 : blockCheck caseLookup 3328 Case1778.rowBlock00052=true := by decide +kernel
#print axioms block_00052
theorem block_00053 : blockCheck caseLookup 3392 Case1778.rowBlock00053=true := by decide +kernel
#print axioms block_00053
theorem block_00054 : blockCheck caseLookup 3456 Case1778.rowBlock00054=true := by decide +kernel
#print axioms block_00054
theorem block_00055 : blockCheck caseLookup 3520 Case1778.rowBlock00055=true := by decide +kernel
#print axioms block_00055
theorem block_00056 : blockCheck caseLookup 3584 Case1778.rowBlock00056=true := by decide +kernel
#print axioms block_00056
theorem block_00057 : blockCheck caseLookup 3648 Case1778.rowBlock00057=true := by decide +kernel
#print axioms block_00057
theorem block_00058 : blockCheck caseLookup 3712 Case1778.rowBlock00058=true := by decide +kernel
#print axioms block_00058
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1778.rowBlock b)=true := by
  change b<59 at hb
  by_cases h29 : b<29
  ·
    by_cases h14 : b<14
    ·
      by_cases h7 : b<7
      ·
        by_cases h3 : b<3
        ·
          by_cases h1 : b<1
          ·
            have he : b=0 := by omega
            subst b
            change blockCheck caseLookup (64*0) Case1778.rowBlock00000=true
            exact block_00000
          ·
            by_cases h2 : b<2
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck caseLookup (64*1) Case1778.rowBlock00001=true
              exact block_00001
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck caseLookup (64*2) Case1778.rowBlock00002=true
              exact block_00002
        ·
          by_cases h5 : b<5
          ·
            by_cases h4 : b<4
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck caseLookup (64*3) Case1778.rowBlock00003=true
              exact block_00003
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck caseLookup (64*4) Case1778.rowBlock00004=true
              exact block_00004
          ·
            by_cases h6 : b<6
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck caseLookup (64*5) Case1778.rowBlock00005=true
              exact block_00005
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck caseLookup (64*6) Case1778.rowBlock00006=true
              exact block_00006
      ·
        by_cases h10 : b<10
        ·
          by_cases h8 : b<8
          ·
            have he : b=7 := by omega
            subst b
            change blockCheck caseLookup (64*7) Case1778.rowBlock00007=true
            exact block_00007
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck caseLookup (64*8) Case1778.rowBlock00008=true
              exact block_00008
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck caseLookup (64*9) Case1778.rowBlock00009=true
              exact block_00009
        ·
          by_cases h12 : b<12
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck caseLookup (64*10) Case1778.rowBlock00010=true
              exact block_00010
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck caseLookup (64*11) Case1778.rowBlock00011=true
              exact block_00011
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck caseLookup (64*12) Case1778.rowBlock00012=true
              exact block_00012
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck caseLookup (64*13) Case1778.rowBlock00013=true
              exact block_00013
    ·
      by_cases h21 : b<21
      ·
        by_cases h17 : b<17
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change blockCheck caseLookup (64*14) Case1778.rowBlock00014=true
            exact block_00014
          ·
            by_cases h16 : b<16
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck caseLookup (64*15) Case1778.rowBlock00015=true
              exact block_00015
            ·
              have he : b=16 := by omega
              subst b
              change blockCheck caseLookup (64*16) Case1778.rowBlock00016=true
              exact block_00016
        ·
          by_cases h19 : b<19
          ·
            by_cases h18 : b<18
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck caseLookup (64*17) Case1778.rowBlock00017=true
              exact block_00017
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck caseLookup (64*18) Case1778.rowBlock00018=true
              exact block_00018
          ·
            by_cases h20 : b<20
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck caseLookup (64*19) Case1778.rowBlock00019=true
              exact block_00019
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck caseLookup (64*20) Case1778.rowBlock00020=true
              exact block_00020
      ·
        by_cases h25 : b<25
        ·
          by_cases h23 : b<23
          ·
            by_cases h22 : b<22
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck caseLookup (64*21) Case1778.rowBlock00021=true
              exact block_00021
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck caseLookup (64*22) Case1778.rowBlock00022=true
              exact block_00022
          ·
            by_cases h24 : b<24
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck caseLookup (64*23) Case1778.rowBlock00023=true
              exact block_00023
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck caseLookup (64*24) Case1778.rowBlock00024=true
              exact block_00024
        ·
          by_cases h27 : b<27
          ·
            by_cases h26 : b<26
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck caseLookup (64*25) Case1778.rowBlock00025=true
              exact block_00025
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck caseLookup (64*26) Case1778.rowBlock00026=true
              exact block_00026
          ·
            by_cases h28 : b<28
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck caseLookup (64*27) Case1778.rowBlock00027=true
              exact block_00027
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck caseLookup (64*28) Case1778.rowBlock00028=true
              exact block_00028
  ·
    by_cases h44 : b<44
    ·
      by_cases h36 : b<36
      ·
        by_cases h32 : b<32
        ·
          by_cases h30 : b<30
          ·
            have he : b=29 := by omega
            subst b
            change blockCheck caseLookup (64*29) Case1778.rowBlock00029=true
            exact block_00029
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck caseLookup (64*30) Case1778.rowBlock00030=true
              exact block_00030
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck caseLookup (64*31) Case1778.rowBlock00031=true
              exact block_00031
        ·
          by_cases h34 : b<34
          ·
            by_cases h33 : b<33
            ·
              have he : b=32 := by omega
              subst b
              change blockCheck caseLookup (64*32) Case1778.rowBlock00032=true
              exact block_00032
            ·
              have he : b=33 := by omega
              subst b
              change blockCheck caseLookup (64*33) Case1778.rowBlock00033=true
              exact block_00033
          ·
            by_cases h35 : b<35
            ·
              have he : b=34 := by omega
              subst b
              change blockCheck caseLookup (64*34) Case1778.rowBlock00034=true
              exact block_00034
            ·
              have he : b=35 := by omega
              subst b
              change blockCheck caseLookup (64*35) Case1778.rowBlock00035=true
              exact block_00035
      ·
        by_cases h40 : b<40
        ·
          by_cases h38 : b<38
          ·
            by_cases h37 : b<37
            ·
              have he : b=36 := by omega
              subst b
              change blockCheck caseLookup (64*36) Case1778.rowBlock00036=true
              exact block_00036
            ·
              have he : b=37 := by omega
              subst b
              change blockCheck caseLookup (64*37) Case1778.rowBlock00037=true
              exact block_00037
          ·
            by_cases h39 : b<39
            ·
              have he : b=38 := by omega
              subst b
              change blockCheck caseLookup (64*38) Case1778.rowBlock00038=true
              exact block_00038
            ·
              have he : b=39 := by omega
              subst b
              change blockCheck caseLookup (64*39) Case1778.rowBlock00039=true
              exact block_00039
        ·
          by_cases h42 : b<42
          ·
            by_cases h41 : b<41
            ·
              have he : b=40 := by omega
              subst b
              change blockCheck caseLookup (64*40) Case1778.rowBlock00040=true
              exact block_00040
            ·
              have he : b=41 := by omega
              subst b
              change blockCheck caseLookup (64*41) Case1778.rowBlock00041=true
              exact block_00041
          ·
            by_cases h43 : b<43
            ·
              have he : b=42 := by omega
              subst b
              change blockCheck caseLookup (64*42) Case1778.rowBlock00042=true
              exact block_00042
            ·
              have he : b=43 := by omega
              subst b
              change blockCheck caseLookup (64*43) Case1778.rowBlock00043=true
              exact block_00043
    ·
      by_cases h51 : b<51
      ·
        by_cases h47 : b<47
        ·
          by_cases h45 : b<45
          ·
            have he : b=44 := by omega
            subst b
            change blockCheck caseLookup (64*44) Case1778.rowBlock00044=true
            exact block_00044
          ·
            by_cases h46 : b<46
            ·
              have he : b=45 := by omega
              subst b
              change blockCheck caseLookup (64*45) Case1778.rowBlock00045=true
              exact block_00045
            ·
              have he : b=46 := by omega
              subst b
              change blockCheck caseLookup (64*46) Case1778.rowBlock00046=true
              exact block_00046
        ·
          by_cases h49 : b<49
          ·
            by_cases h48 : b<48
            ·
              have he : b=47 := by omega
              subst b
              change blockCheck caseLookup (64*47) Case1778.rowBlock00047=true
              exact block_00047
            ·
              have he : b=48 := by omega
              subst b
              change blockCheck caseLookup (64*48) Case1778.rowBlock00048=true
              exact block_00048
          ·
            by_cases h50 : b<50
            ·
              have he : b=49 := by omega
              subst b
              change blockCheck caseLookup (64*49) Case1778.rowBlock00049=true
              exact block_00049
            ·
              have he : b=50 := by omega
              subst b
              change blockCheck caseLookup (64*50) Case1778.rowBlock00050=true
              exact block_00050
      ·
        by_cases h55 : b<55
        ·
          by_cases h53 : b<53
          ·
            by_cases h52 : b<52
            ·
              have he : b=51 := by omega
              subst b
              change blockCheck caseLookup (64*51) Case1778.rowBlock00051=true
              exact block_00051
            ·
              have he : b=52 := by omega
              subst b
              change blockCheck caseLookup (64*52) Case1778.rowBlock00052=true
              exact block_00052
          ·
            by_cases h54 : b<54
            ·
              have he : b=53 := by omega
              subst b
              change blockCheck caseLookup (64*53) Case1778.rowBlock00053=true
              exact block_00053
            ·
              have he : b=54 := by omega
              subst b
              change blockCheck caseLookup (64*54) Case1778.rowBlock00054=true
              exact block_00054
        ·
          by_cases h57 : b<57
          ·
            by_cases h56 : b<56
            ·
              have he : b=55 := by omega
              subst b
              change blockCheck caseLookup (64*55) Case1778.rowBlock00055=true
              exact block_00055
            ·
              have he : b=56 := by omega
              subst b
              change blockCheck caseLookup (64*56) Case1778.rowBlock00056=true
              exact block_00056
          ·
            by_cases h58 : b<58
            ·
              have he : b=57 := by omega
              subst b
              change blockCheck caseLookup (64*57) Case1778.rowBlock00057=true
              exact block_00057
            ·
              have he : b=58 := by omega
              subst b
              change blockCheck caseLookup (64*58) Case1778.rowBlock00058=true
              exact block_00058
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1778.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1778.nodeCount Case1778.getRow Case1778.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1778.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1778.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1778.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1778
namespace TanukiP62.OutputGraphBranchCover.SplitCase1779
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1779.nodeCount Case1779.getRow Case1779.getWeight
theorem root_bound : Case1779.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1779.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1779.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1779.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1779.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1779.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1779.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1779.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1779.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1779.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1779.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1779.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case1779.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case1779.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case1779.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case1779.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case1779.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case1779.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case1779.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case1779.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case1779.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case1779.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case1779.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case1779.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case1779.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1779.rowBlock b)=true := by
  change b<19 at hb
  by_cases h9 : b<9
  ·
    by_cases h4 : b<4
    ·
      by_cases h2 : b<2
      ·
        by_cases h1 : b<1
        ·
          have he : b=0 := by omega
          subst b
          change blockCheck caseLookup (64*0) Case1779.rowBlock00000=true
          exact block_00000
        ·
          have he : b=1 := by omega
          subst b
          change blockCheck caseLookup (64*1) Case1779.rowBlock00001=true
          exact block_00001
      ·
        by_cases h3 : b<3
        ·
          have he : b=2 := by omega
          subst b
          change blockCheck caseLookup (64*2) Case1779.rowBlock00002=true
          exact block_00002
        ·
          have he : b=3 := by omega
          subst b
          change blockCheck caseLookup (64*3) Case1779.rowBlock00003=true
          exact block_00003
    ·
      by_cases h6 : b<6
      ·
        by_cases h5 : b<5
        ·
          have he : b=4 := by omega
          subst b
          change blockCheck caseLookup (64*4) Case1779.rowBlock00004=true
          exact block_00004
        ·
          have he : b=5 := by omega
          subst b
          change blockCheck caseLookup (64*5) Case1779.rowBlock00005=true
          exact block_00005
      ·
        by_cases h7 : b<7
        ·
          have he : b=6 := by omega
          subst b
          change blockCheck caseLookup (64*6) Case1779.rowBlock00006=true
          exact block_00006
        ·
          by_cases h8 : b<8
          ·
            have he : b=7 := by omega
            subst b
            change blockCheck caseLookup (64*7) Case1779.rowBlock00007=true
            exact block_00007
          ·
            have he : b=8 := by omega
            subst b
            change blockCheck caseLookup (64*8) Case1779.rowBlock00008=true
            exact block_00008
  ·
    by_cases h14 : b<14
    ·
      by_cases h11 : b<11
      ·
        by_cases h10 : b<10
        ·
          have he : b=9 := by omega
          subst b
          change blockCheck caseLookup (64*9) Case1779.rowBlock00009=true
          exact block_00009
        ·
          have he : b=10 := by omega
          subst b
          change blockCheck caseLookup (64*10) Case1779.rowBlock00010=true
          exact block_00010
      ·
        by_cases h12 : b<12
        ·
          have he : b=11 := by omega
          subst b
          change blockCheck caseLookup (64*11) Case1779.rowBlock00011=true
          exact block_00011
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change blockCheck caseLookup (64*12) Case1779.rowBlock00012=true
            exact block_00012
          ·
            have he : b=13 := by omega
            subst b
            change blockCheck caseLookup (64*13) Case1779.rowBlock00013=true
            exact block_00013
    ·
      by_cases h16 : b<16
      ·
        by_cases h15 : b<15
        ·
          have he : b=14 := by omega
          subst b
          change blockCheck caseLookup (64*14) Case1779.rowBlock00014=true
          exact block_00014
        ·
          have he : b=15 := by omega
          subst b
          change blockCheck caseLookup (64*15) Case1779.rowBlock00015=true
          exact block_00015
      ·
        by_cases h17 : b<17
        ·
          have he : b=16 := by omega
          subst b
          change blockCheck caseLookup (64*16) Case1779.rowBlock00016=true
          exact block_00016
        ·
          by_cases h18 : b<18
          ·
            have he : b=17 := by omega
            subst b
            change blockCheck caseLookup (64*17) Case1779.rowBlock00017=true
            exact block_00017
          ·
            have he : b=18 := by omega
            subst b
            change blockCheck caseLookup (64*18) Case1779.rowBlock00018=true
            exact block_00018
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1779.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1779.nodeCount Case1779.getRow Case1779.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1779.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1779.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1779.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1779
namespace TanukiP62.OutputGraphBranchCover.SplitCase1780
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1780.nodeCount Case1780.getRow Case1780.getWeight
theorem root_bound : Case1780.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1780.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1780.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1780.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1780.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1780.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1780.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1780.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1780.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1780.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1780.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1780.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case1780.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case1780.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case1780.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case1780.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case1780.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case1780.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case1780.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case1780.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case1780.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case1780.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case1780.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case1780.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case1780.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case1780.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case1780.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case1780.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case1780.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case1780.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case1780.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case1780.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case1780.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case1780.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case1780.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case1780.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case1780.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem block_00031 : blockCheck caseLookup 1984 Case1780.rowBlock00031=true := by decide +kernel
#print axioms block_00031
theorem block_00032 : blockCheck caseLookup 2048 Case1780.rowBlock00032=true := by decide +kernel
#print axioms block_00032
theorem block_00033 : blockCheck caseLookup 2112 Case1780.rowBlock00033=true := by decide +kernel
#print axioms block_00033
theorem block_00034 : blockCheck caseLookup 2176 Case1780.rowBlock00034=true := by decide +kernel
#print axioms block_00034
theorem block_00035 : blockCheck caseLookup 2240 Case1780.rowBlock00035=true := by decide +kernel
#print axioms block_00035
theorem block_00036 : blockCheck caseLookup 2304 Case1780.rowBlock00036=true := by decide +kernel
#print axioms block_00036
theorem block_00037 : blockCheck caseLookup 2368 Case1780.rowBlock00037=true := by decide +kernel
#print axioms block_00037
theorem block_00038 : blockCheck caseLookup 2432 Case1780.rowBlock00038=true := by decide +kernel
#print axioms block_00038
theorem block_00039 : blockCheck caseLookup 2496 Case1780.rowBlock00039=true := by decide +kernel
#print axioms block_00039
theorem block_00040 : blockCheck caseLookup 2560 Case1780.rowBlock00040=true := by decide +kernel
#print axioms block_00040
theorem block_00041 : blockCheck caseLookup 2624 Case1780.rowBlock00041=true := by decide +kernel
#print axioms block_00041
theorem block_00042 : blockCheck caseLookup 2688 Case1780.rowBlock00042=true := by decide +kernel
#print axioms block_00042
theorem block_00043 : blockCheck caseLookup 2752 Case1780.rowBlock00043=true := by decide +kernel
#print axioms block_00043
theorem block_00044 : blockCheck caseLookup 2816 Case1780.rowBlock00044=true := by decide +kernel
#print axioms block_00044
theorem block_00045 : blockCheck caseLookup 2880 Case1780.rowBlock00045=true := by decide +kernel
#print axioms block_00045
theorem block_00046 : blockCheck caseLookup 2944 Case1780.rowBlock00046=true := by decide +kernel
#print axioms block_00046
theorem block_00047 : blockCheck caseLookup 3008 Case1780.rowBlock00047=true := by decide +kernel
#print axioms block_00047
theorem block_00048 : blockCheck caseLookup 3072 Case1780.rowBlock00048=true := by decide +kernel
#print axioms block_00048
theorem block_00049 : blockCheck caseLookup 3136 Case1780.rowBlock00049=true := by decide +kernel
#print axioms block_00049
theorem block_00050 : blockCheck caseLookup 3200 Case1780.rowBlock00050=true := by decide +kernel
#print axioms block_00050
theorem block_00051 : blockCheck caseLookup 3264 Case1780.rowBlock00051=true := by decide +kernel
#print axioms block_00051
theorem block_00052 : blockCheck caseLookup 3328 Case1780.rowBlock00052=true := by decide +kernel
#print axioms block_00052
theorem block_00053 : blockCheck caseLookup 3392 Case1780.rowBlock00053=true := by decide +kernel
#print axioms block_00053
theorem block_00054 : blockCheck caseLookup 3456 Case1780.rowBlock00054=true := by decide +kernel
#print axioms block_00054
theorem block_00055 : blockCheck caseLookup 3520 Case1780.rowBlock00055=true := by decide +kernel
#print axioms block_00055
theorem block_00056 : blockCheck caseLookup 3584 Case1780.rowBlock00056=true := by decide +kernel
#print axioms block_00056
theorem block_00057 : blockCheck caseLookup 3648 Case1780.rowBlock00057=true := by decide +kernel
#print axioms block_00057
theorem block_00058 : blockCheck caseLookup 3712 Case1780.rowBlock00058=true := by decide +kernel
#print axioms block_00058
theorem block_00059 : blockCheck caseLookup 3776 Case1780.rowBlock00059=true := by decide +kernel
#print axioms block_00059
theorem block_00060 : blockCheck caseLookup 3840 Case1780.rowBlock00060=true := by decide +kernel
#print axioms block_00060
theorem block_00061 : blockCheck caseLookup 3904 Case1780.rowBlock00061=true := by decide +kernel
#print axioms block_00061
theorem block_00062 : blockCheck caseLookup 3968 Case1780.rowBlock00062=true := by decide +kernel
#print axioms block_00062
theorem block_00063 : blockCheck caseLookup 4032 Case1780.rowBlock00063=true := by decide +kernel
#print axioms block_00063
theorem block_00064 : blockCheck caseLookup 4096 Case1780.rowBlock00064=true := by decide +kernel
#print axioms block_00064
theorem block_00065 : blockCheck caseLookup 4160 Case1780.rowBlock00065=true := by decide +kernel
#print axioms block_00065
theorem block_00066 : blockCheck caseLookup 4224 Case1780.rowBlock00066=true := by decide +kernel
#print axioms block_00066
theorem block_00067 : blockCheck caseLookup 4288 Case1780.rowBlock00067=true := by decide +kernel
#print axioms block_00067
theorem block_00068 : blockCheck caseLookup 4352 Case1780.rowBlock00068=true := by decide +kernel
#print axioms block_00068
theorem block_00069 : blockCheck caseLookup 4416 Case1780.rowBlock00069=true := by decide +kernel
#print axioms block_00069
theorem block_00070 : blockCheck caseLookup 4480 Case1780.rowBlock00070=true := by decide +kernel
#print axioms block_00070
theorem block_00071 : blockCheck caseLookup 4544 Case1780.rowBlock00071=true := by decide +kernel
#print axioms block_00071
theorem block_00072 : blockCheck caseLookup 4608 Case1780.rowBlock00072=true := by decide +kernel
#print axioms block_00072
theorem block_00073 : blockCheck caseLookup 4672 Case1780.rowBlock00073=true := by decide +kernel
#print axioms block_00073
theorem block_00074 : blockCheck caseLookup 4736 Case1780.rowBlock00074=true := by decide +kernel
#print axioms block_00074
theorem block_00075 : blockCheck caseLookup 4800 Case1780.rowBlock00075=true := by decide +kernel
#print axioms block_00075
theorem block_00076 : blockCheck caseLookup 4864 Case1780.rowBlock00076=true := by decide +kernel
#print axioms block_00076
theorem block_00077 : blockCheck caseLookup 4928 Case1780.rowBlock00077=true := by decide +kernel
#print axioms block_00077
theorem block_00078 : blockCheck caseLookup 4992 Case1780.rowBlock00078=true := by decide +kernel
#print axioms block_00078
theorem block_00079 : blockCheck caseLookup 5056 Case1780.rowBlock00079=true := by decide +kernel
#print axioms block_00079
theorem block_00080 : blockCheck caseLookup 5120 Case1780.rowBlock00080=true := by decide +kernel
#print axioms block_00080
theorem block_00081 : blockCheck caseLookup 5184 Case1780.rowBlock00081=true := by decide +kernel
#print axioms block_00081
theorem block_00082 : blockCheck caseLookup 5248 Case1780.rowBlock00082=true := by decide +kernel
#print axioms block_00082
theorem block_00083 : blockCheck caseLookup 5312 Case1780.rowBlock00083=true := by decide +kernel
#print axioms block_00083
theorem block_00084 : blockCheck caseLookup 5376 Case1780.rowBlock00084=true := by decide +kernel
#print axioms block_00084
theorem block_00085 : blockCheck caseLookup 5440 Case1780.rowBlock00085=true := by decide +kernel
#print axioms block_00085
theorem block_00086 : blockCheck caseLookup 5504 Case1780.rowBlock00086=true := by decide +kernel
#print axioms block_00086
theorem block_00087 : blockCheck caseLookup 5568 Case1780.rowBlock00087=true := by decide +kernel
#print axioms block_00087
theorem block_00088 : blockCheck caseLookup 5632 Case1780.rowBlock00088=true := by decide +kernel
#print axioms block_00088
theorem block_00089 : blockCheck caseLookup 5696 Case1780.rowBlock00089=true := by decide +kernel
#print axioms block_00089
theorem block_00090 : blockCheck caseLookup 5760 Case1780.rowBlock00090=true := by decide +kernel
#print axioms block_00090
theorem block_00091 : blockCheck caseLookup 5824 Case1780.rowBlock00091=true := by decide +kernel
#print axioms block_00091
theorem block_00092 : blockCheck caseLookup 5888 Case1780.rowBlock00092=true := by decide +kernel
#print axioms block_00092
theorem block_00093 : blockCheck caseLookup 5952 Case1780.rowBlock00093=true := by decide +kernel
#print axioms block_00093
theorem block_00094 : blockCheck caseLookup 6016 Case1780.rowBlock00094=true := by decide +kernel
#print axioms block_00094
theorem block_00095 : blockCheck caseLookup 6080 Case1780.rowBlock00095=true := by decide +kernel
#print axioms block_00095
theorem block_00096 : blockCheck caseLookup 6144 Case1780.rowBlock00096=true := by decide +kernel
#print axioms block_00096
theorem block_00097 : blockCheck caseLookup 6208 Case1780.rowBlock00097=true := by decide +kernel
#print axioms block_00097
theorem block_00098 : blockCheck caseLookup 6272 Case1780.rowBlock00098=true := by decide +kernel
#print axioms block_00098
theorem block_00099 : blockCheck caseLookup 6336 Case1780.rowBlock00099=true := by decide +kernel
#print axioms block_00099
theorem block_00100 : blockCheck caseLookup 6400 Case1780.rowBlock00100=true := by decide +kernel
#print axioms block_00100
theorem block_00101 : blockCheck caseLookup 6464 Case1780.rowBlock00101=true := by decide +kernel
#print axioms block_00101
theorem block_00102 : blockCheck caseLookup 6528 Case1780.rowBlock00102=true := by decide +kernel
#print axioms block_00102
theorem block_00103 : blockCheck caseLookup 6592 Case1780.rowBlock00103=true := by decide +kernel
#print axioms block_00103
theorem block_00104 : blockCheck caseLookup 6656 Case1780.rowBlock00104=true := by decide +kernel
#print axioms block_00104
theorem block_00105 : blockCheck caseLookup 6720 Case1780.rowBlock00105=true := by decide +kernel
#print axioms block_00105
theorem block_00106 : blockCheck caseLookup 6784 Case1780.rowBlock00106=true := by decide +kernel
#print axioms block_00106
theorem block_00107 : blockCheck caseLookup 6848 Case1780.rowBlock00107=true := by decide +kernel
#print axioms block_00107
theorem block_00108 : blockCheck caseLookup 6912 Case1780.rowBlock00108=true := by decide +kernel
#print axioms block_00108
theorem block_00109 : blockCheck caseLookup 6976 Case1780.rowBlock00109=true := by decide +kernel
#print axioms block_00109
theorem block_00110 : blockCheck caseLookup 7040 Case1780.rowBlock00110=true := by decide +kernel
#print axioms block_00110
theorem block_00111 : blockCheck caseLookup 7104 Case1780.rowBlock00111=true := by decide +kernel
#print axioms block_00111
theorem block_00112 : blockCheck caseLookup 7168 Case1780.rowBlock00112=true := by decide +kernel
#print axioms block_00112
theorem block_00113 : blockCheck caseLookup 7232 Case1780.rowBlock00113=true := by decide +kernel
#print axioms block_00113
theorem block_00114 : blockCheck caseLookup 7296 Case1780.rowBlock00114=true := by decide +kernel
#print axioms block_00114
theorem block_00115 : blockCheck caseLookup 7360 Case1780.rowBlock00115=true := by decide +kernel
#print axioms block_00115
theorem block_00116 : blockCheck caseLookup 7424 Case1780.rowBlock00116=true := by decide +kernel
#print axioms block_00116
theorem block_00117 : blockCheck caseLookup 7488 Case1780.rowBlock00117=true := by decide +kernel
#print axioms block_00117
theorem block_00118 : blockCheck caseLookup 7552 Case1780.rowBlock00118=true := by decide +kernel
#print axioms block_00118
theorem block_00119 : blockCheck caseLookup 7616 Case1780.rowBlock00119=true := by decide +kernel
#print axioms block_00119
theorem block_00120 : blockCheck caseLookup 7680 Case1780.rowBlock00120=true := by decide +kernel
#print axioms block_00120
theorem block_00121 : blockCheck caseLookup 7744 Case1780.rowBlock00121=true := by decide +kernel
#print axioms block_00121
theorem block_00122 : blockCheck caseLookup 7808 Case1780.rowBlock00122=true := by decide +kernel
#print axioms block_00122
theorem block_00123 : blockCheck caseLookup 7872 Case1780.rowBlock00123=true := by decide +kernel
#print axioms block_00123
theorem block_00124 : blockCheck caseLookup 7936 Case1780.rowBlock00124=true := by decide +kernel
#print axioms block_00124
theorem block_00125 : blockCheck caseLookup 8000 Case1780.rowBlock00125=true := by decide +kernel
#print axioms block_00125
theorem block_00126 : blockCheck caseLookup 8064 Case1780.rowBlock00126=true := by decide +kernel
#print axioms block_00126
theorem block_00127 : blockCheck caseLookup 8128 Case1780.rowBlock00127=true := by decide +kernel
#print axioms block_00127
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1780.rowBlock b)=true := by
  change b<128 at hb
  by_cases h64 : b<64
  ·
    by_cases h32 : b<32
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
                change blockCheck caseLookup (64*0) Case1780.rowBlock00000=true
                exact block_00000
              ·
                have he : b=1 := by omega
                subst b
                change blockCheck caseLookup (64*1) Case1780.rowBlock00001=true
                exact block_00001
            ·
              by_cases h3 : b<3
              ·
                have he : b=2 := by omega
                subst b
                change blockCheck caseLookup (64*2) Case1780.rowBlock00002=true
                exact block_00002
              ·
                have he : b=3 := by omega
                subst b
                change blockCheck caseLookup (64*3) Case1780.rowBlock00003=true
                exact block_00003
          ·
            by_cases h6 : b<6
            ·
              by_cases h5 : b<5
              ·
                have he : b=4 := by omega
                subst b
                change blockCheck caseLookup (64*4) Case1780.rowBlock00004=true
                exact block_00004
              ·
                have he : b=5 := by omega
                subst b
                change blockCheck caseLookup (64*5) Case1780.rowBlock00005=true
                exact block_00005
            ·
              by_cases h7 : b<7
              ·
                have he : b=6 := by omega
                subst b
                change blockCheck caseLookup (64*6) Case1780.rowBlock00006=true
                exact block_00006
              ·
                have he : b=7 := by omega
                subst b
                change blockCheck caseLookup (64*7) Case1780.rowBlock00007=true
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
                change blockCheck caseLookup (64*8) Case1780.rowBlock00008=true
                exact block_00008
              ·
                have he : b=9 := by omega
                subst b
                change blockCheck caseLookup (64*9) Case1780.rowBlock00009=true
                exact block_00009
            ·
              by_cases h11 : b<11
              ·
                have he : b=10 := by omega
                subst b
                change blockCheck caseLookup (64*10) Case1780.rowBlock00010=true
                exact block_00010
              ·
                have he : b=11 := by omega
                subst b
                change blockCheck caseLookup (64*11) Case1780.rowBlock00011=true
                exact block_00011
          ·
            by_cases h14 : b<14
            ·
              by_cases h13 : b<13
              ·
                have he : b=12 := by omega
                subst b
                change blockCheck caseLookup (64*12) Case1780.rowBlock00012=true
                exact block_00012
              ·
                have he : b=13 := by omega
                subst b
                change blockCheck caseLookup (64*13) Case1780.rowBlock00013=true
                exact block_00013
            ·
              by_cases h15 : b<15
              ·
                have he : b=14 := by omega
                subst b
                change blockCheck caseLookup (64*14) Case1780.rowBlock00014=true
                exact block_00014
              ·
                have he : b=15 := by omega
                subst b
                change blockCheck caseLookup (64*15) Case1780.rowBlock00015=true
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
                change blockCheck caseLookup (64*16) Case1780.rowBlock00016=true
                exact block_00016
              ·
                have he : b=17 := by omega
                subst b
                change blockCheck caseLookup (64*17) Case1780.rowBlock00017=true
                exact block_00017
            ·
              by_cases h19 : b<19
              ·
                have he : b=18 := by omega
                subst b
                change blockCheck caseLookup (64*18) Case1780.rowBlock00018=true
                exact block_00018
              ·
                have he : b=19 := by omega
                subst b
                change blockCheck caseLookup (64*19) Case1780.rowBlock00019=true
                exact block_00019
          ·
            by_cases h22 : b<22
            ·
              by_cases h21 : b<21
              ·
                have he : b=20 := by omega
                subst b
                change blockCheck caseLookup (64*20) Case1780.rowBlock00020=true
                exact block_00020
              ·
                have he : b=21 := by omega
                subst b
                change blockCheck caseLookup (64*21) Case1780.rowBlock00021=true
                exact block_00021
            ·
              by_cases h23 : b<23
              ·
                have he : b=22 := by omega
                subst b
                change blockCheck caseLookup (64*22) Case1780.rowBlock00022=true
                exact block_00022
              ·
                have he : b=23 := by omega
                subst b
                change blockCheck caseLookup (64*23) Case1780.rowBlock00023=true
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
                change blockCheck caseLookup (64*24) Case1780.rowBlock00024=true
                exact block_00024
              ·
                have he : b=25 := by omega
                subst b
                change blockCheck caseLookup (64*25) Case1780.rowBlock00025=true
                exact block_00025
            ·
              by_cases h27 : b<27
              ·
                have he : b=26 := by omega
                subst b
                change blockCheck caseLookup (64*26) Case1780.rowBlock00026=true
                exact block_00026
              ·
                have he : b=27 := by omega
                subst b
                change blockCheck caseLookup (64*27) Case1780.rowBlock00027=true
                exact block_00027
          ·
            by_cases h30 : b<30
            ·
              by_cases h29 : b<29
              ·
                have he : b=28 := by omega
                subst b
                change blockCheck caseLookup (64*28) Case1780.rowBlock00028=true
                exact block_00028
              ·
                have he : b=29 := by omega
                subst b
                change blockCheck caseLookup (64*29) Case1780.rowBlock00029=true
                exact block_00029
            ·
              by_cases h31 : b<31
              ·
                have he : b=30 := by omega
                subst b
                change blockCheck caseLookup (64*30) Case1780.rowBlock00030=true
                exact block_00030
              ·
                have he : b=31 := by omega
                subst b
                change blockCheck caseLookup (64*31) Case1780.rowBlock00031=true
                exact block_00031
    ·
      by_cases h48 : b<48
      ·
        by_cases h40 : b<40
        ·
          by_cases h36 : b<36
          ·
            by_cases h34 : b<34
            ·
              by_cases h33 : b<33
              ·
                have he : b=32 := by omega
                subst b
                change blockCheck caseLookup (64*32) Case1780.rowBlock00032=true
                exact block_00032
              ·
                have he : b=33 := by omega
                subst b
                change blockCheck caseLookup (64*33) Case1780.rowBlock00033=true
                exact block_00033
            ·
              by_cases h35 : b<35
              ·
                have he : b=34 := by omega
                subst b
                change blockCheck caseLookup (64*34) Case1780.rowBlock00034=true
                exact block_00034
              ·
                have he : b=35 := by omega
                subst b
                change blockCheck caseLookup (64*35) Case1780.rowBlock00035=true
                exact block_00035
          ·
            by_cases h38 : b<38
            ·
              by_cases h37 : b<37
              ·
                have he : b=36 := by omega
                subst b
                change blockCheck caseLookup (64*36) Case1780.rowBlock00036=true
                exact block_00036
              ·
                have he : b=37 := by omega
                subst b
                change blockCheck caseLookup (64*37) Case1780.rowBlock00037=true
                exact block_00037
            ·
              by_cases h39 : b<39
              ·
                have he : b=38 := by omega
                subst b
                change blockCheck caseLookup (64*38) Case1780.rowBlock00038=true
                exact block_00038
              ·
                have he : b=39 := by omega
                subst b
                change blockCheck caseLookup (64*39) Case1780.rowBlock00039=true
                exact block_00039
        ·
          by_cases h44 : b<44
          ·
            by_cases h42 : b<42
            ·
              by_cases h41 : b<41
              ·
                have he : b=40 := by omega
                subst b
                change blockCheck caseLookup (64*40) Case1780.rowBlock00040=true
                exact block_00040
              ·
                have he : b=41 := by omega
                subst b
                change blockCheck caseLookup (64*41) Case1780.rowBlock00041=true
                exact block_00041
            ·
              by_cases h43 : b<43
              ·
                have he : b=42 := by omega
                subst b
                change blockCheck caseLookup (64*42) Case1780.rowBlock00042=true
                exact block_00042
              ·
                have he : b=43 := by omega
                subst b
                change blockCheck caseLookup (64*43) Case1780.rowBlock00043=true
                exact block_00043
          ·
            by_cases h46 : b<46
            ·
              by_cases h45 : b<45
              ·
                have he : b=44 := by omega
                subst b
                change blockCheck caseLookup (64*44) Case1780.rowBlock00044=true
                exact block_00044
              ·
                have he : b=45 := by omega
                subst b
                change blockCheck caseLookup (64*45) Case1780.rowBlock00045=true
                exact block_00045
            ·
              by_cases h47 : b<47
              ·
                have he : b=46 := by omega
                subst b
                change blockCheck caseLookup (64*46) Case1780.rowBlock00046=true
                exact block_00046
              ·
                have he : b=47 := by omega
                subst b
                change blockCheck caseLookup (64*47) Case1780.rowBlock00047=true
                exact block_00047
      ·
        by_cases h56 : b<56
        ·
          by_cases h52 : b<52
          ·
            by_cases h50 : b<50
            ·
              by_cases h49 : b<49
              ·
                have he : b=48 := by omega
                subst b
                change blockCheck caseLookup (64*48) Case1780.rowBlock00048=true
                exact block_00048
              ·
                have he : b=49 := by omega
                subst b
                change blockCheck caseLookup (64*49) Case1780.rowBlock00049=true
                exact block_00049
            ·
              by_cases h51 : b<51
              ·
                have he : b=50 := by omega
                subst b
                change blockCheck caseLookup (64*50) Case1780.rowBlock00050=true
                exact block_00050
              ·
                have he : b=51 := by omega
                subst b
                change blockCheck caseLookup (64*51) Case1780.rowBlock00051=true
                exact block_00051
          ·
            by_cases h54 : b<54
            ·
              by_cases h53 : b<53
              ·
                have he : b=52 := by omega
                subst b
                change blockCheck caseLookup (64*52) Case1780.rowBlock00052=true
                exact block_00052
              ·
                have he : b=53 := by omega
                subst b
                change blockCheck caseLookup (64*53) Case1780.rowBlock00053=true
                exact block_00053
            ·
              by_cases h55 : b<55
              ·
                have he : b=54 := by omega
                subst b
                change blockCheck caseLookup (64*54) Case1780.rowBlock00054=true
                exact block_00054
              ·
                have he : b=55 := by omega
                subst b
                change blockCheck caseLookup (64*55) Case1780.rowBlock00055=true
                exact block_00055
        ·
          by_cases h60 : b<60
          ·
            by_cases h58 : b<58
            ·
              by_cases h57 : b<57
              ·
                have he : b=56 := by omega
                subst b
                change blockCheck caseLookup (64*56) Case1780.rowBlock00056=true
                exact block_00056
              ·
                have he : b=57 := by omega
                subst b
                change blockCheck caseLookup (64*57) Case1780.rowBlock00057=true
                exact block_00057
            ·
              by_cases h59 : b<59
              ·
                have he : b=58 := by omega
                subst b
                change blockCheck caseLookup (64*58) Case1780.rowBlock00058=true
                exact block_00058
              ·
                have he : b=59 := by omega
                subst b
                change blockCheck caseLookup (64*59) Case1780.rowBlock00059=true
                exact block_00059
          ·
            by_cases h62 : b<62
            ·
              by_cases h61 : b<61
              ·
                have he : b=60 := by omega
                subst b
                change blockCheck caseLookup (64*60) Case1780.rowBlock00060=true
                exact block_00060
              ·
                have he : b=61 := by omega
                subst b
                change blockCheck caseLookup (64*61) Case1780.rowBlock00061=true
                exact block_00061
            ·
              by_cases h63 : b<63
              ·
                have he : b=62 := by omega
                subst b
                change blockCheck caseLookup (64*62) Case1780.rowBlock00062=true
                exact block_00062
              ·
                have he : b=63 := by omega
                subst b
                change blockCheck caseLookup (64*63) Case1780.rowBlock00063=true
                exact block_00063
  ·
    by_cases h96 : b<96
    ·
      by_cases h80 : b<80
      ·
        by_cases h72 : b<72
        ·
          by_cases h68 : b<68
          ·
            by_cases h66 : b<66
            ·
              by_cases h65 : b<65
              ·
                have he : b=64 := by omega
                subst b
                change blockCheck caseLookup (64*64) Case1780.rowBlock00064=true
                exact block_00064
              ·
                have he : b=65 := by omega
                subst b
                change blockCheck caseLookup (64*65) Case1780.rowBlock00065=true
                exact block_00065
            ·
              by_cases h67 : b<67
              ·
                have he : b=66 := by omega
                subst b
                change blockCheck caseLookup (64*66) Case1780.rowBlock00066=true
                exact block_00066
              ·
                have he : b=67 := by omega
                subst b
                change blockCheck caseLookup (64*67) Case1780.rowBlock00067=true
                exact block_00067
          ·
            by_cases h70 : b<70
            ·
              by_cases h69 : b<69
              ·
                have he : b=68 := by omega
                subst b
                change blockCheck caseLookup (64*68) Case1780.rowBlock00068=true
                exact block_00068
              ·
                have he : b=69 := by omega
                subst b
                change blockCheck caseLookup (64*69) Case1780.rowBlock00069=true
                exact block_00069
            ·
              by_cases h71 : b<71
              ·
                have he : b=70 := by omega
                subst b
                change blockCheck caseLookup (64*70) Case1780.rowBlock00070=true
                exact block_00070
              ·
                have he : b=71 := by omega
                subst b
                change blockCheck caseLookup (64*71) Case1780.rowBlock00071=true
                exact block_00071
        ·
          by_cases h76 : b<76
          ·
            by_cases h74 : b<74
            ·
              by_cases h73 : b<73
              ·
                have he : b=72 := by omega
                subst b
                change blockCheck caseLookup (64*72) Case1780.rowBlock00072=true
                exact block_00072
              ·
                have he : b=73 := by omega
                subst b
                change blockCheck caseLookup (64*73) Case1780.rowBlock00073=true
                exact block_00073
            ·
              by_cases h75 : b<75
              ·
                have he : b=74 := by omega
                subst b
                change blockCheck caseLookup (64*74) Case1780.rowBlock00074=true
                exact block_00074
              ·
                have he : b=75 := by omega
                subst b
                change blockCheck caseLookup (64*75) Case1780.rowBlock00075=true
                exact block_00075
          ·
            by_cases h78 : b<78
            ·
              by_cases h77 : b<77
              ·
                have he : b=76 := by omega
                subst b
                change blockCheck caseLookup (64*76) Case1780.rowBlock00076=true
                exact block_00076
              ·
                have he : b=77 := by omega
                subst b
                change blockCheck caseLookup (64*77) Case1780.rowBlock00077=true
                exact block_00077
            ·
              by_cases h79 : b<79
              ·
                have he : b=78 := by omega
                subst b
                change blockCheck caseLookup (64*78) Case1780.rowBlock00078=true
                exact block_00078
              ·
                have he : b=79 := by omega
                subst b
                change blockCheck caseLookup (64*79) Case1780.rowBlock00079=true
                exact block_00079
      ·
        by_cases h88 : b<88
        ·
          by_cases h84 : b<84
          ·
            by_cases h82 : b<82
            ·
              by_cases h81 : b<81
              ·
                have he : b=80 := by omega
                subst b
                change blockCheck caseLookup (64*80) Case1780.rowBlock00080=true
                exact block_00080
              ·
                have he : b=81 := by omega
                subst b
                change blockCheck caseLookup (64*81) Case1780.rowBlock00081=true
                exact block_00081
            ·
              by_cases h83 : b<83
              ·
                have he : b=82 := by omega
                subst b
                change blockCheck caseLookup (64*82) Case1780.rowBlock00082=true
                exact block_00082
              ·
                have he : b=83 := by omega
                subst b
                change blockCheck caseLookup (64*83) Case1780.rowBlock00083=true
                exact block_00083
          ·
            by_cases h86 : b<86
            ·
              by_cases h85 : b<85
              ·
                have he : b=84 := by omega
                subst b
                change blockCheck caseLookup (64*84) Case1780.rowBlock00084=true
                exact block_00084
              ·
                have he : b=85 := by omega
                subst b
                change blockCheck caseLookup (64*85) Case1780.rowBlock00085=true
                exact block_00085
            ·
              by_cases h87 : b<87
              ·
                have he : b=86 := by omega
                subst b
                change blockCheck caseLookup (64*86) Case1780.rowBlock00086=true
                exact block_00086
              ·
                have he : b=87 := by omega
                subst b
                change blockCheck caseLookup (64*87) Case1780.rowBlock00087=true
                exact block_00087
        ·
          by_cases h92 : b<92
          ·
            by_cases h90 : b<90
            ·
              by_cases h89 : b<89
              ·
                have he : b=88 := by omega
                subst b
                change blockCheck caseLookup (64*88) Case1780.rowBlock00088=true
                exact block_00088
              ·
                have he : b=89 := by omega
                subst b
                change blockCheck caseLookup (64*89) Case1780.rowBlock00089=true
                exact block_00089
            ·
              by_cases h91 : b<91
              ·
                have he : b=90 := by omega
                subst b
                change blockCheck caseLookup (64*90) Case1780.rowBlock00090=true
                exact block_00090
              ·
                have he : b=91 := by omega
                subst b
                change blockCheck caseLookup (64*91) Case1780.rowBlock00091=true
                exact block_00091
          ·
            by_cases h94 : b<94
            ·
              by_cases h93 : b<93
              ·
                have he : b=92 := by omega
                subst b
                change blockCheck caseLookup (64*92) Case1780.rowBlock00092=true
                exact block_00092
              ·
                have he : b=93 := by omega
                subst b
                change blockCheck caseLookup (64*93) Case1780.rowBlock00093=true
                exact block_00093
            ·
              by_cases h95 : b<95
              ·
                have he : b=94 := by omega
                subst b
                change blockCheck caseLookup (64*94) Case1780.rowBlock00094=true
                exact block_00094
              ·
                have he : b=95 := by omega
                subst b
                change blockCheck caseLookup (64*95) Case1780.rowBlock00095=true
                exact block_00095
    ·
      by_cases h112 : b<112
      ·
        by_cases h104 : b<104
        ·
          by_cases h100 : b<100
          ·
            by_cases h98 : b<98
            ·
              by_cases h97 : b<97
              ·
                have he : b=96 := by omega
                subst b
                change blockCheck caseLookup (64*96) Case1780.rowBlock00096=true
                exact block_00096
              ·
                have he : b=97 := by omega
                subst b
                change blockCheck caseLookup (64*97) Case1780.rowBlock00097=true
                exact block_00097
            ·
              by_cases h99 : b<99
              ·
                have he : b=98 := by omega
                subst b
                change blockCheck caseLookup (64*98) Case1780.rowBlock00098=true
                exact block_00098
              ·
                have he : b=99 := by omega
                subst b
                change blockCheck caseLookup (64*99) Case1780.rowBlock00099=true
                exact block_00099
          ·
            by_cases h102 : b<102
            ·
              by_cases h101 : b<101
              ·
                have he : b=100 := by omega
                subst b
                change blockCheck caseLookup (64*100) Case1780.rowBlock00100=true
                exact block_00100
              ·
                have he : b=101 := by omega
                subst b
                change blockCheck caseLookup (64*101) Case1780.rowBlock00101=true
                exact block_00101
            ·
              by_cases h103 : b<103
              ·
                have he : b=102 := by omega
                subst b
                change blockCheck caseLookup (64*102) Case1780.rowBlock00102=true
                exact block_00102
              ·
                have he : b=103 := by omega
                subst b
                change blockCheck caseLookup (64*103) Case1780.rowBlock00103=true
                exact block_00103
        ·
          by_cases h108 : b<108
          ·
            by_cases h106 : b<106
            ·
              by_cases h105 : b<105
              ·
                have he : b=104 := by omega
                subst b
                change blockCheck caseLookup (64*104) Case1780.rowBlock00104=true
                exact block_00104
              ·
                have he : b=105 := by omega
                subst b
                change blockCheck caseLookup (64*105) Case1780.rowBlock00105=true
                exact block_00105
            ·
              by_cases h107 : b<107
              ·
                have he : b=106 := by omega
                subst b
                change blockCheck caseLookup (64*106) Case1780.rowBlock00106=true
                exact block_00106
              ·
                have he : b=107 := by omega
                subst b
                change blockCheck caseLookup (64*107) Case1780.rowBlock00107=true
                exact block_00107
          ·
            by_cases h110 : b<110
            ·
              by_cases h109 : b<109
              ·
                have he : b=108 := by omega
                subst b
                change blockCheck caseLookup (64*108) Case1780.rowBlock00108=true
                exact block_00108
              ·
                have he : b=109 := by omega
                subst b
                change blockCheck caseLookup (64*109) Case1780.rowBlock00109=true
                exact block_00109
            ·
              by_cases h111 : b<111
              ·
                have he : b=110 := by omega
                subst b
                change blockCheck caseLookup (64*110) Case1780.rowBlock00110=true
                exact block_00110
              ·
                have he : b=111 := by omega
                subst b
                change blockCheck caseLookup (64*111) Case1780.rowBlock00111=true
                exact block_00111
      ·
        by_cases h120 : b<120
        ·
          by_cases h116 : b<116
          ·
            by_cases h114 : b<114
            ·
              by_cases h113 : b<113
              ·
                have he : b=112 := by omega
                subst b
                change blockCheck caseLookup (64*112) Case1780.rowBlock00112=true
                exact block_00112
              ·
                have he : b=113 := by omega
                subst b
                change blockCheck caseLookup (64*113) Case1780.rowBlock00113=true
                exact block_00113
            ·
              by_cases h115 : b<115
              ·
                have he : b=114 := by omega
                subst b
                change blockCheck caseLookup (64*114) Case1780.rowBlock00114=true
                exact block_00114
              ·
                have he : b=115 := by omega
                subst b
                change blockCheck caseLookup (64*115) Case1780.rowBlock00115=true
                exact block_00115
          ·
            by_cases h118 : b<118
            ·
              by_cases h117 : b<117
              ·
                have he : b=116 := by omega
                subst b
                change blockCheck caseLookup (64*116) Case1780.rowBlock00116=true
                exact block_00116
              ·
                have he : b=117 := by omega
                subst b
                change blockCheck caseLookup (64*117) Case1780.rowBlock00117=true
                exact block_00117
            ·
              by_cases h119 : b<119
              ·
                have he : b=118 := by omega
                subst b
                change blockCheck caseLookup (64*118) Case1780.rowBlock00118=true
                exact block_00118
              ·
                have he : b=119 := by omega
                subst b
                change blockCheck caseLookup (64*119) Case1780.rowBlock00119=true
                exact block_00119
        ·
          by_cases h124 : b<124
          ·
            by_cases h122 : b<122
            ·
              by_cases h121 : b<121
              ·
                have he : b=120 := by omega
                subst b
                change blockCheck caseLookup (64*120) Case1780.rowBlock00120=true
                exact block_00120
              ·
                have he : b=121 := by omega
                subst b
                change blockCheck caseLookup (64*121) Case1780.rowBlock00121=true
                exact block_00121
            ·
              by_cases h123 : b<123
              ·
                have he : b=122 := by omega
                subst b
                change blockCheck caseLookup (64*122) Case1780.rowBlock00122=true
                exact block_00122
              ·
                have he : b=123 := by omega
                subst b
                change blockCheck caseLookup (64*123) Case1780.rowBlock00123=true
                exact block_00123
          ·
            by_cases h126 : b<126
            ·
              by_cases h125 : b<125
              ·
                have he : b=124 := by omega
                subst b
                change blockCheck caseLookup (64*124) Case1780.rowBlock00124=true
                exact block_00124
              ·
                have he : b=125 := by omega
                subst b
                change blockCheck caseLookup (64*125) Case1780.rowBlock00125=true
                exact block_00125
            ·
              by_cases h127 : b<127
              ·
                have he : b=126 := by omega
                subst b
                change blockCheck caseLookup (64*126) Case1780.rowBlock00126=true
                exact block_00126
              ·
                have he : b=127 := by omega
                subst b
                change blockCheck caseLookup (64*127) Case1780.rowBlock00127=true
                exact block_00127
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1780.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1780.nodeCount Case1780.getRow Case1780.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1780.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1780.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1780.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1780
namespace TanukiP62.OutputGraphBranchCover.SplitCase1781
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1781.nodeCount Case1781.getRow Case1781.getWeight
theorem root_bound : Case1781.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1781.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1781.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1781.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1781.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1781.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1781.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1781.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1781.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1781.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1781.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1781.rowBlock b)=true := by
  change b<5 at hb
  by_cases h2 : b<2
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case1781.rowBlock00000=true
      exact block_00000
    ·
      have he : b=1 := by omega
      subst b
      change blockCheck caseLookup (64*1) Case1781.rowBlock00001=true
      exact block_00001
  ·
    by_cases h3 : b<3
    ·
      have he : b=2 := by omega
      subst b
      change blockCheck caseLookup (64*2) Case1781.rowBlock00002=true
      exact block_00002
    ·
      by_cases h4 : b<4
      ·
        have he : b=3 := by omega
        subst b
        change blockCheck caseLookup (64*3) Case1781.rowBlock00003=true
        exact block_00003
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case1781.rowBlock00004=true
        exact block_00004
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1781.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1781.nodeCount Case1781.getRow Case1781.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1781.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1781.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1781.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1781
namespace TanukiP62.OutputGraphBranchCover.SplitCase1782
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1782.nodeCount Case1782.getRow Case1782.getWeight
theorem root_bound : Case1782.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1782.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1782.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1782.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1782.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1782.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1782.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1782.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1782.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1782.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1782.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1782.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case1782.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case1782.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case1782.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case1782.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case1782.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case1782.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case1782.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case1782.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case1782.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case1782.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case1782.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case1782.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case1782.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case1782.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case1782.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case1782.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case1782.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case1782.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case1782.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case1782.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case1782.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case1782.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case1782.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case1782.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case1782.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem block_00031 : blockCheck caseLookup 1984 Case1782.rowBlock00031=true := by decide +kernel
#print axioms block_00031
theorem block_00032 : blockCheck caseLookup 2048 Case1782.rowBlock00032=true := by decide +kernel
#print axioms block_00032
theorem block_00033 : blockCheck caseLookup 2112 Case1782.rowBlock00033=true := by decide +kernel
#print axioms block_00033
theorem block_00034 : blockCheck caseLookup 2176 Case1782.rowBlock00034=true := by decide +kernel
#print axioms block_00034
theorem block_00035 : blockCheck caseLookup 2240 Case1782.rowBlock00035=true := by decide +kernel
#print axioms block_00035
theorem block_00036 : blockCheck caseLookup 2304 Case1782.rowBlock00036=true := by decide +kernel
#print axioms block_00036
theorem block_00037 : blockCheck caseLookup 2368 Case1782.rowBlock00037=true := by decide +kernel
#print axioms block_00037
theorem block_00038 : blockCheck caseLookup 2432 Case1782.rowBlock00038=true := by decide +kernel
#print axioms block_00038
theorem block_00039 : blockCheck caseLookup 2496 Case1782.rowBlock00039=true := by decide +kernel
#print axioms block_00039
theorem block_00040 : blockCheck caseLookup 2560 Case1782.rowBlock00040=true := by decide +kernel
#print axioms block_00040
theorem block_00041 : blockCheck caseLookup 2624 Case1782.rowBlock00041=true := by decide +kernel
#print axioms block_00041
theorem block_00042 : blockCheck caseLookup 2688 Case1782.rowBlock00042=true := by decide +kernel
#print axioms block_00042
theorem block_00043 : blockCheck caseLookup 2752 Case1782.rowBlock00043=true := by decide +kernel
#print axioms block_00043
theorem block_00044 : blockCheck caseLookup 2816 Case1782.rowBlock00044=true := by decide +kernel
#print axioms block_00044
theorem block_00045 : blockCheck caseLookup 2880 Case1782.rowBlock00045=true := by decide +kernel
#print axioms block_00045
theorem block_00046 : blockCheck caseLookup 2944 Case1782.rowBlock00046=true := by decide +kernel
#print axioms block_00046
theorem block_00047 : blockCheck caseLookup 3008 Case1782.rowBlock00047=true := by decide +kernel
#print axioms block_00047
theorem block_00048 : blockCheck caseLookup 3072 Case1782.rowBlock00048=true := by decide +kernel
#print axioms block_00048
theorem block_00049 : blockCheck caseLookup 3136 Case1782.rowBlock00049=true := by decide +kernel
#print axioms block_00049
theorem block_00050 : blockCheck caseLookup 3200 Case1782.rowBlock00050=true := by decide +kernel
#print axioms block_00050
theorem block_00051 : blockCheck caseLookup 3264 Case1782.rowBlock00051=true := by decide +kernel
#print axioms block_00051
theorem block_00052 : blockCheck caseLookup 3328 Case1782.rowBlock00052=true := by decide +kernel
#print axioms block_00052
theorem block_00053 : blockCheck caseLookup 3392 Case1782.rowBlock00053=true := by decide +kernel
#print axioms block_00053
theorem block_00054 : blockCheck caseLookup 3456 Case1782.rowBlock00054=true := by decide +kernel
#print axioms block_00054
theorem block_00055 : blockCheck caseLookup 3520 Case1782.rowBlock00055=true := by decide +kernel
#print axioms block_00055
theorem block_00056 : blockCheck caseLookup 3584 Case1782.rowBlock00056=true := by decide +kernel
#print axioms block_00056
theorem block_00057 : blockCheck caseLookup 3648 Case1782.rowBlock00057=true := by decide +kernel
#print axioms block_00057
theorem block_00058 : blockCheck caseLookup 3712 Case1782.rowBlock00058=true := by decide +kernel
#print axioms block_00058
theorem block_00059 : blockCheck caseLookup 3776 Case1782.rowBlock00059=true := by decide +kernel
#print axioms block_00059
theorem block_00060 : blockCheck caseLookup 3840 Case1782.rowBlock00060=true := by decide +kernel
#print axioms block_00060
theorem block_00061 : blockCheck caseLookup 3904 Case1782.rowBlock00061=true := by decide +kernel
#print axioms block_00061
theorem block_00062 : blockCheck caseLookup 3968 Case1782.rowBlock00062=true := by decide +kernel
#print axioms block_00062
theorem block_00063 : blockCheck caseLookup 4032 Case1782.rowBlock00063=true := by decide +kernel
#print axioms block_00063
theorem block_00064 : blockCheck caseLookup 4096 Case1782.rowBlock00064=true := by decide +kernel
#print axioms block_00064
theorem block_00065 : blockCheck caseLookup 4160 Case1782.rowBlock00065=true := by decide +kernel
#print axioms block_00065
theorem block_00066 : blockCheck caseLookup 4224 Case1782.rowBlock00066=true := by decide +kernel
#print axioms block_00066
theorem block_00067 : blockCheck caseLookup 4288 Case1782.rowBlock00067=true := by decide +kernel
#print axioms block_00067
theorem block_00068 : blockCheck caseLookup 4352 Case1782.rowBlock00068=true := by decide +kernel
#print axioms block_00068
theorem block_00069 : blockCheck caseLookup 4416 Case1782.rowBlock00069=true := by decide +kernel
#print axioms block_00069
theorem block_00070 : blockCheck caseLookup 4480 Case1782.rowBlock00070=true := by decide +kernel
#print axioms block_00070
theorem block_00071 : blockCheck caseLookup 4544 Case1782.rowBlock00071=true := by decide +kernel
#print axioms block_00071
theorem block_00072 : blockCheck caseLookup 4608 Case1782.rowBlock00072=true := by decide +kernel
#print axioms block_00072
theorem block_00073 : blockCheck caseLookup 4672 Case1782.rowBlock00073=true := by decide +kernel
#print axioms block_00073
theorem block_00074 : blockCheck caseLookup 4736 Case1782.rowBlock00074=true := by decide +kernel
#print axioms block_00074
theorem block_00075 : blockCheck caseLookup 4800 Case1782.rowBlock00075=true := by decide +kernel
#print axioms block_00075
theorem block_00076 : blockCheck caseLookup 4864 Case1782.rowBlock00076=true := by decide +kernel
#print axioms block_00076
theorem block_00077 : blockCheck caseLookup 4928 Case1782.rowBlock00077=true := by decide +kernel
#print axioms block_00077
theorem block_00078 : blockCheck caseLookup 4992 Case1782.rowBlock00078=true := by decide +kernel
#print axioms block_00078
theorem block_00079 : blockCheck caseLookup 5056 Case1782.rowBlock00079=true := by decide +kernel
#print axioms block_00079
theorem block_00080 : blockCheck caseLookup 5120 Case1782.rowBlock00080=true := by decide +kernel
#print axioms block_00080
theorem block_00081 : blockCheck caseLookup 5184 Case1782.rowBlock00081=true := by decide +kernel
#print axioms block_00081
theorem block_00082 : blockCheck caseLookup 5248 Case1782.rowBlock00082=true := by decide +kernel
#print axioms block_00082
theorem block_00083 : blockCheck caseLookup 5312 Case1782.rowBlock00083=true := by decide +kernel
#print axioms block_00083
theorem block_00084 : blockCheck caseLookup 5376 Case1782.rowBlock00084=true := by decide +kernel
#print axioms block_00084
theorem block_00085 : blockCheck caseLookup 5440 Case1782.rowBlock00085=true := by decide +kernel
#print axioms block_00085
theorem block_00086 : blockCheck caseLookup 5504 Case1782.rowBlock00086=true := by decide +kernel
#print axioms block_00086
theorem block_00087 : blockCheck caseLookup 5568 Case1782.rowBlock00087=true := by decide +kernel
#print axioms block_00087
theorem block_00088 : blockCheck caseLookup 5632 Case1782.rowBlock00088=true := by decide +kernel
#print axioms block_00088
theorem block_00089 : blockCheck caseLookup 5696 Case1782.rowBlock00089=true := by decide +kernel
#print axioms block_00089
theorem block_00090 : blockCheck caseLookup 5760 Case1782.rowBlock00090=true := by decide +kernel
#print axioms block_00090
theorem block_00091 : blockCheck caseLookup 5824 Case1782.rowBlock00091=true := by decide +kernel
#print axioms block_00091
theorem block_00092 : blockCheck caseLookup 5888 Case1782.rowBlock00092=true := by decide +kernel
#print axioms block_00092
theorem block_00093 : blockCheck caseLookup 5952 Case1782.rowBlock00093=true := by decide +kernel
#print axioms block_00093
theorem block_00094 : blockCheck caseLookup 6016 Case1782.rowBlock00094=true := by decide +kernel
#print axioms block_00094
theorem block_00095 : blockCheck caseLookup 6080 Case1782.rowBlock00095=true := by decide +kernel
#print axioms block_00095
theorem block_00096 : blockCheck caseLookup 6144 Case1782.rowBlock00096=true := by decide +kernel
#print axioms block_00096
theorem block_00097 : blockCheck caseLookup 6208 Case1782.rowBlock00097=true := by decide +kernel
#print axioms block_00097
theorem block_00098 : blockCheck caseLookup 6272 Case1782.rowBlock00098=true := by decide +kernel
#print axioms block_00098
theorem block_00099 : blockCheck caseLookup 6336 Case1782.rowBlock00099=true := by decide +kernel
#print axioms block_00099
theorem block_00100 : blockCheck caseLookup 6400 Case1782.rowBlock00100=true := by decide +kernel
#print axioms block_00100
theorem block_00101 : blockCheck caseLookup 6464 Case1782.rowBlock00101=true := by decide +kernel
#print axioms block_00101
theorem block_00102 : blockCheck caseLookup 6528 Case1782.rowBlock00102=true := by decide +kernel
#print axioms block_00102
theorem block_00103 : blockCheck caseLookup 6592 Case1782.rowBlock00103=true := by decide +kernel
#print axioms block_00103
theorem block_00104 : blockCheck caseLookup 6656 Case1782.rowBlock00104=true := by decide +kernel
#print axioms block_00104
theorem block_00105 : blockCheck caseLookup 6720 Case1782.rowBlock00105=true := by decide +kernel
#print axioms block_00105
theorem block_00106 : blockCheck caseLookup 6784 Case1782.rowBlock00106=true := by decide +kernel
#print axioms block_00106
theorem block_00107 : blockCheck caseLookup 6848 Case1782.rowBlock00107=true := by decide +kernel
#print axioms block_00107
theorem block_00108 : blockCheck caseLookup 6912 Case1782.rowBlock00108=true := by decide +kernel
#print axioms block_00108
theorem block_00109 : blockCheck caseLookup 6976 Case1782.rowBlock00109=true := by decide +kernel
#print axioms block_00109
theorem block_00110 : blockCheck caseLookup 7040 Case1782.rowBlock00110=true := by decide +kernel
#print axioms block_00110
theorem block_00111 : blockCheck caseLookup 7104 Case1782.rowBlock00111=true := by decide +kernel
#print axioms block_00111
theorem block_00112 : blockCheck caseLookup 7168 Case1782.rowBlock00112=true := by decide +kernel
#print axioms block_00112
theorem block_00113 : blockCheck caseLookup 7232 Case1782.rowBlock00113=true := by decide +kernel
#print axioms block_00113
theorem block_00114 : blockCheck caseLookup 7296 Case1782.rowBlock00114=true := by decide +kernel
#print axioms block_00114
theorem block_00115 : blockCheck caseLookup 7360 Case1782.rowBlock00115=true := by decide +kernel
#print axioms block_00115
theorem block_00116 : blockCheck caseLookup 7424 Case1782.rowBlock00116=true := by decide +kernel
#print axioms block_00116
theorem block_00117 : blockCheck caseLookup 7488 Case1782.rowBlock00117=true := by decide +kernel
#print axioms block_00117
theorem block_00118 : blockCheck caseLookup 7552 Case1782.rowBlock00118=true := by decide +kernel
#print axioms block_00118
theorem block_00119 : blockCheck caseLookup 7616 Case1782.rowBlock00119=true := by decide +kernel
#print axioms block_00119
theorem block_00120 : blockCheck caseLookup 7680 Case1782.rowBlock00120=true := by decide +kernel
#print axioms block_00120
theorem block_00121 : blockCheck caseLookup 7744 Case1782.rowBlock00121=true := by decide +kernel
#print axioms block_00121
theorem block_00122 : blockCheck caseLookup 7808 Case1782.rowBlock00122=true := by decide +kernel
#print axioms block_00122
theorem block_00123 : blockCheck caseLookup 7872 Case1782.rowBlock00123=true := by decide +kernel
#print axioms block_00123
theorem block_00124 : blockCheck caseLookup 7936 Case1782.rowBlock00124=true := by decide +kernel
#print axioms block_00124
theorem block_00125 : blockCheck caseLookup 8000 Case1782.rowBlock00125=true := by decide +kernel
#print axioms block_00125
theorem block_00126 : blockCheck caseLookup 8064 Case1782.rowBlock00126=true := by decide +kernel
#print axioms block_00126
theorem block_00127 : blockCheck caseLookup 8128 Case1782.rowBlock00127=true := by decide +kernel
#print axioms block_00127
theorem block_00128 : blockCheck caseLookup 8192 Case1782.rowBlock00128=true := by decide +kernel
#print axioms block_00128
theorem block_00129 : blockCheck caseLookup 8256 Case1782.rowBlock00129=true := by decide +kernel
#print axioms block_00129
theorem block_00130 : blockCheck caseLookup 8320 Case1782.rowBlock00130=true := by decide +kernel
#print axioms block_00130
theorem block_00131 : blockCheck caseLookup 8384 Case1782.rowBlock00131=true := by decide +kernel
#print axioms block_00131
theorem block_00132 : blockCheck caseLookup 8448 Case1782.rowBlock00132=true := by decide +kernel
#print axioms block_00132
theorem block_00133 : blockCheck caseLookup 8512 Case1782.rowBlock00133=true := by decide +kernel
#print axioms block_00133
theorem block_00134 : blockCheck caseLookup 8576 Case1782.rowBlock00134=true := by decide +kernel
#print axioms block_00134
theorem block_00135 : blockCheck caseLookup 8640 Case1782.rowBlock00135=true := by decide +kernel
#print axioms block_00135
theorem block_00136 : blockCheck caseLookup 8704 Case1782.rowBlock00136=true := by decide +kernel
#print axioms block_00136
theorem block_00137 : blockCheck caseLookup 8768 Case1782.rowBlock00137=true := by decide +kernel
#print axioms block_00137
theorem block_00138 : blockCheck caseLookup 8832 Case1782.rowBlock00138=true := by decide +kernel
#print axioms block_00138
theorem block_00139 : blockCheck caseLookup 8896 Case1782.rowBlock00139=true := by decide +kernel
#print axioms block_00139
theorem block_00140 : blockCheck caseLookup 8960 Case1782.rowBlock00140=true := by decide +kernel
#print axioms block_00140
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1782.rowBlock b)=true := by
  change b<141 at hb
  by_cases h70 : b<70
  ·
    by_cases h35 : b<35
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
                change blockCheck caseLookup (64*0) Case1782.rowBlock00000=true
                exact block_00000
              ·
                have he : b=1 := by omega
                subst b
                change blockCheck caseLookup (64*1) Case1782.rowBlock00001=true
                exact block_00001
            ·
              by_cases h3 : b<3
              ·
                have he : b=2 := by omega
                subst b
                change blockCheck caseLookup (64*2) Case1782.rowBlock00002=true
                exact block_00002
              ·
                have he : b=3 := by omega
                subst b
                change blockCheck caseLookup (64*3) Case1782.rowBlock00003=true
                exact block_00003
          ·
            by_cases h6 : b<6
            ·
              by_cases h5 : b<5
              ·
                have he : b=4 := by omega
                subst b
                change blockCheck caseLookup (64*4) Case1782.rowBlock00004=true
                exact block_00004
              ·
                have he : b=5 := by omega
                subst b
                change blockCheck caseLookup (64*5) Case1782.rowBlock00005=true
                exact block_00005
            ·
              by_cases h7 : b<7
              ·
                have he : b=6 := by omega
                subst b
                change blockCheck caseLookup (64*6) Case1782.rowBlock00006=true
                exact block_00006
              ·
                have he : b=7 := by omega
                subst b
                change blockCheck caseLookup (64*7) Case1782.rowBlock00007=true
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
                change blockCheck caseLookup (64*8) Case1782.rowBlock00008=true
                exact block_00008
              ·
                have he : b=9 := by omega
                subst b
                change blockCheck caseLookup (64*9) Case1782.rowBlock00009=true
                exact block_00009
            ·
              by_cases h11 : b<11
              ·
                have he : b=10 := by omega
                subst b
                change blockCheck caseLookup (64*10) Case1782.rowBlock00010=true
                exact block_00010
              ·
                have he : b=11 := by omega
                subst b
                change blockCheck caseLookup (64*11) Case1782.rowBlock00011=true
                exact block_00011
          ·
            by_cases h14 : b<14
            ·
              by_cases h13 : b<13
              ·
                have he : b=12 := by omega
                subst b
                change blockCheck caseLookup (64*12) Case1782.rowBlock00012=true
                exact block_00012
              ·
                have he : b=13 := by omega
                subst b
                change blockCheck caseLookup (64*13) Case1782.rowBlock00013=true
                exact block_00013
            ·
              by_cases h15 : b<15
              ·
                have he : b=14 := by omega
                subst b
                change blockCheck caseLookup (64*14) Case1782.rowBlock00014=true
                exact block_00014
              ·
                by_cases h16 : b<16
                ·
                  have he : b=15 := by omega
                  subst b
                  change blockCheck caseLookup (64*15) Case1782.rowBlock00015=true
                  exact block_00015
                ·
                  have he : b=16 := by omega
                  subst b
                  change blockCheck caseLookup (64*16) Case1782.rowBlock00016=true
                  exact block_00016
      ·
        by_cases h26 : b<26
        ·
          by_cases h21 : b<21
          ·
            by_cases h19 : b<19
            ·
              by_cases h18 : b<18
              ·
                have he : b=17 := by omega
                subst b
                change blockCheck caseLookup (64*17) Case1782.rowBlock00017=true
                exact block_00017
              ·
                have he : b=18 := by omega
                subst b
                change blockCheck caseLookup (64*18) Case1782.rowBlock00018=true
                exact block_00018
            ·
              by_cases h20 : b<20
              ·
                have he : b=19 := by omega
                subst b
                change blockCheck caseLookup (64*19) Case1782.rowBlock00019=true
                exact block_00019
              ·
                have he : b=20 := by omega
                subst b
                change blockCheck caseLookup (64*20) Case1782.rowBlock00020=true
                exact block_00020
          ·
            by_cases h23 : b<23
            ·
              by_cases h22 : b<22
              ·
                have he : b=21 := by omega
                subst b
                change blockCheck caseLookup (64*21) Case1782.rowBlock00021=true
                exact block_00021
              ·
                have he : b=22 := by omega
                subst b
                change blockCheck caseLookup (64*22) Case1782.rowBlock00022=true
                exact block_00022
            ·
              by_cases h24 : b<24
              ·
                have he : b=23 := by omega
                subst b
                change blockCheck caseLookup (64*23) Case1782.rowBlock00023=true
                exact block_00023
              ·
                by_cases h25 : b<25
                ·
                  have he : b=24 := by omega
                  subst b
                  change blockCheck caseLookup (64*24) Case1782.rowBlock00024=true
                  exact block_00024
                ·
                  have he : b=25 := by omega
                  subst b
                  change blockCheck caseLookup (64*25) Case1782.rowBlock00025=true
                  exact block_00025
        ·
          by_cases h30 : b<30
          ·
            by_cases h28 : b<28
            ·
              by_cases h27 : b<27
              ·
                have he : b=26 := by omega
                subst b
                change blockCheck caseLookup (64*26) Case1782.rowBlock00026=true
                exact block_00026
              ·
                have he : b=27 := by omega
                subst b
                change blockCheck caseLookup (64*27) Case1782.rowBlock00027=true
                exact block_00027
            ·
              by_cases h29 : b<29
              ·
                have he : b=28 := by omega
                subst b
                change blockCheck caseLookup (64*28) Case1782.rowBlock00028=true
                exact block_00028
              ·
                have he : b=29 := by omega
                subst b
                change blockCheck caseLookup (64*29) Case1782.rowBlock00029=true
                exact block_00029
          ·
            by_cases h32 : b<32
            ·
              by_cases h31 : b<31
              ·
                have he : b=30 := by omega
                subst b
                change blockCheck caseLookup (64*30) Case1782.rowBlock00030=true
                exact block_00030
              ·
                have he : b=31 := by omega
                subst b
                change blockCheck caseLookup (64*31) Case1782.rowBlock00031=true
                exact block_00031
            ·
              by_cases h33 : b<33
              ·
                have he : b=32 := by omega
                subst b
                change blockCheck caseLookup (64*32) Case1782.rowBlock00032=true
                exact block_00032
              ·
                by_cases h34 : b<34
                ·
                  have he : b=33 := by omega
                  subst b
                  change blockCheck caseLookup (64*33) Case1782.rowBlock00033=true
                  exact block_00033
                ·
                  have he : b=34 := by omega
                  subst b
                  change blockCheck caseLookup (64*34) Case1782.rowBlock00034=true
                  exact block_00034
    ·
      by_cases h52 : b<52
      ·
        by_cases h43 : b<43
        ·
          by_cases h39 : b<39
          ·
            by_cases h37 : b<37
            ·
              by_cases h36 : b<36
              ·
                have he : b=35 := by omega
                subst b
                change blockCheck caseLookup (64*35) Case1782.rowBlock00035=true
                exact block_00035
              ·
                have he : b=36 := by omega
                subst b
                change blockCheck caseLookup (64*36) Case1782.rowBlock00036=true
                exact block_00036
            ·
              by_cases h38 : b<38
              ·
                have he : b=37 := by omega
                subst b
                change blockCheck caseLookup (64*37) Case1782.rowBlock00037=true
                exact block_00037
              ·
                have he : b=38 := by omega
                subst b
                change blockCheck caseLookup (64*38) Case1782.rowBlock00038=true
                exact block_00038
          ·
            by_cases h41 : b<41
            ·
              by_cases h40 : b<40
              ·
                have he : b=39 := by omega
                subst b
                change blockCheck caseLookup (64*39) Case1782.rowBlock00039=true
                exact block_00039
              ·
                have he : b=40 := by omega
                subst b
                change blockCheck caseLookup (64*40) Case1782.rowBlock00040=true
                exact block_00040
            ·
              by_cases h42 : b<42
              ·
                have he : b=41 := by omega
                subst b
                change blockCheck caseLookup (64*41) Case1782.rowBlock00041=true
                exact block_00041
              ·
                have he : b=42 := by omega
                subst b
                change blockCheck caseLookup (64*42) Case1782.rowBlock00042=true
                exact block_00042
        ·
          by_cases h47 : b<47
          ·
            by_cases h45 : b<45
            ·
              by_cases h44 : b<44
              ·
                have he : b=43 := by omega
                subst b
                change blockCheck caseLookup (64*43) Case1782.rowBlock00043=true
                exact block_00043
              ·
                have he : b=44 := by omega
                subst b
                change blockCheck caseLookup (64*44) Case1782.rowBlock00044=true
                exact block_00044
            ·
              by_cases h46 : b<46
              ·
                have he : b=45 := by omega
                subst b
                change blockCheck caseLookup (64*45) Case1782.rowBlock00045=true
                exact block_00045
              ·
                have he : b=46 := by omega
                subst b
                change blockCheck caseLookup (64*46) Case1782.rowBlock00046=true
                exact block_00046
          ·
            by_cases h49 : b<49
            ·
              by_cases h48 : b<48
              ·
                have he : b=47 := by omega
                subst b
                change blockCheck caseLookup (64*47) Case1782.rowBlock00047=true
                exact block_00047
              ·
                have he : b=48 := by omega
                subst b
                change blockCheck caseLookup (64*48) Case1782.rowBlock00048=true
                exact block_00048
            ·
              by_cases h50 : b<50
              ·
                have he : b=49 := by omega
                subst b
                change blockCheck caseLookup (64*49) Case1782.rowBlock00049=true
                exact block_00049
              ·
                by_cases h51 : b<51
                ·
                  have he : b=50 := by omega
                  subst b
                  change blockCheck caseLookup (64*50) Case1782.rowBlock00050=true
                  exact block_00050
                ·
                  have he : b=51 := by omega
                  subst b
                  change blockCheck caseLookup (64*51) Case1782.rowBlock00051=true
                  exact block_00051
      ·
        by_cases h61 : b<61
        ·
          by_cases h56 : b<56
          ·
            by_cases h54 : b<54
            ·
              by_cases h53 : b<53
              ·
                have he : b=52 := by omega
                subst b
                change blockCheck caseLookup (64*52) Case1782.rowBlock00052=true
                exact block_00052
              ·
                have he : b=53 := by omega
                subst b
                change blockCheck caseLookup (64*53) Case1782.rowBlock00053=true
                exact block_00053
            ·
              by_cases h55 : b<55
              ·
                have he : b=54 := by omega
                subst b
                change blockCheck caseLookup (64*54) Case1782.rowBlock00054=true
                exact block_00054
              ·
                have he : b=55 := by omega
                subst b
                change blockCheck caseLookup (64*55) Case1782.rowBlock00055=true
                exact block_00055
          ·
            by_cases h58 : b<58
            ·
              by_cases h57 : b<57
              ·
                have he : b=56 := by omega
                subst b
                change blockCheck caseLookup (64*56) Case1782.rowBlock00056=true
                exact block_00056
              ·
                have he : b=57 := by omega
                subst b
                change blockCheck caseLookup (64*57) Case1782.rowBlock00057=true
                exact block_00057
            ·
              by_cases h59 : b<59
              ·
                have he : b=58 := by omega
                subst b
                change blockCheck caseLookup (64*58) Case1782.rowBlock00058=true
                exact block_00058
              ·
                by_cases h60 : b<60
                ·
                  have he : b=59 := by omega
                  subst b
                  change blockCheck caseLookup (64*59) Case1782.rowBlock00059=true
                  exact block_00059
                ·
                  have he : b=60 := by omega
                  subst b
                  change blockCheck caseLookup (64*60) Case1782.rowBlock00060=true
                  exact block_00060
        ·
          by_cases h65 : b<65
          ·
            by_cases h63 : b<63
            ·
              by_cases h62 : b<62
              ·
                have he : b=61 := by omega
                subst b
                change blockCheck caseLookup (64*61) Case1782.rowBlock00061=true
                exact block_00061
              ·
                have he : b=62 := by omega
                subst b
                change blockCheck caseLookup (64*62) Case1782.rowBlock00062=true
                exact block_00062
            ·
              by_cases h64 : b<64
              ·
                have he : b=63 := by omega
                subst b
                change blockCheck caseLookup (64*63) Case1782.rowBlock00063=true
                exact block_00063
              ·
                have he : b=64 := by omega
                subst b
                change blockCheck caseLookup (64*64) Case1782.rowBlock00064=true
                exact block_00064
          ·
            by_cases h67 : b<67
            ·
              by_cases h66 : b<66
              ·
                have he : b=65 := by omega
                subst b
                change blockCheck caseLookup (64*65) Case1782.rowBlock00065=true
                exact block_00065
              ·
                have he : b=66 := by omega
                subst b
                change blockCheck caseLookup (64*66) Case1782.rowBlock00066=true
                exact block_00066
            ·
              by_cases h68 : b<68
              ·
                have he : b=67 := by omega
                subst b
                change blockCheck caseLookup (64*67) Case1782.rowBlock00067=true
                exact block_00067
              ·
                by_cases h69 : b<69
                ·
                  have he : b=68 := by omega
                  subst b
                  change blockCheck caseLookup (64*68) Case1782.rowBlock00068=true
                  exact block_00068
                ·
                  have he : b=69 := by omega
                  subst b
                  change blockCheck caseLookup (64*69) Case1782.rowBlock00069=true
                  exact block_00069
  ·
    by_cases h105 : b<105
    ·
      by_cases h87 : b<87
      ·
        by_cases h78 : b<78
        ·
          by_cases h74 : b<74
          ·
            by_cases h72 : b<72
            ·
              by_cases h71 : b<71
              ·
                have he : b=70 := by omega
                subst b
                change blockCheck caseLookup (64*70) Case1782.rowBlock00070=true
                exact block_00070
              ·
                have he : b=71 := by omega
                subst b
                change blockCheck caseLookup (64*71) Case1782.rowBlock00071=true
                exact block_00071
            ·
              by_cases h73 : b<73
              ·
                have he : b=72 := by omega
                subst b
                change blockCheck caseLookup (64*72) Case1782.rowBlock00072=true
                exact block_00072
              ·
                have he : b=73 := by omega
                subst b
                change blockCheck caseLookup (64*73) Case1782.rowBlock00073=true
                exact block_00073
          ·
            by_cases h76 : b<76
            ·
              by_cases h75 : b<75
              ·
                have he : b=74 := by omega
                subst b
                change blockCheck caseLookup (64*74) Case1782.rowBlock00074=true
                exact block_00074
              ·
                have he : b=75 := by omega
                subst b
                change blockCheck caseLookup (64*75) Case1782.rowBlock00075=true
                exact block_00075
            ·
              by_cases h77 : b<77
              ·
                have he : b=76 := by omega
                subst b
                change blockCheck caseLookup (64*76) Case1782.rowBlock00076=true
                exact block_00076
              ·
                have he : b=77 := by omega
                subst b
                change blockCheck caseLookup (64*77) Case1782.rowBlock00077=true
                exact block_00077
        ·
          by_cases h82 : b<82
          ·
            by_cases h80 : b<80
            ·
              by_cases h79 : b<79
              ·
                have he : b=78 := by omega
                subst b
                change blockCheck caseLookup (64*78) Case1782.rowBlock00078=true
                exact block_00078
              ·
                have he : b=79 := by omega
                subst b
                change blockCheck caseLookup (64*79) Case1782.rowBlock00079=true
                exact block_00079
            ·
              by_cases h81 : b<81
              ·
                have he : b=80 := by omega
                subst b
                change blockCheck caseLookup (64*80) Case1782.rowBlock00080=true
                exact block_00080
              ·
                have he : b=81 := by omega
                subst b
                change blockCheck caseLookup (64*81) Case1782.rowBlock00081=true
                exact block_00081
          ·
            by_cases h84 : b<84
            ·
              by_cases h83 : b<83
              ·
                have he : b=82 := by omega
                subst b
                change blockCheck caseLookup (64*82) Case1782.rowBlock00082=true
                exact block_00082
              ·
                have he : b=83 := by omega
                subst b
                change blockCheck caseLookup (64*83) Case1782.rowBlock00083=true
                exact block_00083
            ·
              by_cases h85 : b<85
              ·
                have he : b=84 := by omega
                subst b
                change blockCheck caseLookup (64*84) Case1782.rowBlock00084=true
                exact block_00084
              ·
                by_cases h86 : b<86
                ·
                  have he : b=85 := by omega
                  subst b
                  change blockCheck caseLookup (64*85) Case1782.rowBlock00085=true
                  exact block_00085
                ·
                  have he : b=86 := by omega
                  subst b
                  change blockCheck caseLookup (64*86) Case1782.rowBlock00086=true
                  exact block_00086
      ·
        by_cases h96 : b<96
        ·
          by_cases h91 : b<91
          ·
            by_cases h89 : b<89
            ·
              by_cases h88 : b<88
              ·
                have he : b=87 := by omega
                subst b
                change blockCheck caseLookup (64*87) Case1782.rowBlock00087=true
                exact block_00087
              ·
                have he : b=88 := by omega
                subst b
                change blockCheck caseLookup (64*88) Case1782.rowBlock00088=true
                exact block_00088
            ·
              by_cases h90 : b<90
              ·
                have he : b=89 := by omega
                subst b
                change blockCheck caseLookup (64*89) Case1782.rowBlock00089=true
                exact block_00089
              ·
                have he : b=90 := by omega
                subst b
                change blockCheck caseLookup (64*90) Case1782.rowBlock00090=true
                exact block_00090
          ·
            by_cases h93 : b<93
            ·
              by_cases h92 : b<92
              ·
                have he : b=91 := by omega
                subst b
                change blockCheck caseLookup (64*91) Case1782.rowBlock00091=true
                exact block_00091
              ·
                have he : b=92 := by omega
                subst b
                change blockCheck caseLookup (64*92) Case1782.rowBlock00092=true
                exact block_00092
            ·
              by_cases h94 : b<94
              ·
                have he : b=93 := by omega
                subst b
                change blockCheck caseLookup (64*93) Case1782.rowBlock00093=true
                exact block_00093
              ·
                by_cases h95 : b<95
                ·
                  have he : b=94 := by omega
                  subst b
                  change blockCheck caseLookup (64*94) Case1782.rowBlock00094=true
                  exact block_00094
                ·
                  have he : b=95 := by omega
                  subst b
                  change blockCheck caseLookup (64*95) Case1782.rowBlock00095=true
                  exact block_00095
        ·
          by_cases h100 : b<100
          ·
            by_cases h98 : b<98
            ·
              by_cases h97 : b<97
              ·
                have he : b=96 := by omega
                subst b
                change blockCheck caseLookup (64*96) Case1782.rowBlock00096=true
                exact block_00096
              ·
                have he : b=97 := by omega
                subst b
                change blockCheck caseLookup (64*97) Case1782.rowBlock00097=true
                exact block_00097
            ·
              by_cases h99 : b<99
              ·
                have he : b=98 := by omega
                subst b
                change blockCheck caseLookup (64*98) Case1782.rowBlock00098=true
                exact block_00098
              ·
                have he : b=99 := by omega
                subst b
                change blockCheck caseLookup (64*99) Case1782.rowBlock00099=true
                exact block_00099
          ·
            by_cases h102 : b<102
            ·
              by_cases h101 : b<101
              ·
                have he : b=100 := by omega
                subst b
                change blockCheck caseLookup (64*100) Case1782.rowBlock00100=true
                exact block_00100
              ·
                have he : b=101 := by omega
                subst b
                change blockCheck caseLookup (64*101) Case1782.rowBlock00101=true
                exact block_00101
            ·
              by_cases h103 : b<103
              ·
                have he : b=102 := by omega
                subst b
                change blockCheck caseLookup (64*102) Case1782.rowBlock00102=true
                exact block_00102
              ·
                by_cases h104 : b<104
                ·
                  have he : b=103 := by omega
                  subst b
                  change blockCheck caseLookup (64*103) Case1782.rowBlock00103=true
                  exact block_00103
                ·
                  have he : b=104 := by omega
                  subst b
                  change blockCheck caseLookup (64*104) Case1782.rowBlock00104=true
                  exact block_00104
    ·
      by_cases h123 : b<123
      ·
        by_cases h114 : b<114
        ·
          by_cases h109 : b<109
          ·
            by_cases h107 : b<107
            ·
              by_cases h106 : b<106
              ·
                have he : b=105 := by omega
                subst b
                change blockCheck caseLookup (64*105) Case1782.rowBlock00105=true
                exact block_00105
              ·
                have he : b=106 := by omega
                subst b
                change blockCheck caseLookup (64*106) Case1782.rowBlock00106=true
                exact block_00106
            ·
              by_cases h108 : b<108
              ·
                have he : b=107 := by omega
                subst b
                change blockCheck caseLookup (64*107) Case1782.rowBlock00107=true
                exact block_00107
              ·
                have he : b=108 := by omega
                subst b
                change blockCheck caseLookup (64*108) Case1782.rowBlock00108=true
                exact block_00108
          ·
            by_cases h111 : b<111
            ·
              by_cases h110 : b<110
              ·
                have he : b=109 := by omega
                subst b
                change blockCheck caseLookup (64*109) Case1782.rowBlock00109=true
                exact block_00109
              ·
                have he : b=110 := by omega
                subst b
                change blockCheck caseLookup (64*110) Case1782.rowBlock00110=true
                exact block_00110
            ·
              by_cases h112 : b<112
              ·
                have he : b=111 := by omega
                subst b
                change blockCheck caseLookup (64*111) Case1782.rowBlock00111=true
                exact block_00111
              ·
                by_cases h113 : b<113
                ·
                  have he : b=112 := by omega
                  subst b
                  change blockCheck caseLookup (64*112) Case1782.rowBlock00112=true
                  exact block_00112
                ·
                  have he : b=113 := by omega
                  subst b
                  change blockCheck caseLookup (64*113) Case1782.rowBlock00113=true
                  exact block_00113
        ·
          by_cases h118 : b<118
          ·
            by_cases h116 : b<116
            ·
              by_cases h115 : b<115
              ·
                have he : b=114 := by omega
                subst b
                change blockCheck caseLookup (64*114) Case1782.rowBlock00114=true
                exact block_00114
              ·
                have he : b=115 := by omega
                subst b
                change blockCheck caseLookup (64*115) Case1782.rowBlock00115=true
                exact block_00115
            ·
              by_cases h117 : b<117
              ·
                have he : b=116 := by omega
                subst b
                change blockCheck caseLookup (64*116) Case1782.rowBlock00116=true
                exact block_00116
              ·
                have he : b=117 := by omega
                subst b
                change blockCheck caseLookup (64*117) Case1782.rowBlock00117=true
                exact block_00117
          ·
            by_cases h120 : b<120
            ·
              by_cases h119 : b<119
              ·
                have he : b=118 := by omega
                subst b
                change blockCheck caseLookup (64*118) Case1782.rowBlock00118=true
                exact block_00118
              ·
                have he : b=119 := by omega
                subst b
                change blockCheck caseLookup (64*119) Case1782.rowBlock00119=true
                exact block_00119
            ·
              by_cases h121 : b<121
              ·
                have he : b=120 := by omega
                subst b
                change blockCheck caseLookup (64*120) Case1782.rowBlock00120=true
                exact block_00120
              ·
                by_cases h122 : b<122
                ·
                  have he : b=121 := by omega
                  subst b
                  change blockCheck caseLookup (64*121) Case1782.rowBlock00121=true
                  exact block_00121
                ·
                  have he : b=122 := by omega
                  subst b
                  change blockCheck caseLookup (64*122) Case1782.rowBlock00122=true
                  exact block_00122
      ·
        by_cases h132 : b<132
        ·
          by_cases h127 : b<127
          ·
            by_cases h125 : b<125
            ·
              by_cases h124 : b<124
              ·
                have he : b=123 := by omega
                subst b
                change blockCheck caseLookup (64*123) Case1782.rowBlock00123=true
                exact block_00123
              ·
                have he : b=124 := by omega
                subst b
                change blockCheck caseLookup (64*124) Case1782.rowBlock00124=true
                exact block_00124
            ·
              by_cases h126 : b<126
              ·
                have he : b=125 := by omega
                subst b
                change blockCheck caseLookup (64*125) Case1782.rowBlock00125=true
                exact block_00125
              ·
                have he : b=126 := by omega
                subst b
                change blockCheck caseLookup (64*126) Case1782.rowBlock00126=true
                exact block_00126
          ·
            by_cases h129 : b<129
            ·
              by_cases h128 : b<128
              ·
                have he : b=127 := by omega
                subst b
                change blockCheck caseLookup (64*127) Case1782.rowBlock00127=true
                exact block_00127
              ·
                have he : b=128 := by omega
                subst b
                change blockCheck caseLookup (64*128) Case1782.rowBlock00128=true
                exact block_00128
            ·
              by_cases h130 : b<130
              ·
                have he : b=129 := by omega
                subst b
                change blockCheck caseLookup (64*129) Case1782.rowBlock00129=true
                exact block_00129
              ·
                by_cases h131 : b<131
                ·
                  have he : b=130 := by omega
                  subst b
                  change blockCheck caseLookup (64*130) Case1782.rowBlock00130=true
                  exact block_00130
                ·
                  have he : b=131 := by omega
                  subst b
                  change blockCheck caseLookup (64*131) Case1782.rowBlock00131=true
                  exact block_00131
        ·
          by_cases h136 : b<136
          ·
            by_cases h134 : b<134
            ·
              by_cases h133 : b<133
              ·
                have he : b=132 := by omega
                subst b
                change blockCheck caseLookup (64*132) Case1782.rowBlock00132=true
                exact block_00132
              ·
                have he : b=133 := by omega
                subst b
                change blockCheck caseLookup (64*133) Case1782.rowBlock00133=true
                exact block_00133
            ·
              by_cases h135 : b<135
              ·
                have he : b=134 := by omega
                subst b
                change blockCheck caseLookup (64*134) Case1782.rowBlock00134=true
                exact block_00134
              ·
                have he : b=135 := by omega
                subst b
                change blockCheck caseLookup (64*135) Case1782.rowBlock00135=true
                exact block_00135
          ·
            by_cases h138 : b<138
            ·
              by_cases h137 : b<137
              ·
                have he : b=136 := by omega
                subst b
                change blockCheck caseLookup (64*136) Case1782.rowBlock00136=true
                exact block_00136
              ·
                have he : b=137 := by omega
                subst b
                change blockCheck caseLookup (64*137) Case1782.rowBlock00137=true
                exact block_00137
            ·
              by_cases h139 : b<139
              ·
                have he : b=138 := by omega
                subst b
                change blockCheck caseLookup (64*138) Case1782.rowBlock00138=true
                exact block_00138
              ·
                by_cases h140 : b<140
                ·
                  have he : b=139 := by omega
                  subst b
                  change blockCheck caseLookup (64*139) Case1782.rowBlock00139=true
                  exact block_00139
                ·
                  have he : b=140 := by omega
                  subst b
                  change blockCheck caseLookup (64*140) Case1782.rowBlock00140=true
                  exact block_00140
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1782.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1782.nodeCount Case1782.getRow Case1782.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1782.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1782.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1782.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1782
namespace TanukiP62.OutputGraphBranchCover.SplitCase1783
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1783.nodeCount Case1783.getRow Case1783.getWeight
theorem root_bound : Case1783.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1783.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1783.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1783.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1783.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1783.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1783.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1783.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1783.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1783.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1783.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1783.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case1783.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case1783.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case1783.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case1783.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case1783.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case1783.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case1783.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case1783.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case1783.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case1783.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case1783.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case1783.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1783.rowBlock b)=true := by
  change b<18 at hb
  by_cases h9 : b<9
  ·
    by_cases h4 : b<4
    ·
      by_cases h2 : b<2
      ·
        by_cases h1 : b<1
        ·
          have he : b=0 := by omega
          subst b
          change blockCheck caseLookup (64*0) Case1783.rowBlock00000=true
          exact block_00000
        ·
          have he : b=1 := by omega
          subst b
          change blockCheck caseLookup (64*1) Case1783.rowBlock00001=true
          exact block_00001
      ·
        by_cases h3 : b<3
        ·
          have he : b=2 := by omega
          subst b
          change blockCheck caseLookup (64*2) Case1783.rowBlock00002=true
          exact block_00002
        ·
          have he : b=3 := by omega
          subst b
          change blockCheck caseLookup (64*3) Case1783.rowBlock00003=true
          exact block_00003
    ·
      by_cases h6 : b<6
      ·
        by_cases h5 : b<5
        ·
          have he : b=4 := by omega
          subst b
          change blockCheck caseLookup (64*4) Case1783.rowBlock00004=true
          exact block_00004
        ·
          have he : b=5 := by omega
          subst b
          change blockCheck caseLookup (64*5) Case1783.rowBlock00005=true
          exact block_00005
      ·
        by_cases h7 : b<7
        ·
          have he : b=6 := by omega
          subst b
          change blockCheck caseLookup (64*6) Case1783.rowBlock00006=true
          exact block_00006
        ·
          by_cases h8 : b<8
          ·
            have he : b=7 := by omega
            subst b
            change blockCheck caseLookup (64*7) Case1783.rowBlock00007=true
            exact block_00007
          ·
            have he : b=8 := by omega
            subst b
            change blockCheck caseLookup (64*8) Case1783.rowBlock00008=true
            exact block_00008
  ·
    by_cases h13 : b<13
    ·
      by_cases h11 : b<11
      ·
        by_cases h10 : b<10
        ·
          have he : b=9 := by omega
          subst b
          change blockCheck caseLookup (64*9) Case1783.rowBlock00009=true
          exact block_00009
        ·
          have he : b=10 := by omega
          subst b
          change blockCheck caseLookup (64*10) Case1783.rowBlock00010=true
          exact block_00010
      ·
        by_cases h12 : b<12
        ·
          have he : b=11 := by omega
          subst b
          change blockCheck caseLookup (64*11) Case1783.rowBlock00011=true
          exact block_00011
        ·
          have he : b=12 := by omega
          subst b
          change blockCheck caseLookup (64*12) Case1783.rowBlock00012=true
          exact block_00012
    ·
      by_cases h15 : b<15
      ·
        by_cases h14 : b<14
        ·
          have he : b=13 := by omega
          subst b
          change blockCheck caseLookup (64*13) Case1783.rowBlock00013=true
          exact block_00013
        ·
          have he : b=14 := by omega
          subst b
          change blockCheck caseLookup (64*14) Case1783.rowBlock00014=true
          exact block_00014
      ·
        by_cases h16 : b<16
        ·
          have he : b=15 := by omega
          subst b
          change blockCheck caseLookup (64*15) Case1783.rowBlock00015=true
          exact block_00015
        ·
          by_cases h17 : b<17
          ·
            have he : b=16 := by omega
            subst b
            change blockCheck caseLookup (64*16) Case1783.rowBlock00016=true
            exact block_00016
          ·
            have he : b=17 := by omega
            subst b
            change blockCheck caseLookup (64*17) Case1783.rowBlock00017=true
            exact block_00017
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1783.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1783.nodeCount Case1783.getRow Case1783.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1783.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1783.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1783.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1783
end
