import P_6_2.output_graph_branch_cover_verification.CaseExclusion
import P_6_2.output_graph_branch_cover_verification.Case2064
import P_6_2.output_graph_branch_cover_verification.Case2064WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2065
import P_6_2.output_graph_branch_cover_verification.Case2065WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2066
import P_6_2.output_graph_branch_cover_verification.Case2066WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2067
import P_6_2.output_graph_branch_cover_verification.Case2067WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2068
import P_6_2.output_graph_branch_cover_verification.Case2068WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2069
import P_6_2.output_graph_branch_cover_verification.Case2069WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2070
import P_6_2.output_graph_branch_cover_verification.Case2070WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2071
import P_6_2.output_graph_branch_cover_verification.Case2071WeightBinding
open TanukiP62.BooleanField TanukiP62.DistinctOutputProfile TanukiP62.OutputGraphSymmetry
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace TanukiP62.OutputGraphBranchCover.SplitCase2064
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2064.nodeCount Case2064.getRow Case2064.getWeight
theorem root_bound : Case2064.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2064.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2064.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2064.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2064.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2064.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2064.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2064.rowBlock b)=true := by
  change b<1 at hb
  have he : b=0 := by omega
  subst b
  change blockCheck caseLookup (64*0) Case2064.rowBlock00000=true
  exact block_00000
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2064.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2064.nodeCount Case2064.getRow Case2064.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2064.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2064.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2064.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2064
namespace TanukiP62.OutputGraphBranchCover.SplitCase2065
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2065.nodeCount Case2065.getRow Case2065.getWeight
theorem root_bound : Case2065.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2065.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2065.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2065.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2065.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2065.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2065.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2065.rowBlock b)=true := by
  change b<1 at hb
  have he : b=0 := by omega
  subst b
  change blockCheck caseLookup (64*0) Case2065.rowBlock00000=true
  exact block_00000
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2065.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2065.nodeCount Case2065.getRow Case2065.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2065.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2065.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2065.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2065
namespace TanukiP62.OutputGraphBranchCover.SplitCase2066
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2066.nodeCount Case2066.getRow Case2066.getWeight
theorem root_bound : Case2066.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2066.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2066.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2066.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2066.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2066.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2066.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2066.rowBlock b)=true := by
  change b<1 at hb
  have he : b=0 := by omega
  subst b
  change blockCheck caseLookup (64*0) Case2066.rowBlock00000=true
  exact block_00000
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2066.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2066.nodeCount Case2066.getRow Case2066.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2066.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2066.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2066.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2066
namespace TanukiP62.OutputGraphBranchCover.SplitCase2067
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2067.nodeCount Case2067.getRow Case2067.getWeight
theorem root_bound : Case2067.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2067.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2067.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2067.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2067.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2067.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2067.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2067.rowBlock b)=true := by
  change b<1 at hb
  have he : b=0 := by omega
  subst b
  change blockCheck caseLookup (64*0) Case2067.rowBlock00000=true
  exact block_00000
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2067.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2067.nodeCount Case2067.getRow Case2067.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2067.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2067.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2067.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2067
namespace TanukiP62.OutputGraphBranchCover.SplitCase2068
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2068.nodeCount Case2068.getRow Case2068.getWeight
theorem root_bound : Case2068.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2068.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2068.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2068.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2068.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2068.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2068.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2068.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2068.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2068.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2068.rowBlock b)=true := by
  change b<4 at hb
  by_cases h2 : b<2
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case2068.rowBlock00000=true
      exact block_00000
    ·
      have he : b=1 := by omega
      subst b
      change blockCheck caseLookup (64*1) Case2068.rowBlock00001=true
      exact block_00001
  ·
    by_cases h3 : b<3
    ·
      have he : b=2 := by omega
      subst b
      change blockCheck caseLookup (64*2) Case2068.rowBlock00002=true
      exact block_00002
    ·
      have he : b=3 := by omega
      subst b
      change blockCheck caseLookup (64*3) Case2068.rowBlock00003=true
      exact block_00003
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2068.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2068.nodeCount Case2068.getRow Case2068.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2068.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2068.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2068.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2068
namespace TanukiP62.OutputGraphBranchCover.SplitCase2069
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2069.nodeCount Case2069.getRow Case2069.getWeight
theorem root_bound : Case2069.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2069.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2069.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2069.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2069.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2069.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2069.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2069.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2069.rowBlock b)=true := by
  change b<2 at hb
  by_cases h1 : b<1
  ·
    have he : b=0 := by omega
    subst b
    change blockCheck caseLookup (64*0) Case2069.rowBlock00000=true
    exact block_00000
  ·
    have he : b=1 := by omega
    subst b
    change blockCheck caseLookup (64*1) Case2069.rowBlock00001=true
    exact block_00001
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2069.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2069.nodeCount Case2069.getRow Case2069.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2069.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2069.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2069.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2069
namespace TanukiP62.OutputGraphBranchCover.SplitCase2070
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2070.nodeCount Case2070.getRow Case2070.getWeight
theorem root_bound : Case2070.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2070.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2070.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2070.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2070.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2070.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2070.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2070.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2070.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2070.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2070.rowBlock b)=true := by
  change b<4 at hb
  by_cases h2 : b<2
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case2070.rowBlock00000=true
      exact block_00000
    ·
      have he : b=1 := by omega
      subst b
      change blockCheck caseLookup (64*1) Case2070.rowBlock00001=true
      exact block_00001
  ·
    by_cases h3 : b<3
    ·
      have he : b=2 := by omega
      subst b
      change blockCheck caseLookup (64*2) Case2070.rowBlock00002=true
      exact block_00002
    ·
      have he : b=3 := by omega
      subst b
      change blockCheck caseLookup (64*3) Case2070.rowBlock00003=true
      exact block_00003
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2070.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2070.nodeCount Case2070.getRow Case2070.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2070.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2070.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2070.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2070
namespace TanukiP62.OutputGraphBranchCover.SplitCase2071
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2071.nodeCount Case2071.getRow Case2071.getWeight
theorem root_bound : Case2071.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2071.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2071.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2071.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2071.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2071.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2071.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2071.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2071.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2071.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case2071.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case2071.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case2071.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case2071.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case2071.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case2071.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case2071.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case2071.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case2071.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case2071.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case2071.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case2071.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case2071.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case2071.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case2071.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case2071.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case2071.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case2071.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case2071.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case2071.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case2071.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case2071.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case2071.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case2071.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case2071.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case2071.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case2071.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem block_00031 : blockCheck caseLookup 1984 Case2071.rowBlock00031=true := by decide +kernel
#print axioms block_00031
theorem block_00032 : blockCheck caseLookup 2048 Case2071.rowBlock00032=true := by decide +kernel
#print axioms block_00032
theorem block_00033 : blockCheck caseLookup 2112 Case2071.rowBlock00033=true := by decide +kernel
#print axioms block_00033
theorem block_00034 : blockCheck caseLookup 2176 Case2071.rowBlock00034=true := by decide +kernel
#print axioms block_00034
theorem block_00035 : blockCheck caseLookup 2240 Case2071.rowBlock00035=true := by decide +kernel
#print axioms block_00035
theorem block_00036 : blockCheck caseLookup 2304 Case2071.rowBlock00036=true := by decide +kernel
#print axioms block_00036
theorem block_00037 : blockCheck caseLookup 2368 Case2071.rowBlock00037=true := by decide +kernel
#print axioms block_00037
theorem block_00038 : blockCheck caseLookup 2432 Case2071.rowBlock00038=true := by decide +kernel
#print axioms block_00038
theorem block_00039 : blockCheck caseLookup 2496 Case2071.rowBlock00039=true := by decide +kernel
#print axioms block_00039
theorem block_00040 : blockCheck caseLookup 2560 Case2071.rowBlock00040=true := by decide +kernel
#print axioms block_00040
theorem block_00041 : blockCheck caseLookup 2624 Case2071.rowBlock00041=true := by decide +kernel
#print axioms block_00041
theorem block_00042 : blockCheck caseLookup 2688 Case2071.rowBlock00042=true := by decide +kernel
#print axioms block_00042
theorem block_00043 : blockCheck caseLookup 2752 Case2071.rowBlock00043=true := by decide +kernel
#print axioms block_00043
theorem block_00044 : blockCheck caseLookup 2816 Case2071.rowBlock00044=true := by decide +kernel
#print axioms block_00044
theorem block_00045 : blockCheck caseLookup 2880 Case2071.rowBlock00045=true := by decide +kernel
#print axioms block_00045
theorem block_00046 : blockCheck caseLookup 2944 Case2071.rowBlock00046=true := by decide +kernel
#print axioms block_00046
theorem block_00047 : blockCheck caseLookup 3008 Case2071.rowBlock00047=true := by decide +kernel
#print axioms block_00047
theorem block_00048 : blockCheck caseLookup 3072 Case2071.rowBlock00048=true := by decide +kernel
#print axioms block_00048
theorem block_00049 : blockCheck caseLookup 3136 Case2071.rowBlock00049=true := by decide +kernel
#print axioms block_00049
theorem block_00050 : blockCheck caseLookup 3200 Case2071.rowBlock00050=true := by decide +kernel
#print axioms block_00050
theorem block_00051 : blockCheck caseLookup 3264 Case2071.rowBlock00051=true := by decide +kernel
#print axioms block_00051
theorem block_00052 : blockCheck caseLookup 3328 Case2071.rowBlock00052=true := by decide +kernel
#print axioms block_00052
theorem block_00053 : blockCheck caseLookup 3392 Case2071.rowBlock00053=true := by decide +kernel
#print axioms block_00053
theorem block_00054 : blockCheck caseLookup 3456 Case2071.rowBlock00054=true := by decide +kernel
#print axioms block_00054
theorem block_00055 : blockCheck caseLookup 3520 Case2071.rowBlock00055=true := by decide +kernel
#print axioms block_00055
theorem block_00056 : blockCheck caseLookup 3584 Case2071.rowBlock00056=true := by decide +kernel
#print axioms block_00056
theorem block_00057 : blockCheck caseLookup 3648 Case2071.rowBlock00057=true := by decide +kernel
#print axioms block_00057
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2071.rowBlock b)=true := by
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
            change blockCheck caseLookup (64*0) Case2071.rowBlock00000=true
            exact block_00000
          ·
            by_cases h2 : b<2
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck caseLookup (64*1) Case2071.rowBlock00001=true
              exact block_00001
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck caseLookup (64*2) Case2071.rowBlock00002=true
              exact block_00002
        ·
          by_cases h5 : b<5
          ·
            by_cases h4 : b<4
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck caseLookup (64*3) Case2071.rowBlock00003=true
              exact block_00003
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck caseLookup (64*4) Case2071.rowBlock00004=true
              exact block_00004
          ·
            by_cases h6 : b<6
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck caseLookup (64*5) Case2071.rowBlock00005=true
              exact block_00005
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck caseLookup (64*6) Case2071.rowBlock00006=true
              exact block_00006
      ·
        by_cases h10 : b<10
        ·
          by_cases h8 : b<8
          ·
            have he : b=7 := by omega
            subst b
            change blockCheck caseLookup (64*7) Case2071.rowBlock00007=true
            exact block_00007
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck caseLookup (64*8) Case2071.rowBlock00008=true
              exact block_00008
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck caseLookup (64*9) Case2071.rowBlock00009=true
              exact block_00009
        ·
          by_cases h12 : b<12
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck caseLookup (64*10) Case2071.rowBlock00010=true
              exact block_00010
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck caseLookup (64*11) Case2071.rowBlock00011=true
              exact block_00011
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck caseLookup (64*12) Case2071.rowBlock00012=true
              exact block_00012
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck caseLookup (64*13) Case2071.rowBlock00013=true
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
            change blockCheck caseLookup (64*14) Case2071.rowBlock00014=true
            exact block_00014
          ·
            by_cases h16 : b<16
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck caseLookup (64*15) Case2071.rowBlock00015=true
              exact block_00015
            ·
              have he : b=16 := by omega
              subst b
              change blockCheck caseLookup (64*16) Case2071.rowBlock00016=true
              exact block_00016
        ·
          by_cases h19 : b<19
          ·
            by_cases h18 : b<18
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck caseLookup (64*17) Case2071.rowBlock00017=true
              exact block_00017
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck caseLookup (64*18) Case2071.rowBlock00018=true
              exact block_00018
          ·
            by_cases h20 : b<20
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck caseLookup (64*19) Case2071.rowBlock00019=true
              exact block_00019
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck caseLookup (64*20) Case2071.rowBlock00020=true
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
              change blockCheck caseLookup (64*21) Case2071.rowBlock00021=true
              exact block_00021
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck caseLookup (64*22) Case2071.rowBlock00022=true
              exact block_00022
          ·
            by_cases h24 : b<24
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck caseLookup (64*23) Case2071.rowBlock00023=true
              exact block_00023
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck caseLookup (64*24) Case2071.rowBlock00024=true
              exact block_00024
        ·
          by_cases h27 : b<27
          ·
            by_cases h26 : b<26
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck caseLookup (64*25) Case2071.rowBlock00025=true
              exact block_00025
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck caseLookup (64*26) Case2071.rowBlock00026=true
              exact block_00026
          ·
            by_cases h28 : b<28
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck caseLookup (64*27) Case2071.rowBlock00027=true
              exact block_00027
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck caseLookup (64*28) Case2071.rowBlock00028=true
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
            change blockCheck caseLookup (64*29) Case2071.rowBlock00029=true
            exact block_00029
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck caseLookup (64*30) Case2071.rowBlock00030=true
              exact block_00030
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck caseLookup (64*31) Case2071.rowBlock00031=true
              exact block_00031
        ·
          by_cases h34 : b<34
          ·
            by_cases h33 : b<33
            ·
              have he : b=32 := by omega
              subst b
              change blockCheck caseLookup (64*32) Case2071.rowBlock00032=true
              exact block_00032
            ·
              have he : b=33 := by omega
              subst b
              change blockCheck caseLookup (64*33) Case2071.rowBlock00033=true
              exact block_00033
          ·
            by_cases h35 : b<35
            ·
              have he : b=34 := by omega
              subst b
              change blockCheck caseLookup (64*34) Case2071.rowBlock00034=true
              exact block_00034
            ·
              have he : b=35 := by omega
              subst b
              change blockCheck caseLookup (64*35) Case2071.rowBlock00035=true
              exact block_00035
      ·
        by_cases h39 : b<39
        ·
          by_cases h37 : b<37
          ·
            have he : b=36 := by omega
            subst b
            change blockCheck caseLookup (64*36) Case2071.rowBlock00036=true
            exact block_00036
          ·
            by_cases h38 : b<38
            ·
              have he : b=37 := by omega
              subst b
              change blockCheck caseLookup (64*37) Case2071.rowBlock00037=true
              exact block_00037
            ·
              have he : b=38 := by omega
              subst b
              change blockCheck caseLookup (64*38) Case2071.rowBlock00038=true
              exact block_00038
        ·
          by_cases h41 : b<41
          ·
            by_cases h40 : b<40
            ·
              have he : b=39 := by omega
              subst b
              change blockCheck caseLookup (64*39) Case2071.rowBlock00039=true
              exact block_00039
            ·
              have he : b=40 := by omega
              subst b
              change blockCheck caseLookup (64*40) Case2071.rowBlock00040=true
              exact block_00040
          ·
            by_cases h42 : b<42
            ·
              have he : b=41 := by omega
              subst b
              change blockCheck caseLookup (64*41) Case2071.rowBlock00041=true
              exact block_00041
            ·
              have he : b=42 := by omega
              subst b
              change blockCheck caseLookup (64*42) Case2071.rowBlock00042=true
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
            change blockCheck caseLookup (64*43) Case2071.rowBlock00043=true
            exact block_00043
          ·
            by_cases h45 : b<45
            ·
              have he : b=44 := by omega
              subst b
              change blockCheck caseLookup (64*44) Case2071.rowBlock00044=true
              exact block_00044
            ·
              have he : b=45 := by omega
              subst b
              change blockCheck caseLookup (64*45) Case2071.rowBlock00045=true
              exact block_00045
        ·
          by_cases h48 : b<48
          ·
            by_cases h47 : b<47
            ·
              have he : b=46 := by omega
              subst b
              change blockCheck caseLookup (64*46) Case2071.rowBlock00046=true
              exact block_00046
            ·
              have he : b=47 := by omega
              subst b
              change blockCheck caseLookup (64*47) Case2071.rowBlock00047=true
              exact block_00047
          ·
            by_cases h49 : b<49
            ·
              have he : b=48 := by omega
              subst b
              change blockCheck caseLookup (64*48) Case2071.rowBlock00048=true
              exact block_00048
            ·
              have he : b=49 := by omega
              subst b
              change blockCheck caseLookup (64*49) Case2071.rowBlock00049=true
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
              change blockCheck caseLookup (64*50) Case2071.rowBlock00050=true
              exact block_00050
            ·
              have he : b=51 := by omega
              subst b
              change blockCheck caseLookup (64*51) Case2071.rowBlock00051=true
              exact block_00051
          ·
            by_cases h53 : b<53
            ·
              have he : b=52 := by omega
              subst b
              change blockCheck caseLookup (64*52) Case2071.rowBlock00052=true
              exact block_00052
            ·
              have he : b=53 := by omega
              subst b
              change blockCheck caseLookup (64*53) Case2071.rowBlock00053=true
              exact block_00053
        ·
          by_cases h56 : b<56
          ·
            by_cases h55 : b<55
            ·
              have he : b=54 := by omega
              subst b
              change blockCheck caseLookup (64*54) Case2071.rowBlock00054=true
              exact block_00054
            ·
              have he : b=55 := by omega
              subst b
              change blockCheck caseLookup (64*55) Case2071.rowBlock00055=true
              exact block_00055
          ·
            by_cases h57 : b<57
            ·
              have he : b=56 := by omega
              subst b
              change blockCheck caseLookup (64*56) Case2071.rowBlock00056=true
              exact block_00056
            ·
              have he : b=57 := by omega
              subst b
              change blockCheck caseLookup (64*57) Case2071.rowBlock00057=true
              exact block_00057
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2071.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2071.nodeCount Case2071.getRow Case2071.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2071.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2071.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2071.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2071
end
