import P_6_2.output_graph_branch_cover_verification.CaseExclusion
import P_6_2.output_graph_branch_cover_verification.Case1584
import P_6_2.output_graph_branch_cover_verification.Case1584WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1585
import P_6_2.output_graph_branch_cover_verification.Case1585WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1586
import P_6_2.output_graph_branch_cover_verification.Case1586WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1587
import P_6_2.output_graph_branch_cover_verification.Case1587WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1588
import P_6_2.output_graph_branch_cover_verification.Case1588WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1589
import P_6_2.output_graph_branch_cover_verification.Case1589WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1590
import P_6_2.output_graph_branch_cover_verification.Case1590WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1591
import P_6_2.output_graph_branch_cover_verification.Case1591WeightBinding
open TanukiP62.BooleanField TanukiP62.DistinctOutputProfile TanukiP62.OutputGraphSymmetry
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace TanukiP62.OutputGraphBranchCover.SplitCase1584
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1584.nodeCount Case1584.getRow Case1584.getWeight
theorem root_bound : Case1584.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1584.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1584.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1584.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1584.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1584.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1584.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1584.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1584.rowBlock b)=true := by
  change b<2 at hb
  by_cases h1 : b<1
  ·
    have he : b=0 := by omega
    subst b
    change blockCheck caseLookup (64*0) Case1584.rowBlock00000=true
    exact block_00000
  ·
    have he : b=1 := by omega
    subst b
    change blockCheck caseLookup (64*1) Case1584.rowBlock00001=true
    exact block_00001
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1584.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1584.nodeCount Case1584.getRow Case1584.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1584.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1584.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1584.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1584
namespace TanukiP62.OutputGraphBranchCover.SplitCase1585
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1585.nodeCount Case1585.getRow Case1585.getWeight
theorem root_bound : Case1585.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1585.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1585.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1585.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1585.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1585.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1585.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1585.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1585.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1585.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1585.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1585.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1585.rowBlock b)=true := by
  change b<6 at hb
  by_cases h3 : b<3
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case1585.rowBlock00000=true
      exact block_00000
    ·
      by_cases h2 : b<2
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck caseLookup (64*1) Case1585.rowBlock00001=true
        exact block_00001
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck caseLookup (64*2) Case1585.rowBlock00002=true
        exact block_00002
  ·
    by_cases h4 : b<4
    ·
      have he : b=3 := by omega
      subst b
      change blockCheck caseLookup (64*3) Case1585.rowBlock00003=true
      exact block_00003
    ·
      by_cases h5 : b<5
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case1585.rowBlock00004=true
        exact block_00004
      ·
        have he : b=5 := by omega
        subst b
        change blockCheck caseLookup (64*5) Case1585.rowBlock00005=true
        exact block_00005
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1585.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1585.nodeCount Case1585.getRow Case1585.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1585.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1585.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1585.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1585
namespace TanukiP62.OutputGraphBranchCover.SplitCase1586
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1586.nodeCount Case1586.getRow Case1586.getWeight
theorem root_bound : Case1586.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1586.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1586.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1586.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1586.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1586.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1586.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1586.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1586.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1586.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1586.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1586.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1586.rowBlock b)=true := by
  change b<6 at hb
  by_cases h3 : b<3
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case1586.rowBlock00000=true
      exact block_00000
    ·
      by_cases h2 : b<2
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck caseLookup (64*1) Case1586.rowBlock00001=true
        exact block_00001
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck caseLookup (64*2) Case1586.rowBlock00002=true
        exact block_00002
  ·
    by_cases h4 : b<4
    ·
      have he : b=3 := by omega
      subst b
      change blockCheck caseLookup (64*3) Case1586.rowBlock00003=true
      exact block_00003
    ·
      by_cases h5 : b<5
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case1586.rowBlock00004=true
        exact block_00004
      ·
        have he : b=5 := by omega
        subst b
        change blockCheck caseLookup (64*5) Case1586.rowBlock00005=true
        exact block_00005
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1586.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1586.nodeCount Case1586.getRow Case1586.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1586.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1586.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1586.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1586
namespace TanukiP62.OutputGraphBranchCover.SplitCase1587
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1587.nodeCount Case1587.getRow Case1587.getWeight
theorem root_bound : Case1587.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1587.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1587.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1587.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1587.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1587.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1587.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1587.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1587.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1587.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1587.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1587.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1587.rowBlock b)=true := by
  change b<6 at hb
  by_cases h3 : b<3
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case1587.rowBlock00000=true
      exact block_00000
    ·
      by_cases h2 : b<2
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck caseLookup (64*1) Case1587.rowBlock00001=true
        exact block_00001
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck caseLookup (64*2) Case1587.rowBlock00002=true
        exact block_00002
  ·
    by_cases h4 : b<4
    ·
      have he : b=3 := by omega
      subst b
      change blockCheck caseLookup (64*3) Case1587.rowBlock00003=true
      exact block_00003
    ·
      by_cases h5 : b<5
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case1587.rowBlock00004=true
        exact block_00004
      ·
        have he : b=5 := by omega
        subst b
        change blockCheck caseLookup (64*5) Case1587.rowBlock00005=true
        exact block_00005
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1587.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1587.nodeCount Case1587.getRow Case1587.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1587.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1587.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1587.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1587
namespace TanukiP62.OutputGraphBranchCover.SplitCase1588
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1588.nodeCount Case1588.getRow Case1588.getWeight
theorem root_bound : Case1588.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1588.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1588.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1588.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1588.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1588.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1588.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1588.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1588.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1588.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1588.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1588.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1588.rowBlock b)=true := by
  change b<6 at hb
  by_cases h3 : b<3
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case1588.rowBlock00000=true
      exact block_00000
    ·
      by_cases h2 : b<2
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck caseLookup (64*1) Case1588.rowBlock00001=true
        exact block_00001
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck caseLookup (64*2) Case1588.rowBlock00002=true
        exact block_00002
  ·
    by_cases h4 : b<4
    ·
      have he : b=3 := by omega
      subst b
      change blockCheck caseLookup (64*3) Case1588.rowBlock00003=true
      exact block_00003
    ·
      by_cases h5 : b<5
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case1588.rowBlock00004=true
        exact block_00004
      ·
        have he : b=5 := by omega
        subst b
        change blockCheck caseLookup (64*5) Case1588.rowBlock00005=true
        exact block_00005
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1588.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1588.nodeCount Case1588.getRow Case1588.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1588.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1588.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1588.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1588
namespace TanukiP62.OutputGraphBranchCover.SplitCase1589
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1589.nodeCount Case1589.getRow Case1589.getWeight
theorem root_bound : Case1589.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1589.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1589.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1589.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1589.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1589.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1589.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1589.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1589.rowBlock b)=true := by
  change b<2 at hb
  by_cases h1 : b<1
  ·
    have he : b=0 := by omega
    subst b
    change blockCheck caseLookup (64*0) Case1589.rowBlock00000=true
    exact block_00000
  ·
    have he : b=1 := by omega
    subst b
    change blockCheck caseLookup (64*1) Case1589.rowBlock00001=true
    exact block_00001
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1589.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1589.nodeCount Case1589.getRow Case1589.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1589.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1589.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1589.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1589
namespace TanukiP62.OutputGraphBranchCover.SplitCase1590
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1590.nodeCount Case1590.getRow Case1590.getWeight
theorem root_bound : Case1590.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1590.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1590.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1590.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1590.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1590.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1590.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1590.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1590.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1590.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1590.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1590.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1590.rowBlock b)=true := by
  change b<6 at hb
  by_cases h3 : b<3
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case1590.rowBlock00000=true
      exact block_00000
    ·
      by_cases h2 : b<2
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck caseLookup (64*1) Case1590.rowBlock00001=true
        exact block_00001
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck caseLookup (64*2) Case1590.rowBlock00002=true
        exact block_00002
  ·
    by_cases h4 : b<4
    ·
      have he : b=3 := by omega
      subst b
      change blockCheck caseLookup (64*3) Case1590.rowBlock00003=true
      exact block_00003
    ·
      by_cases h5 : b<5
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case1590.rowBlock00004=true
        exact block_00004
      ·
        have he : b=5 := by omega
        subst b
        change blockCheck caseLookup (64*5) Case1590.rowBlock00005=true
        exact block_00005
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1590.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1590.nodeCount Case1590.getRow Case1590.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1590.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1590.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1590.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1590
namespace TanukiP62.OutputGraphBranchCover.SplitCase1591
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1591.nodeCount Case1591.getRow Case1591.getWeight
theorem root_bound : Case1591.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1591.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1591.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1591.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1591.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1591.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1591.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1591.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1591.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1591.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1591.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1591.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case1591.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case1591.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case1591.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1591.rowBlock b)=true := by
  change b<9 at hb
  by_cases h4 : b<4
  ·
    by_cases h2 : b<2
    ·
      by_cases h1 : b<1
      ·
        have he : b=0 := by omega
        subst b
        change blockCheck caseLookup (64*0) Case1591.rowBlock00000=true
        exact block_00000
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck caseLookup (64*1) Case1591.rowBlock00001=true
        exact block_00001
    ·
      by_cases h3 : b<3
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck caseLookup (64*2) Case1591.rowBlock00002=true
        exact block_00002
      ·
        have he : b=3 := by omega
        subst b
        change blockCheck caseLookup (64*3) Case1591.rowBlock00003=true
        exact block_00003
  ·
    by_cases h6 : b<6
    ·
      by_cases h5 : b<5
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case1591.rowBlock00004=true
        exact block_00004
      ·
        have he : b=5 := by omega
        subst b
        change blockCheck caseLookup (64*5) Case1591.rowBlock00005=true
        exact block_00005
    ·
      by_cases h7 : b<7
      ·
        have he : b=6 := by omega
        subst b
        change blockCheck caseLookup (64*6) Case1591.rowBlock00006=true
        exact block_00006
      ·
        by_cases h8 : b<8
        ·
          have he : b=7 := by omega
          subst b
          change blockCheck caseLookup (64*7) Case1591.rowBlock00007=true
          exact block_00007
        ·
          have he : b=8 := by omega
          subst b
          change blockCheck caseLookup (64*8) Case1591.rowBlock00008=true
          exact block_00008
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1591.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1591.nodeCount Case1591.getRow Case1591.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1591.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1591.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1591.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1591
end
