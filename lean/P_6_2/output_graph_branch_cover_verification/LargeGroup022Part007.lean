import P_6_2.output_graph_branch_cover_verification.CaseExclusion
import P_6_2.output_graph_branch_cover_verification.Case1464
import P_6_2.output_graph_branch_cover_verification.Case1464WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1465
import P_6_2.output_graph_branch_cover_verification.Case1465WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1466
import P_6_2.output_graph_branch_cover_verification.Case1466WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1467
import P_6_2.output_graph_branch_cover_verification.Case1467WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1468
import P_6_2.output_graph_branch_cover_verification.Case1468WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1469
import P_6_2.output_graph_branch_cover_verification.Case1469WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1470
import P_6_2.output_graph_branch_cover_verification.Case1470WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1471
import P_6_2.output_graph_branch_cover_verification.Case1471WeightBinding
open TanukiP62.BooleanField TanukiP62.DistinctOutputProfile TanukiP62.OutputGraphSymmetry
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace TanukiP62.OutputGraphBranchCover.SplitCase1464
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1464.nodeCount Case1464.getRow Case1464.getWeight
theorem root_bound : Case1464.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1464.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1464.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1464.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1464.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1464.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1464.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1464.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1464.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1464.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1464.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1464.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1464.rowBlock b)=true := by
  change b<6 at hb
  by_cases h3 : b<3
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case1464.rowBlock00000=true
      exact block_00000
    ·
      by_cases h2 : b<2
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck caseLookup (64*1) Case1464.rowBlock00001=true
        exact block_00001
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck caseLookup (64*2) Case1464.rowBlock00002=true
        exact block_00002
  ·
    by_cases h4 : b<4
    ·
      have he : b=3 := by omega
      subst b
      change blockCheck caseLookup (64*3) Case1464.rowBlock00003=true
      exact block_00003
    ·
      by_cases h5 : b<5
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case1464.rowBlock00004=true
        exact block_00004
      ·
        have he : b=5 := by omega
        subst b
        change blockCheck caseLookup (64*5) Case1464.rowBlock00005=true
        exact block_00005
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1464.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1464.nodeCount Case1464.getRow Case1464.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1464.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1464.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1464.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1464
namespace TanukiP62.OutputGraphBranchCover.SplitCase1465
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1465.nodeCount Case1465.getRow Case1465.getWeight
theorem root_bound : Case1465.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1465.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1465.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1465.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1465.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1465.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1465.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1465.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1465.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1465.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1465.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1465.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1465.rowBlock b)=true := by
  change b<6 at hb
  by_cases h3 : b<3
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case1465.rowBlock00000=true
      exact block_00000
    ·
      by_cases h2 : b<2
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck caseLookup (64*1) Case1465.rowBlock00001=true
        exact block_00001
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck caseLookup (64*2) Case1465.rowBlock00002=true
        exact block_00002
  ·
    by_cases h4 : b<4
    ·
      have he : b=3 := by omega
      subst b
      change blockCheck caseLookup (64*3) Case1465.rowBlock00003=true
      exact block_00003
    ·
      by_cases h5 : b<5
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case1465.rowBlock00004=true
        exact block_00004
      ·
        have he : b=5 := by omega
        subst b
        change blockCheck caseLookup (64*5) Case1465.rowBlock00005=true
        exact block_00005
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1465.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1465.nodeCount Case1465.getRow Case1465.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1465.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1465.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1465.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1465
namespace TanukiP62.OutputGraphBranchCover.SplitCase1466
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1466.nodeCount Case1466.getRow Case1466.getWeight
theorem root_bound : Case1466.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1466.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1466.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1466.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1466.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1466.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1466.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1466.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1466.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1466.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1466.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1466.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1466.rowBlock b)=true := by
  change b<6 at hb
  by_cases h3 : b<3
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case1466.rowBlock00000=true
      exact block_00000
    ·
      by_cases h2 : b<2
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck caseLookup (64*1) Case1466.rowBlock00001=true
        exact block_00001
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck caseLookup (64*2) Case1466.rowBlock00002=true
        exact block_00002
  ·
    by_cases h4 : b<4
    ·
      have he : b=3 := by omega
      subst b
      change blockCheck caseLookup (64*3) Case1466.rowBlock00003=true
      exact block_00003
    ·
      by_cases h5 : b<5
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case1466.rowBlock00004=true
        exact block_00004
      ·
        have he : b=5 := by omega
        subst b
        change blockCheck caseLookup (64*5) Case1466.rowBlock00005=true
        exact block_00005
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1466.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1466.nodeCount Case1466.getRow Case1466.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1466.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1466.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1466.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1466
namespace TanukiP62.OutputGraphBranchCover.SplitCase1467
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1467.nodeCount Case1467.getRow Case1467.getWeight
theorem root_bound : Case1467.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1467.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1467.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1467.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1467.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1467.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1467.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1467.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1467.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1467.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1467.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1467.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1467.rowBlock b)=true := by
  change b<6 at hb
  by_cases h3 : b<3
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case1467.rowBlock00000=true
      exact block_00000
    ·
      by_cases h2 : b<2
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck caseLookup (64*1) Case1467.rowBlock00001=true
        exact block_00001
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck caseLookup (64*2) Case1467.rowBlock00002=true
        exact block_00002
  ·
    by_cases h4 : b<4
    ·
      have he : b=3 := by omega
      subst b
      change blockCheck caseLookup (64*3) Case1467.rowBlock00003=true
      exact block_00003
    ·
      by_cases h5 : b<5
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case1467.rowBlock00004=true
        exact block_00004
      ·
        have he : b=5 := by omega
        subst b
        change blockCheck caseLookup (64*5) Case1467.rowBlock00005=true
        exact block_00005
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1467.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1467.nodeCount Case1467.getRow Case1467.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1467.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1467.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1467.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1467
namespace TanukiP62.OutputGraphBranchCover.SplitCase1468
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1468.nodeCount Case1468.getRow Case1468.getWeight
theorem root_bound : Case1468.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1468.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1468.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1468.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1468.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1468.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1468.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1468.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1468.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1468.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1468.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1468.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1468.rowBlock b)=true := by
  change b<6 at hb
  by_cases h3 : b<3
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case1468.rowBlock00000=true
      exact block_00000
    ·
      by_cases h2 : b<2
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck caseLookup (64*1) Case1468.rowBlock00001=true
        exact block_00001
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck caseLookup (64*2) Case1468.rowBlock00002=true
        exact block_00002
  ·
    by_cases h4 : b<4
    ·
      have he : b=3 := by omega
      subst b
      change blockCheck caseLookup (64*3) Case1468.rowBlock00003=true
      exact block_00003
    ·
      by_cases h5 : b<5
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case1468.rowBlock00004=true
        exact block_00004
      ·
        have he : b=5 := by omega
        subst b
        change blockCheck caseLookup (64*5) Case1468.rowBlock00005=true
        exact block_00005
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1468.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1468.nodeCount Case1468.getRow Case1468.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1468.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1468.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1468.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1468
namespace TanukiP62.OutputGraphBranchCover.SplitCase1469
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1469.nodeCount Case1469.getRow Case1469.getWeight
theorem root_bound : Case1469.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1469.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1469.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1469.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1469.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1469.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1469.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1469.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1469.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1469.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1469.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1469.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case1469.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case1469.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case1469.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1469.rowBlock b)=true := by
  change b<9 at hb
  by_cases h4 : b<4
  ·
    by_cases h2 : b<2
    ·
      by_cases h1 : b<1
      ·
        have he : b=0 := by omega
        subst b
        change blockCheck caseLookup (64*0) Case1469.rowBlock00000=true
        exact block_00000
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck caseLookup (64*1) Case1469.rowBlock00001=true
        exact block_00001
    ·
      by_cases h3 : b<3
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck caseLookup (64*2) Case1469.rowBlock00002=true
        exact block_00002
      ·
        have he : b=3 := by omega
        subst b
        change blockCheck caseLookup (64*3) Case1469.rowBlock00003=true
        exact block_00003
  ·
    by_cases h6 : b<6
    ·
      by_cases h5 : b<5
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case1469.rowBlock00004=true
        exact block_00004
      ·
        have he : b=5 := by omega
        subst b
        change blockCheck caseLookup (64*5) Case1469.rowBlock00005=true
        exact block_00005
    ·
      by_cases h7 : b<7
      ·
        have he : b=6 := by omega
        subst b
        change blockCheck caseLookup (64*6) Case1469.rowBlock00006=true
        exact block_00006
      ·
        by_cases h8 : b<8
        ·
          have he : b=7 := by omega
          subst b
          change blockCheck caseLookup (64*7) Case1469.rowBlock00007=true
          exact block_00007
        ·
          have he : b=8 := by omega
          subst b
          change blockCheck caseLookup (64*8) Case1469.rowBlock00008=true
          exact block_00008
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1469.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1469.nodeCount Case1469.getRow Case1469.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1469.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1469.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1469.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1469
namespace TanukiP62.OutputGraphBranchCover.SplitCase1470
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1470.nodeCount Case1470.getRow Case1470.getWeight
theorem root_bound : Case1470.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1470.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1470.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1470.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1470.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1470.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1470.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1470.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1470.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1470.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1470.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1470.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1470.rowBlock b)=true := by
  change b<6 at hb
  by_cases h3 : b<3
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case1470.rowBlock00000=true
      exact block_00000
    ·
      by_cases h2 : b<2
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck caseLookup (64*1) Case1470.rowBlock00001=true
        exact block_00001
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck caseLookup (64*2) Case1470.rowBlock00002=true
        exact block_00002
  ·
    by_cases h4 : b<4
    ·
      have he : b=3 := by omega
      subst b
      change blockCheck caseLookup (64*3) Case1470.rowBlock00003=true
      exact block_00003
    ·
      by_cases h5 : b<5
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case1470.rowBlock00004=true
        exact block_00004
      ·
        have he : b=5 := by omega
        subst b
        change blockCheck caseLookup (64*5) Case1470.rowBlock00005=true
        exact block_00005
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1470.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1470.nodeCount Case1470.getRow Case1470.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1470.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1470.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1470.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1470
namespace TanukiP62.OutputGraphBranchCover.SplitCase1471
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1471.nodeCount Case1471.getRow Case1471.getWeight
theorem root_bound : Case1471.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1471.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1471.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1471.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1471.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1471.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1471.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1471.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1471.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1471.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1471.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1471.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1471.rowBlock b)=true := by
  change b<6 at hb
  by_cases h3 : b<3
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case1471.rowBlock00000=true
      exact block_00000
    ·
      by_cases h2 : b<2
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck caseLookup (64*1) Case1471.rowBlock00001=true
        exact block_00001
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck caseLookup (64*2) Case1471.rowBlock00002=true
        exact block_00002
  ·
    by_cases h4 : b<4
    ·
      have he : b=3 := by omega
      subst b
      change blockCheck caseLookup (64*3) Case1471.rowBlock00003=true
      exact block_00003
    ·
      by_cases h5 : b<5
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case1471.rowBlock00004=true
        exact block_00004
      ·
        have he : b=5 := by omega
        subst b
        change blockCheck caseLookup (64*5) Case1471.rowBlock00005=true
        exact block_00005
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1471.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1471.nodeCount Case1471.getRow Case1471.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1471.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1471.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1471.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1471
end
