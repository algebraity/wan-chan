import P_6_2.output_graph_branch_cover_verification.CaseExclusion
import P_6_2.output_graph_branch_cover_verification.Case1984
import P_6_2.output_graph_branch_cover_verification.Case1984WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1985
import P_6_2.output_graph_branch_cover_verification.Case1985WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1986
import P_6_2.output_graph_branch_cover_verification.Case1986WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1987
import P_6_2.output_graph_branch_cover_verification.Case1987WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1988
import P_6_2.output_graph_branch_cover_verification.Case1988WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1989
import P_6_2.output_graph_branch_cover_verification.Case1989WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1990
import P_6_2.output_graph_branch_cover_verification.Case1990WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1991
import P_6_2.output_graph_branch_cover_verification.Case1991WeightBinding
open TanukiP62.BooleanField TanukiP62.DistinctOutputProfile TanukiP62.OutputGraphSymmetry
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace TanukiP62.OutputGraphBranchCover.SplitCase1984
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1984.nodeCount Case1984.getRow Case1984.getWeight
theorem root_bound : Case1984.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1984.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1984.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1984.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1984.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1984.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1984.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1984.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1984.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1984.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1984.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1984.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case1984.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case1984.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case1984.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case1984.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case1984.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case1984.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case1984.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case1984.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case1984.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case1984.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case1984.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case1984.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case1984.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case1984.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case1984.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case1984.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case1984.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case1984.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case1984.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case1984.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1984.rowBlock b)=true := by
  change b<26 at hb
  by_cases h13 : b<13
  ·
    by_cases h6 : b<6
    ·
      by_cases h3 : b<3
      ·
        by_cases h1 : b<1
        ·
          have he : b=0 := by omega
          subst b
          change blockCheck caseLookup (64*0) Case1984.rowBlock00000=true
          exact block_00000
        ·
          by_cases h2 : b<2
          ·
            have he : b=1 := by omega
            subst b
            change blockCheck caseLookup (64*1) Case1984.rowBlock00001=true
            exact block_00001
          ·
            have he : b=2 := by omega
            subst b
            change blockCheck caseLookup (64*2) Case1984.rowBlock00002=true
            exact block_00002
      ·
        by_cases h4 : b<4
        ·
          have he : b=3 := by omega
          subst b
          change blockCheck caseLookup (64*3) Case1984.rowBlock00003=true
          exact block_00003
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change blockCheck caseLookup (64*4) Case1984.rowBlock00004=true
            exact block_00004
          ·
            have he : b=5 := by omega
            subst b
            change blockCheck caseLookup (64*5) Case1984.rowBlock00005=true
            exact block_00005
    ·
      by_cases h9 : b<9
      ·
        by_cases h7 : b<7
        ·
          have he : b=6 := by omega
          subst b
          change blockCheck caseLookup (64*6) Case1984.rowBlock00006=true
          exact block_00006
        ·
          by_cases h8 : b<8
          ·
            have he : b=7 := by omega
            subst b
            change blockCheck caseLookup (64*7) Case1984.rowBlock00007=true
            exact block_00007
          ·
            have he : b=8 := by omega
            subst b
            change blockCheck caseLookup (64*8) Case1984.rowBlock00008=true
            exact block_00008
      ·
        by_cases h11 : b<11
        ·
          by_cases h10 : b<10
          ·
            have he : b=9 := by omega
            subst b
            change blockCheck caseLookup (64*9) Case1984.rowBlock00009=true
            exact block_00009
          ·
            have he : b=10 := by omega
            subst b
            change blockCheck caseLookup (64*10) Case1984.rowBlock00010=true
            exact block_00010
        ·
          by_cases h12 : b<12
          ·
            have he : b=11 := by omega
            subst b
            change blockCheck caseLookup (64*11) Case1984.rowBlock00011=true
            exact block_00011
          ·
            have he : b=12 := by omega
            subst b
            change blockCheck caseLookup (64*12) Case1984.rowBlock00012=true
            exact block_00012
  ·
    by_cases h19 : b<19
    ·
      by_cases h16 : b<16
      ·
        by_cases h14 : b<14
        ·
          have he : b=13 := by omega
          subst b
          change blockCheck caseLookup (64*13) Case1984.rowBlock00013=true
          exact block_00013
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change blockCheck caseLookup (64*14) Case1984.rowBlock00014=true
            exact block_00014
          ·
            have he : b=15 := by omega
            subst b
            change blockCheck caseLookup (64*15) Case1984.rowBlock00015=true
            exact block_00015
      ·
        by_cases h17 : b<17
        ·
          have he : b=16 := by omega
          subst b
          change blockCheck caseLookup (64*16) Case1984.rowBlock00016=true
          exact block_00016
        ·
          by_cases h18 : b<18
          ·
            have he : b=17 := by omega
            subst b
            change blockCheck caseLookup (64*17) Case1984.rowBlock00017=true
            exact block_00017
          ·
            have he : b=18 := by omega
            subst b
            change blockCheck caseLookup (64*18) Case1984.rowBlock00018=true
            exact block_00018
    ·
      by_cases h22 : b<22
      ·
        by_cases h20 : b<20
        ·
          have he : b=19 := by omega
          subst b
          change blockCheck caseLookup (64*19) Case1984.rowBlock00019=true
          exact block_00019
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change blockCheck caseLookup (64*20) Case1984.rowBlock00020=true
            exact block_00020
          ·
            have he : b=21 := by omega
            subst b
            change blockCheck caseLookup (64*21) Case1984.rowBlock00021=true
            exact block_00021
      ·
        by_cases h24 : b<24
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change blockCheck caseLookup (64*22) Case1984.rowBlock00022=true
            exact block_00022
          ·
            have he : b=23 := by omega
            subst b
            change blockCheck caseLookup (64*23) Case1984.rowBlock00023=true
            exact block_00023
        ·
          by_cases h25 : b<25
          ·
            have he : b=24 := by omega
            subst b
            change blockCheck caseLookup (64*24) Case1984.rowBlock00024=true
            exact block_00024
          ·
            have he : b=25 := by omega
            subst b
            change blockCheck caseLookup (64*25) Case1984.rowBlock00025=true
            exact block_00025
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1984.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1984.nodeCount Case1984.getRow Case1984.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1984.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1984.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1984.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1984
namespace TanukiP62.OutputGraphBranchCover.SplitCase1985
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1985.nodeCount Case1985.getRow Case1985.getWeight
theorem root_bound : Case1985.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1985.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1985.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1985.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1985.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1985.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1985.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1985.rowBlock b)=true := by
  change b<1 at hb
  have he : b=0 := by omega
  subst b
  change blockCheck caseLookup (64*0) Case1985.rowBlock00000=true
  exact block_00000
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1985.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1985.nodeCount Case1985.getRow Case1985.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1985.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1985.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1985.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1985
namespace TanukiP62.OutputGraphBranchCover.SplitCase1986
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1986.nodeCount Case1986.getRow Case1986.getWeight
theorem root_bound : Case1986.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1986.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1986.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1986.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1986.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1986.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1986.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1986.rowBlock b)=true := by
  change b<1 at hb
  have he : b=0 := by omega
  subst b
  change blockCheck caseLookup (64*0) Case1986.rowBlock00000=true
  exact block_00000
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1986.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1986.nodeCount Case1986.getRow Case1986.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1986.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1986.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1986.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1986
namespace TanukiP62.OutputGraphBranchCover.SplitCase1987
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1987.nodeCount Case1987.getRow Case1987.getWeight
theorem root_bound : Case1987.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1987.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1987.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1987.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1987.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1987.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1987.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1987.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1987.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1987.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1987.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1987.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case1987.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case1987.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case1987.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case1987.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case1987.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case1987.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case1987.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case1987.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case1987.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case1987.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case1987.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case1987.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case1987.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case1987.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case1987.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case1987.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case1987.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case1987.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case1987.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case1987.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1987.rowBlock b)=true := by
  change b<26 at hb
  by_cases h13 : b<13
  ·
    by_cases h6 : b<6
    ·
      by_cases h3 : b<3
      ·
        by_cases h1 : b<1
        ·
          have he : b=0 := by omega
          subst b
          change blockCheck caseLookup (64*0) Case1987.rowBlock00000=true
          exact block_00000
        ·
          by_cases h2 : b<2
          ·
            have he : b=1 := by omega
            subst b
            change blockCheck caseLookup (64*1) Case1987.rowBlock00001=true
            exact block_00001
          ·
            have he : b=2 := by omega
            subst b
            change blockCheck caseLookup (64*2) Case1987.rowBlock00002=true
            exact block_00002
      ·
        by_cases h4 : b<4
        ·
          have he : b=3 := by omega
          subst b
          change blockCheck caseLookup (64*3) Case1987.rowBlock00003=true
          exact block_00003
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change blockCheck caseLookup (64*4) Case1987.rowBlock00004=true
            exact block_00004
          ·
            have he : b=5 := by omega
            subst b
            change blockCheck caseLookup (64*5) Case1987.rowBlock00005=true
            exact block_00005
    ·
      by_cases h9 : b<9
      ·
        by_cases h7 : b<7
        ·
          have he : b=6 := by omega
          subst b
          change blockCheck caseLookup (64*6) Case1987.rowBlock00006=true
          exact block_00006
        ·
          by_cases h8 : b<8
          ·
            have he : b=7 := by omega
            subst b
            change blockCheck caseLookup (64*7) Case1987.rowBlock00007=true
            exact block_00007
          ·
            have he : b=8 := by omega
            subst b
            change blockCheck caseLookup (64*8) Case1987.rowBlock00008=true
            exact block_00008
      ·
        by_cases h11 : b<11
        ·
          by_cases h10 : b<10
          ·
            have he : b=9 := by omega
            subst b
            change blockCheck caseLookup (64*9) Case1987.rowBlock00009=true
            exact block_00009
          ·
            have he : b=10 := by omega
            subst b
            change blockCheck caseLookup (64*10) Case1987.rowBlock00010=true
            exact block_00010
        ·
          by_cases h12 : b<12
          ·
            have he : b=11 := by omega
            subst b
            change blockCheck caseLookup (64*11) Case1987.rowBlock00011=true
            exact block_00011
          ·
            have he : b=12 := by omega
            subst b
            change blockCheck caseLookup (64*12) Case1987.rowBlock00012=true
            exact block_00012
  ·
    by_cases h19 : b<19
    ·
      by_cases h16 : b<16
      ·
        by_cases h14 : b<14
        ·
          have he : b=13 := by omega
          subst b
          change blockCheck caseLookup (64*13) Case1987.rowBlock00013=true
          exact block_00013
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change blockCheck caseLookup (64*14) Case1987.rowBlock00014=true
            exact block_00014
          ·
            have he : b=15 := by omega
            subst b
            change blockCheck caseLookup (64*15) Case1987.rowBlock00015=true
            exact block_00015
      ·
        by_cases h17 : b<17
        ·
          have he : b=16 := by omega
          subst b
          change blockCheck caseLookup (64*16) Case1987.rowBlock00016=true
          exact block_00016
        ·
          by_cases h18 : b<18
          ·
            have he : b=17 := by omega
            subst b
            change blockCheck caseLookup (64*17) Case1987.rowBlock00017=true
            exact block_00017
          ·
            have he : b=18 := by omega
            subst b
            change blockCheck caseLookup (64*18) Case1987.rowBlock00018=true
            exact block_00018
    ·
      by_cases h22 : b<22
      ·
        by_cases h20 : b<20
        ·
          have he : b=19 := by omega
          subst b
          change blockCheck caseLookup (64*19) Case1987.rowBlock00019=true
          exact block_00019
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change blockCheck caseLookup (64*20) Case1987.rowBlock00020=true
            exact block_00020
          ·
            have he : b=21 := by omega
            subst b
            change blockCheck caseLookup (64*21) Case1987.rowBlock00021=true
            exact block_00021
      ·
        by_cases h24 : b<24
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change blockCheck caseLookup (64*22) Case1987.rowBlock00022=true
            exact block_00022
          ·
            have he : b=23 := by omega
            subst b
            change blockCheck caseLookup (64*23) Case1987.rowBlock00023=true
            exact block_00023
        ·
          by_cases h25 : b<25
          ·
            have he : b=24 := by omega
            subst b
            change blockCheck caseLookup (64*24) Case1987.rowBlock00024=true
            exact block_00024
          ·
            have he : b=25 := by omega
            subst b
            change blockCheck caseLookup (64*25) Case1987.rowBlock00025=true
            exact block_00025
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1987.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1987.nodeCount Case1987.getRow Case1987.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1987.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1987.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1987.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1987
namespace TanukiP62.OutputGraphBranchCover.SplitCase1988
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1988.nodeCount Case1988.getRow Case1988.getWeight
theorem root_bound : Case1988.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1988.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1988.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1988.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1988.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1988.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1988.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1988.rowBlock b)=true := by
  change b<1 at hb
  have he : b=0 := by omega
  subst b
  change blockCheck caseLookup (64*0) Case1988.rowBlock00000=true
  exact block_00000
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1988.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1988.nodeCount Case1988.getRow Case1988.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1988.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1988.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1988.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1988
namespace TanukiP62.OutputGraphBranchCover.SplitCase1989
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1989.nodeCount Case1989.getRow Case1989.getWeight
theorem root_bound : Case1989.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1989.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1989.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1989.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1989.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1989.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1989.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1989.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1989.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1989.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1989.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1989.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case1989.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case1989.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case1989.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case1989.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case1989.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case1989.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case1989.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case1989.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case1989.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case1989.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case1989.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case1989.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case1989.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case1989.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case1989.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case1989.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case1989.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case1989.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case1989.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case1989.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1989.rowBlock b)=true := by
  change b<26 at hb
  by_cases h13 : b<13
  ·
    by_cases h6 : b<6
    ·
      by_cases h3 : b<3
      ·
        by_cases h1 : b<1
        ·
          have he : b=0 := by omega
          subst b
          change blockCheck caseLookup (64*0) Case1989.rowBlock00000=true
          exact block_00000
        ·
          by_cases h2 : b<2
          ·
            have he : b=1 := by omega
            subst b
            change blockCheck caseLookup (64*1) Case1989.rowBlock00001=true
            exact block_00001
          ·
            have he : b=2 := by omega
            subst b
            change blockCheck caseLookup (64*2) Case1989.rowBlock00002=true
            exact block_00002
      ·
        by_cases h4 : b<4
        ·
          have he : b=3 := by omega
          subst b
          change blockCheck caseLookup (64*3) Case1989.rowBlock00003=true
          exact block_00003
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change blockCheck caseLookup (64*4) Case1989.rowBlock00004=true
            exact block_00004
          ·
            have he : b=5 := by omega
            subst b
            change blockCheck caseLookup (64*5) Case1989.rowBlock00005=true
            exact block_00005
    ·
      by_cases h9 : b<9
      ·
        by_cases h7 : b<7
        ·
          have he : b=6 := by omega
          subst b
          change blockCheck caseLookup (64*6) Case1989.rowBlock00006=true
          exact block_00006
        ·
          by_cases h8 : b<8
          ·
            have he : b=7 := by omega
            subst b
            change blockCheck caseLookup (64*7) Case1989.rowBlock00007=true
            exact block_00007
          ·
            have he : b=8 := by omega
            subst b
            change blockCheck caseLookup (64*8) Case1989.rowBlock00008=true
            exact block_00008
      ·
        by_cases h11 : b<11
        ·
          by_cases h10 : b<10
          ·
            have he : b=9 := by omega
            subst b
            change blockCheck caseLookup (64*9) Case1989.rowBlock00009=true
            exact block_00009
          ·
            have he : b=10 := by omega
            subst b
            change blockCheck caseLookup (64*10) Case1989.rowBlock00010=true
            exact block_00010
        ·
          by_cases h12 : b<12
          ·
            have he : b=11 := by omega
            subst b
            change blockCheck caseLookup (64*11) Case1989.rowBlock00011=true
            exact block_00011
          ·
            have he : b=12 := by omega
            subst b
            change blockCheck caseLookup (64*12) Case1989.rowBlock00012=true
            exact block_00012
  ·
    by_cases h19 : b<19
    ·
      by_cases h16 : b<16
      ·
        by_cases h14 : b<14
        ·
          have he : b=13 := by omega
          subst b
          change blockCheck caseLookup (64*13) Case1989.rowBlock00013=true
          exact block_00013
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change blockCheck caseLookup (64*14) Case1989.rowBlock00014=true
            exact block_00014
          ·
            have he : b=15 := by omega
            subst b
            change blockCheck caseLookup (64*15) Case1989.rowBlock00015=true
            exact block_00015
      ·
        by_cases h17 : b<17
        ·
          have he : b=16 := by omega
          subst b
          change blockCheck caseLookup (64*16) Case1989.rowBlock00016=true
          exact block_00016
        ·
          by_cases h18 : b<18
          ·
            have he : b=17 := by omega
            subst b
            change blockCheck caseLookup (64*17) Case1989.rowBlock00017=true
            exact block_00017
          ·
            have he : b=18 := by omega
            subst b
            change blockCheck caseLookup (64*18) Case1989.rowBlock00018=true
            exact block_00018
    ·
      by_cases h22 : b<22
      ·
        by_cases h20 : b<20
        ·
          have he : b=19 := by omega
          subst b
          change blockCheck caseLookup (64*19) Case1989.rowBlock00019=true
          exact block_00019
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change blockCheck caseLookup (64*20) Case1989.rowBlock00020=true
            exact block_00020
          ·
            have he : b=21 := by omega
            subst b
            change blockCheck caseLookup (64*21) Case1989.rowBlock00021=true
            exact block_00021
      ·
        by_cases h24 : b<24
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change blockCheck caseLookup (64*22) Case1989.rowBlock00022=true
            exact block_00022
          ·
            have he : b=23 := by omega
            subst b
            change blockCheck caseLookup (64*23) Case1989.rowBlock00023=true
            exact block_00023
        ·
          by_cases h25 : b<25
          ·
            have he : b=24 := by omega
            subst b
            change blockCheck caseLookup (64*24) Case1989.rowBlock00024=true
            exact block_00024
          ·
            have he : b=25 := by omega
            subst b
            change blockCheck caseLookup (64*25) Case1989.rowBlock00025=true
            exact block_00025
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1989.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1989.nodeCount Case1989.getRow Case1989.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1989.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1989.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1989.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1989
namespace TanukiP62.OutputGraphBranchCover.SplitCase1990
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1990.nodeCount Case1990.getRow Case1990.getWeight
theorem root_bound : Case1990.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1990.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1990.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1990.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1990.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1990.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1990.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1990.rowBlock b)=true := by
  change b<1 at hb
  have he : b=0 := by omega
  subst b
  change blockCheck caseLookup (64*0) Case1990.rowBlock00000=true
  exact block_00000
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1990.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1990.nodeCount Case1990.getRow Case1990.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1990.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1990.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1990.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1990
namespace TanukiP62.OutputGraphBranchCover.SplitCase1991
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1991.nodeCount Case1991.getRow Case1991.getWeight
theorem root_bound : Case1991.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1991.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1991.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1991.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1991.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1991.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1991.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1991.rowBlock b)=true := by
  change b<1 at hb
  have he : b=0 := by omega
  subst b
  change blockCheck caseLookup (64*0) Case1991.rowBlock00000=true
  exact block_00000
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1991.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1991.nodeCount Case1991.getRow Case1991.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1991.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1991.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1991.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1991
end
