import P_6_2.output_graph_branch_cover_verification.CaseExclusion
import P_6_2.output_graph_branch_cover_verification.Case1840
import P_6_2.output_graph_branch_cover_verification.Case1840WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1841
import P_6_2.output_graph_branch_cover_verification.Case1841WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1842
import P_6_2.output_graph_branch_cover_verification.Case1842WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1843
import P_6_2.output_graph_branch_cover_verification.Case1843WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1844
import P_6_2.output_graph_branch_cover_verification.Case1844WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1845
import P_6_2.output_graph_branch_cover_verification.Case1845WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1846
import P_6_2.output_graph_branch_cover_verification.Case1846WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1847
import P_6_2.output_graph_branch_cover_verification.Case1847WeightBinding
open TanukiP62.BooleanField TanukiP62.DistinctOutputProfile TanukiP62.OutputGraphSymmetry
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace TanukiP62.OutputGraphBranchCover.SplitCase1840
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1840.nodeCount Case1840.getRow Case1840.getWeight
theorem root_bound : Case1840.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1840.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1840.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1840.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1840.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1840.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1840.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1840.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1840.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1840.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1840.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1840.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case1840.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case1840.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case1840.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case1840.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case1840.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case1840.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case1840.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case1840.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case1840.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case1840.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case1840.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case1840.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case1840.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case1840.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case1840.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case1840.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1840.rowBlock b)=true := by
  change b<22 at hb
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
          change blockCheck caseLookup (64*0) Case1840.rowBlock00000=true
          exact block_00000
        ·
          have he : b=1 := by omega
          subst b
          change blockCheck caseLookup (64*1) Case1840.rowBlock00001=true
          exact block_00001
      ·
        by_cases h3 : b<3
        ·
          have he : b=2 := by omega
          subst b
          change blockCheck caseLookup (64*2) Case1840.rowBlock00002=true
          exact block_00002
        ·
          by_cases h4 : b<4
          ·
            have he : b=3 := by omega
            subst b
            change blockCheck caseLookup (64*3) Case1840.rowBlock00003=true
            exact block_00003
          ·
            have he : b=4 := by omega
            subst b
            change blockCheck caseLookup (64*4) Case1840.rowBlock00004=true
            exact block_00004
    ·
      by_cases h8 : b<8
      ·
        by_cases h6 : b<6
        ·
          have he : b=5 := by omega
          subst b
          change blockCheck caseLookup (64*5) Case1840.rowBlock00005=true
          exact block_00005
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change blockCheck caseLookup (64*6) Case1840.rowBlock00006=true
            exact block_00006
          ·
            have he : b=7 := by omega
            subst b
            change blockCheck caseLookup (64*7) Case1840.rowBlock00007=true
            exact block_00007
      ·
        by_cases h9 : b<9
        ·
          have he : b=8 := by omega
          subst b
          change blockCheck caseLookup (64*8) Case1840.rowBlock00008=true
          exact block_00008
        ·
          by_cases h10 : b<10
          ·
            have he : b=9 := by omega
            subst b
            change blockCheck caseLookup (64*9) Case1840.rowBlock00009=true
            exact block_00009
          ·
            have he : b=10 := by omega
            subst b
            change blockCheck caseLookup (64*10) Case1840.rowBlock00010=true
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
          change blockCheck caseLookup (64*11) Case1840.rowBlock00011=true
          exact block_00011
        ·
          have he : b=12 := by omega
          subst b
          change blockCheck caseLookup (64*12) Case1840.rowBlock00012=true
          exact block_00012
      ·
        by_cases h14 : b<14
        ·
          have he : b=13 := by omega
          subst b
          change blockCheck caseLookup (64*13) Case1840.rowBlock00013=true
          exact block_00013
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change blockCheck caseLookup (64*14) Case1840.rowBlock00014=true
            exact block_00014
          ·
            have he : b=15 := by omega
            subst b
            change blockCheck caseLookup (64*15) Case1840.rowBlock00015=true
            exact block_00015
    ·
      by_cases h19 : b<19
      ·
        by_cases h17 : b<17
        ·
          have he : b=16 := by omega
          subst b
          change blockCheck caseLookup (64*16) Case1840.rowBlock00016=true
          exact block_00016
        ·
          by_cases h18 : b<18
          ·
            have he : b=17 := by omega
            subst b
            change blockCheck caseLookup (64*17) Case1840.rowBlock00017=true
            exact block_00017
          ·
            have he : b=18 := by omega
            subst b
            change blockCheck caseLookup (64*18) Case1840.rowBlock00018=true
            exact block_00018
      ·
        by_cases h20 : b<20
        ·
          have he : b=19 := by omega
          subst b
          change blockCheck caseLookup (64*19) Case1840.rowBlock00019=true
          exact block_00019
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change blockCheck caseLookup (64*20) Case1840.rowBlock00020=true
            exact block_00020
          ·
            have he : b=21 := by omega
            subst b
            change blockCheck caseLookup (64*21) Case1840.rowBlock00021=true
            exact block_00021
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1840.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1840.nodeCount Case1840.getRow Case1840.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1840.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1840.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1840.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1840
namespace TanukiP62.OutputGraphBranchCover.SplitCase1841
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1841.nodeCount Case1841.getRow Case1841.getWeight
theorem root_bound : Case1841.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1841.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1841.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1841.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1841.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1841.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1841.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1841.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1841.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1841.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1841.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1841.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case1841.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case1841.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case1841.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case1841.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case1841.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case1841.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case1841.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case1841.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case1841.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case1841.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case1841.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case1841.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case1841.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case1841.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case1841.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case1841.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1841.rowBlock b)=true := by
  change b<22 at hb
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
          change blockCheck caseLookup (64*0) Case1841.rowBlock00000=true
          exact block_00000
        ·
          have he : b=1 := by omega
          subst b
          change blockCheck caseLookup (64*1) Case1841.rowBlock00001=true
          exact block_00001
      ·
        by_cases h3 : b<3
        ·
          have he : b=2 := by omega
          subst b
          change blockCheck caseLookup (64*2) Case1841.rowBlock00002=true
          exact block_00002
        ·
          by_cases h4 : b<4
          ·
            have he : b=3 := by omega
            subst b
            change blockCheck caseLookup (64*3) Case1841.rowBlock00003=true
            exact block_00003
          ·
            have he : b=4 := by omega
            subst b
            change blockCheck caseLookup (64*4) Case1841.rowBlock00004=true
            exact block_00004
    ·
      by_cases h8 : b<8
      ·
        by_cases h6 : b<6
        ·
          have he : b=5 := by omega
          subst b
          change blockCheck caseLookup (64*5) Case1841.rowBlock00005=true
          exact block_00005
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change blockCheck caseLookup (64*6) Case1841.rowBlock00006=true
            exact block_00006
          ·
            have he : b=7 := by omega
            subst b
            change blockCheck caseLookup (64*7) Case1841.rowBlock00007=true
            exact block_00007
      ·
        by_cases h9 : b<9
        ·
          have he : b=8 := by omega
          subst b
          change blockCheck caseLookup (64*8) Case1841.rowBlock00008=true
          exact block_00008
        ·
          by_cases h10 : b<10
          ·
            have he : b=9 := by omega
            subst b
            change blockCheck caseLookup (64*9) Case1841.rowBlock00009=true
            exact block_00009
          ·
            have he : b=10 := by omega
            subst b
            change blockCheck caseLookup (64*10) Case1841.rowBlock00010=true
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
          change blockCheck caseLookup (64*11) Case1841.rowBlock00011=true
          exact block_00011
        ·
          have he : b=12 := by omega
          subst b
          change blockCheck caseLookup (64*12) Case1841.rowBlock00012=true
          exact block_00012
      ·
        by_cases h14 : b<14
        ·
          have he : b=13 := by omega
          subst b
          change blockCheck caseLookup (64*13) Case1841.rowBlock00013=true
          exact block_00013
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change blockCheck caseLookup (64*14) Case1841.rowBlock00014=true
            exact block_00014
          ·
            have he : b=15 := by omega
            subst b
            change blockCheck caseLookup (64*15) Case1841.rowBlock00015=true
            exact block_00015
    ·
      by_cases h19 : b<19
      ·
        by_cases h17 : b<17
        ·
          have he : b=16 := by omega
          subst b
          change blockCheck caseLookup (64*16) Case1841.rowBlock00016=true
          exact block_00016
        ·
          by_cases h18 : b<18
          ·
            have he : b=17 := by omega
            subst b
            change blockCheck caseLookup (64*17) Case1841.rowBlock00017=true
            exact block_00017
          ·
            have he : b=18 := by omega
            subst b
            change blockCheck caseLookup (64*18) Case1841.rowBlock00018=true
            exact block_00018
      ·
        by_cases h20 : b<20
        ·
          have he : b=19 := by omega
          subst b
          change blockCheck caseLookup (64*19) Case1841.rowBlock00019=true
          exact block_00019
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change blockCheck caseLookup (64*20) Case1841.rowBlock00020=true
            exact block_00020
          ·
            have he : b=21 := by omega
            subst b
            change blockCheck caseLookup (64*21) Case1841.rowBlock00021=true
            exact block_00021
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1841.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1841.nodeCount Case1841.getRow Case1841.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1841.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1841.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1841.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1841
namespace TanukiP62.OutputGraphBranchCover.SplitCase1842
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1842.nodeCount Case1842.getRow Case1842.getWeight
theorem root_bound : Case1842.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1842.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1842.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1842.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1842.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1842.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1842.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1842.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1842.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1842.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1842.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1842.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case1842.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case1842.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case1842.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case1842.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case1842.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case1842.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case1842.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1842.rowBlock b)=true := by
  change b<13 at hb
  by_cases h6 : b<6
  ·
    by_cases h3 : b<3
    ·
      by_cases h1 : b<1
      ·
        have he : b=0 := by omega
        subst b
        change blockCheck caseLookup (64*0) Case1842.rowBlock00000=true
        exact block_00000
      ·
        by_cases h2 : b<2
        ·
          have he : b=1 := by omega
          subst b
          change blockCheck caseLookup (64*1) Case1842.rowBlock00001=true
          exact block_00001
        ·
          have he : b=2 := by omega
          subst b
          change blockCheck caseLookup (64*2) Case1842.rowBlock00002=true
          exact block_00002
    ·
      by_cases h4 : b<4
      ·
        have he : b=3 := by omega
        subst b
        change blockCheck caseLookup (64*3) Case1842.rowBlock00003=true
        exact block_00003
      ·
        by_cases h5 : b<5
        ·
          have he : b=4 := by omega
          subst b
          change blockCheck caseLookup (64*4) Case1842.rowBlock00004=true
          exact block_00004
        ·
          have he : b=5 := by omega
          subst b
          change blockCheck caseLookup (64*5) Case1842.rowBlock00005=true
          exact block_00005
  ·
    by_cases h9 : b<9
    ·
      by_cases h7 : b<7
      ·
        have he : b=6 := by omega
        subst b
        change blockCheck caseLookup (64*6) Case1842.rowBlock00006=true
        exact block_00006
      ·
        by_cases h8 : b<8
        ·
          have he : b=7 := by omega
          subst b
          change blockCheck caseLookup (64*7) Case1842.rowBlock00007=true
          exact block_00007
        ·
          have he : b=8 := by omega
          subst b
          change blockCheck caseLookup (64*8) Case1842.rowBlock00008=true
          exact block_00008
    ·
      by_cases h11 : b<11
      ·
        by_cases h10 : b<10
        ·
          have he : b=9 := by omega
          subst b
          change blockCheck caseLookup (64*9) Case1842.rowBlock00009=true
          exact block_00009
        ·
          have he : b=10 := by omega
          subst b
          change blockCheck caseLookup (64*10) Case1842.rowBlock00010=true
          exact block_00010
      ·
        by_cases h12 : b<12
        ·
          have he : b=11 := by omega
          subst b
          change blockCheck caseLookup (64*11) Case1842.rowBlock00011=true
          exact block_00011
        ·
          have he : b=12 := by omega
          subst b
          change blockCheck caseLookup (64*12) Case1842.rowBlock00012=true
          exact block_00012
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1842.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1842.nodeCount Case1842.getRow Case1842.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1842.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1842.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1842.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1842
namespace TanukiP62.OutputGraphBranchCover.SplitCase1843
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1843.nodeCount Case1843.getRow Case1843.getWeight
theorem root_bound : Case1843.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1843.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1843.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1843.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1843.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1843.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1843.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1843.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1843.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1843.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1843.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1843.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case1843.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case1843.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case1843.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case1843.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case1843.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case1843.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case1843.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case1843.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case1843.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case1843.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case1843.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case1843.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case1843.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case1843.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case1843.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case1843.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case1843.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case1843.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case1843.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case1843.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case1843.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case1843.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case1843.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case1843.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case1843.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1843.rowBlock b)=true := by
  change b<31 at hb
  by_cases h15 : b<15
  ·
    by_cases h7 : b<7
    ·
      by_cases h3 : b<3
      ·
        by_cases h1 : b<1
        ·
          have he : b=0 := by omega
          subst b
          change blockCheck caseLookup (64*0) Case1843.rowBlock00000=true
          exact block_00000
        ·
          by_cases h2 : b<2
          ·
            have he : b=1 := by omega
            subst b
            change blockCheck caseLookup (64*1) Case1843.rowBlock00001=true
            exact block_00001
          ·
            have he : b=2 := by omega
            subst b
            change blockCheck caseLookup (64*2) Case1843.rowBlock00002=true
            exact block_00002
      ·
        by_cases h5 : b<5
        ·
          by_cases h4 : b<4
          ·
            have he : b=3 := by omega
            subst b
            change blockCheck caseLookup (64*3) Case1843.rowBlock00003=true
            exact block_00003
          ·
            have he : b=4 := by omega
            subst b
            change blockCheck caseLookup (64*4) Case1843.rowBlock00004=true
            exact block_00004
        ·
          by_cases h6 : b<6
          ·
            have he : b=5 := by omega
            subst b
            change blockCheck caseLookup (64*5) Case1843.rowBlock00005=true
            exact block_00005
          ·
            have he : b=6 := by omega
            subst b
            change blockCheck caseLookup (64*6) Case1843.rowBlock00006=true
            exact block_00006
    ·
      by_cases h11 : b<11
      ·
        by_cases h9 : b<9
        ·
          by_cases h8 : b<8
          ·
            have he : b=7 := by omega
            subst b
            change blockCheck caseLookup (64*7) Case1843.rowBlock00007=true
            exact block_00007
          ·
            have he : b=8 := by omega
            subst b
            change blockCheck caseLookup (64*8) Case1843.rowBlock00008=true
            exact block_00008
        ·
          by_cases h10 : b<10
          ·
            have he : b=9 := by omega
            subst b
            change blockCheck caseLookup (64*9) Case1843.rowBlock00009=true
            exact block_00009
          ·
            have he : b=10 := by omega
            subst b
            change blockCheck caseLookup (64*10) Case1843.rowBlock00010=true
            exact block_00010
      ·
        by_cases h13 : b<13
        ·
          by_cases h12 : b<12
          ·
            have he : b=11 := by omega
            subst b
            change blockCheck caseLookup (64*11) Case1843.rowBlock00011=true
            exact block_00011
          ·
            have he : b=12 := by omega
            subst b
            change blockCheck caseLookup (64*12) Case1843.rowBlock00012=true
            exact block_00012
        ·
          by_cases h14 : b<14
          ·
            have he : b=13 := by omega
            subst b
            change blockCheck caseLookup (64*13) Case1843.rowBlock00013=true
            exact block_00013
          ·
            have he : b=14 := by omega
            subst b
            change blockCheck caseLookup (64*14) Case1843.rowBlock00014=true
            exact block_00014
  ·
    by_cases h23 : b<23
    ·
      by_cases h19 : b<19
      ·
        by_cases h17 : b<17
        ·
          by_cases h16 : b<16
          ·
            have he : b=15 := by omega
            subst b
            change blockCheck caseLookup (64*15) Case1843.rowBlock00015=true
            exact block_00015
          ·
            have he : b=16 := by omega
            subst b
            change blockCheck caseLookup (64*16) Case1843.rowBlock00016=true
            exact block_00016
        ·
          by_cases h18 : b<18
          ·
            have he : b=17 := by omega
            subst b
            change blockCheck caseLookup (64*17) Case1843.rowBlock00017=true
            exact block_00017
          ·
            have he : b=18 := by omega
            subst b
            change blockCheck caseLookup (64*18) Case1843.rowBlock00018=true
            exact block_00018
      ·
        by_cases h21 : b<21
        ·
          by_cases h20 : b<20
          ·
            have he : b=19 := by omega
            subst b
            change blockCheck caseLookup (64*19) Case1843.rowBlock00019=true
            exact block_00019
          ·
            have he : b=20 := by omega
            subst b
            change blockCheck caseLookup (64*20) Case1843.rowBlock00020=true
            exact block_00020
        ·
          by_cases h22 : b<22
          ·
            have he : b=21 := by omega
            subst b
            change blockCheck caseLookup (64*21) Case1843.rowBlock00021=true
            exact block_00021
          ·
            have he : b=22 := by omega
            subst b
            change blockCheck caseLookup (64*22) Case1843.rowBlock00022=true
            exact block_00022
    ·
      by_cases h27 : b<27
      ·
        by_cases h25 : b<25
        ·
          by_cases h24 : b<24
          ·
            have he : b=23 := by omega
            subst b
            change blockCheck caseLookup (64*23) Case1843.rowBlock00023=true
            exact block_00023
          ·
            have he : b=24 := by omega
            subst b
            change blockCheck caseLookup (64*24) Case1843.rowBlock00024=true
            exact block_00024
        ·
          by_cases h26 : b<26
          ·
            have he : b=25 := by omega
            subst b
            change blockCheck caseLookup (64*25) Case1843.rowBlock00025=true
            exact block_00025
          ·
            have he : b=26 := by omega
            subst b
            change blockCheck caseLookup (64*26) Case1843.rowBlock00026=true
            exact block_00026
      ·
        by_cases h29 : b<29
        ·
          by_cases h28 : b<28
          ·
            have he : b=27 := by omega
            subst b
            change blockCheck caseLookup (64*27) Case1843.rowBlock00027=true
            exact block_00027
          ·
            have he : b=28 := by omega
            subst b
            change blockCheck caseLookup (64*28) Case1843.rowBlock00028=true
            exact block_00028
        ·
          by_cases h30 : b<30
          ·
            have he : b=29 := by omega
            subst b
            change blockCheck caseLookup (64*29) Case1843.rowBlock00029=true
            exact block_00029
          ·
            have he : b=30 := by omega
            subst b
            change blockCheck caseLookup (64*30) Case1843.rowBlock00030=true
            exact block_00030
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1843.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1843.nodeCount Case1843.getRow Case1843.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1843.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1843.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1843.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1843
namespace TanukiP62.OutputGraphBranchCover.SplitCase1844
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1844.nodeCount Case1844.getRow Case1844.getWeight
theorem root_bound : Case1844.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1844.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1844.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1844.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1844.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1844.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1844.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1844.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1844.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1844.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1844.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1844.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case1844.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case1844.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case1844.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case1844.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case1844.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case1844.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case1844.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1844.rowBlock b)=true := by
  change b<13 at hb
  by_cases h6 : b<6
  ·
    by_cases h3 : b<3
    ·
      by_cases h1 : b<1
      ·
        have he : b=0 := by omega
        subst b
        change blockCheck caseLookup (64*0) Case1844.rowBlock00000=true
        exact block_00000
      ·
        by_cases h2 : b<2
        ·
          have he : b=1 := by omega
          subst b
          change blockCheck caseLookup (64*1) Case1844.rowBlock00001=true
          exact block_00001
        ·
          have he : b=2 := by omega
          subst b
          change blockCheck caseLookup (64*2) Case1844.rowBlock00002=true
          exact block_00002
    ·
      by_cases h4 : b<4
      ·
        have he : b=3 := by omega
        subst b
        change blockCheck caseLookup (64*3) Case1844.rowBlock00003=true
        exact block_00003
      ·
        by_cases h5 : b<5
        ·
          have he : b=4 := by omega
          subst b
          change blockCheck caseLookup (64*4) Case1844.rowBlock00004=true
          exact block_00004
        ·
          have he : b=5 := by omega
          subst b
          change blockCheck caseLookup (64*5) Case1844.rowBlock00005=true
          exact block_00005
  ·
    by_cases h9 : b<9
    ·
      by_cases h7 : b<7
      ·
        have he : b=6 := by omega
        subst b
        change blockCheck caseLookup (64*6) Case1844.rowBlock00006=true
        exact block_00006
      ·
        by_cases h8 : b<8
        ·
          have he : b=7 := by omega
          subst b
          change blockCheck caseLookup (64*7) Case1844.rowBlock00007=true
          exact block_00007
        ·
          have he : b=8 := by omega
          subst b
          change blockCheck caseLookup (64*8) Case1844.rowBlock00008=true
          exact block_00008
    ·
      by_cases h11 : b<11
      ·
        by_cases h10 : b<10
        ·
          have he : b=9 := by omega
          subst b
          change blockCheck caseLookup (64*9) Case1844.rowBlock00009=true
          exact block_00009
        ·
          have he : b=10 := by omega
          subst b
          change blockCheck caseLookup (64*10) Case1844.rowBlock00010=true
          exact block_00010
      ·
        by_cases h12 : b<12
        ·
          have he : b=11 := by omega
          subst b
          change blockCheck caseLookup (64*11) Case1844.rowBlock00011=true
          exact block_00011
        ·
          have he : b=12 := by omega
          subst b
          change blockCheck caseLookup (64*12) Case1844.rowBlock00012=true
          exact block_00012
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1844.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1844.nodeCount Case1844.getRow Case1844.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1844.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1844.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1844.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1844
namespace TanukiP62.OutputGraphBranchCover.SplitCase1845
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1845.nodeCount Case1845.getRow Case1845.getWeight
theorem root_bound : Case1845.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1845.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1845.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1845.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1845.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1845.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1845.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1845.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1845.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1845.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1845.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1845.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case1845.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case1845.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case1845.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case1845.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case1845.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case1845.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case1845.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case1845.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case1845.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case1845.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case1845.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case1845.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case1845.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case1845.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case1845.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case1845.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case1845.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case1845.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case1845.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case1845.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case1845.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case1845.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case1845.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case1845.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case1845.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1845.rowBlock b)=true := by
  change b<31 at hb
  by_cases h15 : b<15
  ·
    by_cases h7 : b<7
    ·
      by_cases h3 : b<3
      ·
        by_cases h1 : b<1
        ·
          have he : b=0 := by omega
          subst b
          change blockCheck caseLookup (64*0) Case1845.rowBlock00000=true
          exact block_00000
        ·
          by_cases h2 : b<2
          ·
            have he : b=1 := by omega
            subst b
            change blockCheck caseLookup (64*1) Case1845.rowBlock00001=true
            exact block_00001
          ·
            have he : b=2 := by omega
            subst b
            change blockCheck caseLookup (64*2) Case1845.rowBlock00002=true
            exact block_00002
      ·
        by_cases h5 : b<5
        ·
          by_cases h4 : b<4
          ·
            have he : b=3 := by omega
            subst b
            change blockCheck caseLookup (64*3) Case1845.rowBlock00003=true
            exact block_00003
          ·
            have he : b=4 := by omega
            subst b
            change blockCheck caseLookup (64*4) Case1845.rowBlock00004=true
            exact block_00004
        ·
          by_cases h6 : b<6
          ·
            have he : b=5 := by omega
            subst b
            change blockCheck caseLookup (64*5) Case1845.rowBlock00005=true
            exact block_00005
          ·
            have he : b=6 := by omega
            subst b
            change blockCheck caseLookup (64*6) Case1845.rowBlock00006=true
            exact block_00006
    ·
      by_cases h11 : b<11
      ·
        by_cases h9 : b<9
        ·
          by_cases h8 : b<8
          ·
            have he : b=7 := by omega
            subst b
            change blockCheck caseLookup (64*7) Case1845.rowBlock00007=true
            exact block_00007
          ·
            have he : b=8 := by omega
            subst b
            change blockCheck caseLookup (64*8) Case1845.rowBlock00008=true
            exact block_00008
        ·
          by_cases h10 : b<10
          ·
            have he : b=9 := by omega
            subst b
            change blockCheck caseLookup (64*9) Case1845.rowBlock00009=true
            exact block_00009
          ·
            have he : b=10 := by omega
            subst b
            change blockCheck caseLookup (64*10) Case1845.rowBlock00010=true
            exact block_00010
      ·
        by_cases h13 : b<13
        ·
          by_cases h12 : b<12
          ·
            have he : b=11 := by omega
            subst b
            change blockCheck caseLookup (64*11) Case1845.rowBlock00011=true
            exact block_00011
          ·
            have he : b=12 := by omega
            subst b
            change blockCheck caseLookup (64*12) Case1845.rowBlock00012=true
            exact block_00012
        ·
          by_cases h14 : b<14
          ·
            have he : b=13 := by omega
            subst b
            change blockCheck caseLookup (64*13) Case1845.rowBlock00013=true
            exact block_00013
          ·
            have he : b=14 := by omega
            subst b
            change blockCheck caseLookup (64*14) Case1845.rowBlock00014=true
            exact block_00014
  ·
    by_cases h23 : b<23
    ·
      by_cases h19 : b<19
      ·
        by_cases h17 : b<17
        ·
          by_cases h16 : b<16
          ·
            have he : b=15 := by omega
            subst b
            change blockCheck caseLookup (64*15) Case1845.rowBlock00015=true
            exact block_00015
          ·
            have he : b=16 := by omega
            subst b
            change blockCheck caseLookup (64*16) Case1845.rowBlock00016=true
            exact block_00016
        ·
          by_cases h18 : b<18
          ·
            have he : b=17 := by omega
            subst b
            change blockCheck caseLookup (64*17) Case1845.rowBlock00017=true
            exact block_00017
          ·
            have he : b=18 := by omega
            subst b
            change blockCheck caseLookup (64*18) Case1845.rowBlock00018=true
            exact block_00018
      ·
        by_cases h21 : b<21
        ·
          by_cases h20 : b<20
          ·
            have he : b=19 := by omega
            subst b
            change blockCheck caseLookup (64*19) Case1845.rowBlock00019=true
            exact block_00019
          ·
            have he : b=20 := by omega
            subst b
            change blockCheck caseLookup (64*20) Case1845.rowBlock00020=true
            exact block_00020
        ·
          by_cases h22 : b<22
          ·
            have he : b=21 := by omega
            subst b
            change blockCheck caseLookup (64*21) Case1845.rowBlock00021=true
            exact block_00021
          ·
            have he : b=22 := by omega
            subst b
            change blockCheck caseLookup (64*22) Case1845.rowBlock00022=true
            exact block_00022
    ·
      by_cases h27 : b<27
      ·
        by_cases h25 : b<25
        ·
          by_cases h24 : b<24
          ·
            have he : b=23 := by omega
            subst b
            change blockCheck caseLookup (64*23) Case1845.rowBlock00023=true
            exact block_00023
          ·
            have he : b=24 := by omega
            subst b
            change blockCheck caseLookup (64*24) Case1845.rowBlock00024=true
            exact block_00024
        ·
          by_cases h26 : b<26
          ·
            have he : b=25 := by omega
            subst b
            change blockCheck caseLookup (64*25) Case1845.rowBlock00025=true
            exact block_00025
          ·
            have he : b=26 := by omega
            subst b
            change blockCheck caseLookup (64*26) Case1845.rowBlock00026=true
            exact block_00026
      ·
        by_cases h29 : b<29
        ·
          by_cases h28 : b<28
          ·
            have he : b=27 := by omega
            subst b
            change blockCheck caseLookup (64*27) Case1845.rowBlock00027=true
            exact block_00027
          ·
            have he : b=28 := by omega
            subst b
            change blockCheck caseLookup (64*28) Case1845.rowBlock00028=true
            exact block_00028
        ·
          by_cases h30 : b<30
          ·
            have he : b=29 := by omega
            subst b
            change blockCheck caseLookup (64*29) Case1845.rowBlock00029=true
            exact block_00029
          ·
            have he : b=30 := by omega
            subst b
            change blockCheck caseLookup (64*30) Case1845.rowBlock00030=true
            exact block_00030
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1845.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1845.nodeCount Case1845.getRow Case1845.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1845.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1845.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1845.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1845
namespace TanukiP62.OutputGraphBranchCover.SplitCase1846
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1846.nodeCount Case1846.getRow Case1846.getWeight
theorem root_bound : Case1846.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1846.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1846.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1846.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1846.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1846.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1846.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1846.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1846.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1846.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1846.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1846.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case1846.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case1846.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case1846.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case1846.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case1846.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case1846.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case1846.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case1846.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case1846.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case1846.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case1846.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case1846.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case1846.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case1846.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case1846.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case1846.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case1846.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case1846.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case1846.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case1846.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case1846.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case1846.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case1846.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case1846.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case1846.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1846.rowBlock b)=true := by
  change b<31 at hb
  by_cases h15 : b<15
  ·
    by_cases h7 : b<7
    ·
      by_cases h3 : b<3
      ·
        by_cases h1 : b<1
        ·
          have he : b=0 := by omega
          subst b
          change blockCheck caseLookup (64*0) Case1846.rowBlock00000=true
          exact block_00000
        ·
          by_cases h2 : b<2
          ·
            have he : b=1 := by omega
            subst b
            change blockCheck caseLookup (64*1) Case1846.rowBlock00001=true
            exact block_00001
          ·
            have he : b=2 := by omega
            subst b
            change blockCheck caseLookup (64*2) Case1846.rowBlock00002=true
            exact block_00002
      ·
        by_cases h5 : b<5
        ·
          by_cases h4 : b<4
          ·
            have he : b=3 := by omega
            subst b
            change blockCheck caseLookup (64*3) Case1846.rowBlock00003=true
            exact block_00003
          ·
            have he : b=4 := by omega
            subst b
            change blockCheck caseLookup (64*4) Case1846.rowBlock00004=true
            exact block_00004
        ·
          by_cases h6 : b<6
          ·
            have he : b=5 := by omega
            subst b
            change blockCheck caseLookup (64*5) Case1846.rowBlock00005=true
            exact block_00005
          ·
            have he : b=6 := by omega
            subst b
            change blockCheck caseLookup (64*6) Case1846.rowBlock00006=true
            exact block_00006
    ·
      by_cases h11 : b<11
      ·
        by_cases h9 : b<9
        ·
          by_cases h8 : b<8
          ·
            have he : b=7 := by omega
            subst b
            change blockCheck caseLookup (64*7) Case1846.rowBlock00007=true
            exact block_00007
          ·
            have he : b=8 := by omega
            subst b
            change blockCheck caseLookup (64*8) Case1846.rowBlock00008=true
            exact block_00008
        ·
          by_cases h10 : b<10
          ·
            have he : b=9 := by omega
            subst b
            change blockCheck caseLookup (64*9) Case1846.rowBlock00009=true
            exact block_00009
          ·
            have he : b=10 := by omega
            subst b
            change blockCheck caseLookup (64*10) Case1846.rowBlock00010=true
            exact block_00010
      ·
        by_cases h13 : b<13
        ·
          by_cases h12 : b<12
          ·
            have he : b=11 := by omega
            subst b
            change blockCheck caseLookup (64*11) Case1846.rowBlock00011=true
            exact block_00011
          ·
            have he : b=12 := by omega
            subst b
            change blockCheck caseLookup (64*12) Case1846.rowBlock00012=true
            exact block_00012
        ·
          by_cases h14 : b<14
          ·
            have he : b=13 := by omega
            subst b
            change blockCheck caseLookup (64*13) Case1846.rowBlock00013=true
            exact block_00013
          ·
            have he : b=14 := by omega
            subst b
            change blockCheck caseLookup (64*14) Case1846.rowBlock00014=true
            exact block_00014
  ·
    by_cases h23 : b<23
    ·
      by_cases h19 : b<19
      ·
        by_cases h17 : b<17
        ·
          by_cases h16 : b<16
          ·
            have he : b=15 := by omega
            subst b
            change blockCheck caseLookup (64*15) Case1846.rowBlock00015=true
            exact block_00015
          ·
            have he : b=16 := by omega
            subst b
            change blockCheck caseLookup (64*16) Case1846.rowBlock00016=true
            exact block_00016
        ·
          by_cases h18 : b<18
          ·
            have he : b=17 := by omega
            subst b
            change blockCheck caseLookup (64*17) Case1846.rowBlock00017=true
            exact block_00017
          ·
            have he : b=18 := by omega
            subst b
            change blockCheck caseLookup (64*18) Case1846.rowBlock00018=true
            exact block_00018
      ·
        by_cases h21 : b<21
        ·
          by_cases h20 : b<20
          ·
            have he : b=19 := by omega
            subst b
            change blockCheck caseLookup (64*19) Case1846.rowBlock00019=true
            exact block_00019
          ·
            have he : b=20 := by omega
            subst b
            change blockCheck caseLookup (64*20) Case1846.rowBlock00020=true
            exact block_00020
        ·
          by_cases h22 : b<22
          ·
            have he : b=21 := by omega
            subst b
            change blockCheck caseLookup (64*21) Case1846.rowBlock00021=true
            exact block_00021
          ·
            have he : b=22 := by omega
            subst b
            change blockCheck caseLookup (64*22) Case1846.rowBlock00022=true
            exact block_00022
    ·
      by_cases h27 : b<27
      ·
        by_cases h25 : b<25
        ·
          by_cases h24 : b<24
          ·
            have he : b=23 := by omega
            subst b
            change blockCheck caseLookup (64*23) Case1846.rowBlock00023=true
            exact block_00023
          ·
            have he : b=24 := by omega
            subst b
            change blockCheck caseLookup (64*24) Case1846.rowBlock00024=true
            exact block_00024
        ·
          by_cases h26 : b<26
          ·
            have he : b=25 := by omega
            subst b
            change blockCheck caseLookup (64*25) Case1846.rowBlock00025=true
            exact block_00025
          ·
            have he : b=26 := by omega
            subst b
            change blockCheck caseLookup (64*26) Case1846.rowBlock00026=true
            exact block_00026
      ·
        by_cases h29 : b<29
        ·
          by_cases h28 : b<28
          ·
            have he : b=27 := by omega
            subst b
            change blockCheck caseLookup (64*27) Case1846.rowBlock00027=true
            exact block_00027
          ·
            have he : b=28 := by omega
            subst b
            change blockCheck caseLookup (64*28) Case1846.rowBlock00028=true
            exact block_00028
        ·
          by_cases h30 : b<30
          ·
            have he : b=29 := by omega
            subst b
            change blockCheck caseLookup (64*29) Case1846.rowBlock00029=true
            exact block_00029
          ·
            have he : b=30 := by omega
            subst b
            change blockCheck caseLookup (64*30) Case1846.rowBlock00030=true
            exact block_00030
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1846.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1846.nodeCount Case1846.getRow Case1846.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1846.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1846.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1846.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1846
namespace TanukiP62.OutputGraphBranchCover.SplitCase1847
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1847.nodeCount Case1847.getRow Case1847.getWeight
theorem root_bound : Case1847.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1847.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1847.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1847.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1847.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1847.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1847.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1847.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1847.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1847.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1847.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1847.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case1847.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case1847.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case1847.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case1847.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case1847.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case1847.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case1847.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case1847.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case1847.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case1847.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case1847.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case1847.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case1847.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case1847.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case1847.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case1847.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case1847.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case1847.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case1847.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case1847.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case1847.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case1847.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case1847.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case1847.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case1847.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1847.rowBlock b)=true := by
  change b<31 at hb
  by_cases h15 : b<15
  ·
    by_cases h7 : b<7
    ·
      by_cases h3 : b<3
      ·
        by_cases h1 : b<1
        ·
          have he : b=0 := by omega
          subst b
          change blockCheck caseLookup (64*0) Case1847.rowBlock00000=true
          exact block_00000
        ·
          by_cases h2 : b<2
          ·
            have he : b=1 := by omega
            subst b
            change blockCheck caseLookup (64*1) Case1847.rowBlock00001=true
            exact block_00001
          ·
            have he : b=2 := by omega
            subst b
            change blockCheck caseLookup (64*2) Case1847.rowBlock00002=true
            exact block_00002
      ·
        by_cases h5 : b<5
        ·
          by_cases h4 : b<4
          ·
            have he : b=3 := by omega
            subst b
            change blockCheck caseLookup (64*3) Case1847.rowBlock00003=true
            exact block_00003
          ·
            have he : b=4 := by omega
            subst b
            change blockCheck caseLookup (64*4) Case1847.rowBlock00004=true
            exact block_00004
        ·
          by_cases h6 : b<6
          ·
            have he : b=5 := by omega
            subst b
            change blockCheck caseLookup (64*5) Case1847.rowBlock00005=true
            exact block_00005
          ·
            have he : b=6 := by omega
            subst b
            change blockCheck caseLookup (64*6) Case1847.rowBlock00006=true
            exact block_00006
    ·
      by_cases h11 : b<11
      ·
        by_cases h9 : b<9
        ·
          by_cases h8 : b<8
          ·
            have he : b=7 := by omega
            subst b
            change blockCheck caseLookup (64*7) Case1847.rowBlock00007=true
            exact block_00007
          ·
            have he : b=8 := by omega
            subst b
            change blockCheck caseLookup (64*8) Case1847.rowBlock00008=true
            exact block_00008
        ·
          by_cases h10 : b<10
          ·
            have he : b=9 := by omega
            subst b
            change blockCheck caseLookup (64*9) Case1847.rowBlock00009=true
            exact block_00009
          ·
            have he : b=10 := by omega
            subst b
            change blockCheck caseLookup (64*10) Case1847.rowBlock00010=true
            exact block_00010
      ·
        by_cases h13 : b<13
        ·
          by_cases h12 : b<12
          ·
            have he : b=11 := by omega
            subst b
            change blockCheck caseLookup (64*11) Case1847.rowBlock00011=true
            exact block_00011
          ·
            have he : b=12 := by omega
            subst b
            change blockCheck caseLookup (64*12) Case1847.rowBlock00012=true
            exact block_00012
        ·
          by_cases h14 : b<14
          ·
            have he : b=13 := by omega
            subst b
            change blockCheck caseLookup (64*13) Case1847.rowBlock00013=true
            exact block_00013
          ·
            have he : b=14 := by omega
            subst b
            change blockCheck caseLookup (64*14) Case1847.rowBlock00014=true
            exact block_00014
  ·
    by_cases h23 : b<23
    ·
      by_cases h19 : b<19
      ·
        by_cases h17 : b<17
        ·
          by_cases h16 : b<16
          ·
            have he : b=15 := by omega
            subst b
            change blockCheck caseLookup (64*15) Case1847.rowBlock00015=true
            exact block_00015
          ·
            have he : b=16 := by omega
            subst b
            change blockCheck caseLookup (64*16) Case1847.rowBlock00016=true
            exact block_00016
        ·
          by_cases h18 : b<18
          ·
            have he : b=17 := by omega
            subst b
            change blockCheck caseLookup (64*17) Case1847.rowBlock00017=true
            exact block_00017
          ·
            have he : b=18 := by omega
            subst b
            change blockCheck caseLookup (64*18) Case1847.rowBlock00018=true
            exact block_00018
      ·
        by_cases h21 : b<21
        ·
          by_cases h20 : b<20
          ·
            have he : b=19 := by omega
            subst b
            change blockCheck caseLookup (64*19) Case1847.rowBlock00019=true
            exact block_00019
          ·
            have he : b=20 := by omega
            subst b
            change blockCheck caseLookup (64*20) Case1847.rowBlock00020=true
            exact block_00020
        ·
          by_cases h22 : b<22
          ·
            have he : b=21 := by omega
            subst b
            change blockCheck caseLookup (64*21) Case1847.rowBlock00021=true
            exact block_00021
          ·
            have he : b=22 := by omega
            subst b
            change blockCheck caseLookup (64*22) Case1847.rowBlock00022=true
            exact block_00022
    ·
      by_cases h27 : b<27
      ·
        by_cases h25 : b<25
        ·
          by_cases h24 : b<24
          ·
            have he : b=23 := by omega
            subst b
            change blockCheck caseLookup (64*23) Case1847.rowBlock00023=true
            exact block_00023
          ·
            have he : b=24 := by omega
            subst b
            change blockCheck caseLookup (64*24) Case1847.rowBlock00024=true
            exact block_00024
        ·
          by_cases h26 : b<26
          ·
            have he : b=25 := by omega
            subst b
            change blockCheck caseLookup (64*25) Case1847.rowBlock00025=true
            exact block_00025
          ·
            have he : b=26 := by omega
            subst b
            change blockCheck caseLookup (64*26) Case1847.rowBlock00026=true
            exact block_00026
      ·
        by_cases h29 : b<29
        ·
          by_cases h28 : b<28
          ·
            have he : b=27 := by omega
            subst b
            change blockCheck caseLookup (64*27) Case1847.rowBlock00027=true
            exact block_00027
          ·
            have he : b=28 := by omega
            subst b
            change blockCheck caseLookup (64*28) Case1847.rowBlock00028=true
            exact block_00028
        ·
          by_cases h30 : b<30
          ·
            have he : b=29 := by omega
            subst b
            change blockCheck caseLookup (64*29) Case1847.rowBlock00029=true
            exact block_00029
          ·
            have he : b=30 := by omega
            subst b
            change blockCheck caseLookup (64*30) Case1847.rowBlock00030=true
            exact block_00030
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1847.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1847.nodeCount Case1847.getRow Case1847.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1847.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1847.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1847.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1847
end
