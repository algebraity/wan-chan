import P_6_2.output_graph_branch_cover_verification.CaseExclusion
import P_6_2.output_graph_branch_cover_verification.Case1536
import P_6_2.output_graph_branch_cover_verification.Case1536WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1537
import P_6_2.output_graph_branch_cover_verification.Case1537WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1538
import P_6_2.output_graph_branch_cover_verification.Case1538WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1539
import P_6_2.output_graph_branch_cover_verification.Case1539WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1540
import P_6_2.output_graph_branch_cover_verification.Case1540WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1541
import P_6_2.output_graph_branch_cover_verification.Case1541WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1542
import P_6_2.output_graph_branch_cover_verification.Case1542WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1543
import P_6_2.output_graph_branch_cover_verification.Case1543WeightBinding
open TanukiP62.BooleanField TanukiP62.DistinctOutputProfile TanukiP62.OutputGraphSymmetry
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace TanukiP62.OutputGraphBranchCover.SplitCase1536
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1536.nodeCount Case1536.getRow Case1536.getWeight
theorem root_bound : Case1536.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1536.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1536.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1536.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1536.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1536.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1536.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1536.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1536.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1536.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1536.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1536.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1536.rowBlock b)=true := by
  change b<6 at hb
  by_cases h3 : b<3
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case1536.rowBlock00000=true
      exact block_00000
    ·
      by_cases h2 : b<2
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck caseLookup (64*1) Case1536.rowBlock00001=true
        exact block_00001
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck caseLookup (64*2) Case1536.rowBlock00002=true
        exact block_00002
  ·
    by_cases h4 : b<4
    ·
      have he : b=3 := by omega
      subst b
      change blockCheck caseLookup (64*3) Case1536.rowBlock00003=true
      exact block_00003
    ·
      by_cases h5 : b<5
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case1536.rowBlock00004=true
        exact block_00004
      ·
        have he : b=5 := by omega
        subst b
        change blockCheck caseLookup (64*5) Case1536.rowBlock00005=true
        exact block_00005
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1536.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1536.nodeCount Case1536.getRow Case1536.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1536.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1536.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1536.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1536
namespace TanukiP62.OutputGraphBranchCover.SplitCase1537
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1537.nodeCount Case1537.getRow Case1537.getWeight
theorem root_bound : Case1537.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1537.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1537.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1537.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1537.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1537.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1537.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1537.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1537.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1537.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1537.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1537.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case1537.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case1537.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case1537.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1537.rowBlock b)=true := by
  change b<9 at hb
  by_cases h4 : b<4
  ·
    by_cases h2 : b<2
    ·
      by_cases h1 : b<1
      ·
        have he : b=0 := by omega
        subst b
        change blockCheck caseLookup (64*0) Case1537.rowBlock00000=true
        exact block_00000
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck caseLookup (64*1) Case1537.rowBlock00001=true
        exact block_00001
    ·
      by_cases h3 : b<3
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck caseLookup (64*2) Case1537.rowBlock00002=true
        exact block_00002
      ·
        have he : b=3 := by omega
        subst b
        change blockCheck caseLookup (64*3) Case1537.rowBlock00003=true
        exact block_00003
  ·
    by_cases h6 : b<6
    ·
      by_cases h5 : b<5
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case1537.rowBlock00004=true
        exact block_00004
      ·
        have he : b=5 := by omega
        subst b
        change blockCheck caseLookup (64*5) Case1537.rowBlock00005=true
        exact block_00005
    ·
      by_cases h7 : b<7
      ·
        have he : b=6 := by omega
        subst b
        change blockCheck caseLookup (64*6) Case1537.rowBlock00006=true
        exact block_00006
      ·
        by_cases h8 : b<8
        ·
          have he : b=7 := by omega
          subst b
          change blockCheck caseLookup (64*7) Case1537.rowBlock00007=true
          exact block_00007
        ·
          have he : b=8 := by omega
          subst b
          change blockCheck caseLookup (64*8) Case1537.rowBlock00008=true
          exact block_00008
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1537.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1537.nodeCount Case1537.getRow Case1537.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1537.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1537.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1537.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1537
namespace TanukiP62.OutputGraphBranchCover.SplitCase1538
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1538.nodeCount Case1538.getRow Case1538.getWeight
theorem root_bound : Case1538.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1538.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1538.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1538.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1538.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1538.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1538.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1538.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1538.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1538.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1538.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1538.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1538.rowBlock b)=true := by
  change b<6 at hb
  by_cases h3 : b<3
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case1538.rowBlock00000=true
      exact block_00000
    ·
      by_cases h2 : b<2
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck caseLookup (64*1) Case1538.rowBlock00001=true
        exact block_00001
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck caseLookup (64*2) Case1538.rowBlock00002=true
        exact block_00002
  ·
    by_cases h4 : b<4
    ·
      have he : b=3 := by omega
      subst b
      change blockCheck caseLookup (64*3) Case1538.rowBlock00003=true
      exact block_00003
    ·
      by_cases h5 : b<5
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case1538.rowBlock00004=true
        exact block_00004
      ·
        have he : b=5 := by omega
        subst b
        change blockCheck caseLookup (64*5) Case1538.rowBlock00005=true
        exact block_00005
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1538.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1538.nodeCount Case1538.getRow Case1538.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1538.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1538.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1538.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1538
namespace TanukiP62.OutputGraphBranchCover.SplitCase1539
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1539.nodeCount Case1539.getRow Case1539.getWeight
theorem root_bound : Case1539.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1539.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1539.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1539.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1539.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1539.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1539.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1539.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1539.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1539.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1539.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1539.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case1539.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case1539.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case1539.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1539.rowBlock b)=true := by
  change b<9 at hb
  by_cases h4 : b<4
  ·
    by_cases h2 : b<2
    ·
      by_cases h1 : b<1
      ·
        have he : b=0 := by omega
        subst b
        change blockCheck caseLookup (64*0) Case1539.rowBlock00000=true
        exact block_00000
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck caseLookup (64*1) Case1539.rowBlock00001=true
        exact block_00001
    ·
      by_cases h3 : b<3
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck caseLookup (64*2) Case1539.rowBlock00002=true
        exact block_00002
      ·
        have he : b=3 := by omega
        subst b
        change blockCheck caseLookup (64*3) Case1539.rowBlock00003=true
        exact block_00003
  ·
    by_cases h6 : b<6
    ·
      by_cases h5 : b<5
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case1539.rowBlock00004=true
        exact block_00004
      ·
        have he : b=5 := by omega
        subst b
        change blockCheck caseLookup (64*5) Case1539.rowBlock00005=true
        exact block_00005
    ·
      by_cases h7 : b<7
      ·
        have he : b=6 := by omega
        subst b
        change blockCheck caseLookup (64*6) Case1539.rowBlock00006=true
        exact block_00006
      ·
        by_cases h8 : b<8
        ·
          have he : b=7 := by omega
          subst b
          change blockCheck caseLookup (64*7) Case1539.rowBlock00007=true
          exact block_00007
        ·
          have he : b=8 := by omega
          subst b
          change blockCheck caseLookup (64*8) Case1539.rowBlock00008=true
          exact block_00008
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1539.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1539.nodeCount Case1539.getRow Case1539.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1539.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1539.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1539.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1539
namespace TanukiP62.OutputGraphBranchCover.SplitCase1540
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1540.nodeCount Case1540.getRow Case1540.getWeight
theorem root_bound : Case1540.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1540.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1540.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1540.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1540.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1540.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1540.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1540.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1540.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1540.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1540.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1540.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case1540.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case1540.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case1540.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case1540.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case1540.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case1540.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case1540.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case1540.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case1540.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case1540.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case1540.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case1540.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case1540.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case1540.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case1540.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case1540.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case1540.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case1540.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case1540.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case1540.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case1540.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case1540.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case1540.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case1540.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case1540.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem block_00031 : blockCheck caseLookup 1984 Case1540.rowBlock00031=true := by decide +kernel
#print axioms block_00031
theorem block_00032 : blockCheck caseLookup 2048 Case1540.rowBlock00032=true := by decide +kernel
#print axioms block_00032
theorem block_00033 : blockCheck caseLookup 2112 Case1540.rowBlock00033=true := by decide +kernel
#print axioms block_00033
theorem block_00034 : blockCheck caseLookup 2176 Case1540.rowBlock00034=true := by decide +kernel
#print axioms block_00034
theorem block_00035 : blockCheck caseLookup 2240 Case1540.rowBlock00035=true := by decide +kernel
#print axioms block_00035
theorem block_00036 : blockCheck caseLookup 2304 Case1540.rowBlock00036=true := by decide +kernel
#print axioms block_00036
theorem block_00037 : blockCheck caseLookup 2368 Case1540.rowBlock00037=true := by decide +kernel
#print axioms block_00037
theorem block_00038 : blockCheck caseLookup 2432 Case1540.rowBlock00038=true := by decide +kernel
#print axioms block_00038
theorem block_00039 : blockCheck caseLookup 2496 Case1540.rowBlock00039=true := by decide +kernel
#print axioms block_00039
theorem block_00040 : blockCheck caseLookup 2560 Case1540.rowBlock00040=true := by decide +kernel
#print axioms block_00040
theorem block_00041 : blockCheck caseLookup 2624 Case1540.rowBlock00041=true := by decide +kernel
#print axioms block_00041
theorem block_00042 : blockCheck caseLookup 2688 Case1540.rowBlock00042=true := by decide +kernel
#print axioms block_00042
theorem block_00043 : blockCheck caseLookup 2752 Case1540.rowBlock00043=true := by decide +kernel
#print axioms block_00043
theorem block_00044 : blockCheck caseLookup 2816 Case1540.rowBlock00044=true := by decide +kernel
#print axioms block_00044
theorem block_00045 : blockCheck caseLookup 2880 Case1540.rowBlock00045=true := by decide +kernel
#print axioms block_00045
theorem block_00046 : blockCheck caseLookup 2944 Case1540.rowBlock00046=true := by decide +kernel
#print axioms block_00046
theorem block_00047 : blockCheck caseLookup 3008 Case1540.rowBlock00047=true := by decide +kernel
#print axioms block_00047
theorem block_00048 : blockCheck caseLookup 3072 Case1540.rowBlock00048=true := by decide +kernel
#print axioms block_00048
theorem block_00049 : blockCheck caseLookup 3136 Case1540.rowBlock00049=true := by decide +kernel
#print axioms block_00049
theorem block_00050 : blockCheck caseLookup 3200 Case1540.rowBlock00050=true := by decide +kernel
#print axioms block_00050
theorem block_00051 : blockCheck caseLookup 3264 Case1540.rowBlock00051=true := by decide +kernel
#print axioms block_00051
theorem block_00052 : blockCheck caseLookup 3328 Case1540.rowBlock00052=true := by decide +kernel
#print axioms block_00052
theorem block_00053 : blockCheck caseLookup 3392 Case1540.rowBlock00053=true := by decide +kernel
#print axioms block_00053
theorem block_00054 : blockCheck caseLookup 3456 Case1540.rowBlock00054=true := by decide +kernel
#print axioms block_00054
theorem block_00055 : blockCheck caseLookup 3520 Case1540.rowBlock00055=true := by decide +kernel
#print axioms block_00055
theorem block_00056 : blockCheck caseLookup 3584 Case1540.rowBlock00056=true := by decide +kernel
#print axioms block_00056
theorem block_00057 : blockCheck caseLookup 3648 Case1540.rowBlock00057=true := by decide +kernel
#print axioms block_00057
theorem block_00058 : blockCheck caseLookup 3712 Case1540.rowBlock00058=true := by decide +kernel
#print axioms block_00058
theorem block_00059 : blockCheck caseLookup 3776 Case1540.rowBlock00059=true := by decide +kernel
#print axioms block_00059
theorem block_00060 : blockCheck caseLookup 3840 Case1540.rowBlock00060=true := by decide +kernel
#print axioms block_00060
theorem block_00061 : blockCheck caseLookup 3904 Case1540.rowBlock00061=true := by decide +kernel
#print axioms block_00061
theorem block_00062 : blockCheck caseLookup 3968 Case1540.rowBlock00062=true := by decide +kernel
#print axioms block_00062
theorem block_00063 : blockCheck caseLookup 4032 Case1540.rowBlock00063=true := by decide +kernel
#print axioms block_00063
theorem block_00064 : blockCheck caseLookup 4096 Case1540.rowBlock00064=true := by decide +kernel
#print axioms block_00064
theorem block_00065 : blockCheck caseLookup 4160 Case1540.rowBlock00065=true := by decide +kernel
#print axioms block_00065
theorem block_00066 : blockCheck caseLookup 4224 Case1540.rowBlock00066=true := by decide +kernel
#print axioms block_00066
theorem block_00067 : blockCheck caseLookup 4288 Case1540.rowBlock00067=true := by decide +kernel
#print axioms block_00067
theorem block_00068 : blockCheck caseLookup 4352 Case1540.rowBlock00068=true := by decide +kernel
#print axioms block_00068
theorem block_00069 : blockCheck caseLookup 4416 Case1540.rowBlock00069=true := by decide +kernel
#print axioms block_00069
theorem block_00070 : blockCheck caseLookup 4480 Case1540.rowBlock00070=true := by decide +kernel
#print axioms block_00070
theorem block_00071 : blockCheck caseLookup 4544 Case1540.rowBlock00071=true := by decide +kernel
#print axioms block_00071
theorem block_00072 : blockCheck caseLookup 4608 Case1540.rowBlock00072=true := by decide +kernel
#print axioms block_00072
theorem block_00073 : blockCheck caseLookup 4672 Case1540.rowBlock00073=true := by decide +kernel
#print axioms block_00073
theorem block_00074 : blockCheck caseLookup 4736 Case1540.rowBlock00074=true := by decide +kernel
#print axioms block_00074
theorem block_00075 : blockCheck caseLookup 4800 Case1540.rowBlock00075=true := by decide +kernel
#print axioms block_00075
theorem block_00076 : blockCheck caseLookup 4864 Case1540.rowBlock00076=true := by decide +kernel
#print axioms block_00076
theorem block_00077 : blockCheck caseLookup 4928 Case1540.rowBlock00077=true := by decide +kernel
#print axioms block_00077
theorem block_00078 : blockCheck caseLookup 4992 Case1540.rowBlock00078=true := by decide +kernel
#print axioms block_00078
theorem block_00079 : blockCheck caseLookup 5056 Case1540.rowBlock00079=true := by decide +kernel
#print axioms block_00079
theorem block_00080 : blockCheck caseLookup 5120 Case1540.rowBlock00080=true := by decide +kernel
#print axioms block_00080
theorem block_00081 : blockCheck caseLookup 5184 Case1540.rowBlock00081=true := by decide +kernel
#print axioms block_00081
theorem block_00082 : blockCheck caseLookup 5248 Case1540.rowBlock00082=true := by decide +kernel
#print axioms block_00082
theorem block_00083 : blockCheck caseLookup 5312 Case1540.rowBlock00083=true := by decide +kernel
#print axioms block_00083
theorem block_00084 : blockCheck caseLookup 5376 Case1540.rowBlock00084=true := by decide +kernel
#print axioms block_00084
theorem block_00085 : blockCheck caseLookup 5440 Case1540.rowBlock00085=true := by decide +kernel
#print axioms block_00085
theorem block_00086 : blockCheck caseLookup 5504 Case1540.rowBlock00086=true := by decide +kernel
#print axioms block_00086
theorem block_00087 : blockCheck caseLookup 5568 Case1540.rowBlock00087=true := by decide +kernel
#print axioms block_00087
theorem block_00088 : blockCheck caseLookup 5632 Case1540.rowBlock00088=true := by decide +kernel
#print axioms block_00088
theorem block_00089 : blockCheck caseLookup 5696 Case1540.rowBlock00089=true := by decide +kernel
#print axioms block_00089
theorem block_00090 : blockCheck caseLookup 5760 Case1540.rowBlock00090=true := by decide +kernel
#print axioms block_00090
theorem block_00091 : blockCheck caseLookup 5824 Case1540.rowBlock00091=true := by decide +kernel
#print axioms block_00091
theorem block_00092 : blockCheck caseLookup 5888 Case1540.rowBlock00092=true := by decide +kernel
#print axioms block_00092
theorem block_00093 : blockCheck caseLookup 5952 Case1540.rowBlock00093=true := by decide +kernel
#print axioms block_00093
theorem block_00094 : blockCheck caseLookup 6016 Case1540.rowBlock00094=true := by decide +kernel
#print axioms block_00094
theorem block_00095 : blockCheck caseLookup 6080 Case1540.rowBlock00095=true := by decide +kernel
#print axioms block_00095
theorem block_00096 : blockCheck caseLookup 6144 Case1540.rowBlock00096=true := by decide +kernel
#print axioms block_00096
theorem block_00097 : blockCheck caseLookup 6208 Case1540.rowBlock00097=true := by decide +kernel
#print axioms block_00097
theorem block_00098 : blockCheck caseLookup 6272 Case1540.rowBlock00098=true := by decide +kernel
#print axioms block_00098
theorem block_00099 : blockCheck caseLookup 6336 Case1540.rowBlock00099=true := by decide +kernel
#print axioms block_00099
theorem block_00100 : blockCheck caseLookup 6400 Case1540.rowBlock00100=true := by decide +kernel
#print axioms block_00100
theorem block_00101 : blockCheck caseLookup 6464 Case1540.rowBlock00101=true := by decide +kernel
#print axioms block_00101
theorem block_00102 : blockCheck caseLookup 6528 Case1540.rowBlock00102=true := by decide +kernel
#print axioms block_00102
theorem block_00103 : blockCheck caseLookup 6592 Case1540.rowBlock00103=true := by decide +kernel
#print axioms block_00103
theorem block_00104 : blockCheck caseLookup 6656 Case1540.rowBlock00104=true := by decide +kernel
#print axioms block_00104
theorem block_00105 : blockCheck caseLookup 6720 Case1540.rowBlock00105=true := by decide +kernel
#print axioms block_00105
theorem block_00106 : blockCheck caseLookup 6784 Case1540.rowBlock00106=true := by decide +kernel
#print axioms block_00106
theorem block_00107 : blockCheck caseLookup 6848 Case1540.rowBlock00107=true := by decide +kernel
#print axioms block_00107
theorem block_00108 : blockCheck caseLookup 6912 Case1540.rowBlock00108=true := by decide +kernel
#print axioms block_00108
theorem block_00109 : blockCheck caseLookup 6976 Case1540.rowBlock00109=true := by decide +kernel
#print axioms block_00109
theorem block_00110 : blockCheck caseLookup 7040 Case1540.rowBlock00110=true := by decide +kernel
#print axioms block_00110
theorem block_00111 : blockCheck caseLookup 7104 Case1540.rowBlock00111=true := by decide +kernel
#print axioms block_00111
theorem block_00112 : blockCheck caseLookup 7168 Case1540.rowBlock00112=true := by decide +kernel
#print axioms block_00112
theorem block_00113 : blockCheck caseLookup 7232 Case1540.rowBlock00113=true := by decide +kernel
#print axioms block_00113
theorem block_00114 : blockCheck caseLookup 7296 Case1540.rowBlock00114=true := by decide +kernel
#print axioms block_00114
theorem block_00115 : blockCheck caseLookup 7360 Case1540.rowBlock00115=true := by decide +kernel
#print axioms block_00115
theorem block_00116 : blockCheck caseLookup 7424 Case1540.rowBlock00116=true := by decide +kernel
#print axioms block_00116
theorem block_00117 : blockCheck caseLookup 7488 Case1540.rowBlock00117=true := by decide +kernel
#print axioms block_00117
theorem block_00118 : blockCheck caseLookup 7552 Case1540.rowBlock00118=true := by decide +kernel
#print axioms block_00118
theorem block_00119 : blockCheck caseLookup 7616 Case1540.rowBlock00119=true := by decide +kernel
#print axioms block_00119
theorem block_00120 : blockCheck caseLookup 7680 Case1540.rowBlock00120=true := by decide +kernel
#print axioms block_00120
theorem block_00121 : blockCheck caseLookup 7744 Case1540.rowBlock00121=true := by decide +kernel
#print axioms block_00121
theorem block_00122 : blockCheck caseLookup 7808 Case1540.rowBlock00122=true := by decide +kernel
#print axioms block_00122
theorem block_00123 : blockCheck caseLookup 7872 Case1540.rowBlock00123=true := by decide +kernel
#print axioms block_00123
theorem block_00124 : blockCheck caseLookup 7936 Case1540.rowBlock00124=true := by decide +kernel
#print axioms block_00124
theorem block_00125 : blockCheck caseLookup 8000 Case1540.rowBlock00125=true := by decide +kernel
#print axioms block_00125
theorem block_00126 : blockCheck caseLookup 8064 Case1540.rowBlock00126=true := by decide +kernel
#print axioms block_00126
theorem block_00127 : blockCheck caseLookup 8128 Case1540.rowBlock00127=true := by decide +kernel
#print axioms block_00127
theorem block_00128 : blockCheck caseLookup 8192 Case1540.rowBlock00128=true := by decide +kernel
#print axioms block_00128
theorem block_00129 : blockCheck caseLookup 8256 Case1540.rowBlock00129=true := by decide +kernel
#print axioms block_00129
theorem block_00130 : blockCheck caseLookup 8320 Case1540.rowBlock00130=true := by decide +kernel
#print axioms block_00130
theorem block_00131 : blockCheck caseLookup 8384 Case1540.rowBlock00131=true := by decide +kernel
#print axioms block_00131
theorem block_00132 : blockCheck caseLookup 8448 Case1540.rowBlock00132=true := by decide +kernel
#print axioms block_00132
theorem block_00133 : blockCheck caseLookup 8512 Case1540.rowBlock00133=true := by decide +kernel
#print axioms block_00133
theorem block_00134 : blockCheck caseLookup 8576 Case1540.rowBlock00134=true := by decide +kernel
#print axioms block_00134
theorem block_00135 : blockCheck caseLookup 8640 Case1540.rowBlock00135=true := by decide +kernel
#print axioms block_00135
theorem block_00136 : blockCheck caseLookup 8704 Case1540.rowBlock00136=true := by decide +kernel
#print axioms block_00136
theorem block_00137 : blockCheck caseLookup 8768 Case1540.rowBlock00137=true := by decide +kernel
#print axioms block_00137
theorem block_00138 : blockCheck caseLookup 8832 Case1540.rowBlock00138=true := by decide +kernel
#print axioms block_00138
theorem block_00139 : blockCheck caseLookup 8896 Case1540.rowBlock00139=true := by decide +kernel
#print axioms block_00139
theorem block_00140 : blockCheck caseLookup 8960 Case1540.rowBlock00140=true := by decide +kernel
#print axioms block_00140
theorem block_00141 : blockCheck caseLookup 9024 Case1540.rowBlock00141=true := by decide +kernel
#print axioms block_00141
theorem block_00142 : blockCheck caseLookup 9088 Case1540.rowBlock00142=true := by decide +kernel
#print axioms block_00142
theorem block_00143 : blockCheck caseLookup 9152 Case1540.rowBlock00143=true := by decide +kernel
#print axioms block_00143
theorem block_00144 : blockCheck caseLookup 9216 Case1540.rowBlock00144=true := by decide +kernel
#print axioms block_00144
theorem block_00145 : blockCheck caseLookup 9280 Case1540.rowBlock00145=true := by decide +kernel
#print axioms block_00145
theorem block_00146 : blockCheck caseLookup 9344 Case1540.rowBlock00146=true := by decide +kernel
#print axioms block_00146
theorem block_00147 : blockCheck caseLookup 9408 Case1540.rowBlock00147=true := by decide +kernel
#print axioms block_00147
theorem block_00148 : blockCheck caseLookup 9472 Case1540.rowBlock00148=true := by decide +kernel
#print axioms block_00148
theorem block_00149 : blockCheck caseLookup 9536 Case1540.rowBlock00149=true := by decide +kernel
#print axioms block_00149
theorem block_00150 : blockCheck caseLookup 9600 Case1540.rowBlock00150=true := by decide +kernel
#print axioms block_00150
theorem block_00151 : blockCheck caseLookup 9664 Case1540.rowBlock00151=true := by decide +kernel
#print axioms block_00151
theorem block_00152 : blockCheck caseLookup 9728 Case1540.rowBlock00152=true := by decide +kernel
#print axioms block_00152
theorem block_00153 : blockCheck caseLookup 9792 Case1540.rowBlock00153=true := by decide +kernel
#print axioms block_00153
theorem block_00154 : blockCheck caseLookup 9856 Case1540.rowBlock00154=true := by decide +kernel
#print axioms block_00154
theorem block_00155 : blockCheck caseLookup 9920 Case1540.rowBlock00155=true := by decide +kernel
#print axioms block_00155
theorem block_00156 : blockCheck caseLookup 9984 Case1540.rowBlock00156=true := by decide +kernel
#print axioms block_00156
theorem block_00157 : blockCheck caseLookup 10048 Case1540.rowBlock00157=true := by decide +kernel
#print axioms block_00157
theorem block_00158 : blockCheck caseLookup 10112 Case1540.rowBlock00158=true := by decide +kernel
#print axioms block_00158
theorem block_00159 : blockCheck caseLookup 10176 Case1540.rowBlock00159=true := by decide +kernel
#print axioms block_00159
theorem block_00160 : blockCheck caseLookup 10240 Case1540.rowBlock00160=true := by decide +kernel
#print axioms block_00160
theorem block_00161 : blockCheck caseLookup 10304 Case1540.rowBlock00161=true := by decide +kernel
#print axioms block_00161
theorem block_00162 : blockCheck caseLookup 10368 Case1540.rowBlock00162=true := by decide +kernel
#print axioms block_00162
theorem block_00163 : blockCheck caseLookup 10432 Case1540.rowBlock00163=true := by decide +kernel
#print axioms block_00163
theorem block_00164 : blockCheck caseLookup 10496 Case1540.rowBlock00164=true := by decide +kernel
#print axioms block_00164
theorem block_00165 : blockCheck caseLookup 10560 Case1540.rowBlock00165=true := by decide +kernel
#print axioms block_00165
theorem block_00166 : blockCheck caseLookup 10624 Case1540.rowBlock00166=true := by decide +kernel
#print axioms block_00166
theorem block_00167 : blockCheck caseLookup 10688 Case1540.rowBlock00167=true := by decide +kernel
#print axioms block_00167
theorem block_00168 : blockCheck caseLookup 10752 Case1540.rowBlock00168=true := by decide +kernel
#print axioms block_00168
theorem block_00169 : blockCheck caseLookup 10816 Case1540.rowBlock00169=true := by decide +kernel
#print axioms block_00169
theorem block_00170 : blockCheck caseLookup 10880 Case1540.rowBlock00170=true := by decide +kernel
#print axioms block_00170
theorem block_00171 : blockCheck caseLookup 10944 Case1540.rowBlock00171=true := by decide +kernel
#print axioms block_00171
theorem block_00172 : blockCheck caseLookup 11008 Case1540.rowBlock00172=true := by decide +kernel
#print axioms block_00172
theorem block_00173 : blockCheck caseLookup 11072 Case1540.rowBlock00173=true := by decide +kernel
#print axioms block_00173
theorem block_00174 : blockCheck caseLookup 11136 Case1540.rowBlock00174=true := by decide +kernel
#print axioms block_00174
theorem block_00175 : blockCheck caseLookup 11200 Case1540.rowBlock00175=true := by decide +kernel
#print axioms block_00175
theorem block_00176 : blockCheck caseLookup 11264 Case1540.rowBlock00176=true := by decide +kernel
#print axioms block_00176
theorem block_00177 : blockCheck caseLookup 11328 Case1540.rowBlock00177=true := by decide +kernel
#print axioms block_00177
theorem block_00178 : blockCheck caseLookup 11392 Case1540.rowBlock00178=true := by decide +kernel
#print axioms block_00178
theorem block_00179 : blockCheck caseLookup 11456 Case1540.rowBlock00179=true := by decide +kernel
#print axioms block_00179
theorem block_00180 : blockCheck caseLookup 11520 Case1540.rowBlock00180=true := by decide +kernel
#print axioms block_00180
theorem block_00181 : blockCheck caseLookup 11584 Case1540.rowBlock00181=true := by decide +kernel
#print axioms block_00181
theorem block_00182 : blockCheck caseLookup 11648 Case1540.rowBlock00182=true := by decide +kernel
#print axioms block_00182
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1540.rowBlock b)=true := by
  change b<183 at hb
  by_cases h91 : b<91
  ·
    by_cases h45 : b<45
    ·
      by_cases h22 : b<22
      ·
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
                change blockCheck caseLookup (64*0) Case1540.rowBlock00000=true
                exact block_00000
              ·
                have he : b=1 := by omega
                subst b
                change blockCheck caseLookup (64*1) Case1540.rowBlock00001=true
                exact block_00001
            ·
              by_cases h3 : b<3
              ·
                have he : b=2 := by omega
                subst b
                change blockCheck caseLookup (64*2) Case1540.rowBlock00002=true
                exact block_00002
              ·
                by_cases h4 : b<4
                ·
                  have he : b=3 := by omega
                  subst b
                  change blockCheck caseLookup (64*3) Case1540.rowBlock00003=true
                  exact block_00003
                ·
                  have he : b=4 := by omega
                  subst b
                  change blockCheck caseLookup (64*4) Case1540.rowBlock00004=true
                  exact block_00004
          ·
            by_cases h8 : b<8
            ·
              by_cases h6 : b<6
              ·
                have he : b=5 := by omega
                subst b
                change blockCheck caseLookup (64*5) Case1540.rowBlock00005=true
                exact block_00005
              ·
                by_cases h7 : b<7
                ·
                  have he : b=6 := by omega
                  subst b
                  change blockCheck caseLookup (64*6) Case1540.rowBlock00006=true
                  exact block_00006
                ·
                  have he : b=7 := by omega
                  subst b
                  change blockCheck caseLookup (64*7) Case1540.rowBlock00007=true
                  exact block_00007
            ·
              by_cases h9 : b<9
              ·
                have he : b=8 := by omega
                subst b
                change blockCheck caseLookup (64*8) Case1540.rowBlock00008=true
                exact block_00008
              ·
                by_cases h10 : b<10
                ·
                  have he : b=9 := by omega
                  subst b
                  change blockCheck caseLookup (64*9) Case1540.rowBlock00009=true
                  exact block_00009
                ·
                  have he : b=10 := by omega
                  subst b
                  change blockCheck caseLookup (64*10) Case1540.rowBlock00010=true
                  exact block_00010
        ·
          by_cases h16 : b<16
          ·
            by_cases h13 : b<13
            ·
              by_cases h12 : b<12
              ·
                have he : b=11 := by omega
                subst b
                change blockCheck caseLookup (64*11) Case1540.rowBlock00011=true
                exact block_00011
              ·
                have he : b=12 := by omega
                subst b
                change blockCheck caseLookup (64*12) Case1540.rowBlock00012=true
                exact block_00012
            ·
              by_cases h14 : b<14
              ·
                have he : b=13 := by omega
                subst b
                change blockCheck caseLookup (64*13) Case1540.rowBlock00013=true
                exact block_00013
              ·
                by_cases h15 : b<15
                ·
                  have he : b=14 := by omega
                  subst b
                  change blockCheck caseLookup (64*14) Case1540.rowBlock00014=true
                  exact block_00014
                ·
                  have he : b=15 := by omega
                  subst b
                  change blockCheck caseLookup (64*15) Case1540.rowBlock00015=true
                  exact block_00015
          ·
            by_cases h19 : b<19
            ·
              by_cases h17 : b<17
              ·
                have he : b=16 := by omega
                subst b
                change blockCheck caseLookup (64*16) Case1540.rowBlock00016=true
                exact block_00016
              ·
                by_cases h18 : b<18
                ·
                  have he : b=17 := by omega
                  subst b
                  change blockCheck caseLookup (64*17) Case1540.rowBlock00017=true
                  exact block_00017
                ·
                  have he : b=18 := by omega
                  subst b
                  change blockCheck caseLookup (64*18) Case1540.rowBlock00018=true
                  exact block_00018
            ·
              by_cases h20 : b<20
              ·
                have he : b=19 := by omega
                subst b
                change blockCheck caseLookup (64*19) Case1540.rowBlock00019=true
                exact block_00019
              ·
                by_cases h21 : b<21
                ·
                  have he : b=20 := by omega
                  subst b
                  change blockCheck caseLookup (64*20) Case1540.rowBlock00020=true
                  exact block_00020
                ·
                  have he : b=21 := by omega
                  subst b
                  change blockCheck caseLookup (64*21) Case1540.rowBlock00021=true
                  exact block_00021
      ·
        by_cases h33 : b<33
        ·
          by_cases h27 : b<27
          ·
            by_cases h24 : b<24
            ·
              by_cases h23 : b<23
              ·
                have he : b=22 := by omega
                subst b
                change blockCheck caseLookup (64*22) Case1540.rowBlock00022=true
                exact block_00022
              ·
                have he : b=23 := by omega
                subst b
                change blockCheck caseLookup (64*23) Case1540.rowBlock00023=true
                exact block_00023
            ·
              by_cases h25 : b<25
              ·
                have he : b=24 := by omega
                subst b
                change blockCheck caseLookup (64*24) Case1540.rowBlock00024=true
                exact block_00024
              ·
                by_cases h26 : b<26
                ·
                  have he : b=25 := by omega
                  subst b
                  change blockCheck caseLookup (64*25) Case1540.rowBlock00025=true
                  exact block_00025
                ·
                  have he : b=26 := by omega
                  subst b
                  change blockCheck caseLookup (64*26) Case1540.rowBlock00026=true
                  exact block_00026
          ·
            by_cases h30 : b<30
            ·
              by_cases h28 : b<28
              ·
                have he : b=27 := by omega
                subst b
                change blockCheck caseLookup (64*27) Case1540.rowBlock00027=true
                exact block_00027
              ·
                by_cases h29 : b<29
                ·
                  have he : b=28 := by omega
                  subst b
                  change blockCheck caseLookup (64*28) Case1540.rowBlock00028=true
                  exact block_00028
                ·
                  have he : b=29 := by omega
                  subst b
                  change blockCheck caseLookup (64*29) Case1540.rowBlock00029=true
                  exact block_00029
            ·
              by_cases h31 : b<31
              ·
                have he : b=30 := by omega
                subst b
                change blockCheck caseLookup (64*30) Case1540.rowBlock00030=true
                exact block_00030
              ·
                by_cases h32 : b<32
                ·
                  have he : b=31 := by omega
                  subst b
                  change blockCheck caseLookup (64*31) Case1540.rowBlock00031=true
                  exact block_00031
                ·
                  have he : b=32 := by omega
                  subst b
                  change blockCheck caseLookup (64*32) Case1540.rowBlock00032=true
                  exact block_00032
        ·
          by_cases h39 : b<39
          ·
            by_cases h36 : b<36
            ·
              by_cases h34 : b<34
              ·
                have he : b=33 := by omega
                subst b
                change blockCheck caseLookup (64*33) Case1540.rowBlock00033=true
                exact block_00033
              ·
                by_cases h35 : b<35
                ·
                  have he : b=34 := by omega
                  subst b
                  change blockCheck caseLookup (64*34) Case1540.rowBlock00034=true
                  exact block_00034
                ·
                  have he : b=35 := by omega
                  subst b
                  change blockCheck caseLookup (64*35) Case1540.rowBlock00035=true
                  exact block_00035
            ·
              by_cases h37 : b<37
              ·
                have he : b=36 := by omega
                subst b
                change blockCheck caseLookup (64*36) Case1540.rowBlock00036=true
                exact block_00036
              ·
                by_cases h38 : b<38
                ·
                  have he : b=37 := by omega
                  subst b
                  change blockCheck caseLookup (64*37) Case1540.rowBlock00037=true
                  exact block_00037
                ·
                  have he : b=38 := by omega
                  subst b
                  change blockCheck caseLookup (64*38) Case1540.rowBlock00038=true
                  exact block_00038
          ·
            by_cases h42 : b<42
            ·
              by_cases h40 : b<40
              ·
                have he : b=39 := by omega
                subst b
                change blockCheck caseLookup (64*39) Case1540.rowBlock00039=true
                exact block_00039
              ·
                by_cases h41 : b<41
                ·
                  have he : b=40 := by omega
                  subst b
                  change blockCheck caseLookup (64*40) Case1540.rowBlock00040=true
                  exact block_00040
                ·
                  have he : b=41 := by omega
                  subst b
                  change blockCheck caseLookup (64*41) Case1540.rowBlock00041=true
                  exact block_00041
            ·
              by_cases h43 : b<43
              ·
                have he : b=42 := by omega
                subst b
                change blockCheck caseLookup (64*42) Case1540.rowBlock00042=true
                exact block_00042
              ·
                by_cases h44 : b<44
                ·
                  have he : b=43 := by omega
                  subst b
                  change blockCheck caseLookup (64*43) Case1540.rowBlock00043=true
                  exact block_00043
                ·
                  have he : b=44 := by omega
                  subst b
                  change blockCheck caseLookup (64*44) Case1540.rowBlock00044=true
                  exact block_00044
    ·
      by_cases h68 : b<68
      ·
        by_cases h56 : b<56
        ·
          by_cases h50 : b<50
          ·
            by_cases h47 : b<47
            ·
              by_cases h46 : b<46
              ·
                have he : b=45 := by omega
                subst b
                change blockCheck caseLookup (64*45) Case1540.rowBlock00045=true
                exact block_00045
              ·
                have he : b=46 := by omega
                subst b
                change blockCheck caseLookup (64*46) Case1540.rowBlock00046=true
                exact block_00046
            ·
              by_cases h48 : b<48
              ·
                have he : b=47 := by omega
                subst b
                change blockCheck caseLookup (64*47) Case1540.rowBlock00047=true
                exact block_00047
              ·
                by_cases h49 : b<49
                ·
                  have he : b=48 := by omega
                  subst b
                  change blockCheck caseLookup (64*48) Case1540.rowBlock00048=true
                  exact block_00048
                ·
                  have he : b=49 := by omega
                  subst b
                  change blockCheck caseLookup (64*49) Case1540.rowBlock00049=true
                  exact block_00049
          ·
            by_cases h53 : b<53
            ·
              by_cases h51 : b<51
              ·
                have he : b=50 := by omega
                subst b
                change blockCheck caseLookup (64*50) Case1540.rowBlock00050=true
                exact block_00050
              ·
                by_cases h52 : b<52
                ·
                  have he : b=51 := by omega
                  subst b
                  change blockCheck caseLookup (64*51) Case1540.rowBlock00051=true
                  exact block_00051
                ·
                  have he : b=52 := by omega
                  subst b
                  change blockCheck caseLookup (64*52) Case1540.rowBlock00052=true
                  exact block_00052
            ·
              by_cases h54 : b<54
              ·
                have he : b=53 := by omega
                subst b
                change blockCheck caseLookup (64*53) Case1540.rowBlock00053=true
                exact block_00053
              ·
                by_cases h55 : b<55
                ·
                  have he : b=54 := by omega
                  subst b
                  change blockCheck caseLookup (64*54) Case1540.rowBlock00054=true
                  exact block_00054
                ·
                  have he : b=55 := by omega
                  subst b
                  change blockCheck caseLookup (64*55) Case1540.rowBlock00055=true
                  exact block_00055
        ·
          by_cases h62 : b<62
          ·
            by_cases h59 : b<59
            ·
              by_cases h57 : b<57
              ·
                have he : b=56 := by omega
                subst b
                change blockCheck caseLookup (64*56) Case1540.rowBlock00056=true
                exact block_00056
              ·
                by_cases h58 : b<58
                ·
                  have he : b=57 := by omega
                  subst b
                  change blockCheck caseLookup (64*57) Case1540.rowBlock00057=true
                  exact block_00057
                ·
                  have he : b=58 := by omega
                  subst b
                  change blockCheck caseLookup (64*58) Case1540.rowBlock00058=true
                  exact block_00058
            ·
              by_cases h60 : b<60
              ·
                have he : b=59 := by omega
                subst b
                change blockCheck caseLookup (64*59) Case1540.rowBlock00059=true
                exact block_00059
              ·
                by_cases h61 : b<61
                ·
                  have he : b=60 := by omega
                  subst b
                  change blockCheck caseLookup (64*60) Case1540.rowBlock00060=true
                  exact block_00060
                ·
                  have he : b=61 := by omega
                  subst b
                  change blockCheck caseLookup (64*61) Case1540.rowBlock00061=true
                  exact block_00061
          ·
            by_cases h65 : b<65
            ·
              by_cases h63 : b<63
              ·
                have he : b=62 := by omega
                subst b
                change blockCheck caseLookup (64*62) Case1540.rowBlock00062=true
                exact block_00062
              ·
                by_cases h64 : b<64
                ·
                  have he : b=63 := by omega
                  subst b
                  change blockCheck caseLookup (64*63) Case1540.rowBlock00063=true
                  exact block_00063
                ·
                  have he : b=64 := by omega
                  subst b
                  change blockCheck caseLookup (64*64) Case1540.rowBlock00064=true
                  exact block_00064
            ·
              by_cases h66 : b<66
              ·
                have he : b=65 := by omega
                subst b
                change blockCheck caseLookup (64*65) Case1540.rowBlock00065=true
                exact block_00065
              ·
                by_cases h67 : b<67
                ·
                  have he : b=66 := by omega
                  subst b
                  change blockCheck caseLookup (64*66) Case1540.rowBlock00066=true
                  exact block_00066
                ·
                  have he : b=67 := by omega
                  subst b
                  change blockCheck caseLookup (64*67) Case1540.rowBlock00067=true
                  exact block_00067
      ·
        by_cases h79 : b<79
        ·
          by_cases h73 : b<73
          ·
            by_cases h70 : b<70
            ·
              by_cases h69 : b<69
              ·
                have he : b=68 := by omega
                subst b
                change blockCheck caseLookup (64*68) Case1540.rowBlock00068=true
                exact block_00068
              ·
                have he : b=69 := by omega
                subst b
                change blockCheck caseLookup (64*69) Case1540.rowBlock00069=true
                exact block_00069
            ·
              by_cases h71 : b<71
              ·
                have he : b=70 := by omega
                subst b
                change blockCheck caseLookup (64*70) Case1540.rowBlock00070=true
                exact block_00070
              ·
                by_cases h72 : b<72
                ·
                  have he : b=71 := by omega
                  subst b
                  change blockCheck caseLookup (64*71) Case1540.rowBlock00071=true
                  exact block_00071
                ·
                  have he : b=72 := by omega
                  subst b
                  change blockCheck caseLookup (64*72) Case1540.rowBlock00072=true
                  exact block_00072
          ·
            by_cases h76 : b<76
            ·
              by_cases h74 : b<74
              ·
                have he : b=73 := by omega
                subst b
                change blockCheck caseLookup (64*73) Case1540.rowBlock00073=true
                exact block_00073
              ·
                by_cases h75 : b<75
                ·
                  have he : b=74 := by omega
                  subst b
                  change blockCheck caseLookup (64*74) Case1540.rowBlock00074=true
                  exact block_00074
                ·
                  have he : b=75 := by omega
                  subst b
                  change blockCheck caseLookup (64*75) Case1540.rowBlock00075=true
                  exact block_00075
            ·
              by_cases h77 : b<77
              ·
                have he : b=76 := by omega
                subst b
                change blockCheck caseLookup (64*76) Case1540.rowBlock00076=true
                exact block_00076
              ·
                by_cases h78 : b<78
                ·
                  have he : b=77 := by omega
                  subst b
                  change blockCheck caseLookup (64*77) Case1540.rowBlock00077=true
                  exact block_00077
                ·
                  have he : b=78 := by omega
                  subst b
                  change blockCheck caseLookup (64*78) Case1540.rowBlock00078=true
                  exact block_00078
        ·
          by_cases h85 : b<85
          ·
            by_cases h82 : b<82
            ·
              by_cases h80 : b<80
              ·
                have he : b=79 := by omega
                subst b
                change blockCheck caseLookup (64*79) Case1540.rowBlock00079=true
                exact block_00079
              ·
                by_cases h81 : b<81
                ·
                  have he : b=80 := by omega
                  subst b
                  change blockCheck caseLookup (64*80) Case1540.rowBlock00080=true
                  exact block_00080
                ·
                  have he : b=81 := by omega
                  subst b
                  change blockCheck caseLookup (64*81) Case1540.rowBlock00081=true
                  exact block_00081
            ·
              by_cases h83 : b<83
              ·
                have he : b=82 := by omega
                subst b
                change blockCheck caseLookup (64*82) Case1540.rowBlock00082=true
                exact block_00082
              ·
                by_cases h84 : b<84
                ·
                  have he : b=83 := by omega
                  subst b
                  change blockCheck caseLookup (64*83) Case1540.rowBlock00083=true
                  exact block_00083
                ·
                  have he : b=84 := by omega
                  subst b
                  change blockCheck caseLookup (64*84) Case1540.rowBlock00084=true
                  exact block_00084
          ·
            by_cases h88 : b<88
            ·
              by_cases h86 : b<86
              ·
                have he : b=85 := by omega
                subst b
                change blockCheck caseLookup (64*85) Case1540.rowBlock00085=true
                exact block_00085
              ·
                by_cases h87 : b<87
                ·
                  have he : b=86 := by omega
                  subst b
                  change blockCheck caseLookup (64*86) Case1540.rowBlock00086=true
                  exact block_00086
                ·
                  have he : b=87 := by omega
                  subst b
                  change blockCheck caseLookup (64*87) Case1540.rowBlock00087=true
                  exact block_00087
            ·
              by_cases h89 : b<89
              ·
                have he : b=88 := by omega
                subst b
                change blockCheck caseLookup (64*88) Case1540.rowBlock00088=true
                exact block_00088
              ·
                by_cases h90 : b<90
                ·
                  have he : b=89 := by omega
                  subst b
                  change blockCheck caseLookup (64*89) Case1540.rowBlock00089=true
                  exact block_00089
                ·
                  have he : b=90 := by omega
                  subst b
                  change blockCheck caseLookup (64*90) Case1540.rowBlock00090=true
                  exact block_00090
  ·
    by_cases h137 : b<137
    ·
      by_cases h114 : b<114
      ·
        by_cases h102 : b<102
        ·
          by_cases h96 : b<96
          ·
            by_cases h93 : b<93
            ·
              by_cases h92 : b<92
              ·
                have he : b=91 := by omega
                subst b
                change blockCheck caseLookup (64*91) Case1540.rowBlock00091=true
                exact block_00091
              ·
                have he : b=92 := by omega
                subst b
                change blockCheck caseLookup (64*92) Case1540.rowBlock00092=true
                exact block_00092
            ·
              by_cases h94 : b<94
              ·
                have he : b=93 := by omega
                subst b
                change blockCheck caseLookup (64*93) Case1540.rowBlock00093=true
                exact block_00093
              ·
                by_cases h95 : b<95
                ·
                  have he : b=94 := by omega
                  subst b
                  change blockCheck caseLookup (64*94) Case1540.rowBlock00094=true
                  exact block_00094
                ·
                  have he : b=95 := by omega
                  subst b
                  change blockCheck caseLookup (64*95) Case1540.rowBlock00095=true
                  exact block_00095
          ·
            by_cases h99 : b<99
            ·
              by_cases h97 : b<97
              ·
                have he : b=96 := by omega
                subst b
                change blockCheck caseLookup (64*96) Case1540.rowBlock00096=true
                exact block_00096
              ·
                by_cases h98 : b<98
                ·
                  have he : b=97 := by omega
                  subst b
                  change blockCheck caseLookup (64*97) Case1540.rowBlock00097=true
                  exact block_00097
                ·
                  have he : b=98 := by omega
                  subst b
                  change blockCheck caseLookup (64*98) Case1540.rowBlock00098=true
                  exact block_00098
            ·
              by_cases h100 : b<100
              ·
                have he : b=99 := by omega
                subst b
                change blockCheck caseLookup (64*99) Case1540.rowBlock00099=true
                exact block_00099
              ·
                by_cases h101 : b<101
                ·
                  have he : b=100 := by omega
                  subst b
                  change blockCheck caseLookup (64*100) Case1540.rowBlock00100=true
                  exact block_00100
                ·
                  have he : b=101 := by omega
                  subst b
                  change blockCheck caseLookup (64*101) Case1540.rowBlock00101=true
                  exact block_00101
        ·
          by_cases h108 : b<108
          ·
            by_cases h105 : b<105
            ·
              by_cases h103 : b<103
              ·
                have he : b=102 := by omega
                subst b
                change blockCheck caseLookup (64*102) Case1540.rowBlock00102=true
                exact block_00102
              ·
                by_cases h104 : b<104
                ·
                  have he : b=103 := by omega
                  subst b
                  change blockCheck caseLookup (64*103) Case1540.rowBlock00103=true
                  exact block_00103
                ·
                  have he : b=104 := by omega
                  subst b
                  change blockCheck caseLookup (64*104) Case1540.rowBlock00104=true
                  exact block_00104
            ·
              by_cases h106 : b<106
              ·
                have he : b=105 := by omega
                subst b
                change blockCheck caseLookup (64*105) Case1540.rowBlock00105=true
                exact block_00105
              ·
                by_cases h107 : b<107
                ·
                  have he : b=106 := by omega
                  subst b
                  change blockCheck caseLookup (64*106) Case1540.rowBlock00106=true
                  exact block_00106
                ·
                  have he : b=107 := by omega
                  subst b
                  change blockCheck caseLookup (64*107) Case1540.rowBlock00107=true
                  exact block_00107
          ·
            by_cases h111 : b<111
            ·
              by_cases h109 : b<109
              ·
                have he : b=108 := by omega
                subst b
                change blockCheck caseLookup (64*108) Case1540.rowBlock00108=true
                exact block_00108
              ·
                by_cases h110 : b<110
                ·
                  have he : b=109 := by omega
                  subst b
                  change blockCheck caseLookup (64*109) Case1540.rowBlock00109=true
                  exact block_00109
                ·
                  have he : b=110 := by omega
                  subst b
                  change blockCheck caseLookup (64*110) Case1540.rowBlock00110=true
                  exact block_00110
            ·
              by_cases h112 : b<112
              ·
                have he : b=111 := by omega
                subst b
                change blockCheck caseLookup (64*111) Case1540.rowBlock00111=true
                exact block_00111
              ·
                by_cases h113 : b<113
                ·
                  have he : b=112 := by omega
                  subst b
                  change blockCheck caseLookup (64*112) Case1540.rowBlock00112=true
                  exact block_00112
                ·
                  have he : b=113 := by omega
                  subst b
                  change blockCheck caseLookup (64*113) Case1540.rowBlock00113=true
                  exact block_00113
      ·
        by_cases h125 : b<125
        ·
          by_cases h119 : b<119
          ·
            by_cases h116 : b<116
            ·
              by_cases h115 : b<115
              ·
                have he : b=114 := by omega
                subst b
                change blockCheck caseLookup (64*114) Case1540.rowBlock00114=true
                exact block_00114
              ·
                have he : b=115 := by omega
                subst b
                change blockCheck caseLookup (64*115) Case1540.rowBlock00115=true
                exact block_00115
            ·
              by_cases h117 : b<117
              ·
                have he : b=116 := by omega
                subst b
                change blockCheck caseLookup (64*116) Case1540.rowBlock00116=true
                exact block_00116
              ·
                by_cases h118 : b<118
                ·
                  have he : b=117 := by omega
                  subst b
                  change blockCheck caseLookup (64*117) Case1540.rowBlock00117=true
                  exact block_00117
                ·
                  have he : b=118 := by omega
                  subst b
                  change blockCheck caseLookup (64*118) Case1540.rowBlock00118=true
                  exact block_00118
          ·
            by_cases h122 : b<122
            ·
              by_cases h120 : b<120
              ·
                have he : b=119 := by omega
                subst b
                change blockCheck caseLookup (64*119) Case1540.rowBlock00119=true
                exact block_00119
              ·
                by_cases h121 : b<121
                ·
                  have he : b=120 := by omega
                  subst b
                  change blockCheck caseLookup (64*120) Case1540.rowBlock00120=true
                  exact block_00120
                ·
                  have he : b=121 := by omega
                  subst b
                  change blockCheck caseLookup (64*121) Case1540.rowBlock00121=true
                  exact block_00121
            ·
              by_cases h123 : b<123
              ·
                have he : b=122 := by omega
                subst b
                change blockCheck caseLookup (64*122) Case1540.rowBlock00122=true
                exact block_00122
              ·
                by_cases h124 : b<124
                ·
                  have he : b=123 := by omega
                  subst b
                  change blockCheck caseLookup (64*123) Case1540.rowBlock00123=true
                  exact block_00123
                ·
                  have he : b=124 := by omega
                  subst b
                  change blockCheck caseLookup (64*124) Case1540.rowBlock00124=true
                  exact block_00124
        ·
          by_cases h131 : b<131
          ·
            by_cases h128 : b<128
            ·
              by_cases h126 : b<126
              ·
                have he : b=125 := by omega
                subst b
                change blockCheck caseLookup (64*125) Case1540.rowBlock00125=true
                exact block_00125
              ·
                by_cases h127 : b<127
                ·
                  have he : b=126 := by omega
                  subst b
                  change blockCheck caseLookup (64*126) Case1540.rowBlock00126=true
                  exact block_00126
                ·
                  have he : b=127 := by omega
                  subst b
                  change blockCheck caseLookup (64*127) Case1540.rowBlock00127=true
                  exact block_00127
            ·
              by_cases h129 : b<129
              ·
                have he : b=128 := by omega
                subst b
                change blockCheck caseLookup (64*128) Case1540.rowBlock00128=true
                exact block_00128
              ·
                by_cases h130 : b<130
                ·
                  have he : b=129 := by omega
                  subst b
                  change blockCheck caseLookup (64*129) Case1540.rowBlock00129=true
                  exact block_00129
                ·
                  have he : b=130 := by omega
                  subst b
                  change blockCheck caseLookup (64*130) Case1540.rowBlock00130=true
                  exact block_00130
          ·
            by_cases h134 : b<134
            ·
              by_cases h132 : b<132
              ·
                have he : b=131 := by omega
                subst b
                change blockCheck caseLookup (64*131) Case1540.rowBlock00131=true
                exact block_00131
              ·
                by_cases h133 : b<133
                ·
                  have he : b=132 := by omega
                  subst b
                  change blockCheck caseLookup (64*132) Case1540.rowBlock00132=true
                  exact block_00132
                ·
                  have he : b=133 := by omega
                  subst b
                  change blockCheck caseLookup (64*133) Case1540.rowBlock00133=true
                  exact block_00133
            ·
              by_cases h135 : b<135
              ·
                have he : b=134 := by omega
                subst b
                change blockCheck caseLookup (64*134) Case1540.rowBlock00134=true
                exact block_00134
              ·
                by_cases h136 : b<136
                ·
                  have he : b=135 := by omega
                  subst b
                  change blockCheck caseLookup (64*135) Case1540.rowBlock00135=true
                  exact block_00135
                ·
                  have he : b=136 := by omega
                  subst b
                  change blockCheck caseLookup (64*136) Case1540.rowBlock00136=true
                  exact block_00136
    ·
      by_cases h160 : b<160
      ·
        by_cases h148 : b<148
        ·
          by_cases h142 : b<142
          ·
            by_cases h139 : b<139
            ·
              by_cases h138 : b<138
              ·
                have he : b=137 := by omega
                subst b
                change blockCheck caseLookup (64*137) Case1540.rowBlock00137=true
                exact block_00137
              ·
                have he : b=138 := by omega
                subst b
                change blockCheck caseLookup (64*138) Case1540.rowBlock00138=true
                exact block_00138
            ·
              by_cases h140 : b<140
              ·
                have he : b=139 := by omega
                subst b
                change blockCheck caseLookup (64*139) Case1540.rowBlock00139=true
                exact block_00139
              ·
                by_cases h141 : b<141
                ·
                  have he : b=140 := by omega
                  subst b
                  change blockCheck caseLookup (64*140) Case1540.rowBlock00140=true
                  exact block_00140
                ·
                  have he : b=141 := by omega
                  subst b
                  change blockCheck caseLookup (64*141) Case1540.rowBlock00141=true
                  exact block_00141
          ·
            by_cases h145 : b<145
            ·
              by_cases h143 : b<143
              ·
                have he : b=142 := by omega
                subst b
                change blockCheck caseLookup (64*142) Case1540.rowBlock00142=true
                exact block_00142
              ·
                by_cases h144 : b<144
                ·
                  have he : b=143 := by omega
                  subst b
                  change blockCheck caseLookup (64*143) Case1540.rowBlock00143=true
                  exact block_00143
                ·
                  have he : b=144 := by omega
                  subst b
                  change blockCheck caseLookup (64*144) Case1540.rowBlock00144=true
                  exact block_00144
            ·
              by_cases h146 : b<146
              ·
                have he : b=145 := by omega
                subst b
                change blockCheck caseLookup (64*145) Case1540.rowBlock00145=true
                exact block_00145
              ·
                by_cases h147 : b<147
                ·
                  have he : b=146 := by omega
                  subst b
                  change blockCheck caseLookup (64*146) Case1540.rowBlock00146=true
                  exact block_00146
                ·
                  have he : b=147 := by omega
                  subst b
                  change blockCheck caseLookup (64*147) Case1540.rowBlock00147=true
                  exact block_00147
        ·
          by_cases h154 : b<154
          ·
            by_cases h151 : b<151
            ·
              by_cases h149 : b<149
              ·
                have he : b=148 := by omega
                subst b
                change blockCheck caseLookup (64*148) Case1540.rowBlock00148=true
                exact block_00148
              ·
                by_cases h150 : b<150
                ·
                  have he : b=149 := by omega
                  subst b
                  change blockCheck caseLookup (64*149) Case1540.rowBlock00149=true
                  exact block_00149
                ·
                  have he : b=150 := by omega
                  subst b
                  change blockCheck caseLookup (64*150) Case1540.rowBlock00150=true
                  exact block_00150
            ·
              by_cases h152 : b<152
              ·
                have he : b=151 := by omega
                subst b
                change blockCheck caseLookup (64*151) Case1540.rowBlock00151=true
                exact block_00151
              ·
                by_cases h153 : b<153
                ·
                  have he : b=152 := by omega
                  subst b
                  change blockCheck caseLookup (64*152) Case1540.rowBlock00152=true
                  exact block_00152
                ·
                  have he : b=153 := by omega
                  subst b
                  change blockCheck caseLookup (64*153) Case1540.rowBlock00153=true
                  exact block_00153
          ·
            by_cases h157 : b<157
            ·
              by_cases h155 : b<155
              ·
                have he : b=154 := by omega
                subst b
                change blockCheck caseLookup (64*154) Case1540.rowBlock00154=true
                exact block_00154
              ·
                by_cases h156 : b<156
                ·
                  have he : b=155 := by omega
                  subst b
                  change blockCheck caseLookup (64*155) Case1540.rowBlock00155=true
                  exact block_00155
                ·
                  have he : b=156 := by omega
                  subst b
                  change blockCheck caseLookup (64*156) Case1540.rowBlock00156=true
                  exact block_00156
            ·
              by_cases h158 : b<158
              ·
                have he : b=157 := by omega
                subst b
                change blockCheck caseLookup (64*157) Case1540.rowBlock00157=true
                exact block_00157
              ·
                by_cases h159 : b<159
                ·
                  have he : b=158 := by omega
                  subst b
                  change blockCheck caseLookup (64*158) Case1540.rowBlock00158=true
                  exact block_00158
                ·
                  have he : b=159 := by omega
                  subst b
                  change blockCheck caseLookup (64*159) Case1540.rowBlock00159=true
                  exact block_00159
      ·
        by_cases h171 : b<171
        ·
          by_cases h165 : b<165
          ·
            by_cases h162 : b<162
            ·
              by_cases h161 : b<161
              ·
                have he : b=160 := by omega
                subst b
                change blockCheck caseLookup (64*160) Case1540.rowBlock00160=true
                exact block_00160
              ·
                have he : b=161 := by omega
                subst b
                change blockCheck caseLookup (64*161) Case1540.rowBlock00161=true
                exact block_00161
            ·
              by_cases h163 : b<163
              ·
                have he : b=162 := by omega
                subst b
                change blockCheck caseLookup (64*162) Case1540.rowBlock00162=true
                exact block_00162
              ·
                by_cases h164 : b<164
                ·
                  have he : b=163 := by omega
                  subst b
                  change blockCheck caseLookup (64*163) Case1540.rowBlock00163=true
                  exact block_00163
                ·
                  have he : b=164 := by omega
                  subst b
                  change blockCheck caseLookup (64*164) Case1540.rowBlock00164=true
                  exact block_00164
          ·
            by_cases h168 : b<168
            ·
              by_cases h166 : b<166
              ·
                have he : b=165 := by omega
                subst b
                change blockCheck caseLookup (64*165) Case1540.rowBlock00165=true
                exact block_00165
              ·
                by_cases h167 : b<167
                ·
                  have he : b=166 := by omega
                  subst b
                  change blockCheck caseLookup (64*166) Case1540.rowBlock00166=true
                  exact block_00166
                ·
                  have he : b=167 := by omega
                  subst b
                  change blockCheck caseLookup (64*167) Case1540.rowBlock00167=true
                  exact block_00167
            ·
              by_cases h169 : b<169
              ·
                have he : b=168 := by omega
                subst b
                change blockCheck caseLookup (64*168) Case1540.rowBlock00168=true
                exact block_00168
              ·
                by_cases h170 : b<170
                ·
                  have he : b=169 := by omega
                  subst b
                  change blockCheck caseLookup (64*169) Case1540.rowBlock00169=true
                  exact block_00169
                ·
                  have he : b=170 := by omega
                  subst b
                  change blockCheck caseLookup (64*170) Case1540.rowBlock00170=true
                  exact block_00170
        ·
          by_cases h177 : b<177
          ·
            by_cases h174 : b<174
            ·
              by_cases h172 : b<172
              ·
                have he : b=171 := by omega
                subst b
                change blockCheck caseLookup (64*171) Case1540.rowBlock00171=true
                exact block_00171
              ·
                by_cases h173 : b<173
                ·
                  have he : b=172 := by omega
                  subst b
                  change blockCheck caseLookup (64*172) Case1540.rowBlock00172=true
                  exact block_00172
                ·
                  have he : b=173 := by omega
                  subst b
                  change blockCheck caseLookup (64*173) Case1540.rowBlock00173=true
                  exact block_00173
            ·
              by_cases h175 : b<175
              ·
                have he : b=174 := by omega
                subst b
                change blockCheck caseLookup (64*174) Case1540.rowBlock00174=true
                exact block_00174
              ·
                by_cases h176 : b<176
                ·
                  have he : b=175 := by omega
                  subst b
                  change blockCheck caseLookup (64*175) Case1540.rowBlock00175=true
                  exact block_00175
                ·
                  have he : b=176 := by omega
                  subst b
                  change blockCheck caseLookup (64*176) Case1540.rowBlock00176=true
                  exact block_00176
          ·
            by_cases h180 : b<180
            ·
              by_cases h178 : b<178
              ·
                have he : b=177 := by omega
                subst b
                change blockCheck caseLookup (64*177) Case1540.rowBlock00177=true
                exact block_00177
              ·
                by_cases h179 : b<179
                ·
                  have he : b=178 := by omega
                  subst b
                  change blockCheck caseLookup (64*178) Case1540.rowBlock00178=true
                  exact block_00178
                ·
                  have he : b=179 := by omega
                  subst b
                  change blockCheck caseLookup (64*179) Case1540.rowBlock00179=true
                  exact block_00179
            ·
              by_cases h181 : b<181
              ·
                have he : b=180 := by omega
                subst b
                change blockCheck caseLookup (64*180) Case1540.rowBlock00180=true
                exact block_00180
              ·
                by_cases h182 : b<182
                ·
                  have he : b=181 := by omega
                  subst b
                  change blockCheck caseLookup (64*181) Case1540.rowBlock00181=true
                  exact block_00181
                ·
                  have he : b=182 := by omega
                  subst b
                  change blockCheck caseLookup (64*182) Case1540.rowBlock00182=true
                  exact block_00182
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1540.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1540.nodeCount Case1540.getRow Case1540.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1540.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1540.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1540.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1540
namespace TanukiP62.OutputGraphBranchCover.SplitCase1541
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1541.nodeCount Case1541.getRow Case1541.getWeight
theorem root_bound : Case1541.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1541.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1541.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1541.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1541.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1541.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1541.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1541.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1541.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1541.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1541.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1541.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case1541.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case1541.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case1541.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case1541.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case1541.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case1541.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case1541.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case1541.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case1541.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case1541.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case1541.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case1541.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case1541.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case1541.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case1541.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case1541.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case1541.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1541.rowBlock b)=true := by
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
          change blockCheck caseLookup (64*0) Case1541.rowBlock00000=true
          exact block_00000
        ·
          have he : b=1 := by omega
          subst b
          change blockCheck caseLookup (64*1) Case1541.rowBlock00001=true
          exact block_00001
      ·
        by_cases h3 : b<3
        ·
          have he : b=2 := by omega
          subst b
          change blockCheck caseLookup (64*2) Case1541.rowBlock00002=true
          exact block_00002
        ·
          by_cases h4 : b<4
          ·
            have he : b=3 := by omega
            subst b
            change blockCheck caseLookup (64*3) Case1541.rowBlock00003=true
            exact block_00003
          ·
            have he : b=4 := by omega
            subst b
            change blockCheck caseLookup (64*4) Case1541.rowBlock00004=true
            exact block_00004
    ·
      by_cases h8 : b<8
      ·
        by_cases h6 : b<6
        ·
          have he : b=5 := by omega
          subst b
          change blockCheck caseLookup (64*5) Case1541.rowBlock00005=true
          exact block_00005
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change blockCheck caseLookup (64*6) Case1541.rowBlock00006=true
            exact block_00006
          ·
            have he : b=7 := by omega
            subst b
            change blockCheck caseLookup (64*7) Case1541.rowBlock00007=true
            exact block_00007
      ·
        by_cases h9 : b<9
        ·
          have he : b=8 := by omega
          subst b
          change blockCheck caseLookup (64*8) Case1541.rowBlock00008=true
          exact block_00008
        ·
          by_cases h10 : b<10
          ·
            have he : b=9 := by omega
            subst b
            change blockCheck caseLookup (64*9) Case1541.rowBlock00009=true
            exact block_00009
          ·
            have he : b=10 := by omega
            subst b
            change blockCheck caseLookup (64*10) Case1541.rowBlock00010=true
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
          change blockCheck caseLookup (64*11) Case1541.rowBlock00011=true
          exact block_00011
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change blockCheck caseLookup (64*12) Case1541.rowBlock00012=true
            exact block_00012
          ·
            have he : b=13 := by omega
            subst b
            change blockCheck caseLookup (64*13) Case1541.rowBlock00013=true
            exact block_00013
      ·
        by_cases h15 : b<15
        ·
          have he : b=14 := by omega
          subst b
          change blockCheck caseLookup (64*14) Case1541.rowBlock00014=true
          exact block_00014
        ·
          by_cases h16 : b<16
          ·
            have he : b=15 := by omega
            subst b
            change blockCheck caseLookup (64*15) Case1541.rowBlock00015=true
            exact block_00015
          ·
            have he : b=16 := by omega
            subst b
            change blockCheck caseLookup (64*16) Case1541.rowBlock00016=true
            exact block_00016
    ·
      by_cases h20 : b<20
      ·
        by_cases h18 : b<18
        ·
          have he : b=17 := by omega
          subst b
          change blockCheck caseLookup (64*17) Case1541.rowBlock00017=true
          exact block_00017
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change blockCheck caseLookup (64*18) Case1541.rowBlock00018=true
            exact block_00018
          ·
            have he : b=19 := by omega
            subst b
            change blockCheck caseLookup (64*19) Case1541.rowBlock00019=true
            exact block_00019
      ·
        by_cases h21 : b<21
        ·
          have he : b=20 := by omega
          subst b
          change blockCheck caseLookup (64*20) Case1541.rowBlock00020=true
          exact block_00020
        ·
          by_cases h22 : b<22
          ·
            have he : b=21 := by omega
            subst b
            change blockCheck caseLookup (64*21) Case1541.rowBlock00021=true
            exact block_00021
          ·
            have he : b=22 := by omega
            subst b
            change blockCheck caseLookup (64*22) Case1541.rowBlock00022=true
            exact block_00022
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1541.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1541.nodeCount Case1541.getRow Case1541.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1541.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1541.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1541.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1541
namespace TanukiP62.OutputGraphBranchCover.SplitCase1542
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1542.nodeCount Case1542.getRow Case1542.getWeight
theorem root_bound : Case1542.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1542.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1542.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1542.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1542.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1542.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1542.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1542.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1542.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1542.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1542.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1542.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1542.rowBlock b)=true := by
  change b<6 at hb
  by_cases h3 : b<3
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case1542.rowBlock00000=true
      exact block_00000
    ·
      by_cases h2 : b<2
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck caseLookup (64*1) Case1542.rowBlock00001=true
        exact block_00001
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck caseLookup (64*2) Case1542.rowBlock00002=true
        exact block_00002
  ·
    by_cases h4 : b<4
    ·
      have he : b=3 := by omega
      subst b
      change blockCheck caseLookup (64*3) Case1542.rowBlock00003=true
      exact block_00003
    ·
      by_cases h5 : b<5
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case1542.rowBlock00004=true
        exact block_00004
      ·
        have he : b=5 := by omega
        subst b
        change blockCheck caseLookup (64*5) Case1542.rowBlock00005=true
        exact block_00005
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1542.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1542.nodeCount Case1542.getRow Case1542.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1542.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1542.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1542.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1542
namespace TanukiP62.OutputGraphBranchCover.SplitCase1543
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1543.nodeCount Case1543.getRow Case1543.getWeight
theorem root_bound : Case1543.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1543.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1543.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1543.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1543.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1543.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1543.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1543.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1543.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1543.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1543.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1543.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1543.rowBlock b)=true := by
  change b<6 at hb
  by_cases h3 : b<3
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case1543.rowBlock00000=true
      exact block_00000
    ·
      by_cases h2 : b<2
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck caseLookup (64*1) Case1543.rowBlock00001=true
        exact block_00001
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck caseLookup (64*2) Case1543.rowBlock00002=true
        exact block_00002
  ·
    by_cases h4 : b<4
    ·
      have he : b=3 := by omega
      subst b
      change blockCheck caseLookup (64*3) Case1543.rowBlock00003=true
      exact block_00003
    ·
      by_cases h5 : b<5
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case1543.rowBlock00004=true
        exact block_00004
      ·
        have he : b=5 := by omega
        subst b
        change blockCheck caseLookup (64*5) Case1543.rowBlock00005=true
        exact block_00005
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1543.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1543.nodeCount Case1543.getRow Case1543.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1543.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1543.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1543.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1543
end
