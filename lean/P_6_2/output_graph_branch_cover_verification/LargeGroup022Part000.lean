import P_6_2.output_graph_branch_cover_verification.CaseExclusion
import P_6_2.output_graph_branch_cover_verification.Case1408
import P_6_2.output_graph_branch_cover_verification.Case1408WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1409
import P_6_2.output_graph_branch_cover_verification.Case1409WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1410
import P_6_2.output_graph_branch_cover_verification.Case1410WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1411
import P_6_2.output_graph_branch_cover_verification.Case1411WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1412
import P_6_2.output_graph_branch_cover_verification.Case1412WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1413
import P_6_2.output_graph_branch_cover_verification.Case1413WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1414
import P_6_2.output_graph_branch_cover_verification.Case1414WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1415
import P_6_2.output_graph_branch_cover_verification.Case1415WeightBinding
open TanukiP62.BooleanField TanukiP62.DistinctOutputProfile TanukiP62.OutputGraphSymmetry
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace TanukiP62.OutputGraphBranchCover.SplitCase1408
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1408.nodeCount Case1408.getRow Case1408.getWeight
theorem root_bound : Case1408.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1408.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1408.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1408.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1408.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1408.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1408.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1408.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1408.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1408.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1408.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1408.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1408.rowBlock b)=true := by
  change b<6 at hb
  by_cases h3 : b<3
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case1408.rowBlock00000=true
      exact block_00000
    ·
      by_cases h2 : b<2
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck caseLookup (64*1) Case1408.rowBlock00001=true
        exact block_00001
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck caseLookup (64*2) Case1408.rowBlock00002=true
        exact block_00002
  ·
    by_cases h4 : b<4
    ·
      have he : b=3 := by omega
      subst b
      change blockCheck caseLookup (64*3) Case1408.rowBlock00003=true
      exact block_00003
    ·
      by_cases h5 : b<5
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case1408.rowBlock00004=true
        exact block_00004
      ·
        have he : b=5 := by omega
        subst b
        change blockCheck caseLookup (64*5) Case1408.rowBlock00005=true
        exact block_00005
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1408.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1408.nodeCount Case1408.getRow Case1408.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1408.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1408.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1408.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1408
namespace TanukiP62.OutputGraphBranchCover.SplitCase1409
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1409.nodeCount Case1409.getRow Case1409.getWeight
theorem root_bound : Case1409.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1409.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1409.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1409.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1409.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1409.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1409.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1409.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1409.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1409.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1409.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1409.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1409.rowBlock b)=true := by
  change b<6 at hb
  by_cases h3 : b<3
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case1409.rowBlock00000=true
      exact block_00000
    ·
      by_cases h2 : b<2
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck caseLookup (64*1) Case1409.rowBlock00001=true
        exact block_00001
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck caseLookup (64*2) Case1409.rowBlock00002=true
        exact block_00002
  ·
    by_cases h4 : b<4
    ·
      have he : b=3 := by omega
      subst b
      change blockCheck caseLookup (64*3) Case1409.rowBlock00003=true
      exact block_00003
    ·
      by_cases h5 : b<5
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case1409.rowBlock00004=true
        exact block_00004
      ·
        have he : b=5 := by omega
        subst b
        change blockCheck caseLookup (64*5) Case1409.rowBlock00005=true
        exact block_00005
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1409.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1409.nodeCount Case1409.getRow Case1409.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1409.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1409.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1409.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1409
namespace TanukiP62.OutputGraphBranchCover.SplitCase1410
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1410.nodeCount Case1410.getRow Case1410.getWeight
theorem root_bound : Case1410.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1410.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1410.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1410.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1410.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1410.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1410.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1410.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1410.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1410.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1410.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1410.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1410.rowBlock b)=true := by
  change b<6 at hb
  by_cases h3 : b<3
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case1410.rowBlock00000=true
      exact block_00000
    ·
      by_cases h2 : b<2
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck caseLookup (64*1) Case1410.rowBlock00001=true
        exact block_00001
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck caseLookup (64*2) Case1410.rowBlock00002=true
        exact block_00002
  ·
    by_cases h4 : b<4
    ·
      have he : b=3 := by omega
      subst b
      change blockCheck caseLookup (64*3) Case1410.rowBlock00003=true
      exact block_00003
    ·
      by_cases h5 : b<5
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case1410.rowBlock00004=true
        exact block_00004
      ·
        have he : b=5 := by omega
        subst b
        change blockCheck caseLookup (64*5) Case1410.rowBlock00005=true
        exact block_00005
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1410.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1410.nodeCount Case1410.getRow Case1410.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1410.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1410.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1410.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1410
namespace TanukiP62.OutputGraphBranchCover.SplitCase1411
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1411.nodeCount Case1411.getRow Case1411.getWeight
theorem root_bound : Case1411.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1411.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1411.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1411.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1411.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1411.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1411.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1411.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1411.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1411.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1411.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1411.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1411.rowBlock b)=true := by
  change b<6 at hb
  by_cases h3 : b<3
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case1411.rowBlock00000=true
      exact block_00000
    ·
      by_cases h2 : b<2
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck caseLookup (64*1) Case1411.rowBlock00001=true
        exact block_00001
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck caseLookup (64*2) Case1411.rowBlock00002=true
        exact block_00002
  ·
    by_cases h4 : b<4
    ·
      have he : b=3 := by omega
      subst b
      change blockCheck caseLookup (64*3) Case1411.rowBlock00003=true
      exact block_00003
    ·
      by_cases h5 : b<5
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case1411.rowBlock00004=true
        exact block_00004
      ·
        have he : b=5 := by omega
        subst b
        change blockCheck caseLookup (64*5) Case1411.rowBlock00005=true
        exact block_00005
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1411.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1411.nodeCount Case1411.getRow Case1411.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1411.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1411.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1411.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1411
namespace TanukiP62.OutputGraphBranchCover.SplitCase1412
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1412.nodeCount Case1412.getRow Case1412.getWeight
theorem root_bound : Case1412.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1412.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1412.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1412.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1412.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1412.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1412.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1412.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1412.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1412.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1412.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1412.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1412.rowBlock b)=true := by
  change b<6 at hb
  by_cases h3 : b<3
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case1412.rowBlock00000=true
      exact block_00000
    ·
      by_cases h2 : b<2
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck caseLookup (64*1) Case1412.rowBlock00001=true
        exact block_00001
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck caseLookup (64*2) Case1412.rowBlock00002=true
        exact block_00002
  ·
    by_cases h4 : b<4
    ·
      have he : b=3 := by omega
      subst b
      change blockCheck caseLookup (64*3) Case1412.rowBlock00003=true
      exact block_00003
    ·
      by_cases h5 : b<5
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case1412.rowBlock00004=true
        exact block_00004
      ·
        have he : b=5 := by omega
        subst b
        change blockCheck caseLookup (64*5) Case1412.rowBlock00005=true
        exact block_00005
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1412.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1412.nodeCount Case1412.getRow Case1412.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1412.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1412.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1412.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1412
namespace TanukiP62.OutputGraphBranchCover.SplitCase1413
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1413.nodeCount Case1413.getRow Case1413.getWeight
theorem root_bound : Case1413.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1413.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1413.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1413.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1413.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1413.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1413.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1413.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1413.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1413.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1413.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1413.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case1413.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case1413.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case1413.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case1413.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case1413.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case1413.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case1413.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case1413.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case1413.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case1413.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case1413.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case1413.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case1413.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case1413.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case1413.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case1413.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case1413.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1413.rowBlock b)=true := by
  change b<23 at hb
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
          change blockCheck caseLookup (64*0) Case1413.rowBlock00000=true
          exact block_00000
        ·
          have he : b=1 := by omega
          subst b
          change blockCheck caseLookup (64*1) Case1413.rowBlock00001=true
          exact block_00001
      ·
        by_cases h3 : b<3
        ·
          have he : b=2 := by omega
          subst b
          change blockCheck caseLookup (64*2) Case1413.rowBlock00002=true
          exact block_00002
        ·
          by_cases h4 : b<4
          ·
            have he : b=3 := by omega
            subst b
            change blockCheck caseLookup (64*3) Case1413.rowBlock00003=true
            exact block_00003
          ·
            have he : b=4 := by omega
            subst b
            change blockCheck caseLookup (64*4) Case1413.rowBlock00004=true
            exact block_00004
    ·
      by_cases h8 : b<8
      ·
        by_cases h6 : b<6
        ·
          have he : b=5 := by omega
          subst b
          change blockCheck caseLookup (64*5) Case1413.rowBlock00005=true
          exact block_00005
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change blockCheck caseLookup (64*6) Case1413.rowBlock00006=true
            exact block_00006
          ·
            have he : b=7 := by omega
            subst b
            change blockCheck caseLookup (64*7) Case1413.rowBlock00007=true
            exact block_00007
      ·
        by_cases h9 : b<9
        ·
          have he : b=8 := by omega
          subst b
          change blockCheck caseLookup (64*8) Case1413.rowBlock00008=true
          exact block_00008
        ·
          by_cases h10 : b<10
          ·
            have he : b=9 := by omega
            subst b
            change blockCheck caseLookup (64*9) Case1413.rowBlock00009=true
            exact block_00009
          ·
            have he : b=10 := by omega
            subst b
            change blockCheck caseLookup (64*10) Case1413.rowBlock00010=true
            exact block_00010
  ·
    by_cases h17 : b<17
    ·
      by_cases h14 : b<14
      ·
        by_cases h12 : b<12
        ·
          have he : b=11 := by omega
          subst b
          change blockCheck caseLookup (64*11) Case1413.rowBlock00011=true
          exact block_00011
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change blockCheck caseLookup (64*12) Case1413.rowBlock00012=true
            exact block_00012
          ·
            have he : b=13 := by omega
            subst b
            change blockCheck caseLookup (64*13) Case1413.rowBlock00013=true
            exact block_00013
      ·
        by_cases h15 : b<15
        ·
          have he : b=14 := by omega
          subst b
          change blockCheck caseLookup (64*14) Case1413.rowBlock00014=true
          exact block_00014
        ·
          by_cases h16 : b<16
          ·
            have he : b=15 := by omega
            subst b
            change blockCheck caseLookup (64*15) Case1413.rowBlock00015=true
            exact block_00015
          ·
            have he : b=16 := by omega
            subst b
            change blockCheck caseLookup (64*16) Case1413.rowBlock00016=true
            exact block_00016
    ·
      by_cases h20 : b<20
      ·
        by_cases h18 : b<18
        ·
          have he : b=17 := by omega
          subst b
          change blockCheck caseLookup (64*17) Case1413.rowBlock00017=true
          exact block_00017
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change blockCheck caseLookup (64*18) Case1413.rowBlock00018=true
            exact block_00018
          ·
            have he : b=19 := by omega
            subst b
            change blockCheck caseLookup (64*19) Case1413.rowBlock00019=true
            exact block_00019
      ·
        by_cases h21 : b<21
        ·
          have he : b=20 := by omega
          subst b
          change blockCheck caseLookup (64*20) Case1413.rowBlock00020=true
          exact block_00020
        ·
          by_cases h22 : b<22
          ·
            have he : b=21 := by omega
            subst b
            change blockCheck caseLookup (64*21) Case1413.rowBlock00021=true
            exact block_00021
          ·
            have he : b=22 := by omega
            subst b
            change blockCheck caseLookup (64*22) Case1413.rowBlock00022=true
            exact block_00022
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1413.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1413.nodeCount Case1413.getRow Case1413.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1413.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1413.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1413.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1413
namespace TanukiP62.OutputGraphBranchCover.SplitCase1414
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1414.nodeCount Case1414.getRow Case1414.getWeight
theorem root_bound : Case1414.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1414.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1414.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1414.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1414.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1414.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1414.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1414.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1414.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1414.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1414.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1414.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case1414.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case1414.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case1414.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case1414.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case1414.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case1414.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case1414.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case1414.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case1414.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case1414.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case1414.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case1414.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case1414.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case1414.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case1414.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case1414.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case1414.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1414.rowBlock b)=true := by
  change b<23 at hb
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
          change blockCheck caseLookup (64*0) Case1414.rowBlock00000=true
          exact block_00000
        ·
          have he : b=1 := by omega
          subst b
          change blockCheck caseLookup (64*1) Case1414.rowBlock00001=true
          exact block_00001
      ·
        by_cases h3 : b<3
        ·
          have he : b=2 := by omega
          subst b
          change blockCheck caseLookup (64*2) Case1414.rowBlock00002=true
          exact block_00002
        ·
          by_cases h4 : b<4
          ·
            have he : b=3 := by omega
            subst b
            change blockCheck caseLookup (64*3) Case1414.rowBlock00003=true
            exact block_00003
          ·
            have he : b=4 := by omega
            subst b
            change blockCheck caseLookup (64*4) Case1414.rowBlock00004=true
            exact block_00004
    ·
      by_cases h8 : b<8
      ·
        by_cases h6 : b<6
        ·
          have he : b=5 := by omega
          subst b
          change blockCheck caseLookup (64*5) Case1414.rowBlock00005=true
          exact block_00005
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change blockCheck caseLookup (64*6) Case1414.rowBlock00006=true
            exact block_00006
          ·
            have he : b=7 := by omega
            subst b
            change blockCheck caseLookup (64*7) Case1414.rowBlock00007=true
            exact block_00007
      ·
        by_cases h9 : b<9
        ·
          have he : b=8 := by omega
          subst b
          change blockCheck caseLookup (64*8) Case1414.rowBlock00008=true
          exact block_00008
        ·
          by_cases h10 : b<10
          ·
            have he : b=9 := by omega
            subst b
            change blockCheck caseLookup (64*9) Case1414.rowBlock00009=true
            exact block_00009
          ·
            have he : b=10 := by omega
            subst b
            change blockCheck caseLookup (64*10) Case1414.rowBlock00010=true
            exact block_00010
  ·
    by_cases h17 : b<17
    ·
      by_cases h14 : b<14
      ·
        by_cases h12 : b<12
        ·
          have he : b=11 := by omega
          subst b
          change blockCheck caseLookup (64*11) Case1414.rowBlock00011=true
          exact block_00011
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change blockCheck caseLookup (64*12) Case1414.rowBlock00012=true
            exact block_00012
          ·
            have he : b=13 := by omega
            subst b
            change blockCheck caseLookup (64*13) Case1414.rowBlock00013=true
            exact block_00013
      ·
        by_cases h15 : b<15
        ·
          have he : b=14 := by omega
          subst b
          change blockCheck caseLookup (64*14) Case1414.rowBlock00014=true
          exact block_00014
        ·
          by_cases h16 : b<16
          ·
            have he : b=15 := by omega
            subst b
            change blockCheck caseLookup (64*15) Case1414.rowBlock00015=true
            exact block_00015
          ·
            have he : b=16 := by omega
            subst b
            change blockCheck caseLookup (64*16) Case1414.rowBlock00016=true
            exact block_00016
    ·
      by_cases h20 : b<20
      ·
        by_cases h18 : b<18
        ·
          have he : b=17 := by omega
          subst b
          change blockCheck caseLookup (64*17) Case1414.rowBlock00017=true
          exact block_00017
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change blockCheck caseLookup (64*18) Case1414.rowBlock00018=true
            exact block_00018
          ·
            have he : b=19 := by omega
            subst b
            change blockCheck caseLookup (64*19) Case1414.rowBlock00019=true
            exact block_00019
      ·
        by_cases h21 : b<21
        ·
          have he : b=20 := by omega
          subst b
          change blockCheck caseLookup (64*20) Case1414.rowBlock00020=true
          exact block_00020
        ·
          by_cases h22 : b<22
          ·
            have he : b=21 := by omega
            subst b
            change blockCheck caseLookup (64*21) Case1414.rowBlock00021=true
            exact block_00021
          ·
            have he : b=22 := by omega
            subst b
            change blockCheck caseLookup (64*22) Case1414.rowBlock00022=true
            exact block_00022
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1414.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1414.nodeCount Case1414.getRow Case1414.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1414.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1414.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1414.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1414
namespace TanukiP62.OutputGraphBranchCover.SplitCase1415
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1415.nodeCount Case1415.getRow Case1415.getWeight
theorem root_bound : Case1415.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1415.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1415.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1415.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1415.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1415.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1415.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1415.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1415.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1415.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1415.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1415.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1415.rowBlock b)=true := by
  change b<6 at hb
  by_cases h3 : b<3
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case1415.rowBlock00000=true
      exact block_00000
    ·
      by_cases h2 : b<2
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck caseLookup (64*1) Case1415.rowBlock00001=true
        exact block_00001
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck caseLookup (64*2) Case1415.rowBlock00002=true
        exact block_00002
  ·
    by_cases h4 : b<4
    ·
      have he : b=3 := by omega
      subst b
      change blockCheck caseLookup (64*3) Case1415.rowBlock00003=true
      exact block_00003
    ·
      by_cases h5 : b<5
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case1415.rowBlock00004=true
        exact block_00004
      ·
        have he : b=5 := by omega
        subst b
        change blockCheck caseLookup (64*5) Case1415.rowBlock00005=true
        exact block_00005
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1415.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1415.nodeCount Case1415.getRow Case1415.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1415.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1415.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1415.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1415
end
