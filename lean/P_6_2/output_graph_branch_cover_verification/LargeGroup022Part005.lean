import P_6_2.output_graph_branch_cover_verification.CaseExclusion
import P_6_2.output_graph_branch_cover_verification.Case1448
import P_6_2.output_graph_branch_cover_verification.Case1448WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1449
import P_6_2.output_graph_branch_cover_verification.Case1449WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1450
import P_6_2.output_graph_branch_cover_verification.Case1450WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1451
import P_6_2.output_graph_branch_cover_verification.Case1451WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1452
import P_6_2.output_graph_branch_cover_verification.Case1452WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1453
import P_6_2.output_graph_branch_cover_verification.Case1453WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1454
import P_6_2.output_graph_branch_cover_verification.Case1454WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1455
import P_6_2.output_graph_branch_cover_verification.Case1455WeightBinding
open TanukiP62.BooleanField TanukiP62.DistinctOutputProfile TanukiP62.OutputGraphSymmetry
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace TanukiP62.OutputGraphBranchCover.SplitCase1448
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1448.nodeCount Case1448.getRow Case1448.getWeight
theorem root_bound : Case1448.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1448.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1448.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1448.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1448.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1448.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1448.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1448.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1448.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1448.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1448.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1448.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1448.rowBlock b)=true := by
  change b<6 at hb
  by_cases h3 : b<3
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case1448.rowBlock00000=true
      exact block_00000
    ·
      by_cases h2 : b<2
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck caseLookup (64*1) Case1448.rowBlock00001=true
        exact block_00001
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck caseLookup (64*2) Case1448.rowBlock00002=true
        exact block_00002
  ·
    by_cases h4 : b<4
    ·
      have he : b=3 := by omega
      subst b
      change blockCheck caseLookup (64*3) Case1448.rowBlock00003=true
      exact block_00003
    ·
      by_cases h5 : b<5
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case1448.rowBlock00004=true
        exact block_00004
      ·
        have he : b=5 := by omega
        subst b
        change blockCheck caseLookup (64*5) Case1448.rowBlock00005=true
        exact block_00005
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1448.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1448.nodeCount Case1448.getRow Case1448.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1448.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1448.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1448.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1448
namespace TanukiP62.OutputGraphBranchCover.SplitCase1449
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1449.nodeCount Case1449.getRow Case1449.getWeight
theorem root_bound : Case1449.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1449.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1449.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1449.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1449.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1449.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1449.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1449.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1449.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1449.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1449.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1449.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1449.rowBlock b)=true := by
  change b<6 at hb
  by_cases h3 : b<3
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case1449.rowBlock00000=true
      exact block_00000
    ·
      by_cases h2 : b<2
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck caseLookup (64*1) Case1449.rowBlock00001=true
        exact block_00001
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck caseLookup (64*2) Case1449.rowBlock00002=true
        exact block_00002
  ·
    by_cases h4 : b<4
    ·
      have he : b=3 := by omega
      subst b
      change blockCheck caseLookup (64*3) Case1449.rowBlock00003=true
      exact block_00003
    ·
      by_cases h5 : b<5
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case1449.rowBlock00004=true
        exact block_00004
      ·
        have he : b=5 := by omega
        subst b
        change blockCheck caseLookup (64*5) Case1449.rowBlock00005=true
        exact block_00005
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1449.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1449.nodeCount Case1449.getRow Case1449.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1449.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1449.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1449.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1449
namespace TanukiP62.OutputGraphBranchCover.SplitCase1450
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1450.nodeCount Case1450.getRow Case1450.getWeight
theorem root_bound : Case1450.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1450.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1450.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1450.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1450.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1450.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1450.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1450.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1450.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1450.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1450.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1450.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case1450.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case1450.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case1450.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case1450.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case1450.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case1450.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case1450.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case1450.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case1450.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case1450.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case1450.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case1450.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case1450.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case1450.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case1450.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case1450.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case1450.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1450.rowBlock b)=true := by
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
          change blockCheck caseLookup (64*0) Case1450.rowBlock00000=true
          exact block_00000
        ·
          have he : b=1 := by omega
          subst b
          change blockCheck caseLookup (64*1) Case1450.rowBlock00001=true
          exact block_00001
      ·
        by_cases h3 : b<3
        ·
          have he : b=2 := by omega
          subst b
          change blockCheck caseLookup (64*2) Case1450.rowBlock00002=true
          exact block_00002
        ·
          by_cases h4 : b<4
          ·
            have he : b=3 := by omega
            subst b
            change blockCheck caseLookup (64*3) Case1450.rowBlock00003=true
            exact block_00003
          ·
            have he : b=4 := by omega
            subst b
            change blockCheck caseLookup (64*4) Case1450.rowBlock00004=true
            exact block_00004
    ·
      by_cases h8 : b<8
      ·
        by_cases h6 : b<6
        ·
          have he : b=5 := by omega
          subst b
          change blockCheck caseLookup (64*5) Case1450.rowBlock00005=true
          exact block_00005
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change blockCheck caseLookup (64*6) Case1450.rowBlock00006=true
            exact block_00006
          ·
            have he : b=7 := by omega
            subst b
            change blockCheck caseLookup (64*7) Case1450.rowBlock00007=true
            exact block_00007
      ·
        by_cases h9 : b<9
        ·
          have he : b=8 := by omega
          subst b
          change blockCheck caseLookup (64*8) Case1450.rowBlock00008=true
          exact block_00008
        ·
          by_cases h10 : b<10
          ·
            have he : b=9 := by omega
            subst b
            change blockCheck caseLookup (64*9) Case1450.rowBlock00009=true
            exact block_00009
          ·
            have he : b=10 := by omega
            subst b
            change blockCheck caseLookup (64*10) Case1450.rowBlock00010=true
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
          change blockCheck caseLookup (64*11) Case1450.rowBlock00011=true
          exact block_00011
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change blockCheck caseLookup (64*12) Case1450.rowBlock00012=true
            exact block_00012
          ·
            have he : b=13 := by omega
            subst b
            change blockCheck caseLookup (64*13) Case1450.rowBlock00013=true
            exact block_00013
      ·
        by_cases h15 : b<15
        ·
          have he : b=14 := by omega
          subst b
          change blockCheck caseLookup (64*14) Case1450.rowBlock00014=true
          exact block_00014
        ·
          by_cases h16 : b<16
          ·
            have he : b=15 := by omega
            subst b
            change blockCheck caseLookup (64*15) Case1450.rowBlock00015=true
            exact block_00015
          ·
            have he : b=16 := by omega
            subst b
            change blockCheck caseLookup (64*16) Case1450.rowBlock00016=true
            exact block_00016
    ·
      by_cases h20 : b<20
      ·
        by_cases h18 : b<18
        ·
          have he : b=17 := by omega
          subst b
          change blockCheck caseLookup (64*17) Case1450.rowBlock00017=true
          exact block_00017
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change blockCheck caseLookup (64*18) Case1450.rowBlock00018=true
            exact block_00018
          ·
            have he : b=19 := by omega
            subst b
            change blockCheck caseLookup (64*19) Case1450.rowBlock00019=true
            exact block_00019
      ·
        by_cases h21 : b<21
        ·
          have he : b=20 := by omega
          subst b
          change blockCheck caseLookup (64*20) Case1450.rowBlock00020=true
          exact block_00020
        ·
          by_cases h22 : b<22
          ·
            have he : b=21 := by omega
            subst b
            change blockCheck caseLookup (64*21) Case1450.rowBlock00021=true
            exact block_00021
          ·
            have he : b=22 := by omega
            subst b
            change blockCheck caseLookup (64*22) Case1450.rowBlock00022=true
            exact block_00022
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1450.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1450.nodeCount Case1450.getRow Case1450.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1450.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1450.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1450.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1450
namespace TanukiP62.OutputGraphBranchCover.SplitCase1451
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1451.nodeCount Case1451.getRow Case1451.getWeight
theorem root_bound : Case1451.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1451.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1451.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1451.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1451.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1451.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1451.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1451.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1451.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1451.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1451.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1451.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case1451.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case1451.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case1451.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case1451.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case1451.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case1451.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case1451.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case1451.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case1451.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case1451.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case1451.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case1451.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case1451.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case1451.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case1451.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case1451.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case1451.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case1451.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case1451.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case1451.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case1451.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case1451.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case1451.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case1451.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case1451.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem block_00031 : blockCheck caseLookup 1984 Case1451.rowBlock00031=true := by decide +kernel
#print axioms block_00031
theorem block_00032 : blockCheck caseLookup 2048 Case1451.rowBlock00032=true := by decide +kernel
#print axioms block_00032
theorem block_00033 : blockCheck caseLookup 2112 Case1451.rowBlock00033=true := by decide +kernel
#print axioms block_00033
theorem block_00034 : blockCheck caseLookup 2176 Case1451.rowBlock00034=true := by decide +kernel
#print axioms block_00034
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1451.rowBlock b)=true := by
  change b<35 at hb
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
            change blockCheck caseLookup (64*0) Case1451.rowBlock00000=true
            exact block_00000
          ·
            have he : b=1 := by omega
            subst b
            change blockCheck caseLookup (64*1) Case1451.rowBlock00001=true
            exact block_00001
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change blockCheck caseLookup (64*2) Case1451.rowBlock00002=true
            exact block_00002
          ·
            have he : b=3 := by omega
            subst b
            change blockCheck caseLookup (64*3) Case1451.rowBlock00003=true
            exact block_00003
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change blockCheck caseLookup (64*4) Case1451.rowBlock00004=true
            exact block_00004
          ·
            have he : b=5 := by omega
            subst b
            change blockCheck caseLookup (64*5) Case1451.rowBlock00005=true
            exact block_00005
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change blockCheck caseLookup (64*6) Case1451.rowBlock00006=true
            exact block_00006
          ·
            have he : b=7 := by omega
            subst b
            change blockCheck caseLookup (64*7) Case1451.rowBlock00007=true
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
            change blockCheck caseLookup (64*8) Case1451.rowBlock00008=true
            exact block_00008
          ·
            have he : b=9 := by omega
            subst b
            change blockCheck caseLookup (64*9) Case1451.rowBlock00009=true
            exact block_00009
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change blockCheck caseLookup (64*10) Case1451.rowBlock00010=true
            exact block_00010
          ·
            have he : b=11 := by omega
            subst b
            change blockCheck caseLookup (64*11) Case1451.rowBlock00011=true
            exact block_00011
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change blockCheck caseLookup (64*12) Case1451.rowBlock00012=true
            exact block_00012
          ·
            have he : b=13 := by omega
            subst b
            change blockCheck caseLookup (64*13) Case1451.rowBlock00013=true
            exact block_00013
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change blockCheck caseLookup (64*14) Case1451.rowBlock00014=true
            exact block_00014
          ·
            by_cases h16 : b<16
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck caseLookup (64*15) Case1451.rowBlock00015=true
              exact block_00015
            ·
              have he : b=16 := by omega
              subst b
              change blockCheck caseLookup (64*16) Case1451.rowBlock00016=true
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
            change blockCheck caseLookup (64*17) Case1451.rowBlock00017=true
            exact block_00017
          ·
            have he : b=18 := by omega
            subst b
            change blockCheck caseLookup (64*18) Case1451.rowBlock00018=true
            exact block_00018
        ·
          by_cases h20 : b<20
          ·
            have he : b=19 := by omega
            subst b
            change blockCheck caseLookup (64*19) Case1451.rowBlock00019=true
            exact block_00019
          ·
            have he : b=20 := by omega
            subst b
            change blockCheck caseLookup (64*20) Case1451.rowBlock00020=true
            exact block_00020
      ·
        by_cases h23 : b<23
        ·
          by_cases h22 : b<22
          ·
            have he : b=21 := by omega
            subst b
            change blockCheck caseLookup (64*21) Case1451.rowBlock00021=true
            exact block_00021
          ·
            have he : b=22 := by omega
            subst b
            change blockCheck caseLookup (64*22) Case1451.rowBlock00022=true
            exact block_00022
        ·
          by_cases h24 : b<24
          ·
            have he : b=23 := by omega
            subst b
            change blockCheck caseLookup (64*23) Case1451.rowBlock00023=true
            exact block_00023
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck caseLookup (64*24) Case1451.rowBlock00024=true
              exact block_00024
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck caseLookup (64*25) Case1451.rowBlock00025=true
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
            change blockCheck caseLookup (64*26) Case1451.rowBlock00026=true
            exact block_00026
          ·
            have he : b=27 := by omega
            subst b
            change blockCheck caseLookup (64*27) Case1451.rowBlock00027=true
            exact block_00027
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change blockCheck caseLookup (64*28) Case1451.rowBlock00028=true
            exact block_00028
          ·
            have he : b=29 := by omega
            subst b
            change blockCheck caseLookup (64*29) Case1451.rowBlock00029=true
            exact block_00029
      ·
        by_cases h32 : b<32
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change blockCheck caseLookup (64*30) Case1451.rowBlock00030=true
            exact block_00030
          ·
            have he : b=31 := by omega
            subst b
            change blockCheck caseLookup (64*31) Case1451.rowBlock00031=true
            exact block_00031
        ·
          by_cases h33 : b<33
          ·
            have he : b=32 := by omega
            subst b
            change blockCheck caseLookup (64*32) Case1451.rowBlock00032=true
            exact block_00032
          ·
            by_cases h34 : b<34
            ·
              have he : b=33 := by omega
              subst b
              change blockCheck caseLookup (64*33) Case1451.rowBlock00033=true
              exact block_00033
            ·
              have he : b=34 := by omega
              subst b
              change blockCheck caseLookup (64*34) Case1451.rowBlock00034=true
              exact block_00034
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1451.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1451.nodeCount Case1451.getRow Case1451.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1451.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1451.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1451.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1451
namespace TanukiP62.OutputGraphBranchCover.SplitCase1452
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1452.nodeCount Case1452.getRow Case1452.getWeight
theorem root_bound : Case1452.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1452.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1452.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1452.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1452.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1452.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1452.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1452.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1452.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1452.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1452.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1452.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1452.rowBlock b)=true := by
  change b<6 at hb
  by_cases h3 : b<3
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case1452.rowBlock00000=true
      exact block_00000
    ·
      by_cases h2 : b<2
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck caseLookup (64*1) Case1452.rowBlock00001=true
        exact block_00001
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck caseLookup (64*2) Case1452.rowBlock00002=true
        exact block_00002
  ·
    by_cases h4 : b<4
    ·
      have he : b=3 := by omega
      subst b
      change blockCheck caseLookup (64*3) Case1452.rowBlock00003=true
      exact block_00003
    ·
      by_cases h5 : b<5
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case1452.rowBlock00004=true
        exact block_00004
      ·
        have he : b=5 := by omega
        subst b
        change blockCheck caseLookup (64*5) Case1452.rowBlock00005=true
        exact block_00005
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1452.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1452.nodeCount Case1452.getRow Case1452.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1452.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1452.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1452.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1452
namespace TanukiP62.OutputGraphBranchCover.SplitCase1453
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1453.nodeCount Case1453.getRow Case1453.getWeight
theorem root_bound : Case1453.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1453.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1453.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1453.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1453.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1453.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1453.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1453.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1453.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1453.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1453.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1453.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1453.rowBlock b)=true := by
  change b<6 at hb
  by_cases h3 : b<3
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case1453.rowBlock00000=true
      exact block_00000
    ·
      by_cases h2 : b<2
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck caseLookup (64*1) Case1453.rowBlock00001=true
        exact block_00001
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck caseLookup (64*2) Case1453.rowBlock00002=true
        exact block_00002
  ·
    by_cases h4 : b<4
    ·
      have he : b=3 := by omega
      subst b
      change blockCheck caseLookup (64*3) Case1453.rowBlock00003=true
      exact block_00003
    ·
      by_cases h5 : b<5
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case1453.rowBlock00004=true
        exact block_00004
      ·
        have he : b=5 := by omega
        subst b
        change blockCheck caseLookup (64*5) Case1453.rowBlock00005=true
        exact block_00005
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1453.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1453.nodeCount Case1453.getRow Case1453.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1453.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1453.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1453.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1453
namespace TanukiP62.OutputGraphBranchCover.SplitCase1454
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1454.nodeCount Case1454.getRow Case1454.getWeight
theorem root_bound : Case1454.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1454.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1454.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1454.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1454.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1454.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1454.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1454.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1454.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1454.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1454.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1454.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1454.rowBlock b)=true := by
  change b<6 at hb
  by_cases h3 : b<3
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case1454.rowBlock00000=true
      exact block_00000
    ·
      by_cases h2 : b<2
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck caseLookup (64*1) Case1454.rowBlock00001=true
        exact block_00001
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck caseLookup (64*2) Case1454.rowBlock00002=true
        exact block_00002
  ·
    by_cases h4 : b<4
    ·
      have he : b=3 := by omega
      subst b
      change blockCheck caseLookup (64*3) Case1454.rowBlock00003=true
      exact block_00003
    ·
      by_cases h5 : b<5
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case1454.rowBlock00004=true
        exact block_00004
      ·
        have he : b=5 := by omega
        subst b
        change blockCheck caseLookup (64*5) Case1454.rowBlock00005=true
        exact block_00005
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1454.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1454.nodeCount Case1454.getRow Case1454.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1454.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1454.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1454.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1454
namespace TanukiP62.OutputGraphBranchCover.SplitCase1455
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1455.nodeCount Case1455.getRow Case1455.getWeight
theorem root_bound : Case1455.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1455.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1455.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1455.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1455.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1455.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1455.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1455.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1455.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1455.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1455.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1455.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1455.rowBlock b)=true := by
  change b<6 at hb
  by_cases h3 : b<3
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case1455.rowBlock00000=true
      exact block_00000
    ·
      by_cases h2 : b<2
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck caseLookup (64*1) Case1455.rowBlock00001=true
        exact block_00001
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck caseLookup (64*2) Case1455.rowBlock00002=true
        exact block_00002
  ·
    by_cases h4 : b<4
    ·
      have he : b=3 := by omega
      subst b
      change blockCheck caseLookup (64*3) Case1455.rowBlock00003=true
      exact block_00003
    ·
      by_cases h5 : b<5
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case1455.rowBlock00004=true
        exact block_00004
      ·
        have he : b=5 := by omega
        subst b
        change blockCheck caseLookup (64*5) Case1455.rowBlock00005=true
        exact block_00005
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1455.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1455.nodeCount Case1455.getRow Case1455.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1455.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1455.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1455.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1455
end
