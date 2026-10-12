import P_6_2.output_graph_branch_cover_verification.CaseExclusion
import P_6_2.output_graph_branch_cover_verification.Case2320
import P_6_2.output_graph_branch_cover_verification.Case2320WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2321
import P_6_2.output_graph_branch_cover_verification.Case2321WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2322
import P_6_2.output_graph_branch_cover_verification.Case2322WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2323
import P_6_2.output_graph_branch_cover_verification.Case2323WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2324
import P_6_2.output_graph_branch_cover_verification.Case2324WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2325
import P_6_2.output_graph_branch_cover_verification.Case2325WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2326
import P_6_2.output_graph_branch_cover_verification.Case2326WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2327
import P_6_2.output_graph_branch_cover_verification.Case2327WeightBinding
open TanukiP62.BooleanField TanukiP62.DistinctOutputProfile TanukiP62.OutputGraphSymmetry
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace TanukiP62.OutputGraphBranchCover.SplitCase2320
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2320.nodeCount Case2320.getRow Case2320.getWeight
theorem root_bound : Case2320.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2320.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2320.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2320.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2320.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2320.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2320.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2320.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2320.rowBlock b)=true := by
  change b<2 at hb
  by_cases h1 : b<1
  ·
    have he : b=0 := by omega
    subst b
    change blockCheck caseLookup (64*0) Case2320.rowBlock00000=true
    exact block_00000
  ·
    have he : b=1 := by omega
    subst b
    change blockCheck caseLookup (64*1) Case2320.rowBlock00001=true
    exact block_00001
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2320.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2320.nodeCount Case2320.getRow Case2320.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2320.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2320.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2320.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2320
namespace TanukiP62.OutputGraphBranchCover.SplitCase2321
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2321.nodeCount Case2321.getRow Case2321.getWeight
theorem root_bound : Case2321.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2321.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2321.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2321.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2321.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2321.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2321.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2321.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2321.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2321.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case2321.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2321.rowBlock b)=true := by
  change b<5 at hb
  by_cases h2 : b<2
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case2321.rowBlock00000=true
      exact block_00000
    ·
      have he : b=1 := by omega
      subst b
      change blockCheck caseLookup (64*1) Case2321.rowBlock00001=true
      exact block_00001
  ·
    by_cases h3 : b<3
    ·
      have he : b=2 := by omega
      subst b
      change blockCheck caseLookup (64*2) Case2321.rowBlock00002=true
      exact block_00002
    ·
      by_cases h4 : b<4
      ·
        have he : b=3 := by omega
        subst b
        change blockCheck caseLookup (64*3) Case2321.rowBlock00003=true
        exact block_00003
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case2321.rowBlock00004=true
        exact block_00004
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2321.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2321.nodeCount Case2321.getRow Case2321.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2321.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2321.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2321.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2321
namespace TanukiP62.OutputGraphBranchCover.SplitCase2322
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2322.nodeCount Case2322.getRow Case2322.getWeight
theorem root_bound : Case2322.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2322.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2322.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2322.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2322.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2322.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2322.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2322.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2322.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2322.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case2322.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2322.rowBlock b)=true := by
  change b<5 at hb
  by_cases h2 : b<2
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case2322.rowBlock00000=true
      exact block_00000
    ·
      have he : b=1 := by omega
      subst b
      change blockCheck caseLookup (64*1) Case2322.rowBlock00001=true
      exact block_00001
  ·
    by_cases h3 : b<3
    ·
      have he : b=2 := by omega
      subst b
      change blockCheck caseLookup (64*2) Case2322.rowBlock00002=true
      exact block_00002
    ·
      by_cases h4 : b<4
      ·
        have he : b=3 := by omega
        subst b
        change blockCheck caseLookup (64*3) Case2322.rowBlock00003=true
        exact block_00003
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case2322.rowBlock00004=true
        exact block_00004
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2322.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2322.nodeCount Case2322.getRow Case2322.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2322.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2322.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2322.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2322
namespace TanukiP62.OutputGraphBranchCover.SplitCase2323
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2323.nodeCount Case2323.getRow Case2323.getWeight
theorem root_bound : Case2323.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2323.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2323.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2323.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2323.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2323.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2323.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2323.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2323.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2323.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case2323.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2323.rowBlock b)=true := by
  change b<5 at hb
  by_cases h2 : b<2
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case2323.rowBlock00000=true
      exact block_00000
    ·
      have he : b=1 := by omega
      subst b
      change blockCheck caseLookup (64*1) Case2323.rowBlock00001=true
      exact block_00001
  ·
    by_cases h3 : b<3
    ·
      have he : b=2 := by omega
      subst b
      change blockCheck caseLookup (64*2) Case2323.rowBlock00002=true
      exact block_00002
    ·
      by_cases h4 : b<4
      ·
        have he : b=3 := by omega
        subst b
        change blockCheck caseLookup (64*3) Case2323.rowBlock00003=true
        exact block_00003
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case2323.rowBlock00004=true
        exact block_00004
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2323.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2323.nodeCount Case2323.getRow Case2323.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2323.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2323.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2323.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2323
namespace TanukiP62.OutputGraphBranchCover.SplitCase2324
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2324.nodeCount Case2324.getRow Case2324.getWeight
theorem root_bound : Case2324.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2324.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2324.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2324.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2324.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2324.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2324.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2324.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2324.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2324.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case2324.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2324.rowBlock b)=true := by
  change b<5 at hb
  by_cases h2 : b<2
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case2324.rowBlock00000=true
      exact block_00000
    ·
      have he : b=1 := by omega
      subst b
      change blockCheck caseLookup (64*1) Case2324.rowBlock00001=true
      exact block_00001
  ·
    by_cases h3 : b<3
    ·
      have he : b=2 := by omega
      subst b
      change blockCheck caseLookup (64*2) Case2324.rowBlock00002=true
      exact block_00002
    ·
      by_cases h4 : b<4
      ·
        have he : b=3 := by omega
        subst b
        change blockCheck caseLookup (64*3) Case2324.rowBlock00003=true
        exact block_00003
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case2324.rowBlock00004=true
        exact block_00004
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2324.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2324.nodeCount Case2324.getRow Case2324.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2324.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2324.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2324.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2324
namespace TanukiP62.OutputGraphBranchCover.SplitCase2325
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2325.nodeCount Case2325.getRow Case2325.getWeight
theorem root_bound : Case2325.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2325.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2325.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2325.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2325.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2325.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2325.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2325.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2325.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2325.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case2325.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2325.rowBlock b)=true := by
  change b<5 at hb
  by_cases h2 : b<2
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case2325.rowBlock00000=true
      exact block_00000
    ·
      have he : b=1 := by omega
      subst b
      change blockCheck caseLookup (64*1) Case2325.rowBlock00001=true
      exact block_00001
  ·
    by_cases h3 : b<3
    ·
      have he : b=2 := by omega
      subst b
      change blockCheck caseLookup (64*2) Case2325.rowBlock00002=true
      exact block_00002
    ·
      by_cases h4 : b<4
      ·
        have he : b=3 := by omega
        subst b
        change blockCheck caseLookup (64*3) Case2325.rowBlock00003=true
        exact block_00003
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case2325.rowBlock00004=true
        exact block_00004
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2325.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2325.nodeCount Case2325.getRow Case2325.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2325.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2325.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2325.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2325
namespace TanukiP62.OutputGraphBranchCover.SplitCase2326
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2326.nodeCount Case2326.getRow Case2326.getWeight
theorem root_bound : Case2326.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2326.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2326.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2326.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2326.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2326.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2326.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2326.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2326.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2326.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case2326.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case2326.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case2326.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case2326.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case2326.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case2326.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case2326.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case2326.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case2326.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case2326.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case2326.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case2326.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case2326.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2326.rowBlock b)=true := by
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
          change blockCheck caseLookup (64*0) Case2326.rowBlock00000=true
          exact block_00000
        ·
          have he : b=1 := by omega
          subst b
          change blockCheck caseLookup (64*1) Case2326.rowBlock00001=true
          exact block_00001
      ·
        by_cases h3 : b<3
        ·
          have he : b=2 := by omega
          subst b
          change blockCheck caseLookup (64*2) Case2326.rowBlock00002=true
          exact block_00002
        ·
          have he : b=3 := by omega
          subst b
          change blockCheck caseLookup (64*3) Case2326.rowBlock00003=true
          exact block_00003
    ·
      by_cases h6 : b<6
      ·
        by_cases h5 : b<5
        ·
          have he : b=4 := by omega
          subst b
          change blockCheck caseLookup (64*4) Case2326.rowBlock00004=true
          exact block_00004
        ·
          have he : b=5 := by omega
          subst b
          change blockCheck caseLookup (64*5) Case2326.rowBlock00005=true
          exact block_00005
      ·
        by_cases h7 : b<7
        ·
          have he : b=6 := by omega
          subst b
          change blockCheck caseLookup (64*6) Case2326.rowBlock00006=true
          exact block_00006
        ·
          have he : b=7 := by omega
          subst b
          change blockCheck caseLookup (64*7) Case2326.rowBlock00007=true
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
          change blockCheck caseLookup (64*8) Case2326.rowBlock00008=true
          exact block_00008
        ·
          have he : b=9 := by omega
          subst b
          change blockCheck caseLookup (64*9) Case2326.rowBlock00009=true
          exact block_00009
      ·
        by_cases h11 : b<11
        ·
          have he : b=10 := by omega
          subst b
          change blockCheck caseLookup (64*10) Case2326.rowBlock00010=true
          exact block_00010
        ·
          have he : b=11 := by omega
          subst b
          change blockCheck caseLookup (64*11) Case2326.rowBlock00011=true
          exact block_00011
    ·
      by_cases h14 : b<14
      ·
        by_cases h13 : b<13
        ·
          have he : b=12 := by omega
          subst b
          change blockCheck caseLookup (64*12) Case2326.rowBlock00012=true
          exact block_00012
        ·
          have he : b=13 := by omega
          subst b
          change blockCheck caseLookup (64*13) Case2326.rowBlock00013=true
          exact block_00013
      ·
        by_cases h15 : b<15
        ·
          have he : b=14 := by omega
          subst b
          change blockCheck caseLookup (64*14) Case2326.rowBlock00014=true
          exact block_00014
        ·
          by_cases h16 : b<16
          ·
            have he : b=15 := by omega
            subst b
            change blockCheck caseLookup (64*15) Case2326.rowBlock00015=true
            exact block_00015
          ·
            have he : b=16 := by omega
            subst b
            change blockCheck caseLookup (64*16) Case2326.rowBlock00016=true
            exact block_00016
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2326.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2326.nodeCount Case2326.getRow Case2326.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2326.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2326.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2326.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2326
namespace TanukiP62.OutputGraphBranchCover.SplitCase2327
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2327.nodeCount Case2327.getRow Case2327.getWeight
theorem root_bound : Case2327.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2327.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2327.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2327.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2327.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2327.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2327.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2327.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2327.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2327.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case2327.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2327.rowBlock b)=true := by
  change b<5 at hb
  by_cases h2 : b<2
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case2327.rowBlock00000=true
      exact block_00000
    ·
      have he : b=1 := by omega
      subst b
      change blockCheck caseLookup (64*1) Case2327.rowBlock00001=true
      exact block_00001
  ·
    by_cases h3 : b<3
    ·
      have he : b=2 := by omega
      subst b
      change blockCheck caseLookup (64*2) Case2327.rowBlock00002=true
      exact block_00002
    ·
      by_cases h4 : b<4
      ·
        have he : b=3 := by omega
        subst b
        change blockCheck caseLookup (64*3) Case2327.rowBlock00003=true
        exact block_00003
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case2327.rowBlock00004=true
        exact block_00004
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2327.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2327.nodeCount Case2327.getRow Case2327.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2327.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2327.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2327.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2327
end
