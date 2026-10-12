import P_6_2.output_graph_branch_cover_verification.CaseExclusion
import P_6_2.output_graph_branch_cover_verification.Case2040
import P_6_2.output_graph_branch_cover_verification.Case2040WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2041
import P_6_2.output_graph_branch_cover_verification.Case2041WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2042
import P_6_2.output_graph_branch_cover_verification.Case2042WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2043
import P_6_2.output_graph_branch_cover_verification.Case2043WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2044
import P_6_2.output_graph_branch_cover_verification.Case2044WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2045
import P_6_2.output_graph_branch_cover_verification.Case2045WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2046
import P_6_2.output_graph_branch_cover_verification.Case2046WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2047
import P_6_2.output_graph_branch_cover_verification.Case2047WeightBinding
open TanukiP62.BooleanField TanukiP62.DistinctOutputProfile TanukiP62.OutputGraphSymmetry
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace TanukiP62.OutputGraphBranchCover.SplitCase2040
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2040.nodeCount Case2040.getRow Case2040.getWeight
theorem root_bound : Case2040.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2040.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2040.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2040.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2040.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2040.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2040.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2040.rowBlock b)=true := by
  change b<1 at hb
  have he : b=0 := by omega
  subst b
  change blockCheck caseLookup (64*0) Case2040.rowBlock00000=true
  exact block_00000
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2040.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2040.nodeCount Case2040.getRow Case2040.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2040.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2040.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2040.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2040
namespace TanukiP62.OutputGraphBranchCover.SplitCase2041
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2041.nodeCount Case2041.getRow Case2041.getWeight
theorem root_bound : Case2041.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2041.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2041.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2041.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2041.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2041.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2041.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2041.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2041.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2041.rowBlock b)=true := by
  change b<3 at hb
  by_cases h1 : b<1
  ·
    have he : b=0 := by omega
    subst b
    change blockCheck caseLookup (64*0) Case2041.rowBlock00000=true
    exact block_00000
  ·
    by_cases h2 : b<2
    ·
      have he : b=1 := by omega
      subst b
      change blockCheck caseLookup (64*1) Case2041.rowBlock00001=true
      exact block_00001
    ·
      have he : b=2 := by omega
      subst b
      change blockCheck caseLookup (64*2) Case2041.rowBlock00002=true
      exact block_00002
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2041.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2041.nodeCount Case2041.getRow Case2041.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2041.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2041.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2041.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2041
namespace TanukiP62.OutputGraphBranchCover.SplitCase2042
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2042.nodeCount Case2042.getRow Case2042.getWeight
theorem root_bound : Case2042.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2042.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2042.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2042.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2042.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2042.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2042.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2042.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2042.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2042.rowBlock b)=true := by
  change b<3 at hb
  by_cases h1 : b<1
  ·
    have he : b=0 := by omega
    subst b
    change blockCheck caseLookup (64*0) Case2042.rowBlock00000=true
    exact block_00000
  ·
    by_cases h2 : b<2
    ·
      have he : b=1 := by omega
      subst b
      change blockCheck caseLookup (64*1) Case2042.rowBlock00001=true
      exact block_00001
    ·
      have he : b=2 := by omega
      subst b
      change blockCheck caseLookup (64*2) Case2042.rowBlock00002=true
      exact block_00002
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2042.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2042.nodeCount Case2042.getRow Case2042.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2042.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2042.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2042.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2042
namespace TanukiP62.OutputGraphBranchCover.SplitCase2043
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2043.nodeCount Case2043.getRow Case2043.getWeight
theorem root_bound : Case2043.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2043.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2043.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2043.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2043.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2043.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2043.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2043.rowBlock b)=true := by
  change b<1 at hb
  have he : b=0 := by omega
  subst b
  change blockCheck caseLookup (64*0) Case2043.rowBlock00000=true
  exact block_00000
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2043.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2043.nodeCount Case2043.getRow Case2043.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2043.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2043.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2043.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2043
namespace TanukiP62.OutputGraphBranchCover.SplitCase2044
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2044.nodeCount Case2044.getRow Case2044.getWeight
theorem root_bound : Case2044.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2044.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2044.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2044.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2044.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2044.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2044.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2044.rowBlock b)=true := by
  change b<1 at hb
  have he : b=0 := by omega
  subst b
  change blockCheck caseLookup (64*0) Case2044.rowBlock00000=true
  exact block_00000
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2044.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2044.nodeCount Case2044.getRow Case2044.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2044.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2044.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2044.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2044
namespace TanukiP62.OutputGraphBranchCover.SplitCase2045
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2045.nodeCount Case2045.getRow Case2045.getWeight
theorem root_bound : Case2045.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2045.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2045.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2045.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2045.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2045.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2045.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2045.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2045.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2045.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case2045.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case2045.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case2045.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case2045.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case2045.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case2045.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case2045.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case2045.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case2045.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case2045.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case2045.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case2045.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case2045.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case2045.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case2045.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case2045.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case2045.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case2045.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case2045.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case2045.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case2045.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case2045.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case2045.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case2045.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case2045.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case2045.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case2045.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem block_00031 : blockCheck caseLookup 1984 Case2045.rowBlock00031=true := by decide +kernel
#print axioms block_00031
theorem block_00032 : blockCheck caseLookup 2048 Case2045.rowBlock00032=true := by decide +kernel
#print axioms block_00032
theorem block_00033 : blockCheck caseLookup 2112 Case2045.rowBlock00033=true := by decide +kernel
#print axioms block_00033
theorem block_00034 : blockCheck caseLookup 2176 Case2045.rowBlock00034=true := by decide +kernel
#print axioms block_00034
theorem block_00035 : blockCheck caseLookup 2240 Case2045.rowBlock00035=true := by decide +kernel
#print axioms block_00035
theorem block_00036 : blockCheck caseLookup 2304 Case2045.rowBlock00036=true := by decide +kernel
#print axioms block_00036
theorem block_00037 : blockCheck caseLookup 2368 Case2045.rowBlock00037=true := by decide +kernel
#print axioms block_00037
theorem block_00038 : blockCheck caseLookup 2432 Case2045.rowBlock00038=true := by decide +kernel
#print axioms block_00038
theorem block_00039 : blockCheck caseLookup 2496 Case2045.rowBlock00039=true := by decide +kernel
#print axioms block_00039
theorem block_00040 : blockCheck caseLookup 2560 Case2045.rowBlock00040=true := by decide +kernel
#print axioms block_00040
theorem block_00041 : blockCheck caseLookup 2624 Case2045.rowBlock00041=true := by decide +kernel
#print axioms block_00041
theorem block_00042 : blockCheck caseLookup 2688 Case2045.rowBlock00042=true := by decide +kernel
#print axioms block_00042
theorem block_00043 : blockCheck caseLookup 2752 Case2045.rowBlock00043=true := by decide +kernel
#print axioms block_00043
theorem block_00044 : blockCheck caseLookup 2816 Case2045.rowBlock00044=true := by decide +kernel
#print axioms block_00044
theorem block_00045 : blockCheck caseLookup 2880 Case2045.rowBlock00045=true := by decide +kernel
#print axioms block_00045
theorem block_00046 : blockCheck caseLookup 2944 Case2045.rowBlock00046=true := by decide +kernel
#print axioms block_00046
theorem block_00047 : blockCheck caseLookup 3008 Case2045.rowBlock00047=true := by decide +kernel
#print axioms block_00047
theorem block_00048 : blockCheck caseLookup 3072 Case2045.rowBlock00048=true := by decide +kernel
#print axioms block_00048
theorem block_00049 : blockCheck caseLookup 3136 Case2045.rowBlock00049=true := by decide +kernel
#print axioms block_00049
theorem block_00050 : blockCheck caseLookup 3200 Case2045.rowBlock00050=true := by decide +kernel
#print axioms block_00050
theorem block_00051 : blockCheck caseLookup 3264 Case2045.rowBlock00051=true := by decide +kernel
#print axioms block_00051
theorem block_00052 : blockCheck caseLookup 3328 Case2045.rowBlock00052=true := by decide +kernel
#print axioms block_00052
theorem block_00053 : blockCheck caseLookup 3392 Case2045.rowBlock00053=true := by decide +kernel
#print axioms block_00053
theorem block_00054 : blockCheck caseLookup 3456 Case2045.rowBlock00054=true := by decide +kernel
#print axioms block_00054
theorem block_00055 : blockCheck caseLookup 3520 Case2045.rowBlock00055=true := by decide +kernel
#print axioms block_00055
theorem block_00056 : blockCheck caseLookup 3584 Case2045.rowBlock00056=true := by decide +kernel
#print axioms block_00056
theorem block_00057 : blockCheck caseLookup 3648 Case2045.rowBlock00057=true := by decide +kernel
#print axioms block_00057
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2045.rowBlock b)=true := by
  change b<58 at hb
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
            change blockCheck caseLookup (64*0) Case2045.rowBlock00000=true
            exact block_00000
          ·
            by_cases h2 : b<2
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck caseLookup (64*1) Case2045.rowBlock00001=true
              exact block_00001
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck caseLookup (64*2) Case2045.rowBlock00002=true
              exact block_00002
        ·
          by_cases h5 : b<5
          ·
            by_cases h4 : b<4
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck caseLookup (64*3) Case2045.rowBlock00003=true
              exact block_00003
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck caseLookup (64*4) Case2045.rowBlock00004=true
              exact block_00004
          ·
            by_cases h6 : b<6
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck caseLookup (64*5) Case2045.rowBlock00005=true
              exact block_00005
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck caseLookup (64*6) Case2045.rowBlock00006=true
              exact block_00006
      ·
        by_cases h10 : b<10
        ·
          by_cases h8 : b<8
          ·
            have he : b=7 := by omega
            subst b
            change blockCheck caseLookup (64*7) Case2045.rowBlock00007=true
            exact block_00007
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck caseLookup (64*8) Case2045.rowBlock00008=true
              exact block_00008
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck caseLookup (64*9) Case2045.rowBlock00009=true
              exact block_00009
        ·
          by_cases h12 : b<12
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck caseLookup (64*10) Case2045.rowBlock00010=true
              exact block_00010
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck caseLookup (64*11) Case2045.rowBlock00011=true
              exact block_00011
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck caseLookup (64*12) Case2045.rowBlock00012=true
              exact block_00012
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck caseLookup (64*13) Case2045.rowBlock00013=true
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
            change blockCheck caseLookup (64*14) Case2045.rowBlock00014=true
            exact block_00014
          ·
            by_cases h16 : b<16
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck caseLookup (64*15) Case2045.rowBlock00015=true
              exact block_00015
            ·
              have he : b=16 := by omega
              subst b
              change blockCheck caseLookup (64*16) Case2045.rowBlock00016=true
              exact block_00016
        ·
          by_cases h19 : b<19
          ·
            by_cases h18 : b<18
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck caseLookup (64*17) Case2045.rowBlock00017=true
              exact block_00017
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck caseLookup (64*18) Case2045.rowBlock00018=true
              exact block_00018
          ·
            by_cases h20 : b<20
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck caseLookup (64*19) Case2045.rowBlock00019=true
              exact block_00019
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck caseLookup (64*20) Case2045.rowBlock00020=true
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
              change blockCheck caseLookup (64*21) Case2045.rowBlock00021=true
              exact block_00021
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck caseLookup (64*22) Case2045.rowBlock00022=true
              exact block_00022
          ·
            by_cases h24 : b<24
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck caseLookup (64*23) Case2045.rowBlock00023=true
              exact block_00023
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck caseLookup (64*24) Case2045.rowBlock00024=true
              exact block_00024
        ·
          by_cases h27 : b<27
          ·
            by_cases h26 : b<26
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck caseLookup (64*25) Case2045.rowBlock00025=true
              exact block_00025
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck caseLookup (64*26) Case2045.rowBlock00026=true
              exact block_00026
          ·
            by_cases h28 : b<28
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck caseLookup (64*27) Case2045.rowBlock00027=true
              exact block_00027
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck caseLookup (64*28) Case2045.rowBlock00028=true
              exact block_00028
  ·
    by_cases h43 : b<43
    ·
      by_cases h36 : b<36
      ·
        by_cases h32 : b<32
        ·
          by_cases h30 : b<30
          ·
            have he : b=29 := by omega
            subst b
            change blockCheck caseLookup (64*29) Case2045.rowBlock00029=true
            exact block_00029
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck caseLookup (64*30) Case2045.rowBlock00030=true
              exact block_00030
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck caseLookup (64*31) Case2045.rowBlock00031=true
              exact block_00031
        ·
          by_cases h34 : b<34
          ·
            by_cases h33 : b<33
            ·
              have he : b=32 := by omega
              subst b
              change blockCheck caseLookup (64*32) Case2045.rowBlock00032=true
              exact block_00032
            ·
              have he : b=33 := by omega
              subst b
              change blockCheck caseLookup (64*33) Case2045.rowBlock00033=true
              exact block_00033
          ·
            by_cases h35 : b<35
            ·
              have he : b=34 := by omega
              subst b
              change blockCheck caseLookup (64*34) Case2045.rowBlock00034=true
              exact block_00034
            ·
              have he : b=35 := by omega
              subst b
              change blockCheck caseLookup (64*35) Case2045.rowBlock00035=true
              exact block_00035
      ·
        by_cases h39 : b<39
        ·
          by_cases h37 : b<37
          ·
            have he : b=36 := by omega
            subst b
            change blockCheck caseLookup (64*36) Case2045.rowBlock00036=true
            exact block_00036
          ·
            by_cases h38 : b<38
            ·
              have he : b=37 := by omega
              subst b
              change blockCheck caseLookup (64*37) Case2045.rowBlock00037=true
              exact block_00037
            ·
              have he : b=38 := by omega
              subst b
              change blockCheck caseLookup (64*38) Case2045.rowBlock00038=true
              exact block_00038
        ·
          by_cases h41 : b<41
          ·
            by_cases h40 : b<40
            ·
              have he : b=39 := by omega
              subst b
              change blockCheck caseLookup (64*39) Case2045.rowBlock00039=true
              exact block_00039
            ·
              have he : b=40 := by omega
              subst b
              change blockCheck caseLookup (64*40) Case2045.rowBlock00040=true
              exact block_00040
          ·
            by_cases h42 : b<42
            ·
              have he : b=41 := by omega
              subst b
              change blockCheck caseLookup (64*41) Case2045.rowBlock00041=true
              exact block_00041
            ·
              have he : b=42 := by omega
              subst b
              change blockCheck caseLookup (64*42) Case2045.rowBlock00042=true
              exact block_00042
    ·
      by_cases h50 : b<50
      ·
        by_cases h46 : b<46
        ·
          by_cases h44 : b<44
          ·
            have he : b=43 := by omega
            subst b
            change blockCheck caseLookup (64*43) Case2045.rowBlock00043=true
            exact block_00043
          ·
            by_cases h45 : b<45
            ·
              have he : b=44 := by omega
              subst b
              change blockCheck caseLookup (64*44) Case2045.rowBlock00044=true
              exact block_00044
            ·
              have he : b=45 := by omega
              subst b
              change blockCheck caseLookup (64*45) Case2045.rowBlock00045=true
              exact block_00045
        ·
          by_cases h48 : b<48
          ·
            by_cases h47 : b<47
            ·
              have he : b=46 := by omega
              subst b
              change blockCheck caseLookup (64*46) Case2045.rowBlock00046=true
              exact block_00046
            ·
              have he : b=47 := by omega
              subst b
              change blockCheck caseLookup (64*47) Case2045.rowBlock00047=true
              exact block_00047
          ·
            by_cases h49 : b<49
            ·
              have he : b=48 := by omega
              subst b
              change blockCheck caseLookup (64*48) Case2045.rowBlock00048=true
              exact block_00048
            ·
              have he : b=49 := by omega
              subst b
              change blockCheck caseLookup (64*49) Case2045.rowBlock00049=true
              exact block_00049
      ·
        by_cases h54 : b<54
        ·
          by_cases h52 : b<52
          ·
            by_cases h51 : b<51
            ·
              have he : b=50 := by omega
              subst b
              change blockCheck caseLookup (64*50) Case2045.rowBlock00050=true
              exact block_00050
            ·
              have he : b=51 := by omega
              subst b
              change blockCheck caseLookup (64*51) Case2045.rowBlock00051=true
              exact block_00051
          ·
            by_cases h53 : b<53
            ·
              have he : b=52 := by omega
              subst b
              change blockCheck caseLookup (64*52) Case2045.rowBlock00052=true
              exact block_00052
            ·
              have he : b=53 := by omega
              subst b
              change blockCheck caseLookup (64*53) Case2045.rowBlock00053=true
              exact block_00053
        ·
          by_cases h56 : b<56
          ·
            by_cases h55 : b<55
            ·
              have he : b=54 := by omega
              subst b
              change blockCheck caseLookup (64*54) Case2045.rowBlock00054=true
              exact block_00054
            ·
              have he : b=55 := by omega
              subst b
              change blockCheck caseLookup (64*55) Case2045.rowBlock00055=true
              exact block_00055
          ·
            by_cases h57 : b<57
            ·
              have he : b=56 := by omega
              subst b
              change blockCheck caseLookup (64*56) Case2045.rowBlock00056=true
              exact block_00056
            ·
              have he : b=57 := by omega
              subst b
              change blockCheck caseLookup (64*57) Case2045.rowBlock00057=true
              exact block_00057
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2045.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2045.nodeCount Case2045.getRow Case2045.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2045.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2045.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2045.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2045
namespace TanukiP62.OutputGraphBranchCover.SplitCase2046
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2046.nodeCount Case2046.getRow Case2046.getWeight
theorem root_bound : Case2046.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2046.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2046.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2046.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2046.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2046.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2046.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2046.rowBlock b)=true := by
  change b<1 at hb
  have he : b=0 := by omega
  subst b
  change blockCheck caseLookup (64*0) Case2046.rowBlock00000=true
  exact block_00000
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2046.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2046.nodeCount Case2046.getRow Case2046.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2046.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2046.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2046.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2046
namespace TanukiP62.OutputGraphBranchCover.SplitCase2047
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2047.nodeCount Case2047.getRow Case2047.getWeight
theorem root_bound : Case2047.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2047.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2047.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2047.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2047.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2047.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2047.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2047.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2047.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2047.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case2047.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case2047.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case2047.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case2047.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case2047.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case2047.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case2047.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case2047.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case2047.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case2047.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case2047.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case2047.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case2047.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case2047.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case2047.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case2047.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case2047.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case2047.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case2047.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case2047.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case2047.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case2047.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case2047.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case2047.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case2047.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case2047.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case2047.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem block_00031 : blockCheck caseLookup 1984 Case2047.rowBlock00031=true := by decide +kernel
#print axioms block_00031
theorem block_00032 : blockCheck caseLookup 2048 Case2047.rowBlock00032=true := by decide +kernel
#print axioms block_00032
theorem block_00033 : blockCheck caseLookup 2112 Case2047.rowBlock00033=true := by decide +kernel
#print axioms block_00033
theorem block_00034 : blockCheck caseLookup 2176 Case2047.rowBlock00034=true := by decide +kernel
#print axioms block_00034
theorem block_00035 : blockCheck caseLookup 2240 Case2047.rowBlock00035=true := by decide +kernel
#print axioms block_00035
theorem block_00036 : blockCheck caseLookup 2304 Case2047.rowBlock00036=true := by decide +kernel
#print axioms block_00036
theorem block_00037 : blockCheck caseLookup 2368 Case2047.rowBlock00037=true := by decide +kernel
#print axioms block_00037
theorem block_00038 : blockCheck caseLookup 2432 Case2047.rowBlock00038=true := by decide +kernel
#print axioms block_00038
theorem block_00039 : blockCheck caseLookup 2496 Case2047.rowBlock00039=true := by decide +kernel
#print axioms block_00039
theorem block_00040 : blockCheck caseLookup 2560 Case2047.rowBlock00040=true := by decide +kernel
#print axioms block_00040
theorem block_00041 : blockCheck caseLookup 2624 Case2047.rowBlock00041=true := by decide +kernel
#print axioms block_00041
theorem block_00042 : blockCheck caseLookup 2688 Case2047.rowBlock00042=true := by decide +kernel
#print axioms block_00042
theorem block_00043 : blockCheck caseLookup 2752 Case2047.rowBlock00043=true := by decide +kernel
#print axioms block_00043
theorem block_00044 : blockCheck caseLookup 2816 Case2047.rowBlock00044=true := by decide +kernel
#print axioms block_00044
theorem block_00045 : blockCheck caseLookup 2880 Case2047.rowBlock00045=true := by decide +kernel
#print axioms block_00045
theorem block_00046 : blockCheck caseLookup 2944 Case2047.rowBlock00046=true := by decide +kernel
#print axioms block_00046
theorem block_00047 : blockCheck caseLookup 3008 Case2047.rowBlock00047=true := by decide +kernel
#print axioms block_00047
theorem block_00048 : blockCheck caseLookup 3072 Case2047.rowBlock00048=true := by decide +kernel
#print axioms block_00048
theorem block_00049 : blockCheck caseLookup 3136 Case2047.rowBlock00049=true := by decide +kernel
#print axioms block_00049
theorem block_00050 : blockCheck caseLookup 3200 Case2047.rowBlock00050=true := by decide +kernel
#print axioms block_00050
theorem block_00051 : blockCheck caseLookup 3264 Case2047.rowBlock00051=true := by decide +kernel
#print axioms block_00051
theorem block_00052 : blockCheck caseLookup 3328 Case2047.rowBlock00052=true := by decide +kernel
#print axioms block_00052
theorem block_00053 : blockCheck caseLookup 3392 Case2047.rowBlock00053=true := by decide +kernel
#print axioms block_00053
theorem block_00054 : blockCheck caseLookup 3456 Case2047.rowBlock00054=true := by decide +kernel
#print axioms block_00054
theorem block_00055 : blockCheck caseLookup 3520 Case2047.rowBlock00055=true := by decide +kernel
#print axioms block_00055
theorem block_00056 : blockCheck caseLookup 3584 Case2047.rowBlock00056=true := by decide +kernel
#print axioms block_00056
theorem block_00057 : blockCheck caseLookup 3648 Case2047.rowBlock00057=true := by decide +kernel
#print axioms block_00057
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2047.rowBlock b)=true := by
  change b<58 at hb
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
            change blockCheck caseLookup (64*0) Case2047.rowBlock00000=true
            exact block_00000
          ·
            by_cases h2 : b<2
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck caseLookup (64*1) Case2047.rowBlock00001=true
              exact block_00001
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck caseLookup (64*2) Case2047.rowBlock00002=true
              exact block_00002
        ·
          by_cases h5 : b<5
          ·
            by_cases h4 : b<4
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck caseLookup (64*3) Case2047.rowBlock00003=true
              exact block_00003
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck caseLookup (64*4) Case2047.rowBlock00004=true
              exact block_00004
          ·
            by_cases h6 : b<6
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck caseLookup (64*5) Case2047.rowBlock00005=true
              exact block_00005
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck caseLookup (64*6) Case2047.rowBlock00006=true
              exact block_00006
      ·
        by_cases h10 : b<10
        ·
          by_cases h8 : b<8
          ·
            have he : b=7 := by omega
            subst b
            change blockCheck caseLookup (64*7) Case2047.rowBlock00007=true
            exact block_00007
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck caseLookup (64*8) Case2047.rowBlock00008=true
              exact block_00008
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck caseLookup (64*9) Case2047.rowBlock00009=true
              exact block_00009
        ·
          by_cases h12 : b<12
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck caseLookup (64*10) Case2047.rowBlock00010=true
              exact block_00010
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck caseLookup (64*11) Case2047.rowBlock00011=true
              exact block_00011
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck caseLookup (64*12) Case2047.rowBlock00012=true
              exact block_00012
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck caseLookup (64*13) Case2047.rowBlock00013=true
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
            change blockCheck caseLookup (64*14) Case2047.rowBlock00014=true
            exact block_00014
          ·
            by_cases h16 : b<16
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck caseLookup (64*15) Case2047.rowBlock00015=true
              exact block_00015
            ·
              have he : b=16 := by omega
              subst b
              change blockCheck caseLookup (64*16) Case2047.rowBlock00016=true
              exact block_00016
        ·
          by_cases h19 : b<19
          ·
            by_cases h18 : b<18
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck caseLookup (64*17) Case2047.rowBlock00017=true
              exact block_00017
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck caseLookup (64*18) Case2047.rowBlock00018=true
              exact block_00018
          ·
            by_cases h20 : b<20
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck caseLookup (64*19) Case2047.rowBlock00019=true
              exact block_00019
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck caseLookup (64*20) Case2047.rowBlock00020=true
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
              change blockCheck caseLookup (64*21) Case2047.rowBlock00021=true
              exact block_00021
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck caseLookup (64*22) Case2047.rowBlock00022=true
              exact block_00022
          ·
            by_cases h24 : b<24
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck caseLookup (64*23) Case2047.rowBlock00023=true
              exact block_00023
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck caseLookup (64*24) Case2047.rowBlock00024=true
              exact block_00024
        ·
          by_cases h27 : b<27
          ·
            by_cases h26 : b<26
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck caseLookup (64*25) Case2047.rowBlock00025=true
              exact block_00025
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck caseLookup (64*26) Case2047.rowBlock00026=true
              exact block_00026
          ·
            by_cases h28 : b<28
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck caseLookup (64*27) Case2047.rowBlock00027=true
              exact block_00027
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck caseLookup (64*28) Case2047.rowBlock00028=true
              exact block_00028
  ·
    by_cases h43 : b<43
    ·
      by_cases h36 : b<36
      ·
        by_cases h32 : b<32
        ·
          by_cases h30 : b<30
          ·
            have he : b=29 := by omega
            subst b
            change blockCheck caseLookup (64*29) Case2047.rowBlock00029=true
            exact block_00029
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck caseLookup (64*30) Case2047.rowBlock00030=true
              exact block_00030
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck caseLookup (64*31) Case2047.rowBlock00031=true
              exact block_00031
        ·
          by_cases h34 : b<34
          ·
            by_cases h33 : b<33
            ·
              have he : b=32 := by omega
              subst b
              change blockCheck caseLookup (64*32) Case2047.rowBlock00032=true
              exact block_00032
            ·
              have he : b=33 := by omega
              subst b
              change blockCheck caseLookup (64*33) Case2047.rowBlock00033=true
              exact block_00033
          ·
            by_cases h35 : b<35
            ·
              have he : b=34 := by omega
              subst b
              change blockCheck caseLookup (64*34) Case2047.rowBlock00034=true
              exact block_00034
            ·
              have he : b=35 := by omega
              subst b
              change blockCheck caseLookup (64*35) Case2047.rowBlock00035=true
              exact block_00035
      ·
        by_cases h39 : b<39
        ·
          by_cases h37 : b<37
          ·
            have he : b=36 := by omega
            subst b
            change blockCheck caseLookup (64*36) Case2047.rowBlock00036=true
            exact block_00036
          ·
            by_cases h38 : b<38
            ·
              have he : b=37 := by omega
              subst b
              change blockCheck caseLookup (64*37) Case2047.rowBlock00037=true
              exact block_00037
            ·
              have he : b=38 := by omega
              subst b
              change blockCheck caseLookup (64*38) Case2047.rowBlock00038=true
              exact block_00038
        ·
          by_cases h41 : b<41
          ·
            by_cases h40 : b<40
            ·
              have he : b=39 := by omega
              subst b
              change blockCheck caseLookup (64*39) Case2047.rowBlock00039=true
              exact block_00039
            ·
              have he : b=40 := by omega
              subst b
              change blockCheck caseLookup (64*40) Case2047.rowBlock00040=true
              exact block_00040
          ·
            by_cases h42 : b<42
            ·
              have he : b=41 := by omega
              subst b
              change blockCheck caseLookup (64*41) Case2047.rowBlock00041=true
              exact block_00041
            ·
              have he : b=42 := by omega
              subst b
              change blockCheck caseLookup (64*42) Case2047.rowBlock00042=true
              exact block_00042
    ·
      by_cases h50 : b<50
      ·
        by_cases h46 : b<46
        ·
          by_cases h44 : b<44
          ·
            have he : b=43 := by omega
            subst b
            change blockCheck caseLookup (64*43) Case2047.rowBlock00043=true
            exact block_00043
          ·
            by_cases h45 : b<45
            ·
              have he : b=44 := by omega
              subst b
              change blockCheck caseLookup (64*44) Case2047.rowBlock00044=true
              exact block_00044
            ·
              have he : b=45 := by omega
              subst b
              change blockCheck caseLookup (64*45) Case2047.rowBlock00045=true
              exact block_00045
        ·
          by_cases h48 : b<48
          ·
            by_cases h47 : b<47
            ·
              have he : b=46 := by omega
              subst b
              change blockCheck caseLookup (64*46) Case2047.rowBlock00046=true
              exact block_00046
            ·
              have he : b=47 := by omega
              subst b
              change blockCheck caseLookup (64*47) Case2047.rowBlock00047=true
              exact block_00047
          ·
            by_cases h49 : b<49
            ·
              have he : b=48 := by omega
              subst b
              change blockCheck caseLookup (64*48) Case2047.rowBlock00048=true
              exact block_00048
            ·
              have he : b=49 := by omega
              subst b
              change blockCheck caseLookup (64*49) Case2047.rowBlock00049=true
              exact block_00049
      ·
        by_cases h54 : b<54
        ·
          by_cases h52 : b<52
          ·
            by_cases h51 : b<51
            ·
              have he : b=50 := by omega
              subst b
              change blockCheck caseLookup (64*50) Case2047.rowBlock00050=true
              exact block_00050
            ·
              have he : b=51 := by omega
              subst b
              change blockCheck caseLookup (64*51) Case2047.rowBlock00051=true
              exact block_00051
          ·
            by_cases h53 : b<53
            ·
              have he : b=52 := by omega
              subst b
              change blockCheck caseLookup (64*52) Case2047.rowBlock00052=true
              exact block_00052
            ·
              have he : b=53 := by omega
              subst b
              change blockCheck caseLookup (64*53) Case2047.rowBlock00053=true
              exact block_00053
        ·
          by_cases h56 : b<56
          ·
            by_cases h55 : b<55
            ·
              have he : b=54 := by omega
              subst b
              change blockCheck caseLookup (64*54) Case2047.rowBlock00054=true
              exact block_00054
            ·
              have he : b=55 := by omega
              subst b
              change blockCheck caseLookup (64*55) Case2047.rowBlock00055=true
              exact block_00055
          ·
            by_cases h57 : b<57
            ·
              have he : b=56 := by omega
              subst b
              change blockCheck caseLookup (64*56) Case2047.rowBlock00056=true
              exact block_00056
            ·
              have he : b=57 := by omega
              subst b
              change blockCheck caseLookup (64*57) Case2047.rowBlock00057=true
              exact block_00057
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2047.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2047.nodeCount Case2047.getRow Case2047.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2047.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2047.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2047.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2047
end
