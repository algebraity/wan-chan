import P_6_2.output_graph_branch_cover_verification.CaseExclusion
import P_6_2.output_graph_branch_cover_verification.Case1784
import P_6_2.output_graph_branch_cover_verification.Case1784WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1785
import P_6_2.output_graph_branch_cover_verification.Case1785WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1786
import P_6_2.output_graph_branch_cover_verification.Case1786WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1787
import P_6_2.output_graph_branch_cover_verification.Case1787WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1788
import P_6_2.output_graph_branch_cover_verification.Case1788WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1789
import P_6_2.output_graph_branch_cover_verification.Case1789WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1790
import P_6_2.output_graph_branch_cover_verification.Case1790WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1791
import P_6_2.output_graph_branch_cover_verification.Case1791WeightBinding
open TanukiP62.BooleanField TanukiP62.DistinctOutputProfile TanukiP62.OutputGraphSymmetry
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace TanukiP62.OutputGraphBranchCover.SplitCase1784
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1784.nodeCount Case1784.getRow Case1784.getWeight
theorem root_bound : Case1784.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1784.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1784.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1784.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1784.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1784.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1784.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1784.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1784.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1784.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1784.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1784.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case1784.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case1784.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case1784.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case1784.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case1784.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case1784.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case1784.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case1784.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case1784.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case1784.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case1784.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case1784.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1784.rowBlock b)=true := by
  change b<18 at hb
  by_cases h9 : b<9
  ·
    by_cases h4 : b<4
    ·
      by_cases h2 : b<2
      ·
        by_cases h1 : b<1
        ·
          have he : b=0 := by omega
          subst b
          change blockCheck caseLookup (64*0) Case1784.rowBlock00000=true
          exact block_00000
        ·
          have he : b=1 := by omega
          subst b
          change blockCheck caseLookup (64*1) Case1784.rowBlock00001=true
          exact block_00001
      ·
        by_cases h3 : b<3
        ·
          have he : b=2 := by omega
          subst b
          change blockCheck caseLookup (64*2) Case1784.rowBlock00002=true
          exact block_00002
        ·
          have he : b=3 := by omega
          subst b
          change blockCheck caseLookup (64*3) Case1784.rowBlock00003=true
          exact block_00003
    ·
      by_cases h6 : b<6
      ·
        by_cases h5 : b<5
        ·
          have he : b=4 := by omega
          subst b
          change blockCheck caseLookup (64*4) Case1784.rowBlock00004=true
          exact block_00004
        ·
          have he : b=5 := by omega
          subst b
          change blockCheck caseLookup (64*5) Case1784.rowBlock00005=true
          exact block_00005
      ·
        by_cases h7 : b<7
        ·
          have he : b=6 := by omega
          subst b
          change blockCheck caseLookup (64*6) Case1784.rowBlock00006=true
          exact block_00006
        ·
          by_cases h8 : b<8
          ·
            have he : b=7 := by omega
            subst b
            change blockCheck caseLookup (64*7) Case1784.rowBlock00007=true
            exact block_00007
          ·
            have he : b=8 := by omega
            subst b
            change blockCheck caseLookup (64*8) Case1784.rowBlock00008=true
            exact block_00008
  ·
    by_cases h13 : b<13
    ·
      by_cases h11 : b<11
      ·
        by_cases h10 : b<10
        ·
          have he : b=9 := by omega
          subst b
          change blockCheck caseLookup (64*9) Case1784.rowBlock00009=true
          exact block_00009
        ·
          have he : b=10 := by omega
          subst b
          change blockCheck caseLookup (64*10) Case1784.rowBlock00010=true
          exact block_00010
      ·
        by_cases h12 : b<12
        ·
          have he : b=11 := by omega
          subst b
          change blockCheck caseLookup (64*11) Case1784.rowBlock00011=true
          exact block_00011
        ·
          have he : b=12 := by omega
          subst b
          change blockCheck caseLookup (64*12) Case1784.rowBlock00012=true
          exact block_00012
    ·
      by_cases h15 : b<15
      ·
        by_cases h14 : b<14
        ·
          have he : b=13 := by omega
          subst b
          change blockCheck caseLookup (64*13) Case1784.rowBlock00013=true
          exact block_00013
        ·
          have he : b=14 := by omega
          subst b
          change blockCheck caseLookup (64*14) Case1784.rowBlock00014=true
          exact block_00014
      ·
        by_cases h16 : b<16
        ·
          have he : b=15 := by omega
          subst b
          change blockCheck caseLookup (64*15) Case1784.rowBlock00015=true
          exact block_00015
        ·
          by_cases h17 : b<17
          ·
            have he : b=16 := by omega
            subst b
            change blockCheck caseLookup (64*16) Case1784.rowBlock00016=true
            exact block_00016
          ·
            have he : b=17 := by omega
            subst b
            change blockCheck caseLookup (64*17) Case1784.rowBlock00017=true
            exact block_00017
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1784.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1784.nodeCount Case1784.getRow Case1784.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1784.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1784.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1784.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1784
namespace TanukiP62.OutputGraphBranchCover.SplitCase1785
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1785.nodeCount Case1785.getRow Case1785.getWeight
theorem root_bound : Case1785.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1785.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1785.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1785.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1785.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1785.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1785.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1785.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1785.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1785.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1785.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1785.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case1785.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case1785.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case1785.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case1785.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case1785.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case1785.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case1785.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case1785.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case1785.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case1785.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case1785.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1785.rowBlock b)=true := by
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
          change blockCheck caseLookup (64*0) Case1785.rowBlock00000=true
          exact block_00000
        ·
          have he : b=1 := by omega
          subst b
          change blockCheck caseLookup (64*1) Case1785.rowBlock00001=true
          exact block_00001
      ·
        by_cases h3 : b<3
        ·
          have he : b=2 := by omega
          subst b
          change blockCheck caseLookup (64*2) Case1785.rowBlock00002=true
          exact block_00002
        ·
          have he : b=3 := by omega
          subst b
          change blockCheck caseLookup (64*3) Case1785.rowBlock00003=true
          exact block_00003
    ·
      by_cases h6 : b<6
      ·
        by_cases h5 : b<5
        ·
          have he : b=4 := by omega
          subst b
          change blockCheck caseLookup (64*4) Case1785.rowBlock00004=true
          exact block_00004
        ·
          have he : b=5 := by omega
          subst b
          change blockCheck caseLookup (64*5) Case1785.rowBlock00005=true
          exact block_00005
      ·
        by_cases h7 : b<7
        ·
          have he : b=6 := by omega
          subst b
          change blockCheck caseLookup (64*6) Case1785.rowBlock00006=true
          exact block_00006
        ·
          have he : b=7 := by omega
          subst b
          change blockCheck caseLookup (64*7) Case1785.rowBlock00007=true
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
          change blockCheck caseLookup (64*8) Case1785.rowBlock00008=true
          exact block_00008
        ·
          have he : b=9 := by omega
          subst b
          change blockCheck caseLookup (64*9) Case1785.rowBlock00009=true
          exact block_00009
      ·
        by_cases h11 : b<11
        ·
          have he : b=10 := by omega
          subst b
          change blockCheck caseLookup (64*10) Case1785.rowBlock00010=true
          exact block_00010
        ·
          have he : b=11 := by omega
          subst b
          change blockCheck caseLookup (64*11) Case1785.rowBlock00011=true
          exact block_00011
    ·
      by_cases h14 : b<14
      ·
        by_cases h13 : b<13
        ·
          have he : b=12 := by omega
          subst b
          change blockCheck caseLookup (64*12) Case1785.rowBlock00012=true
          exact block_00012
        ·
          have he : b=13 := by omega
          subst b
          change blockCheck caseLookup (64*13) Case1785.rowBlock00013=true
          exact block_00013
      ·
        by_cases h15 : b<15
        ·
          have he : b=14 := by omega
          subst b
          change blockCheck caseLookup (64*14) Case1785.rowBlock00014=true
          exact block_00014
        ·
          by_cases h16 : b<16
          ·
            have he : b=15 := by omega
            subst b
            change blockCheck caseLookup (64*15) Case1785.rowBlock00015=true
            exact block_00015
          ·
            have he : b=16 := by omega
            subst b
            change blockCheck caseLookup (64*16) Case1785.rowBlock00016=true
            exact block_00016
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1785.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1785.nodeCount Case1785.getRow Case1785.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1785.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1785.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1785.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1785
namespace TanukiP62.OutputGraphBranchCover.SplitCase1786
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1786.nodeCount Case1786.getRow Case1786.getWeight
theorem root_bound : Case1786.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1786.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1786.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1786.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1786.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1786.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1786.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1786.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1786.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1786.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1786.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1786.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case1786.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case1786.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case1786.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case1786.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case1786.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case1786.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case1786.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case1786.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case1786.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case1786.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case1786.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1786.rowBlock b)=true := by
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
          change blockCheck caseLookup (64*0) Case1786.rowBlock00000=true
          exact block_00000
        ·
          have he : b=1 := by omega
          subst b
          change blockCheck caseLookup (64*1) Case1786.rowBlock00001=true
          exact block_00001
      ·
        by_cases h3 : b<3
        ·
          have he : b=2 := by omega
          subst b
          change blockCheck caseLookup (64*2) Case1786.rowBlock00002=true
          exact block_00002
        ·
          have he : b=3 := by omega
          subst b
          change blockCheck caseLookup (64*3) Case1786.rowBlock00003=true
          exact block_00003
    ·
      by_cases h6 : b<6
      ·
        by_cases h5 : b<5
        ·
          have he : b=4 := by omega
          subst b
          change blockCheck caseLookup (64*4) Case1786.rowBlock00004=true
          exact block_00004
        ·
          have he : b=5 := by omega
          subst b
          change blockCheck caseLookup (64*5) Case1786.rowBlock00005=true
          exact block_00005
      ·
        by_cases h7 : b<7
        ·
          have he : b=6 := by omega
          subst b
          change blockCheck caseLookup (64*6) Case1786.rowBlock00006=true
          exact block_00006
        ·
          have he : b=7 := by omega
          subst b
          change blockCheck caseLookup (64*7) Case1786.rowBlock00007=true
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
          change blockCheck caseLookup (64*8) Case1786.rowBlock00008=true
          exact block_00008
        ·
          have he : b=9 := by omega
          subst b
          change blockCheck caseLookup (64*9) Case1786.rowBlock00009=true
          exact block_00009
      ·
        by_cases h11 : b<11
        ·
          have he : b=10 := by omega
          subst b
          change blockCheck caseLookup (64*10) Case1786.rowBlock00010=true
          exact block_00010
        ·
          have he : b=11 := by omega
          subst b
          change blockCheck caseLookup (64*11) Case1786.rowBlock00011=true
          exact block_00011
    ·
      by_cases h14 : b<14
      ·
        by_cases h13 : b<13
        ·
          have he : b=12 := by omega
          subst b
          change blockCheck caseLookup (64*12) Case1786.rowBlock00012=true
          exact block_00012
        ·
          have he : b=13 := by omega
          subst b
          change blockCheck caseLookup (64*13) Case1786.rowBlock00013=true
          exact block_00013
      ·
        by_cases h15 : b<15
        ·
          have he : b=14 := by omega
          subst b
          change blockCheck caseLookup (64*14) Case1786.rowBlock00014=true
          exact block_00014
        ·
          by_cases h16 : b<16
          ·
            have he : b=15 := by omega
            subst b
            change blockCheck caseLookup (64*15) Case1786.rowBlock00015=true
            exact block_00015
          ·
            have he : b=16 := by omega
            subst b
            change blockCheck caseLookup (64*16) Case1786.rowBlock00016=true
            exact block_00016
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1786.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1786.nodeCount Case1786.getRow Case1786.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1786.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1786.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1786.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1786
namespace TanukiP62.OutputGraphBranchCover.SplitCase1787
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1787.nodeCount Case1787.getRow Case1787.getWeight
theorem root_bound : Case1787.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1787.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1787.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1787.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1787.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1787.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1787.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1787.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1787.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1787.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1787.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1787.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case1787.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case1787.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case1787.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case1787.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case1787.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case1787.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case1787.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case1787.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case1787.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case1787.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case1787.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case1787.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case1787.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case1787.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case1787.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case1787.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case1787.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case1787.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case1787.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case1787.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case1787.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case1787.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case1787.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case1787.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case1787.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem block_00031 : blockCheck caseLookup 1984 Case1787.rowBlock00031=true := by decide +kernel
#print axioms block_00031
theorem block_00032 : blockCheck caseLookup 2048 Case1787.rowBlock00032=true := by decide +kernel
#print axioms block_00032
theorem block_00033 : blockCheck caseLookup 2112 Case1787.rowBlock00033=true := by decide +kernel
#print axioms block_00033
theorem block_00034 : blockCheck caseLookup 2176 Case1787.rowBlock00034=true := by decide +kernel
#print axioms block_00034
theorem block_00035 : blockCheck caseLookup 2240 Case1787.rowBlock00035=true := by decide +kernel
#print axioms block_00035
theorem block_00036 : blockCheck caseLookup 2304 Case1787.rowBlock00036=true := by decide +kernel
#print axioms block_00036
theorem block_00037 : blockCheck caseLookup 2368 Case1787.rowBlock00037=true := by decide +kernel
#print axioms block_00037
theorem block_00038 : blockCheck caseLookup 2432 Case1787.rowBlock00038=true := by decide +kernel
#print axioms block_00038
theorem block_00039 : blockCheck caseLookup 2496 Case1787.rowBlock00039=true := by decide +kernel
#print axioms block_00039
theorem block_00040 : blockCheck caseLookup 2560 Case1787.rowBlock00040=true := by decide +kernel
#print axioms block_00040
theorem block_00041 : blockCheck caseLookup 2624 Case1787.rowBlock00041=true := by decide +kernel
#print axioms block_00041
theorem block_00042 : blockCheck caseLookup 2688 Case1787.rowBlock00042=true := by decide +kernel
#print axioms block_00042
theorem block_00043 : blockCheck caseLookup 2752 Case1787.rowBlock00043=true := by decide +kernel
#print axioms block_00043
theorem block_00044 : blockCheck caseLookup 2816 Case1787.rowBlock00044=true := by decide +kernel
#print axioms block_00044
theorem block_00045 : blockCheck caseLookup 2880 Case1787.rowBlock00045=true := by decide +kernel
#print axioms block_00045
theorem block_00046 : blockCheck caseLookup 2944 Case1787.rowBlock00046=true := by decide +kernel
#print axioms block_00046
theorem block_00047 : blockCheck caseLookup 3008 Case1787.rowBlock00047=true := by decide +kernel
#print axioms block_00047
theorem block_00048 : blockCheck caseLookup 3072 Case1787.rowBlock00048=true := by decide +kernel
#print axioms block_00048
theorem block_00049 : blockCheck caseLookup 3136 Case1787.rowBlock00049=true := by decide +kernel
#print axioms block_00049
theorem block_00050 : blockCheck caseLookup 3200 Case1787.rowBlock00050=true := by decide +kernel
#print axioms block_00050
theorem block_00051 : blockCheck caseLookup 3264 Case1787.rowBlock00051=true := by decide +kernel
#print axioms block_00051
theorem block_00052 : blockCheck caseLookup 3328 Case1787.rowBlock00052=true := by decide +kernel
#print axioms block_00052
theorem block_00053 : blockCheck caseLookup 3392 Case1787.rowBlock00053=true := by decide +kernel
#print axioms block_00053
theorem block_00054 : blockCheck caseLookup 3456 Case1787.rowBlock00054=true := by decide +kernel
#print axioms block_00054
theorem block_00055 : blockCheck caseLookup 3520 Case1787.rowBlock00055=true := by decide +kernel
#print axioms block_00055
theorem block_00056 : blockCheck caseLookup 3584 Case1787.rowBlock00056=true := by decide +kernel
#print axioms block_00056
theorem block_00057 : blockCheck caseLookup 3648 Case1787.rowBlock00057=true := by decide +kernel
#print axioms block_00057
theorem block_00058 : blockCheck caseLookup 3712 Case1787.rowBlock00058=true := by decide +kernel
#print axioms block_00058
theorem block_00059 : blockCheck caseLookup 3776 Case1787.rowBlock00059=true := by decide +kernel
#print axioms block_00059
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1787.rowBlock b)=true := by
  change b<60 at hb
  by_cases h30 : b<30
  ·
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
            change blockCheck caseLookup (64*0) Case1787.rowBlock00000=true
            exact block_00000
          ·
            by_cases h2 : b<2
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck caseLookup (64*1) Case1787.rowBlock00001=true
              exact block_00001
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck caseLookup (64*2) Case1787.rowBlock00002=true
              exact block_00002
        ·
          by_cases h5 : b<5
          ·
            by_cases h4 : b<4
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck caseLookup (64*3) Case1787.rowBlock00003=true
              exact block_00003
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck caseLookup (64*4) Case1787.rowBlock00004=true
              exact block_00004
          ·
            by_cases h6 : b<6
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck caseLookup (64*5) Case1787.rowBlock00005=true
              exact block_00005
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck caseLookup (64*6) Case1787.rowBlock00006=true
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
              change blockCheck caseLookup (64*7) Case1787.rowBlock00007=true
              exact block_00007
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck caseLookup (64*8) Case1787.rowBlock00008=true
              exact block_00008
          ·
            by_cases h10 : b<10
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck caseLookup (64*9) Case1787.rowBlock00009=true
              exact block_00009
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck caseLookup (64*10) Case1787.rowBlock00010=true
              exact block_00010
        ·
          by_cases h13 : b<13
          ·
            by_cases h12 : b<12
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck caseLookup (64*11) Case1787.rowBlock00011=true
              exact block_00011
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck caseLookup (64*12) Case1787.rowBlock00012=true
              exact block_00012
          ·
            by_cases h14 : b<14
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck caseLookup (64*13) Case1787.rowBlock00013=true
              exact block_00013
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck caseLookup (64*14) Case1787.rowBlock00014=true
              exact block_00014
    ·
      by_cases h22 : b<22
      ·
        by_cases h18 : b<18
        ·
          by_cases h16 : b<16
          ·
            have he : b=15 := by omega
            subst b
            change blockCheck caseLookup (64*15) Case1787.rowBlock00015=true
            exact block_00015
          ·
            by_cases h17 : b<17
            ·
              have he : b=16 := by omega
              subst b
              change blockCheck caseLookup (64*16) Case1787.rowBlock00016=true
              exact block_00016
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck caseLookup (64*17) Case1787.rowBlock00017=true
              exact block_00017
        ·
          by_cases h20 : b<20
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck caseLookup (64*18) Case1787.rowBlock00018=true
              exact block_00018
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck caseLookup (64*19) Case1787.rowBlock00019=true
              exact block_00019
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck caseLookup (64*20) Case1787.rowBlock00020=true
              exact block_00020
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck caseLookup (64*21) Case1787.rowBlock00021=true
              exact block_00021
      ·
        by_cases h26 : b<26
        ·
          by_cases h24 : b<24
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck caseLookup (64*22) Case1787.rowBlock00022=true
              exact block_00022
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck caseLookup (64*23) Case1787.rowBlock00023=true
              exact block_00023
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck caseLookup (64*24) Case1787.rowBlock00024=true
              exact block_00024
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck caseLookup (64*25) Case1787.rowBlock00025=true
              exact block_00025
        ·
          by_cases h28 : b<28
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck caseLookup (64*26) Case1787.rowBlock00026=true
              exact block_00026
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck caseLookup (64*27) Case1787.rowBlock00027=true
              exact block_00027
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck caseLookup (64*28) Case1787.rowBlock00028=true
              exact block_00028
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck caseLookup (64*29) Case1787.rowBlock00029=true
              exact block_00029
  ·
    by_cases h45 : b<45
    ·
      by_cases h37 : b<37
      ·
        by_cases h33 : b<33
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change blockCheck caseLookup (64*30) Case1787.rowBlock00030=true
            exact block_00030
          ·
            by_cases h32 : b<32
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck caseLookup (64*31) Case1787.rowBlock00031=true
              exact block_00031
            ·
              have he : b=32 := by omega
              subst b
              change blockCheck caseLookup (64*32) Case1787.rowBlock00032=true
              exact block_00032
        ·
          by_cases h35 : b<35
          ·
            by_cases h34 : b<34
            ·
              have he : b=33 := by omega
              subst b
              change blockCheck caseLookup (64*33) Case1787.rowBlock00033=true
              exact block_00033
            ·
              have he : b=34 := by omega
              subst b
              change blockCheck caseLookup (64*34) Case1787.rowBlock00034=true
              exact block_00034
          ·
            by_cases h36 : b<36
            ·
              have he : b=35 := by omega
              subst b
              change blockCheck caseLookup (64*35) Case1787.rowBlock00035=true
              exact block_00035
            ·
              have he : b=36 := by omega
              subst b
              change blockCheck caseLookup (64*36) Case1787.rowBlock00036=true
              exact block_00036
      ·
        by_cases h41 : b<41
        ·
          by_cases h39 : b<39
          ·
            by_cases h38 : b<38
            ·
              have he : b=37 := by omega
              subst b
              change blockCheck caseLookup (64*37) Case1787.rowBlock00037=true
              exact block_00037
            ·
              have he : b=38 := by omega
              subst b
              change blockCheck caseLookup (64*38) Case1787.rowBlock00038=true
              exact block_00038
          ·
            by_cases h40 : b<40
            ·
              have he : b=39 := by omega
              subst b
              change blockCheck caseLookup (64*39) Case1787.rowBlock00039=true
              exact block_00039
            ·
              have he : b=40 := by omega
              subst b
              change blockCheck caseLookup (64*40) Case1787.rowBlock00040=true
              exact block_00040
        ·
          by_cases h43 : b<43
          ·
            by_cases h42 : b<42
            ·
              have he : b=41 := by omega
              subst b
              change blockCheck caseLookup (64*41) Case1787.rowBlock00041=true
              exact block_00041
            ·
              have he : b=42 := by omega
              subst b
              change blockCheck caseLookup (64*42) Case1787.rowBlock00042=true
              exact block_00042
          ·
            by_cases h44 : b<44
            ·
              have he : b=43 := by omega
              subst b
              change blockCheck caseLookup (64*43) Case1787.rowBlock00043=true
              exact block_00043
            ·
              have he : b=44 := by omega
              subst b
              change blockCheck caseLookup (64*44) Case1787.rowBlock00044=true
              exact block_00044
    ·
      by_cases h52 : b<52
      ·
        by_cases h48 : b<48
        ·
          by_cases h46 : b<46
          ·
            have he : b=45 := by omega
            subst b
            change blockCheck caseLookup (64*45) Case1787.rowBlock00045=true
            exact block_00045
          ·
            by_cases h47 : b<47
            ·
              have he : b=46 := by omega
              subst b
              change blockCheck caseLookup (64*46) Case1787.rowBlock00046=true
              exact block_00046
            ·
              have he : b=47 := by omega
              subst b
              change blockCheck caseLookup (64*47) Case1787.rowBlock00047=true
              exact block_00047
        ·
          by_cases h50 : b<50
          ·
            by_cases h49 : b<49
            ·
              have he : b=48 := by omega
              subst b
              change blockCheck caseLookup (64*48) Case1787.rowBlock00048=true
              exact block_00048
            ·
              have he : b=49 := by omega
              subst b
              change blockCheck caseLookup (64*49) Case1787.rowBlock00049=true
              exact block_00049
          ·
            by_cases h51 : b<51
            ·
              have he : b=50 := by omega
              subst b
              change blockCheck caseLookup (64*50) Case1787.rowBlock00050=true
              exact block_00050
            ·
              have he : b=51 := by omega
              subst b
              change blockCheck caseLookup (64*51) Case1787.rowBlock00051=true
              exact block_00051
      ·
        by_cases h56 : b<56
        ·
          by_cases h54 : b<54
          ·
            by_cases h53 : b<53
            ·
              have he : b=52 := by omega
              subst b
              change blockCheck caseLookup (64*52) Case1787.rowBlock00052=true
              exact block_00052
            ·
              have he : b=53 := by omega
              subst b
              change blockCheck caseLookup (64*53) Case1787.rowBlock00053=true
              exact block_00053
          ·
            by_cases h55 : b<55
            ·
              have he : b=54 := by omega
              subst b
              change blockCheck caseLookup (64*54) Case1787.rowBlock00054=true
              exact block_00054
            ·
              have he : b=55 := by omega
              subst b
              change blockCheck caseLookup (64*55) Case1787.rowBlock00055=true
              exact block_00055
        ·
          by_cases h58 : b<58
          ·
            by_cases h57 : b<57
            ·
              have he : b=56 := by omega
              subst b
              change blockCheck caseLookup (64*56) Case1787.rowBlock00056=true
              exact block_00056
            ·
              have he : b=57 := by omega
              subst b
              change blockCheck caseLookup (64*57) Case1787.rowBlock00057=true
              exact block_00057
          ·
            by_cases h59 : b<59
            ·
              have he : b=58 := by omega
              subst b
              change blockCheck caseLookup (64*58) Case1787.rowBlock00058=true
              exact block_00058
            ·
              have he : b=59 := by omega
              subst b
              change blockCheck caseLookup (64*59) Case1787.rowBlock00059=true
              exact block_00059
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1787.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1787.nodeCount Case1787.getRow Case1787.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1787.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1787.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1787.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1787
namespace TanukiP62.OutputGraphBranchCover.SplitCase1788
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1788.nodeCount Case1788.getRow Case1788.getWeight
theorem root_bound : Case1788.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1788.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1788.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1788.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1788.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1788.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1788.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1788.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1788.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1788.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1788.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1788.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case1788.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case1788.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case1788.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case1788.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case1788.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case1788.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case1788.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case1788.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case1788.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case1788.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case1788.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case1788.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case1788.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1788.rowBlock b)=true := by
  change b<19 at hb
  by_cases h9 : b<9
  ·
    by_cases h4 : b<4
    ·
      by_cases h2 : b<2
      ·
        by_cases h1 : b<1
        ·
          have he : b=0 := by omega
          subst b
          change blockCheck caseLookup (64*0) Case1788.rowBlock00000=true
          exact block_00000
        ·
          have he : b=1 := by omega
          subst b
          change blockCheck caseLookup (64*1) Case1788.rowBlock00001=true
          exact block_00001
      ·
        by_cases h3 : b<3
        ·
          have he : b=2 := by omega
          subst b
          change blockCheck caseLookup (64*2) Case1788.rowBlock00002=true
          exact block_00002
        ·
          have he : b=3 := by omega
          subst b
          change blockCheck caseLookup (64*3) Case1788.rowBlock00003=true
          exact block_00003
    ·
      by_cases h6 : b<6
      ·
        by_cases h5 : b<5
        ·
          have he : b=4 := by omega
          subst b
          change blockCheck caseLookup (64*4) Case1788.rowBlock00004=true
          exact block_00004
        ·
          have he : b=5 := by omega
          subst b
          change blockCheck caseLookup (64*5) Case1788.rowBlock00005=true
          exact block_00005
      ·
        by_cases h7 : b<7
        ·
          have he : b=6 := by omega
          subst b
          change blockCheck caseLookup (64*6) Case1788.rowBlock00006=true
          exact block_00006
        ·
          by_cases h8 : b<8
          ·
            have he : b=7 := by omega
            subst b
            change blockCheck caseLookup (64*7) Case1788.rowBlock00007=true
            exact block_00007
          ·
            have he : b=8 := by omega
            subst b
            change blockCheck caseLookup (64*8) Case1788.rowBlock00008=true
            exact block_00008
  ·
    by_cases h14 : b<14
    ·
      by_cases h11 : b<11
      ·
        by_cases h10 : b<10
        ·
          have he : b=9 := by omega
          subst b
          change blockCheck caseLookup (64*9) Case1788.rowBlock00009=true
          exact block_00009
        ·
          have he : b=10 := by omega
          subst b
          change blockCheck caseLookup (64*10) Case1788.rowBlock00010=true
          exact block_00010
      ·
        by_cases h12 : b<12
        ·
          have he : b=11 := by omega
          subst b
          change blockCheck caseLookup (64*11) Case1788.rowBlock00011=true
          exact block_00011
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change blockCheck caseLookup (64*12) Case1788.rowBlock00012=true
            exact block_00012
          ·
            have he : b=13 := by omega
            subst b
            change blockCheck caseLookup (64*13) Case1788.rowBlock00013=true
            exact block_00013
    ·
      by_cases h16 : b<16
      ·
        by_cases h15 : b<15
        ·
          have he : b=14 := by omega
          subst b
          change blockCheck caseLookup (64*14) Case1788.rowBlock00014=true
          exact block_00014
        ·
          have he : b=15 := by omega
          subst b
          change blockCheck caseLookup (64*15) Case1788.rowBlock00015=true
          exact block_00015
      ·
        by_cases h17 : b<17
        ·
          have he : b=16 := by omega
          subst b
          change blockCheck caseLookup (64*16) Case1788.rowBlock00016=true
          exact block_00016
        ·
          by_cases h18 : b<18
          ·
            have he : b=17 := by omega
            subst b
            change blockCheck caseLookup (64*17) Case1788.rowBlock00017=true
            exact block_00017
          ·
            have he : b=18 := by omega
            subst b
            change blockCheck caseLookup (64*18) Case1788.rowBlock00018=true
            exact block_00018
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1788.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1788.nodeCount Case1788.getRow Case1788.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1788.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1788.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1788.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1788
namespace TanukiP62.OutputGraphBranchCover.SplitCase1789
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1789.nodeCount Case1789.getRow Case1789.getWeight
theorem root_bound : Case1789.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1789.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1789.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1789.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1789.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1789.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1789.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1789.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1789.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1789.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1789.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1789.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case1789.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case1789.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case1789.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case1789.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case1789.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case1789.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case1789.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case1789.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case1789.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case1789.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case1789.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case1789.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case1789.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case1789.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case1789.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case1789.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case1789.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case1789.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case1789.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case1789.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case1789.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case1789.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case1789.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case1789.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case1789.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem block_00031 : blockCheck caseLookup 1984 Case1789.rowBlock00031=true := by decide +kernel
#print axioms block_00031
theorem block_00032 : blockCheck caseLookup 2048 Case1789.rowBlock00032=true := by decide +kernel
#print axioms block_00032
theorem block_00033 : blockCheck caseLookup 2112 Case1789.rowBlock00033=true := by decide +kernel
#print axioms block_00033
theorem block_00034 : blockCheck caseLookup 2176 Case1789.rowBlock00034=true := by decide +kernel
#print axioms block_00034
theorem block_00035 : blockCheck caseLookup 2240 Case1789.rowBlock00035=true := by decide +kernel
#print axioms block_00035
theorem block_00036 : blockCheck caseLookup 2304 Case1789.rowBlock00036=true := by decide +kernel
#print axioms block_00036
theorem block_00037 : blockCheck caseLookup 2368 Case1789.rowBlock00037=true := by decide +kernel
#print axioms block_00037
theorem block_00038 : blockCheck caseLookup 2432 Case1789.rowBlock00038=true := by decide +kernel
#print axioms block_00038
theorem block_00039 : blockCheck caseLookup 2496 Case1789.rowBlock00039=true := by decide +kernel
#print axioms block_00039
theorem block_00040 : blockCheck caseLookup 2560 Case1789.rowBlock00040=true := by decide +kernel
#print axioms block_00040
theorem block_00041 : blockCheck caseLookup 2624 Case1789.rowBlock00041=true := by decide +kernel
#print axioms block_00041
theorem block_00042 : blockCheck caseLookup 2688 Case1789.rowBlock00042=true := by decide +kernel
#print axioms block_00042
theorem block_00043 : blockCheck caseLookup 2752 Case1789.rowBlock00043=true := by decide +kernel
#print axioms block_00043
theorem block_00044 : blockCheck caseLookup 2816 Case1789.rowBlock00044=true := by decide +kernel
#print axioms block_00044
theorem block_00045 : blockCheck caseLookup 2880 Case1789.rowBlock00045=true := by decide +kernel
#print axioms block_00045
theorem block_00046 : blockCheck caseLookup 2944 Case1789.rowBlock00046=true := by decide +kernel
#print axioms block_00046
theorem block_00047 : blockCheck caseLookup 3008 Case1789.rowBlock00047=true := by decide +kernel
#print axioms block_00047
theorem block_00048 : blockCheck caseLookup 3072 Case1789.rowBlock00048=true := by decide +kernel
#print axioms block_00048
theorem block_00049 : blockCheck caseLookup 3136 Case1789.rowBlock00049=true := by decide +kernel
#print axioms block_00049
theorem block_00050 : blockCheck caseLookup 3200 Case1789.rowBlock00050=true := by decide +kernel
#print axioms block_00050
theorem block_00051 : blockCheck caseLookup 3264 Case1789.rowBlock00051=true := by decide +kernel
#print axioms block_00051
theorem block_00052 : blockCheck caseLookup 3328 Case1789.rowBlock00052=true := by decide +kernel
#print axioms block_00052
theorem block_00053 : blockCheck caseLookup 3392 Case1789.rowBlock00053=true := by decide +kernel
#print axioms block_00053
theorem block_00054 : blockCheck caseLookup 3456 Case1789.rowBlock00054=true := by decide +kernel
#print axioms block_00054
theorem block_00055 : blockCheck caseLookup 3520 Case1789.rowBlock00055=true := by decide +kernel
#print axioms block_00055
theorem block_00056 : blockCheck caseLookup 3584 Case1789.rowBlock00056=true := by decide +kernel
#print axioms block_00056
theorem block_00057 : blockCheck caseLookup 3648 Case1789.rowBlock00057=true := by decide +kernel
#print axioms block_00057
theorem block_00058 : blockCheck caseLookup 3712 Case1789.rowBlock00058=true := by decide +kernel
#print axioms block_00058
theorem block_00059 : blockCheck caseLookup 3776 Case1789.rowBlock00059=true := by decide +kernel
#print axioms block_00059
theorem block_00060 : blockCheck caseLookup 3840 Case1789.rowBlock00060=true := by decide +kernel
#print axioms block_00060
theorem block_00061 : blockCheck caseLookup 3904 Case1789.rowBlock00061=true := by decide +kernel
#print axioms block_00061
theorem block_00062 : blockCheck caseLookup 3968 Case1789.rowBlock00062=true := by decide +kernel
#print axioms block_00062
theorem block_00063 : blockCheck caseLookup 4032 Case1789.rowBlock00063=true := by decide +kernel
#print axioms block_00063
theorem block_00064 : blockCheck caseLookup 4096 Case1789.rowBlock00064=true := by decide +kernel
#print axioms block_00064
theorem block_00065 : blockCheck caseLookup 4160 Case1789.rowBlock00065=true := by decide +kernel
#print axioms block_00065
theorem block_00066 : blockCheck caseLookup 4224 Case1789.rowBlock00066=true := by decide +kernel
#print axioms block_00066
theorem block_00067 : blockCheck caseLookup 4288 Case1789.rowBlock00067=true := by decide +kernel
#print axioms block_00067
theorem block_00068 : blockCheck caseLookup 4352 Case1789.rowBlock00068=true := by decide +kernel
#print axioms block_00068
theorem block_00069 : blockCheck caseLookup 4416 Case1789.rowBlock00069=true := by decide +kernel
#print axioms block_00069
theorem block_00070 : blockCheck caseLookup 4480 Case1789.rowBlock00070=true := by decide +kernel
#print axioms block_00070
theorem block_00071 : blockCheck caseLookup 4544 Case1789.rowBlock00071=true := by decide +kernel
#print axioms block_00071
theorem block_00072 : blockCheck caseLookup 4608 Case1789.rowBlock00072=true := by decide +kernel
#print axioms block_00072
theorem block_00073 : blockCheck caseLookup 4672 Case1789.rowBlock00073=true := by decide +kernel
#print axioms block_00073
theorem block_00074 : blockCheck caseLookup 4736 Case1789.rowBlock00074=true := by decide +kernel
#print axioms block_00074
theorem block_00075 : blockCheck caseLookup 4800 Case1789.rowBlock00075=true := by decide +kernel
#print axioms block_00075
theorem block_00076 : blockCheck caseLookup 4864 Case1789.rowBlock00076=true := by decide +kernel
#print axioms block_00076
theorem block_00077 : blockCheck caseLookup 4928 Case1789.rowBlock00077=true := by decide +kernel
#print axioms block_00077
theorem block_00078 : blockCheck caseLookup 4992 Case1789.rowBlock00078=true := by decide +kernel
#print axioms block_00078
theorem block_00079 : blockCheck caseLookup 5056 Case1789.rowBlock00079=true := by decide +kernel
#print axioms block_00079
theorem block_00080 : blockCheck caseLookup 5120 Case1789.rowBlock00080=true := by decide +kernel
#print axioms block_00080
theorem block_00081 : blockCheck caseLookup 5184 Case1789.rowBlock00081=true := by decide +kernel
#print axioms block_00081
theorem block_00082 : blockCheck caseLookup 5248 Case1789.rowBlock00082=true := by decide +kernel
#print axioms block_00082
theorem block_00083 : blockCheck caseLookup 5312 Case1789.rowBlock00083=true := by decide +kernel
#print axioms block_00083
theorem block_00084 : blockCheck caseLookup 5376 Case1789.rowBlock00084=true := by decide +kernel
#print axioms block_00084
theorem block_00085 : blockCheck caseLookup 5440 Case1789.rowBlock00085=true := by decide +kernel
#print axioms block_00085
theorem block_00086 : blockCheck caseLookup 5504 Case1789.rowBlock00086=true := by decide +kernel
#print axioms block_00086
theorem block_00087 : blockCheck caseLookup 5568 Case1789.rowBlock00087=true := by decide +kernel
#print axioms block_00087
theorem block_00088 : blockCheck caseLookup 5632 Case1789.rowBlock00088=true := by decide +kernel
#print axioms block_00088
theorem block_00089 : blockCheck caseLookup 5696 Case1789.rowBlock00089=true := by decide +kernel
#print axioms block_00089
theorem block_00090 : blockCheck caseLookup 5760 Case1789.rowBlock00090=true := by decide +kernel
#print axioms block_00090
theorem block_00091 : blockCheck caseLookup 5824 Case1789.rowBlock00091=true := by decide +kernel
#print axioms block_00091
theorem block_00092 : blockCheck caseLookup 5888 Case1789.rowBlock00092=true := by decide +kernel
#print axioms block_00092
theorem block_00093 : blockCheck caseLookup 5952 Case1789.rowBlock00093=true := by decide +kernel
#print axioms block_00093
theorem block_00094 : blockCheck caseLookup 6016 Case1789.rowBlock00094=true := by decide +kernel
#print axioms block_00094
theorem block_00095 : blockCheck caseLookup 6080 Case1789.rowBlock00095=true := by decide +kernel
#print axioms block_00095
theorem block_00096 : blockCheck caseLookup 6144 Case1789.rowBlock00096=true := by decide +kernel
#print axioms block_00096
theorem block_00097 : blockCheck caseLookup 6208 Case1789.rowBlock00097=true := by decide +kernel
#print axioms block_00097
theorem block_00098 : blockCheck caseLookup 6272 Case1789.rowBlock00098=true := by decide +kernel
#print axioms block_00098
theorem block_00099 : blockCheck caseLookup 6336 Case1789.rowBlock00099=true := by decide +kernel
#print axioms block_00099
theorem block_00100 : blockCheck caseLookup 6400 Case1789.rowBlock00100=true := by decide +kernel
#print axioms block_00100
theorem block_00101 : blockCheck caseLookup 6464 Case1789.rowBlock00101=true := by decide +kernel
#print axioms block_00101
theorem block_00102 : blockCheck caseLookup 6528 Case1789.rowBlock00102=true := by decide +kernel
#print axioms block_00102
theorem block_00103 : blockCheck caseLookup 6592 Case1789.rowBlock00103=true := by decide +kernel
#print axioms block_00103
theorem block_00104 : blockCheck caseLookup 6656 Case1789.rowBlock00104=true := by decide +kernel
#print axioms block_00104
theorem block_00105 : blockCheck caseLookup 6720 Case1789.rowBlock00105=true := by decide +kernel
#print axioms block_00105
theorem block_00106 : blockCheck caseLookup 6784 Case1789.rowBlock00106=true := by decide +kernel
#print axioms block_00106
theorem block_00107 : blockCheck caseLookup 6848 Case1789.rowBlock00107=true := by decide +kernel
#print axioms block_00107
theorem block_00108 : blockCheck caseLookup 6912 Case1789.rowBlock00108=true := by decide +kernel
#print axioms block_00108
theorem block_00109 : blockCheck caseLookup 6976 Case1789.rowBlock00109=true := by decide +kernel
#print axioms block_00109
theorem block_00110 : blockCheck caseLookup 7040 Case1789.rowBlock00110=true := by decide +kernel
#print axioms block_00110
theorem block_00111 : blockCheck caseLookup 7104 Case1789.rowBlock00111=true := by decide +kernel
#print axioms block_00111
theorem block_00112 : blockCheck caseLookup 7168 Case1789.rowBlock00112=true := by decide +kernel
#print axioms block_00112
theorem block_00113 : blockCheck caseLookup 7232 Case1789.rowBlock00113=true := by decide +kernel
#print axioms block_00113
theorem block_00114 : blockCheck caseLookup 7296 Case1789.rowBlock00114=true := by decide +kernel
#print axioms block_00114
theorem block_00115 : blockCheck caseLookup 7360 Case1789.rowBlock00115=true := by decide +kernel
#print axioms block_00115
theorem block_00116 : blockCheck caseLookup 7424 Case1789.rowBlock00116=true := by decide +kernel
#print axioms block_00116
theorem block_00117 : blockCheck caseLookup 7488 Case1789.rowBlock00117=true := by decide +kernel
#print axioms block_00117
theorem block_00118 : blockCheck caseLookup 7552 Case1789.rowBlock00118=true := by decide +kernel
#print axioms block_00118
theorem block_00119 : blockCheck caseLookup 7616 Case1789.rowBlock00119=true := by decide +kernel
#print axioms block_00119
theorem block_00120 : blockCheck caseLookup 7680 Case1789.rowBlock00120=true := by decide +kernel
#print axioms block_00120
theorem block_00121 : blockCheck caseLookup 7744 Case1789.rowBlock00121=true := by decide +kernel
#print axioms block_00121
theorem block_00122 : blockCheck caseLookup 7808 Case1789.rowBlock00122=true := by decide +kernel
#print axioms block_00122
theorem block_00123 : blockCheck caseLookup 7872 Case1789.rowBlock00123=true := by decide +kernel
#print axioms block_00123
theorem block_00124 : blockCheck caseLookup 7936 Case1789.rowBlock00124=true := by decide +kernel
#print axioms block_00124
theorem block_00125 : blockCheck caseLookup 8000 Case1789.rowBlock00125=true := by decide +kernel
#print axioms block_00125
theorem block_00126 : blockCheck caseLookup 8064 Case1789.rowBlock00126=true := by decide +kernel
#print axioms block_00126
theorem block_00127 : blockCheck caseLookup 8128 Case1789.rowBlock00127=true := by decide +kernel
#print axioms block_00127
theorem block_00128 : blockCheck caseLookup 8192 Case1789.rowBlock00128=true := by decide +kernel
#print axioms block_00128
theorem block_00129 : blockCheck caseLookup 8256 Case1789.rowBlock00129=true := by decide +kernel
#print axioms block_00129
theorem block_00130 : blockCheck caseLookup 8320 Case1789.rowBlock00130=true := by decide +kernel
#print axioms block_00130
theorem block_00131 : blockCheck caseLookup 8384 Case1789.rowBlock00131=true := by decide +kernel
#print axioms block_00131
theorem block_00132 : blockCheck caseLookup 8448 Case1789.rowBlock00132=true := by decide +kernel
#print axioms block_00132
theorem block_00133 : blockCheck caseLookup 8512 Case1789.rowBlock00133=true := by decide +kernel
#print axioms block_00133
theorem block_00134 : blockCheck caseLookup 8576 Case1789.rowBlock00134=true := by decide +kernel
#print axioms block_00134
theorem block_00135 : blockCheck caseLookup 8640 Case1789.rowBlock00135=true := by decide +kernel
#print axioms block_00135
theorem block_00136 : blockCheck caseLookup 8704 Case1789.rowBlock00136=true := by decide +kernel
#print axioms block_00136
theorem block_00137 : blockCheck caseLookup 8768 Case1789.rowBlock00137=true := by decide +kernel
#print axioms block_00137
theorem block_00138 : blockCheck caseLookup 8832 Case1789.rowBlock00138=true := by decide +kernel
#print axioms block_00138
theorem block_00139 : blockCheck caseLookup 8896 Case1789.rowBlock00139=true := by decide +kernel
#print axioms block_00139
theorem block_00140 : blockCheck caseLookup 8960 Case1789.rowBlock00140=true := by decide +kernel
#print axioms block_00140
theorem block_00141 : blockCheck caseLookup 9024 Case1789.rowBlock00141=true := by decide +kernel
#print axioms block_00141
theorem block_00142 : blockCheck caseLookup 9088 Case1789.rowBlock00142=true := by decide +kernel
#print axioms block_00142
theorem block_00143 : blockCheck caseLookup 9152 Case1789.rowBlock00143=true := by decide +kernel
#print axioms block_00143
theorem block_00144 : blockCheck caseLookup 9216 Case1789.rowBlock00144=true := by decide +kernel
#print axioms block_00144
theorem block_00145 : blockCheck caseLookup 9280 Case1789.rowBlock00145=true := by decide +kernel
#print axioms block_00145
theorem block_00146 : blockCheck caseLookup 9344 Case1789.rowBlock00146=true := by decide +kernel
#print axioms block_00146
theorem block_00147 : blockCheck caseLookup 9408 Case1789.rowBlock00147=true := by decide +kernel
#print axioms block_00147
theorem block_00148 : blockCheck caseLookup 9472 Case1789.rowBlock00148=true := by decide +kernel
#print axioms block_00148
theorem block_00149 : blockCheck caseLookup 9536 Case1789.rowBlock00149=true := by decide +kernel
#print axioms block_00149
theorem block_00150 : blockCheck caseLookup 9600 Case1789.rowBlock00150=true := by decide +kernel
#print axioms block_00150
theorem block_00151 : blockCheck caseLookup 9664 Case1789.rowBlock00151=true := by decide +kernel
#print axioms block_00151
theorem block_00152 : blockCheck caseLookup 9728 Case1789.rowBlock00152=true := by decide +kernel
#print axioms block_00152
theorem block_00153 : blockCheck caseLookup 9792 Case1789.rowBlock00153=true := by decide +kernel
#print axioms block_00153
theorem block_00154 : blockCheck caseLookup 9856 Case1789.rowBlock00154=true := by decide +kernel
#print axioms block_00154
theorem block_00155 : blockCheck caseLookup 9920 Case1789.rowBlock00155=true := by decide +kernel
#print axioms block_00155
theorem block_00156 : blockCheck caseLookup 9984 Case1789.rowBlock00156=true := by decide +kernel
#print axioms block_00156
theorem block_00157 : blockCheck caseLookup 10048 Case1789.rowBlock00157=true := by decide +kernel
#print axioms block_00157
theorem block_00158 : blockCheck caseLookup 10112 Case1789.rowBlock00158=true := by decide +kernel
#print axioms block_00158
theorem block_00159 : blockCheck caseLookup 10176 Case1789.rowBlock00159=true := by decide +kernel
#print axioms block_00159
theorem block_00160 : blockCheck caseLookup 10240 Case1789.rowBlock00160=true := by decide +kernel
#print axioms block_00160
theorem block_00161 : blockCheck caseLookup 10304 Case1789.rowBlock00161=true := by decide +kernel
#print axioms block_00161
theorem block_00162 : blockCheck caseLookup 10368 Case1789.rowBlock00162=true := by decide +kernel
#print axioms block_00162
theorem block_00163 : blockCheck caseLookup 10432 Case1789.rowBlock00163=true := by decide +kernel
#print axioms block_00163
theorem block_00164 : blockCheck caseLookup 10496 Case1789.rowBlock00164=true := by decide +kernel
#print axioms block_00164
theorem block_00165 : blockCheck caseLookup 10560 Case1789.rowBlock00165=true := by decide +kernel
#print axioms block_00165
theorem block_00166 : blockCheck caseLookup 10624 Case1789.rowBlock00166=true := by decide +kernel
#print axioms block_00166
theorem block_00167 : blockCheck caseLookup 10688 Case1789.rowBlock00167=true := by decide +kernel
#print axioms block_00167
theorem block_00168 : blockCheck caseLookup 10752 Case1789.rowBlock00168=true := by decide +kernel
#print axioms block_00168
theorem block_00169 : blockCheck caseLookup 10816 Case1789.rowBlock00169=true := by decide +kernel
#print axioms block_00169
theorem block_00170 : blockCheck caseLookup 10880 Case1789.rowBlock00170=true := by decide +kernel
#print axioms block_00170
theorem block_00171 : blockCheck caseLookup 10944 Case1789.rowBlock00171=true := by decide +kernel
#print axioms block_00171
theorem block_00172 : blockCheck caseLookup 11008 Case1789.rowBlock00172=true := by decide +kernel
#print axioms block_00172
theorem block_00173 : blockCheck caseLookup 11072 Case1789.rowBlock00173=true := by decide +kernel
#print axioms block_00173
theorem block_00174 : blockCheck caseLookup 11136 Case1789.rowBlock00174=true := by decide +kernel
#print axioms block_00174
theorem block_00175 : blockCheck caseLookup 11200 Case1789.rowBlock00175=true := by decide +kernel
#print axioms block_00175
theorem block_00176 : blockCheck caseLookup 11264 Case1789.rowBlock00176=true := by decide +kernel
#print axioms block_00176
theorem block_00177 : blockCheck caseLookup 11328 Case1789.rowBlock00177=true := by decide +kernel
#print axioms block_00177
theorem block_00178 : blockCheck caseLookup 11392 Case1789.rowBlock00178=true := by decide +kernel
#print axioms block_00178
theorem block_00179 : blockCheck caseLookup 11456 Case1789.rowBlock00179=true := by decide +kernel
#print axioms block_00179
theorem block_00180 : blockCheck caseLookup 11520 Case1789.rowBlock00180=true := by decide +kernel
#print axioms block_00180
theorem block_00181 : blockCheck caseLookup 11584 Case1789.rowBlock00181=true := by decide +kernel
#print axioms block_00181
theorem block_00182 : blockCheck caseLookup 11648 Case1789.rowBlock00182=true := by decide +kernel
#print axioms block_00182
theorem block_00183 : blockCheck caseLookup 11712 Case1789.rowBlock00183=true := by decide +kernel
#print axioms block_00183
theorem block_00184 : blockCheck caseLookup 11776 Case1789.rowBlock00184=true := by decide +kernel
#print axioms block_00184
theorem block_00185 : blockCheck caseLookup 11840 Case1789.rowBlock00185=true := by decide +kernel
#print axioms block_00185
theorem block_00186 : blockCheck caseLookup 11904 Case1789.rowBlock00186=true := by decide +kernel
#print axioms block_00186
theorem block_00187 : blockCheck caseLookup 11968 Case1789.rowBlock00187=true := by decide +kernel
#print axioms block_00187
theorem block_00188 : blockCheck caseLookup 12032 Case1789.rowBlock00188=true := by decide +kernel
#print axioms block_00188
theorem block_00189 : blockCheck caseLookup 12096 Case1789.rowBlock00189=true := by decide +kernel
#print axioms block_00189
theorem block_00190 : blockCheck caseLookup 12160 Case1789.rowBlock00190=true := by decide +kernel
#print axioms block_00190
theorem block_00191 : blockCheck caseLookup 12224 Case1789.rowBlock00191=true := by decide +kernel
#print axioms block_00191
theorem block_00192 : blockCheck caseLookup 12288 Case1789.rowBlock00192=true := by decide +kernel
#print axioms block_00192
theorem block_00193 : blockCheck caseLookup 12352 Case1789.rowBlock00193=true := by decide +kernel
#print axioms block_00193
theorem block_00194 : blockCheck caseLookup 12416 Case1789.rowBlock00194=true := by decide +kernel
#print axioms block_00194
theorem block_00195 : blockCheck caseLookup 12480 Case1789.rowBlock00195=true := by decide +kernel
#print axioms block_00195
theorem block_00196 : blockCheck caseLookup 12544 Case1789.rowBlock00196=true := by decide +kernel
#print axioms block_00196
theorem block_00197 : blockCheck caseLookup 12608 Case1789.rowBlock00197=true := by decide +kernel
#print axioms block_00197
theorem block_00198 : blockCheck caseLookup 12672 Case1789.rowBlock00198=true := by decide +kernel
#print axioms block_00198
theorem block_00199 : blockCheck caseLookup 12736 Case1789.rowBlock00199=true := by decide +kernel
#print axioms block_00199
theorem block_00200 : blockCheck caseLookup 12800 Case1789.rowBlock00200=true := by decide +kernel
#print axioms block_00200
theorem block_00201 : blockCheck caseLookup 12864 Case1789.rowBlock00201=true := by decide +kernel
#print axioms block_00201
theorem block_00202 : blockCheck caseLookup 12928 Case1789.rowBlock00202=true := by decide +kernel
#print axioms block_00202
theorem block_00203 : blockCheck caseLookup 12992 Case1789.rowBlock00203=true := by decide +kernel
#print axioms block_00203
theorem block_00204 : blockCheck caseLookup 13056 Case1789.rowBlock00204=true := by decide +kernel
#print axioms block_00204
theorem block_00205 : blockCheck caseLookup 13120 Case1789.rowBlock00205=true := by decide +kernel
#print axioms block_00205
theorem block_00206 : blockCheck caseLookup 13184 Case1789.rowBlock00206=true := by decide +kernel
#print axioms block_00206
theorem block_00207 : blockCheck caseLookup 13248 Case1789.rowBlock00207=true := by decide +kernel
#print axioms block_00207
theorem block_00208 : blockCheck caseLookup 13312 Case1789.rowBlock00208=true := by decide +kernel
#print axioms block_00208
theorem block_00209 : blockCheck caseLookup 13376 Case1789.rowBlock00209=true := by decide +kernel
#print axioms block_00209
theorem block_00210 : blockCheck caseLookup 13440 Case1789.rowBlock00210=true := by decide +kernel
#print axioms block_00210
theorem block_00211 : blockCheck caseLookup 13504 Case1789.rowBlock00211=true := by decide +kernel
#print axioms block_00211
theorem block_00212 : blockCheck caseLookup 13568 Case1789.rowBlock00212=true := by decide +kernel
#print axioms block_00212
theorem block_00213 : blockCheck caseLookup 13632 Case1789.rowBlock00213=true := by decide +kernel
#print axioms block_00213
theorem block_00214 : blockCheck caseLookup 13696 Case1789.rowBlock00214=true := by decide +kernel
#print axioms block_00214
theorem block_00215 : blockCheck caseLookup 13760 Case1789.rowBlock00215=true := by decide +kernel
#print axioms block_00215
theorem block_00216 : blockCheck caseLookup 13824 Case1789.rowBlock00216=true := by decide +kernel
#print axioms block_00216
theorem block_00217 : blockCheck caseLookup 13888 Case1789.rowBlock00217=true := by decide +kernel
#print axioms block_00217
theorem block_00218 : blockCheck caseLookup 13952 Case1789.rowBlock00218=true := by decide +kernel
#print axioms block_00218
theorem block_00219 : blockCheck caseLookup 14016 Case1789.rowBlock00219=true := by decide +kernel
#print axioms block_00219
theorem block_00220 : blockCheck caseLookup 14080 Case1789.rowBlock00220=true := by decide +kernel
#print axioms block_00220
theorem block_00221 : blockCheck caseLookup 14144 Case1789.rowBlock00221=true := by decide +kernel
#print axioms block_00221
theorem block_00222 : blockCheck caseLookup 14208 Case1789.rowBlock00222=true := by decide +kernel
#print axioms block_00222
theorem block_00223 : blockCheck caseLookup 14272 Case1789.rowBlock00223=true := by decide +kernel
#print axioms block_00223
theorem block_00224 : blockCheck caseLookup 14336 Case1789.rowBlock00224=true := by decide +kernel
#print axioms block_00224
theorem block_00225 : blockCheck caseLookup 14400 Case1789.rowBlock00225=true := by decide +kernel
#print axioms block_00225
theorem block_00226 : blockCheck caseLookup 14464 Case1789.rowBlock00226=true := by decide +kernel
#print axioms block_00226
theorem block_00227 : blockCheck caseLookup 14528 Case1789.rowBlock00227=true := by decide +kernel
#print axioms block_00227
theorem block_00228 : blockCheck caseLookup 14592 Case1789.rowBlock00228=true := by decide +kernel
#print axioms block_00228
theorem block_00229 : blockCheck caseLookup 14656 Case1789.rowBlock00229=true := by decide +kernel
#print axioms block_00229
theorem block_00230 : blockCheck caseLookup 14720 Case1789.rowBlock00230=true := by decide +kernel
#print axioms block_00230
theorem block_00231 : blockCheck caseLookup 14784 Case1789.rowBlock00231=true := by decide +kernel
#print axioms block_00231
theorem block_00232 : blockCheck caseLookup 14848 Case1789.rowBlock00232=true := by decide +kernel
#print axioms block_00232
theorem block_00233 : blockCheck caseLookup 14912 Case1789.rowBlock00233=true := by decide +kernel
#print axioms block_00233
theorem block_00234 : blockCheck caseLookup 14976 Case1789.rowBlock00234=true := by decide +kernel
#print axioms block_00234
theorem block_00235 : blockCheck caseLookup 15040 Case1789.rowBlock00235=true := by decide +kernel
#print axioms block_00235
theorem block_00236 : blockCheck caseLookup 15104 Case1789.rowBlock00236=true := by decide +kernel
#print axioms block_00236
theorem block_00237 : blockCheck caseLookup 15168 Case1789.rowBlock00237=true := by decide +kernel
#print axioms block_00237
theorem block_00238 : blockCheck caseLookup 15232 Case1789.rowBlock00238=true := by decide +kernel
#print axioms block_00238
theorem block_00239 : blockCheck caseLookup 15296 Case1789.rowBlock00239=true := by decide +kernel
#print axioms block_00239
theorem block_00240 : blockCheck caseLookup 15360 Case1789.rowBlock00240=true := by decide +kernel
#print axioms block_00240
theorem block_00241 : blockCheck caseLookup 15424 Case1789.rowBlock00241=true := by decide +kernel
#print axioms block_00241
theorem block_00242 : blockCheck caseLookup 15488 Case1789.rowBlock00242=true := by decide +kernel
#print axioms block_00242
theorem block_00243 : blockCheck caseLookup 15552 Case1789.rowBlock00243=true := by decide +kernel
#print axioms block_00243
theorem block_00244 : blockCheck caseLookup 15616 Case1789.rowBlock00244=true := by decide +kernel
#print axioms block_00244
theorem block_00245 : blockCheck caseLookup 15680 Case1789.rowBlock00245=true := by decide +kernel
#print axioms block_00245
theorem block_00246 : blockCheck caseLookup 15744 Case1789.rowBlock00246=true := by decide +kernel
#print axioms block_00246
theorem block_00247 : blockCheck caseLookup 15808 Case1789.rowBlock00247=true := by decide +kernel
#print axioms block_00247
theorem block_00248 : blockCheck caseLookup 15872 Case1789.rowBlock00248=true := by decide +kernel
#print axioms block_00248
theorem block_00249 : blockCheck caseLookup 15936 Case1789.rowBlock00249=true := by decide +kernel
#print axioms block_00249
theorem block_00250 : blockCheck caseLookup 16000 Case1789.rowBlock00250=true := by decide +kernel
#print axioms block_00250
theorem block_00251 : blockCheck caseLookup 16064 Case1789.rowBlock00251=true := by decide +kernel
#print axioms block_00251
theorem block_00252 : blockCheck caseLookup 16128 Case1789.rowBlock00252=true := by decide +kernel
#print axioms block_00252
theorem block_00253 : blockCheck caseLookup 16192 Case1789.rowBlock00253=true := by decide +kernel
#print axioms block_00253
theorem block_00254 : blockCheck caseLookup 16256 Case1789.rowBlock00254=true := by decide +kernel
#print axioms block_00254
theorem block_00255 : blockCheck caseLookup 16320 Case1789.rowBlock00255=true := by decide +kernel
#print axioms block_00255
theorem block_00256 : blockCheck caseLookup 16384 Case1789.rowBlock00256=true := by decide +kernel
#print axioms block_00256
theorem block_00257 : blockCheck caseLookup 16448 Case1789.rowBlock00257=true := by decide +kernel
#print axioms block_00257
theorem block_00258 : blockCheck caseLookup 16512 Case1789.rowBlock00258=true := by decide +kernel
#print axioms block_00258
theorem block_00259 : blockCheck caseLookup 16576 Case1789.rowBlock00259=true := by decide +kernel
#print axioms block_00259
theorem block_00260 : blockCheck caseLookup 16640 Case1789.rowBlock00260=true := by decide +kernel
#print axioms block_00260
theorem block_00261 : blockCheck caseLookup 16704 Case1789.rowBlock00261=true := by decide +kernel
#print axioms block_00261
theorem block_00262 : blockCheck caseLookup 16768 Case1789.rowBlock00262=true := by decide +kernel
#print axioms block_00262
theorem block_00263 : blockCheck caseLookup 16832 Case1789.rowBlock00263=true := by decide +kernel
#print axioms block_00263
theorem block_00264 : blockCheck caseLookup 16896 Case1789.rowBlock00264=true := by decide +kernel
#print axioms block_00264
theorem block_00265 : blockCheck caseLookup 16960 Case1789.rowBlock00265=true := by decide +kernel
#print axioms block_00265
theorem block_00266 : blockCheck caseLookup 17024 Case1789.rowBlock00266=true := by decide +kernel
#print axioms block_00266
theorem block_00267 : blockCheck caseLookup 17088 Case1789.rowBlock00267=true := by decide +kernel
#print axioms block_00267
theorem block_00268 : blockCheck caseLookup 17152 Case1789.rowBlock00268=true := by decide +kernel
#print axioms block_00268
theorem block_00269 : blockCheck caseLookup 17216 Case1789.rowBlock00269=true := by decide +kernel
#print axioms block_00269
theorem block_00270 : blockCheck caseLookup 17280 Case1789.rowBlock00270=true := by decide +kernel
#print axioms block_00270
theorem block_00271 : blockCheck caseLookup 17344 Case1789.rowBlock00271=true := by decide +kernel
#print axioms block_00271
theorem block_00272 : blockCheck caseLookup 17408 Case1789.rowBlock00272=true := by decide +kernel
#print axioms block_00272
theorem block_00273 : blockCheck caseLookup 17472 Case1789.rowBlock00273=true := by decide +kernel
#print axioms block_00273
theorem block_00274 : blockCheck caseLookup 17536 Case1789.rowBlock00274=true := by decide +kernel
#print axioms block_00274
theorem block_00275 : blockCheck caseLookup 17600 Case1789.rowBlock00275=true := by decide +kernel
#print axioms block_00275
theorem block_00276 : blockCheck caseLookup 17664 Case1789.rowBlock00276=true := by decide +kernel
#print axioms block_00276
theorem block_00277 : blockCheck caseLookup 17728 Case1789.rowBlock00277=true := by decide +kernel
#print axioms block_00277
theorem block_00278 : blockCheck caseLookup 17792 Case1789.rowBlock00278=true := by decide +kernel
#print axioms block_00278
theorem block_00279 : blockCheck caseLookup 17856 Case1789.rowBlock00279=true := by decide +kernel
#print axioms block_00279
theorem block_00280 : blockCheck caseLookup 17920 Case1789.rowBlock00280=true := by decide +kernel
#print axioms block_00280
theorem block_00281 : blockCheck caseLookup 17984 Case1789.rowBlock00281=true := by decide +kernel
#print axioms block_00281
theorem block_00282 : blockCheck caseLookup 18048 Case1789.rowBlock00282=true := by decide +kernel
#print axioms block_00282
theorem block_00283 : blockCheck caseLookup 18112 Case1789.rowBlock00283=true := by decide +kernel
#print axioms block_00283
theorem block_00284 : blockCheck caseLookup 18176 Case1789.rowBlock00284=true := by decide +kernel
#print axioms block_00284
theorem block_00285 : blockCheck caseLookup 18240 Case1789.rowBlock00285=true := by decide +kernel
#print axioms block_00285
theorem block_00286 : blockCheck caseLookup 18304 Case1789.rowBlock00286=true := by decide +kernel
#print axioms block_00286
theorem block_00287 : blockCheck caseLookup 18368 Case1789.rowBlock00287=true := by decide +kernel
#print axioms block_00287
theorem block_00288 : blockCheck caseLookup 18432 Case1789.rowBlock00288=true := by decide +kernel
#print axioms block_00288
theorem block_00289 : blockCheck caseLookup 18496 Case1789.rowBlock00289=true := by decide +kernel
#print axioms block_00289
theorem block_00290 : blockCheck caseLookup 18560 Case1789.rowBlock00290=true := by decide +kernel
#print axioms block_00290
theorem block_00291 : blockCheck caseLookup 18624 Case1789.rowBlock00291=true := by decide +kernel
#print axioms block_00291
theorem block_00292 : blockCheck caseLookup 18688 Case1789.rowBlock00292=true := by decide +kernel
#print axioms block_00292
theorem block_00293 : blockCheck caseLookup 18752 Case1789.rowBlock00293=true := by decide +kernel
#print axioms block_00293
theorem block_00294 : blockCheck caseLookup 18816 Case1789.rowBlock00294=true := by decide +kernel
#print axioms block_00294
theorem block_00295 : blockCheck caseLookup 18880 Case1789.rowBlock00295=true := by decide +kernel
#print axioms block_00295
theorem block_00296 : blockCheck caseLookup 18944 Case1789.rowBlock00296=true := by decide +kernel
#print axioms block_00296
theorem block_00297 : blockCheck caseLookup 19008 Case1789.rowBlock00297=true := by decide +kernel
#print axioms block_00297
theorem block_00298 : blockCheck caseLookup 19072 Case1789.rowBlock00298=true := by decide +kernel
#print axioms block_00298
theorem block_00299 : blockCheck caseLookup 19136 Case1789.rowBlock00299=true := by decide +kernel
#print axioms block_00299
theorem block_00300 : blockCheck caseLookup 19200 Case1789.rowBlock00300=true := by decide +kernel
#print axioms block_00300
theorem block_00301 : blockCheck caseLookup 19264 Case1789.rowBlock00301=true := by decide +kernel
#print axioms block_00301
theorem block_00302 : blockCheck caseLookup 19328 Case1789.rowBlock00302=true := by decide +kernel
#print axioms block_00302
theorem block_00303 : blockCheck caseLookup 19392 Case1789.rowBlock00303=true := by decide +kernel
#print axioms block_00303
theorem block_00304 : blockCheck caseLookup 19456 Case1789.rowBlock00304=true := by decide +kernel
#print axioms block_00304
theorem block_00305 : blockCheck caseLookup 19520 Case1789.rowBlock00305=true := by decide +kernel
#print axioms block_00305
theorem block_00306 : blockCheck caseLookup 19584 Case1789.rowBlock00306=true := by decide +kernel
#print axioms block_00306
theorem block_00307 : blockCheck caseLookup 19648 Case1789.rowBlock00307=true := by decide +kernel
#print axioms block_00307
theorem block_00308 : blockCheck caseLookup 19712 Case1789.rowBlock00308=true := by decide +kernel
#print axioms block_00308
theorem block_00309 : blockCheck caseLookup 19776 Case1789.rowBlock00309=true := by decide +kernel
#print axioms block_00309
theorem block_00310 : blockCheck caseLookup 19840 Case1789.rowBlock00310=true := by decide +kernel
#print axioms block_00310
theorem block_00311 : blockCheck caseLookup 19904 Case1789.rowBlock00311=true := by decide +kernel
#print axioms block_00311
theorem block_00312 : blockCheck caseLookup 19968 Case1789.rowBlock00312=true := by decide +kernel
#print axioms block_00312
theorem block_00313 : blockCheck caseLookup 20032 Case1789.rowBlock00313=true := by decide +kernel
#print axioms block_00313
theorem block_00314 : blockCheck caseLookup 20096 Case1789.rowBlock00314=true := by decide +kernel
#print axioms block_00314
theorem block_00315 : blockCheck caseLookup 20160 Case1789.rowBlock00315=true := by decide +kernel
#print axioms block_00315
theorem block_00316 : blockCheck caseLookup 20224 Case1789.rowBlock00316=true := by decide +kernel
#print axioms block_00316
theorem block_00317 : blockCheck caseLookup 20288 Case1789.rowBlock00317=true := by decide +kernel
#print axioms block_00317
theorem block_00318 : blockCheck caseLookup 20352 Case1789.rowBlock00318=true := by decide +kernel
#print axioms block_00318
theorem block_00319 : blockCheck caseLookup 20416 Case1789.rowBlock00319=true := by decide +kernel
#print axioms block_00319
theorem block_00320 : blockCheck caseLookup 20480 Case1789.rowBlock00320=true := by decide +kernel
#print axioms block_00320
theorem block_00321 : blockCheck caseLookup 20544 Case1789.rowBlock00321=true := by decide +kernel
#print axioms block_00321
theorem block_00322 : blockCheck caseLookup 20608 Case1789.rowBlock00322=true := by decide +kernel
#print axioms block_00322
theorem block_00323 : blockCheck caseLookup 20672 Case1789.rowBlock00323=true := by decide +kernel
#print axioms block_00323
theorem block_00324 : blockCheck caseLookup 20736 Case1789.rowBlock00324=true := by decide +kernel
#print axioms block_00324
theorem block_00325 : blockCheck caseLookup 20800 Case1789.rowBlock00325=true := by decide +kernel
#print axioms block_00325
theorem block_00326 : blockCheck caseLookup 20864 Case1789.rowBlock00326=true := by decide +kernel
#print axioms block_00326
theorem block_00327 : blockCheck caseLookup 20928 Case1789.rowBlock00327=true := by decide +kernel
#print axioms block_00327
theorem block_00328 : blockCheck caseLookup 20992 Case1789.rowBlock00328=true := by decide +kernel
#print axioms block_00328
theorem block_00329 : blockCheck caseLookup 21056 Case1789.rowBlock00329=true := by decide +kernel
#print axioms block_00329
theorem block_00330 : blockCheck caseLookup 21120 Case1789.rowBlock00330=true := by decide +kernel
#print axioms block_00330
theorem block_00331 : blockCheck caseLookup 21184 Case1789.rowBlock00331=true := by decide +kernel
#print axioms block_00331
theorem block_00332 : blockCheck caseLookup 21248 Case1789.rowBlock00332=true := by decide +kernel
#print axioms block_00332
theorem block_00333 : blockCheck caseLookup 21312 Case1789.rowBlock00333=true := by decide +kernel
#print axioms block_00333
theorem block_00334 : blockCheck caseLookup 21376 Case1789.rowBlock00334=true := by decide +kernel
#print axioms block_00334
theorem block_00335 : blockCheck caseLookup 21440 Case1789.rowBlock00335=true := by decide +kernel
#print axioms block_00335
theorem block_00336 : blockCheck caseLookup 21504 Case1789.rowBlock00336=true := by decide +kernel
#print axioms block_00336
theorem block_00337 : blockCheck caseLookup 21568 Case1789.rowBlock00337=true := by decide +kernel
#print axioms block_00337
theorem block_00338 : blockCheck caseLookup 21632 Case1789.rowBlock00338=true := by decide +kernel
#print axioms block_00338
theorem block_00339 : blockCheck caseLookup 21696 Case1789.rowBlock00339=true := by decide +kernel
#print axioms block_00339
theorem block_00340 : blockCheck caseLookup 21760 Case1789.rowBlock00340=true := by decide +kernel
#print axioms block_00340
theorem block_00341 : blockCheck caseLookup 21824 Case1789.rowBlock00341=true := by decide +kernel
#print axioms block_00341
theorem block_00342 : blockCheck caseLookup 21888 Case1789.rowBlock00342=true := by decide +kernel
#print axioms block_00342
theorem block_00343 : blockCheck caseLookup 21952 Case1789.rowBlock00343=true := by decide +kernel
#print axioms block_00343
theorem block_00344 : blockCheck caseLookup 22016 Case1789.rowBlock00344=true := by decide +kernel
#print axioms block_00344
theorem block_00345 : blockCheck caseLookup 22080 Case1789.rowBlock00345=true := by decide +kernel
#print axioms block_00345
theorem block_00346 : blockCheck caseLookup 22144 Case1789.rowBlock00346=true := by decide +kernel
#print axioms block_00346
theorem block_00347 : blockCheck caseLookup 22208 Case1789.rowBlock00347=true := by decide +kernel
#print axioms block_00347
theorem block_00348 : blockCheck caseLookup 22272 Case1789.rowBlock00348=true := by decide +kernel
#print axioms block_00348
theorem block_00349 : blockCheck caseLookup 22336 Case1789.rowBlock00349=true := by decide +kernel
#print axioms block_00349
theorem block_00350 : blockCheck caseLookup 22400 Case1789.rowBlock00350=true := by decide +kernel
#print axioms block_00350
theorem block_00351 : blockCheck caseLookup 22464 Case1789.rowBlock00351=true := by decide +kernel
#print axioms block_00351
theorem block_00352 : blockCheck caseLookup 22528 Case1789.rowBlock00352=true := by decide +kernel
#print axioms block_00352
theorem block_00353 : blockCheck caseLookup 22592 Case1789.rowBlock00353=true := by decide +kernel
#print axioms block_00353
theorem block_00354 : blockCheck caseLookup 22656 Case1789.rowBlock00354=true := by decide +kernel
#print axioms block_00354
theorem block_00355 : blockCheck caseLookup 22720 Case1789.rowBlock00355=true := by decide +kernel
#print axioms block_00355
theorem block_00356 : blockCheck caseLookup 22784 Case1789.rowBlock00356=true := by decide +kernel
#print axioms block_00356
theorem block_00357 : blockCheck caseLookup 22848 Case1789.rowBlock00357=true := by decide +kernel
#print axioms block_00357
theorem block_00358 : blockCheck caseLookup 22912 Case1789.rowBlock00358=true := by decide +kernel
#print axioms block_00358
theorem block_00359 : blockCheck caseLookup 22976 Case1789.rowBlock00359=true := by decide +kernel
#print axioms block_00359
theorem block_00360 : blockCheck caseLookup 23040 Case1789.rowBlock00360=true := by decide +kernel
#print axioms block_00360
theorem block_00361 : blockCheck caseLookup 23104 Case1789.rowBlock00361=true := by decide +kernel
#print axioms block_00361
theorem block_00362 : blockCheck caseLookup 23168 Case1789.rowBlock00362=true := by decide +kernel
#print axioms block_00362
theorem block_00363 : blockCheck caseLookup 23232 Case1789.rowBlock00363=true := by decide +kernel
#print axioms block_00363
theorem block_00364 : blockCheck caseLookup 23296 Case1789.rowBlock00364=true := by decide +kernel
#print axioms block_00364
theorem block_00365 : blockCheck caseLookup 23360 Case1789.rowBlock00365=true := by decide +kernel
#print axioms block_00365
theorem block_00366 : blockCheck caseLookup 23424 Case1789.rowBlock00366=true := by decide +kernel
#print axioms block_00366
theorem block_00367 : blockCheck caseLookup 23488 Case1789.rowBlock00367=true := by decide +kernel
#print axioms block_00367
theorem block_00368 : blockCheck caseLookup 23552 Case1789.rowBlock00368=true := by decide +kernel
#print axioms block_00368
theorem block_00369 : blockCheck caseLookup 23616 Case1789.rowBlock00369=true := by decide +kernel
#print axioms block_00369
theorem block_00370 : blockCheck caseLookup 23680 Case1789.rowBlock00370=true := by decide +kernel
#print axioms block_00370
theorem block_00371 : blockCheck caseLookup 23744 Case1789.rowBlock00371=true := by decide +kernel
#print axioms block_00371
theorem block_00372 : blockCheck caseLookup 23808 Case1789.rowBlock00372=true := by decide +kernel
#print axioms block_00372
theorem block_00373 : blockCheck caseLookup 23872 Case1789.rowBlock00373=true := by decide +kernel
#print axioms block_00373
theorem block_00374 : blockCheck caseLookup 23936 Case1789.rowBlock00374=true := by decide +kernel
#print axioms block_00374
theorem block_00375 : blockCheck caseLookup 24000 Case1789.rowBlock00375=true := by decide +kernel
#print axioms block_00375
theorem block_00376 : blockCheck caseLookup 24064 Case1789.rowBlock00376=true := by decide +kernel
#print axioms block_00376
theorem block_00377 : blockCheck caseLookup 24128 Case1789.rowBlock00377=true := by decide +kernel
#print axioms block_00377
theorem block_00378 : blockCheck caseLookup 24192 Case1789.rowBlock00378=true := by decide +kernel
#print axioms block_00378
theorem block_00379 : blockCheck caseLookup 24256 Case1789.rowBlock00379=true := by decide +kernel
#print axioms block_00379
theorem block_00380 : blockCheck caseLookup 24320 Case1789.rowBlock00380=true := by decide +kernel
#print axioms block_00380
theorem block_00381 : blockCheck caseLookup 24384 Case1789.rowBlock00381=true := by decide +kernel
#print axioms block_00381
theorem block_00382 : blockCheck caseLookup 24448 Case1789.rowBlock00382=true := by decide +kernel
#print axioms block_00382
theorem block_00383 : blockCheck caseLookup 24512 Case1789.rowBlock00383=true := by decide +kernel
#print axioms block_00383
theorem block_00384 : blockCheck caseLookup 24576 Case1789.rowBlock00384=true := by decide +kernel
#print axioms block_00384
theorem block_00385 : blockCheck caseLookup 24640 Case1789.rowBlock00385=true := by decide +kernel
#print axioms block_00385
theorem block_00386 : blockCheck caseLookup 24704 Case1789.rowBlock00386=true := by decide +kernel
#print axioms block_00386
theorem block_00387 : blockCheck caseLookup 24768 Case1789.rowBlock00387=true := by decide +kernel
#print axioms block_00387
theorem block_00388 : blockCheck caseLookup 24832 Case1789.rowBlock00388=true := by decide +kernel
#print axioms block_00388
theorem block_00389 : blockCheck caseLookup 24896 Case1789.rowBlock00389=true := by decide +kernel
#print axioms block_00389
theorem block_00390 : blockCheck caseLookup 24960 Case1789.rowBlock00390=true := by decide +kernel
#print axioms block_00390
theorem block_00391 : blockCheck caseLookup 25024 Case1789.rowBlock00391=true := by decide +kernel
#print axioms block_00391
theorem block_00392 : blockCheck caseLookup 25088 Case1789.rowBlock00392=true := by decide +kernel
#print axioms block_00392
theorem block_00393 : blockCheck caseLookup 25152 Case1789.rowBlock00393=true := by decide +kernel
#print axioms block_00393
theorem block_00394 : blockCheck caseLookup 25216 Case1789.rowBlock00394=true := by decide +kernel
#print axioms block_00394
theorem block_00395 : blockCheck caseLookup 25280 Case1789.rowBlock00395=true := by decide +kernel
#print axioms block_00395
theorem block_00396 : blockCheck caseLookup 25344 Case1789.rowBlock00396=true := by decide +kernel
#print axioms block_00396
theorem block_00397 : blockCheck caseLookup 25408 Case1789.rowBlock00397=true := by decide +kernel
#print axioms block_00397
theorem block_00398 : blockCheck caseLookup 25472 Case1789.rowBlock00398=true := by decide +kernel
#print axioms block_00398
theorem block_00399 : blockCheck caseLookup 25536 Case1789.rowBlock00399=true := by decide +kernel
#print axioms block_00399
theorem block_00400 : blockCheck caseLookup 25600 Case1789.rowBlock00400=true := by decide +kernel
#print axioms block_00400
theorem block_00401 : blockCheck caseLookup 25664 Case1789.rowBlock00401=true := by decide +kernel
#print axioms block_00401
theorem block_00402 : blockCheck caseLookup 25728 Case1789.rowBlock00402=true := by decide +kernel
#print axioms block_00402
theorem block_00403 : blockCheck caseLookup 25792 Case1789.rowBlock00403=true := by decide +kernel
#print axioms block_00403
theorem block_00404 : blockCheck caseLookup 25856 Case1789.rowBlock00404=true := by decide +kernel
#print axioms block_00404
theorem block_00405 : blockCheck caseLookup 25920 Case1789.rowBlock00405=true := by decide +kernel
#print axioms block_00405
theorem block_00406 : blockCheck caseLookup 25984 Case1789.rowBlock00406=true := by decide +kernel
#print axioms block_00406
theorem block_00407 : blockCheck caseLookup 26048 Case1789.rowBlock00407=true := by decide +kernel
#print axioms block_00407
theorem block_00408 : blockCheck caseLookup 26112 Case1789.rowBlock00408=true := by decide +kernel
#print axioms block_00408
theorem block_00409 : blockCheck caseLookup 26176 Case1789.rowBlock00409=true := by decide +kernel
#print axioms block_00409
theorem block_00410 : blockCheck caseLookup 26240 Case1789.rowBlock00410=true := by decide +kernel
#print axioms block_00410
theorem block_00411 : blockCheck caseLookup 26304 Case1789.rowBlock00411=true := by decide +kernel
#print axioms block_00411
theorem block_00412 : blockCheck caseLookup 26368 Case1789.rowBlock00412=true := by decide +kernel
#print axioms block_00412
theorem block_00413 : blockCheck caseLookup 26432 Case1789.rowBlock00413=true := by decide +kernel
#print axioms block_00413
theorem block_00414 : blockCheck caseLookup 26496 Case1789.rowBlock00414=true := by decide +kernel
#print axioms block_00414
theorem block_00415 : blockCheck caseLookup 26560 Case1789.rowBlock00415=true := by decide +kernel
#print axioms block_00415
theorem block_00416 : blockCheck caseLookup 26624 Case1789.rowBlock00416=true := by decide +kernel
#print axioms block_00416
theorem block_00417 : blockCheck caseLookup 26688 Case1789.rowBlock00417=true := by decide +kernel
#print axioms block_00417
theorem block_00418 : blockCheck caseLookup 26752 Case1789.rowBlock00418=true := by decide +kernel
#print axioms block_00418
theorem block_00419 : blockCheck caseLookup 26816 Case1789.rowBlock00419=true := by decide +kernel
#print axioms block_00419
theorem block_00420 : blockCheck caseLookup 26880 Case1789.rowBlock00420=true := by decide +kernel
#print axioms block_00420
theorem block_00421 : blockCheck caseLookup 26944 Case1789.rowBlock00421=true := by decide +kernel
#print axioms block_00421
theorem block_00422 : blockCheck caseLookup 27008 Case1789.rowBlock00422=true := by decide +kernel
#print axioms block_00422
theorem block_00423 : blockCheck caseLookup 27072 Case1789.rowBlock00423=true := by decide +kernel
#print axioms block_00423
theorem block_00424 : blockCheck caseLookup 27136 Case1789.rowBlock00424=true := by decide +kernel
#print axioms block_00424
theorem block_00425 : blockCheck caseLookup 27200 Case1789.rowBlock00425=true := by decide +kernel
#print axioms block_00425
theorem block_00426 : blockCheck caseLookup 27264 Case1789.rowBlock00426=true := by decide +kernel
#print axioms block_00426
theorem block_00427 : blockCheck caseLookup 27328 Case1789.rowBlock00427=true := by decide +kernel
#print axioms block_00427
theorem block_00428 : blockCheck caseLookup 27392 Case1789.rowBlock00428=true := by decide +kernel
#print axioms block_00428
theorem block_00429 : blockCheck caseLookup 27456 Case1789.rowBlock00429=true := by decide +kernel
#print axioms block_00429
theorem block_00430 : blockCheck caseLookup 27520 Case1789.rowBlock00430=true := by decide +kernel
#print axioms block_00430
theorem block_00431 : blockCheck caseLookup 27584 Case1789.rowBlock00431=true := by decide +kernel
#print axioms block_00431
theorem block_00432 : blockCheck caseLookup 27648 Case1789.rowBlock00432=true := by decide +kernel
#print axioms block_00432
theorem block_00433 : blockCheck caseLookup 27712 Case1789.rowBlock00433=true := by decide +kernel
#print axioms block_00433
theorem block_00434 : blockCheck caseLookup 27776 Case1789.rowBlock00434=true := by decide +kernel
#print axioms block_00434
theorem block_00435 : blockCheck caseLookup 27840 Case1789.rowBlock00435=true := by decide +kernel
#print axioms block_00435
theorem block_00436 : blockCheck caseLookup 27904 Case1789.rowBlock00436=true := by decide +kernel
#print axioms block_00436
theorem block_00437 : blockCheck caseLookup 27968 Case1789.rowBlock00437=true := by decide +kernel
#print axioms block_00437
theorem block_00438 : blockCheck caseLookup 28032 Case1789.rowBlock00438=true := by decide +kernel
#print axioms block_00438
theorem block_00439 : blockCheck caseLookup 28096 Case1789.rowBlock00439=true := by decide +kernel
#print axioms block_00439
theorem block_00440 : blockCheck caseLookup 28160 Case1789.rowBlock00440=true := by decide +kernel
#print axioms block_00440
theorem block_00441 : blockCheck caseLookup 28224 Case1789.rowBlock00441=true := by decide +kernel
#print axioms block_00441
theorem block_00442 : blockCheck caseLookup 28288 Case1789.rowBlock00442=true := by decide +kernel
#print axioms block_00442
theorem block_00443 : blockCheck caseLookup 28352 Case1789.rowBlock00443=true := by decide +kernel
#print axioms block_00443
theorem block_00444 : blockCheck caseLookup 28416 Case1789.rowBlock00444=true := by decide +kernel
#print axioms block_00444
theorem block_00445 : blockCheck caseLookup 28480 Case1789.rowBlock00445=true := by decide +kernel
#print axioms block_00445
theorem block_00446 : blockCheck caseLookup 28544 Case1789.rowBlock00446=true := by decide +kernel
#print axioms block_00446
theorem block_00447 : blockCheck caseLookup 28608 Case1789.rowBlock00447=true := by decide +kernel
#print axioms block_00447
theorem block_00448 : blockCheck caseLookup 28672 Case1789.rowBlock00448=true := by decide +kernel
#print axioms block_00448
theorem block_00449 : blockCheck caseLookup 28736 Case1789.rowBlock00449=true := by decide +kernel
#print axioms block_00449
theorem block_00450 : blockCheck caseLookup 28800 Case1789.rowBlock00450=true := by decide +kernel
#print axioms block_00450
theorem block_00451 : blockCheck caseLookup 28864 Case1789.rowBlock00451=true := by decide +kernel
#print axioms block_00451
theorem block_00452 : blockCheck caseLookup 28928 Case1789.rowBlock00452=true := by decide +kernel
#print axioms block_00452
theorem block_00453 : blockCheck caseLookup 28992 Case1789.rowBlock00453=true := by decide +kernel
#print axioms block_00453
theorem block_00454 : blockCheck caseLookup 29056 Case1789.rowBlock00454=true := by decide +kernel
#print axioms block_00454
theorem block_00455 : blockCheck caseLookup 29120 Case1789.rowBlock00455=true := by decide +kernel
#print axioms block_00455
theorem block_00456 : blockCheck caseLookup 29184 Case1789.rowBlock00456=true := by decide +kernel
#print axioms block_00456
theorem block_00457 : blockCheck caseLookup 29248 Case1789.rowBlock00457=true := by decide +kernel
#print axioms block_00457
theorem block_00458 : blockCheck caseLookup 29312 Case1789.rowBlock00458=true := by decide +kernel
#print axioms block_00458
theorem block_00459 : blockCheck caseLookup 29376 Case1789.rowBlock00459=true := by decide +kernel
#print axioms block_00459
theorem block_00460 : blockCheck caseLookup 29440 Case1789.rowBlock00460=true := by decide +kernel
#print axioms block_00460
theorem block_00461 : blockCheck caseLookup 29504 Case1789.rowBlock00461=true := by decide +kernel
#print axioms block_00461
theorem block_00462 : blockCheck caseLookup 29568 Case1789.rowBlock00462=true := by decide +kernel
#print axioms block_00462
theorem block_00463 : blockCheck caseLookup 29632 Case1789.rowBlock00463=true := by decide +kernel
#print axioms block_00463
theorem block_00464 : blockCheck caseLookup 29696 Case1789.rowBlock00464=true := by decide +kernel
#print axioms block_00464
theorem block_00465 : blockCheck caseLookup 29760 Case1789.rowBlock00465=true := by decide +kernel
#print axioms block_00465
theorem block_00466 : blockCheck caseLookup 29824 Case1789.rowBlock00466=true := by decide +kernel
#print axioms block_00466
theorem block_00467 : blockCheck caseLookup 29888 Case1789.rowBlock00467=true := by decide +kernel
#print axioms block_00467
theorem block_00468 : blockCheck caseLookup 29952 Case1789.rowBlock00468=true := by decide +kernel
#print axioms block_00468
theorem block_00469 : blockCheck caseLookup 30016 Case1789.rowBlock00469=true := by decide +kernel
#print axioms block_00469
theorem block_00470 : blockCheck caseLookup 30080 Case1789.rowBlock00470=true := by decide +kernel
#print axioms block_00470
theorem block_00471 : blockCheck caseLookup 30144 Case1789.rowBlock00471=true := by decide +kernel
#print axioms block_00471
theorem block_00472 : blockCheck caseLookup 30208 Case1789.rowBlock00472=true := by decide +kernel
#print axioms block_00472
theorem block_00473 : blockCheck caseLookup 30272 Case1789.rowBlock00473=true := by decide +kernel
#print axioms block_00473
theorem block_00474 : blockCheck caseLookup 30336 Case1789.rowBlock00474=true := by decide +kernel
#print axioms block_00474
theorem block_00475 : blockCheck caseLookup 30400 Case1789.rowBlock00475=true := by decide +kernel
#print axioms block_00475
theorem block_00476 : blockCheck caseLookup 30464 Case1789.rowBlock00476=true := by decide +kernel
#print axioms block_00476
theorem block_00477 : blockCheck caseLookup 30528 Case1789.rowBlock00477=true := by decide +kernel
#print axioms block_00477
theorem block_00478 : blockCheck caseLookup 30592 Case1789.rowBlock00478=true := by decide +kernel
#print axioms block_00478
theorem block_00479 : blockCheck caseLookup 30656 Case1789.rowBlock00479=true := by decide +kernel
#print axioms block_00479
theorem block_00480 : blockCheck caseLookup 30720 Case1789.rowBlock00480=true := by decide +kernel
#print axioms block_00480
theorem block_00481 : blockCheck caseLookup 30784 Case1789.rowBlock00481=true := by decide +kernel
#print axioms block_00481
theorem block_00482 : blockCheck caseLookup 30848 Case1789.rowBlock00482=true := by decide +kernel
#print axioms block_00482
theorem block_00483 : blockCheck caseLookup 30912 Case1789.rowBlock00483=true := by decide +kernel
#print axioms block_00483
theorem block_00484 : blockCheck caseLookup 30976 Case1789.rowBlock00484=true := by decide +kernel
#print axioms block_00484
theorem block_00485 : blockCheck caseLookup 31040 Case1789.rowBlock00485=true := by decide +kernel
#print axioms block_00485
theorem block_00486 : blockCheck caseLookup 31104 Case1789.rowBlock00486=true := by decide +kernel
#print axioms block_00486
theorem block_00487 : blockCheck caseLookup 31168 Case1789.rowBlock00487=true := by decide +kernel
#print axioms block_00487
theorem block_00488 : blockCheck caseLookup 31232 Case1789.rowBlock00488=true := by decide +kernel
#print axioms block_00488
theorem block_00489 : blockCheck caseLookup 31296 Case1789.rowBlock00489=true := by decide +kernel
#print axioms block_00489
theorem block_00490 : blockCheck caseLookup 31360 Case1789.rowBlock00490=true := by decide +kernel
#print axioms block_00490
theorem block_00491 : blockCheck caseLookup 31424 Case1789.rowBlock00491=true := by decide +kernel
#print axioms block_00491
theorem block_00492 : blockCheck caseLookup 31488 Case1789.rowBlock00492=true := by decide +kernel
#print axioms block_00492
theorem block_00493 : blockCheck caseLookup 31552 Case1789.rowBlock00493=true := by decide +kernel
#print axioms block_00493
theorem block_00494 : blockCheck caseLookup 31616 Case1789.rowBlock00494=true := by decide +kernel
#print axioms block_00494
theorem block_00495 : blockCheck caseLookup 31680 Case1789.rowBlock00495=true := by decide +kernel
#print axioms block_00495
theorem block_00496 : blockCheck caseLookup 31744 Case1789.rowBlock00496=true := by decide +kernel
#print axioms block_00496
theorem block_00497 : blockCheck caseLookup 31808 Case1789.rowBlock00497=true := by decide +kernel
#print axioms block_00497
theorem block_00498 : blockCheck caseLookup 31872 Case1789.rowBlock00498=true := by decide +kernel
#print axioms block_00498
theorem block_00499 : blockCheck caseLookup 31936 Case1789.rowBlock00499=true := by decide +kernel
#print axioms block_00499
theorem block_00500 : blockCheck caseLookup 32000 Case1789.rowBlock00500=true := by decide +kernel
#print axioms block_00500
theorem block_00501 : blockCheck caseLookup 32064 Case1789.rowBlock00501=true := by decide +kernel
#print axioms block_00501
theorem block_00502 : blockCheck caseLookup 32128 Case1789.rowBlock00502=true := by decide +kernel
#print axioms block_00502
theorem block_00503 : blockCheck caseLookup 32192 Case1789.rowBlock00503=true := by decide +kernel
#print axioms block_00503
theorem block_00504 : blockCheck caseLookup 32256 Case1789.rowBlock00504=true := by decide +kernel
#print axioms block_00504
theorem block_00505 : blockCheck caseLookup 32320 Case1789.rowBlock00505=true := by decide +kernel
#print axioms block_00505
theorem block_00506 : blockCheck caseLookup 32384 Case1789.rowBlock00506=true := by decide +kernel
#print axioms block_00506
theorem block_00507 : blockCheck caseLookup 32448 Case1789.rowBlock00507=true := by decide +kernel
#print axioms block_00507
theorem block_00508 : blockCheck caseLookup 32512 Case1789.rowBlock00508=true := by decide +kernel
#print axioms block_00508
theorem block_00509 : blockCheck caseLookup 32576 Case1789.rowBlock00509=true := by decide +kernel
#print axioms block_00509
theorem block_00510 : blockCheck caseLookup 32640 Case1789.rowBlock00510=true := by decide +kernel
#print axioms block_00510
theorem block_00511 : blockCheck caseLookup 32704 Case1789.rowBlock00511=true := by decide +kernel
#print axioms block_00511
theorem block_00512 : blockCheck caseLookup 32768 Case1789.rowBlock00512=true := by decide +kernel
#print axioms block_00512
theorem block_00513 : blockCheck caseLookup 32832 Case1789.rowBlock00513=true := by decide +kernel
#print axioms block_00513
theorem block_00514 : blockCheck caseLookup 32896 Case1789.rowBlock00514=true := by decide +kernel
#print axioms block_00514
theorem block_00515 : blockCheck caseLookup 32960 Case1789.rowBlock00515=true := by decide +kernel
#print axioms block_00515
theorem block_00516 : blockCheck caseLookup 33024 Case1789.rowBlock00516=true := by decide +kernel
#print axioms block_00516
theorem block_00517 : blockCheck caseLookup 33088 Case1789.rowBlock00517=true := by decide +kernel
#print axioms block_00517
theorem block_00518 : blockCheck caseLookup 33152 Case1789.rowBlock00518=true := by decide +kernel
#print axioms block_00518
theorem block_00519 : blockCheck caseLookup 33216 Case1789.rowBlock00519=true := by decide +kernel
#print axioms block_00519
theorem block_00520 : blockCheck caseLookup 33280 Case1789.rowBlock00520=true := by decide +kernel
#print axioms block_00520
theorem block_00521 : blockCheck caseLookup 33344 Case1789.rowBlock00521=true := by decide +kernel
#print axioms block_00521
theorem block_00522 : blockCheck caseLookup 33408 Case1789.rowBlock00522=true := by decide +kernel
#print axioms block_00522
theorem block_00523 : blockCheck caseLookup 33472 Case1789.rowBlock00523=true := by decide +kernel
#print axioms block_00523
theorem block_00524 : blockCheck caseLookup 33536 Case1789.rowBlock00524=true := by decide +kernel
#print axioms block_00524
theorem block_00525 : blockCheck caseLookup 33600 Case1789.rowBlock00525=true := by decide +kernel
#print axioms block_00525
theorem block_00526 : blockCheck caseLookup 33664 Case1789.rowBlock00526=true := by decide +kernel
#print axioms block_00526
theorem block_00527 : blockCheck caseLookup 33728 Case1789.rowBlock00527=true := by decide +kernel
#print axioms block_00527
theorem block_00528 : blockCheck caseLookup 33792 Case1789.rowBlock00528=true := by decide +kernel
#print axioms block_00528
theorem block_00529 : blockCheck caseLookup 33856 Case1789.rowBlock00529=true := by decide +kernel
#print axioms block_00529
theorem block_00530 : blockCheck caseLookup 33920 Case1789.rowBlock00530=true := by decide +kernel
#print axioms block_00530
theorem block_00531 : blockCheck caseLookup 33984 Case1789.rowBlock00531=true := by decide +kernel
#print axioms block_00531
theorem block_00532 : blockCheck caseLookup 34048 Case1789.rowBlock00532=true := by decide +kernel
#print axioms block_00532
theorem block_00533 : blockCheck caseLookup 34112 Case1789.rowBlock00533=true := by decide +kernel
#print axioms block_00533
theorem block_00534 : blockCheck caseLookup 34176 Case1789.rowBlock00534=true := by decide +kernel
#print axioms block_00534
theorem block_00535 : blockCheck caseLookup 34240 Case1789.rowBlock00535=true := by decide +kernel
#print axioms block_00535
theorem block_00536 : blockCheck caseLookup 34304 Case1789.rowBlock00536=true := by decide +kernel
#print axioms block_00536
theorem block_00537 : blockCheck caseLookup 34368 Case1789.rowBlock00537=true := by decide +kernel
#print axioms block_00537
theorem block_00538 : blockCheck caseLookup 34432 Case1789.rowBlock00538=true := by decide +kernel
#print axioms block_00538
theorem block_00539 : blockCheck caseLookup 34496 Case1789.rowBlock00539=true := by decide +kernel
#print axioms block_00539
theorem block_00540 : blockCheck caseLookup 34560 Case1789.rowBlock00540=true := by decide +kernel
#print axioms block_00540
theorem block_00541 : blockCheck caseLookup 34624 Case1789.rowBlock00541=true := by decide +kernel
#print axioms block_00541
theorem block_00542 : blockCheck caseLookup 34688 Case1789.rowBlock00542=true := by decide +kernel
#print axioms block_00542
theorem block_00543 : blockCheck caseLookup 34752 Case1789.rowBlock00543=true := by decide +kernel
#print axioms block_00543
theorem block_00544 : blockCheck caseLookup 34816 Case1789.rowBlock00544=true := by decide +kernel
#print axioms block_00544
theorem block_00545 : blockCheck caseLookup 34880 Case1789.rowBlock00545=true := by decide +kernel
#print axioms block_00545
theorem block_00546 : blockCheck caseLookup 34944 Case1789.rowBlock00546=true := by decide +kernel
#print axioms block_00546
theorem block_00547 : blockCheck caseLookup 35008 Case1789.rowBlock00547=true := by decide +kernel
#print axioms block_00547
theorem block_00548 : blockCheck caseLookup 35072 Case1789.rowBlock00548=true := by decide +kernel
#print axioms block_00548
theorem block_00549 : blockCheck caseLookup 35136 Case1789.rowBlock00549=true := by decide +kernel
#print axioms block_00549
theorem block_00550 : blockCheck caseLookup 35200 Case1789.rowBlock00550=true := by decide +kernel
#print axioms block_00550
theorem block_00551 : blockCheck caseLookup 35264 Case1789.rowBlock00551=true := by decide +kernel
#print axioms block_00551
theorem block_00552 : blockCheck caseLookup 35328 Case1789.rowBlock00552=true := by decide +kernel
#print axioms block_00552
theorem block_00553 : blockCheck caseLookup 35392 Case1789.rowBlock00553=true := by decide +kernel
#print axioms block_00553
theorem block_00554 : blockCheck caseLookup 35456 Case1789.rowBlock00554=true := by decide +kernel
#print axioms block_00554
theorem block_00555 : blockCheck caseLookup 35520 Case1789.rowBlock00555=true := by decide +kernel
#print axioms block_00555
theorem block_00556 : blockCheck caseLookup 35584 Case1789.rowBlock00556=true := by decide +kernel
#print axioms block_00556
theorem block_00557 : blockCheck caseLookup 35648 Case1789.rowBlock00557=true := by decide +kernel
#print axioms block_00557
theorem block_00558 : blockCheck caseLookup 35712 Case1789.rowBlock00558=true := by decide +kernel
#print axioms block_00558
theorem block_00559 : blockCheck caseLookup 35776 Case1789.rowBlock00559=true := by decide +kernel
#print axioms block_00559
theorem block_00560 : blockCheck caseLookup 35840 Case1789.rowBlock00560=true := by decide +kernel
#print axioms block_00560
theorem block_00561 : blockCheck caseLookup 35904 Case1789.rowBlock00561=true := by decide +kernel
#print axioms block_00561
theorem block_00562 : blockCheck caseLookup 35968 Case1789.rowBlock00562=true := by decide +kernel
#print axioms block_00562
theorem block_00563 : blockCheck caseLookup 36032 Case1789.rowBlock00563=true := by decide +kernel
#print axioms block_00563
theorem block_00564 : blockCheck caseLookup 36096 Case1789.rowBlock00564=true := by decide +kernel
#print axioms block_00564
theorem block_00565 : blockCheck caseLookup 36160 Case1789.rowBlock00565=true := by decide +kernel
#print axioms block_00565
theorem block_00566 : blockCheck caseLookup 36224 Case1789.rowBlock00566=true := by decide +kernel
#print axioms block_00566
theorem block_00567 : blockCheck caseLookup 36288 Case1789.rowBlock00567=true := by decide +kernel
#print axioms block_00567
theorem block_00568 : blockCheck caseLookup 36352 Case1789.rowBlock00568=true := by decide +kernel
#print axioms block_00568
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1789.rowBlock b)=true := by
  change b<569 at hb
  by_cases h284 : b<284
  ·
    by_cases h142 : b<142
    ·
      by_cases h71 : b<71
      ·
        by_cases h35 : b<35
        ·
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
                    change blockCheck caseLookup (64*0) Case1789.rowBlock00000=true
                    exact block_00000
                  ·
                    have he : b=1 := by omega
                    subst b
                    change blockCheck caseLookup (64*1) Case1789.rowBlock00001=true
                    exact block_00001
                ·
                  by_cases h3 : b<3
                  ·
                    have he : b=2 := by omega
                    subst b
                    change blockCheck caseLookup (64*2) Case1789.rowBlock00002=true
                    exact block_00002
                  ·
                    have he : b=3 := by omega
                    subst b
                    change blockCheck caseLookup (64*3) Case1789.rowBlock00003=true
                    exact block_00003
              ·
                by_cases h6 : b<6
                ·
                  by_cases h5 : b<5
                  ·
                    have he : b=4 := by omega
                    subst b
                    change blockCheck caseLookup (64*4) Case1789.rowBlock00004=true
                    exact block_00004
                  ·
                    have he : b=5 := by omega
                    subst b
                    change blockCheck caseLookup (64*5) Case1789.rowBlock00005=true
                    exact block_00005
                ·
                  by_cases h7 : b<7
                  ·
                    have he : b=6 := by omega
                    subst b
                    change blockCheck caseLookup (64*6) Case1789.rowBlock00006=true
                    exact block_00006
                  ·
                    have he : b=7 := by omega
                    subst b
                    change blockCheck caseLookup (64*7) Case1789.rowBlock00007=true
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
                    change blockCheck caseLookup (64*8) Case1789.rowBlock00008=true
                    exact block_00008
                  ·
                    have he : b=9 := by omega
                    subst b
                    change blockCheck caseLookup (64*9) Case1789.rowBlock00009=true
                    exact block_00009
                ·
                  by_cases h11 : b<11
                  ·
                    have he : b=10 := by omega
                    subst b
                    change blockCheck caseLookup (64*10) Case1789.rowBlock00010=true
                    exact block_00010
                  ·
                    have he : b=11 := by omega
                    subst b
                    change blockCheck caseLookup (64*11) Case1789.rowBlock00011=true
                    exact block_00011
              ·
                by_cases h14 : b<14
                ·
                  by_cases h13 : b<13
                  ·
                    have he : b=12 := by omega
                    subst b
                    change blockCheck caseLookup (64*12) Case1789.rowBlock00012=true
                    exact block_00012
                  ·
                    have he : b=13 := by omega
                    subst b
                    change blockCheck caseLookup (64*13) Case1789.rowBlock00013=true
                    exact block_00013
                ·
                  by_cases h15 : b<15
                  ·
                    have he : b=14 := by omega
                    subst b
                    change blockCheck caseLookup (64*14) Case1789.rowBlock00014=true
                    exact block_00014
                  ·
                    by_cases h16 : b<16
                    ·
                      have he : b=15 := by omega
                      subst b
                      change blockCheck caseLookup (64*15) Case1789.rowBlock00015=true
                      exact block_00015
                    ·
                      have he : b=16 := by omega
                      subst b
                      change blockCheck caseLookup (64*16) Case1789.rowBlock00016=true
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
                    change blockCheck caseLookup (64*17) Case1789.rowBlock00017=true
                    exact block_00017
                  ·
                    have he : b=18 := by omega
                    subst b
                    change blockCheck caseLookup (64*18) Case1789.rowBlock00018=true
                    exact block_00018
                ·
                  by_cases h20 : b<20
                  ·
                    have he : b=19 := by omega
                    subst b
                    change blockCheck caseLookup (64*19) Case1789.rowBlock00019=true
                    exact block_00019
                  ·
                    have he : b=20 := by omega
                    subst b
                    change blockCheck caseLookup (64*20) Case1789.rowBlock00020=true
                    exact block_00020
              ·
                by_cases h23 : b<23
                ·
                  by_cases h22 : b<22
                  ·
                    have he : b=21 := by omega
                    subst b
                    change blockCheck caseLookup (64*21) Case1789.rowBlock00021=true
                    exact block_00021
                  ·
                    have he : b=22 := by omega
                    subst b
                    change blockCheck caseLookup (64*22) Case1789.rowBlock00022=true
                    exact block_00022
                ·
                  by_cases h24 : b<24
                  ·
                    have he : b=23 := by omega
                    subst b
                    change blockCheck caseLookup (64*23) Case1789.rowBlock00023=true
                    exact block_00023
                  ·
                    by_cases h25 : b<25
                    ·
                      have he : b=24 := by omega
                      subst b
                      change blockCheck caseLookup (64*24) Case1789.rowBlock00024=true
                      exact block_00024
                    ·
                      have he : b=25 := by omega
                      subst b
                      change blockCheck caseLookup (64*25) Case1789.rowBlock00025=true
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
                    change blockCheck caseLookup (64*26) Case1789.rowBlock00026=true
                    exact block_00026
                  ·
                    have he : b=27 := by omega
                    subst b
                    change blockCheck caseLookup (64*27) Case1789.rowBlock00027=true
                    exact block_00027
                ·
                  by_cases h29 : b<29
                  ·
                    have he : b=28 := by omega
                    subst b
                    change blockCheck caseLookup (64*28) Case1789.rowBlock00028=true
                    exact block_00028
                  ·
                    have he : b=29 := by omega
                    subst b
                    change blockCheck caseLookup (64*29) Case1789.rowBlock00029=true
                    exact block_00029
              ·
                by_cases h32 : b<32
                ·
                  by_cases h31 : b<31
                  ·
                    have he : b=30 := by omega
                    subst b
                    change blockCheck caseLookup (64*30) Case1789.rowBlock00030=true
                    exact block_00030
                  ·
                    have he : b=31 := by omega
                    subst b
                    change blockCheck caseLookup (64*31) Case1789.rowBlock00031=true
                    exact block_00031
                ·
                  by_cases h33 : b<33
                  ·
                    have he : b=32 := by omega
                    subst b
                    change blockCheck caseLookup (64*32) Case1789.rowBlock00032=true
                    exact block_00032
                  ·
                    by_cases h34 : b<34
                    ·
                      have he : b=33 := by omega
                      subst b
                      change blockCheck caseLookup (64*33) Case1789.rowBlock00033=true
                      exact block_00033
                    ·
                      have he : b=34 := by omega
                      subst b
                      change blockCheck caseLookup (64*34) Case1789.rowBlock00034=true
                      exact block_00034
        ·
          by_cases h53 : b<53
          ·
            by_cases h44 : b<44
            ·
              by_cases h39 : b<39
              ·
                by_cases h37 : b<37
                ·
                  by_cases h36 : b<36
                  ·
                    have he : b=35 := by omega
                    subst b
                    change blockCheck caseLookup (64*35) Case1789.rowBlock00035=true
                    exact block_00035
                  ·
                    have he : b=36 := by omega
                    subst b
                    change blockCheck caseLookup (64*36) Case1789.rowBlock00036=true
                    exact block_00036
                ·
                  by_cases h38 : b<38
                  ·
                    have he : b=37 := by omega
                    subst b
                    change blockCheck caseLookup (64*37) Case1789.rowBlock00037=true
                    exact block_00037
                  ·
                    have he : b=38 := by omega
                    subst b
                    change blockCheck caseLookup (64*38) Case1789.rowBlock00038=true
                    exact block_00038
              ·
                by_cases h41 : b<41
                ·
                  by_cases h40 : b<40
                  ·
                    have he : b=39 := by omega
                    subst b
                    change blockCheck caseLookup (64*39) Case1789.rowBlock00039=true
                    exact block_00039
                  ·
                    have he : b=40 := by omega
                    subst b
                    change blockCheck caseLookup (64*40) Case1789.rowBlock00040=true
                    exact block_00040
                ·
                  by_cases h42 : b<42
                  ·
                    have he : b=41 := by omega
                    subst b
                    change blockCheck caseLookup (64*41) Case1789.rowBlock00041=true
                    exact block_00041
                  ·
                    by_cases h43 : b<43
                    ·
                      have he : b=42 := by omega
                      subst b
                      change blockCheck caseLookup (64*42) Case1789.rowBlock00042=true
                      exact block_00042
                    ·
                      have he : b=43 := by omega
                      subst b
                      change blockCheck caseLookup (64*43) Case1789.rowBlock00043=true
                      exact block_00043
            ·
              by_cases h48 : b<48
              ·
                by_cases h46 : b<46
                ·
                  by_cases h45 : b<45
                  ·
                    have he : b=44 := by omega
                    subst b
                    change blockCheck caseLookup (64*44) Case1789.rowBlock00044=true
                    exact block_00044
                  ·
                    have he : b=45 := by omega
                    subst b
                    change blockCheck caseLookup (64*45) Case1789.rowBlock00045=true
                    exact block_00045
                ·
                  by_cases h47 : b<47
                  ·
                    have he : b=46 := by omega
                    subst b
                    change blockCheck caseLookup (64*46) Case1789.rowBlock00046=true
                    exact block_00046
                  ·
                    have he : b=47 := by omega
                    subst b
                    change blockCheck caseLookup (64*47) Case1789.rowBlock00047=true
                    exact block_00047
              ·
                by_cases h50 : b<50
                ·
                  by_cases h49 : b<49
                  ·
                    have he : b=48 := by omega
                    subst b
                    change blockCheck caseLookup (64*48) Case1789.rowBlock00048=true
                    exact block_00048
                  ·
                    have he : b=49 := by omega
                    subst b
                    change blockCheck caseLookup (64*49) Case1789.rowBlock00049=true
                    exact block_00049
                ·
                  by_cases h51 : b<51
                  ·
                    have he : b=50 := by omega
                    subst b
                    change blockCheck caseLookup (64*50) Case1789.rowBlock00050=true
                    exact block_00050
                  ·
                    by_cases h52 : b<52
                    ·
                      have he : b=51 := by omega
                      subst b
                      change blockCheck caseLookup (64*51) Case1789.rowBlock00051=true
                      exact block_00051
                    ·
                      have he : b=52 := by omega
                      subst b
                      change blockCheck caseLookup (64*52) Case1789.rowBlock00052=true
                      exact block_00052
          ·
            by_cases h62 : b<62
            ·
              by_cases h57 : b<57
              ·
                by_cases h55 : b<55
                ·
                  by_cases h54 : b<54
                  ·
                    have he : b=53 := by omega
                    subst b
                    change blockCheck caseLookup (64*53) Case1789.rowBlock00053=true
                    exact block_00053
                  ·
                    have he : b=54 := by omega
                    subst b
                    change blockCheck caseLookup (64*54) Case1789.rowBlock00054=true
                    exact block_00054
                ·
                  by_cases h56 : b<56
                  ·
                    have he : b=55 := by omega
                    subst b
                    change blockCheck caseLookup (64*55) Case1789.rowBlock00055=true
                    exact block_00055
                  ·
                    have he : b=56 := by omega
                    subst b
                    change blockCheck caseLookup (64*56) Case1789.rowBlock00056=true
                    exact block_00056
              ·
                by_cases h59 : b<59
                ·
                  by_cases h58 : b<58
                  ·
                    have he : b=57 := by omega
                    subst b
                    change blockCheck caseLookup (64*57) Case1789.rowBlock00057=true
                    exact block_00057
                  ·
                    have he : b=58 := by omega
                    subst b
                    change blockCheck caseLookup (64*58) Case1789.rowBlock00058=true
                    exact block_00058
                ·
                  by_cases h60 : b<60
                  ·
                    have he : b=59 := by omega
                    subst b
                    change blockCheck caseLookup (64*59) Case1789.rowBlock00059=true
                    exact block_00059
                  ·
                    by_cases h61 : b<61
                    ·
                      have he : b=60 := by omega
                      subst b
                      change blockCheck caseLookup (64*60) Case1789.rowBlock00060=true
                      exact block_00060
                    ·
                      have he : b=61 := by omega
                      subst b
                      change blockCheck caseLookup (64*61) Case1789.rowBlock00061=true
                      exact block_00061
            ·
              by_cases h66 : b<66
              ·
                by_cases h64 : b<64
                ·
                  by_cases h63 : b<63
                  ·
                    have he : b=62 := by omega
                    subst b
                    change blockCheck caseLookup (64*62) Case1789.rowBlock00062=true
                    exact block_00062
                  ·
                    have he : b=63 := by omega
                    subst b
                    change blockCheck caseLookup (64*63) Case1789.rowBlock00063=true
                    exact block_00063
                ·
                  by_cases h65 : b<65
                  ·
                    have he : b=64 := by omega
                    subst b
                    change blockCheck caseLookup (64*64) Case1789.rowBlock00064=true
                    exact block_00064
                  ·
                    have he : b=65 := by omega
                    subst b
                    change blockCheck caseLookup (64*65) Case1789.rowBlock00065=true
                    exact block_00065
              ·
                by_cases h68 : b<68
                ·
                  by_cases h67 : b<67
                  ·
                    have he : b=66 := by omega
                    subst b
                    change blockCheck caseLookup (64*66) Case1789.rowBlock00066=true
                    exact block_00066
                  ·
                    have he : b=67 := by omega
                    subst b
                    change blockCheck caseLookup (64*67) Case1789.rowBlock00067=true
                    exact block_00067
                ·
                  by_cases h69 : b<69
                  ·
                    have he : b=68 := by omega
                    subst b
                    change blockCheck caseLookup (64*68) Case1789.rowBlock00068=true
                    exact block_00068
                  ·
                    by_cases h70 : b<70
                    ·
                      have he : b=69 := by omega
                      subst b
                      change blockCheck caseLookup (64*69) Case1789.rowBlock00069=true
                      exact block_00069
                    ·
                      have he : b=70 := by omega
                      subst b
                      change blockCheck caseLookup (64*70) Case1789.rowBlock00070=true
                      exact block_00070
      ·
        by_cases h106 : b<106
        ·
          by_cases h88 : b<88
          ·
            by_cases h79 : b<79
            ·
              by_cases h75 : b<75
              ·
                by_cases h73 : b<73
                ·
                  by_cases h72 : b<72
                  ·
                    have he : b=71 := by omega
                    subst b
                    change blockCheck caseLookup (64*71) Case1789.rowBlock00071=true
                    exact block_00071
                  ·
                    have he : b=72 := by omega
                    subst b
                    change blockCheck caseLookup (64*72) Case1789.rowBlock00072=true
                    exact block_00072
                ·
                  by_cases h74 : b<74
                  ·
                    have he : b=73 := by omega
                    subst b
                    change blockCheck caseLookup (64*73) Case1789.rowBlock00073=true
                    exact block_00073
                  ·
                    have he : b=74 := by omega
                    subst b
                    change blockCheck caseLookup (64*74) Case1789.rowBlock00074=true
                    exact block_00074
              ·
                by_cases h77 : b<77
                ·
                  by_cases h76 : b<76
                  ·
                    have he : b=75 := by omega
                    subst b
                    change blockCheck caseLookup (64*75) Case1789.rowBlock00075=true
                    exact block_00075
                  ·
                    have he : b=76 := by omega
                    subst b
                    change blockCheck caseLookup (64*76) Case1789.rowBlock00076=true
                    exact block_00076
                ·
                  by_cases h78 : b<78
                  ·
                    have he : b=77 := by omega
                    subst b
                    change blockCheck caseLookup (64*77) Case1789.rowBlock00077=true
                    exact block_00077
                  ·
                    have he : b=78 := by omega
                    subst b
                    change blockCheck caseLookup (64*78) Case1789.rowBlock00078=true
                    exact block_00078
            ·
              by_cases h83 : b<83
              ·
                by_cases h81 : b<81
                ·
                  by_cases h80 : b<80
                  ·
                    have he : b=79 := by omega
                    subst b
                    change blockCheck caseLookup (64*79) Case1789.rowBlock00079=true
                    exact block_00079
                  ·
                    have he : b=80 := by omega
                    subst b
                    change blockCheck caseLookup (64*80) Case1789.rowBlock00080=true
                    exact block_00080
                ·
                  by_cases h82 : b<82
                  ·
                    have he : b=81 := by omega
                    subst b
                    change blockCheck caseLookup (64*81) Case1789.rowBlock00081=true
                    exact block_00081
                  ·
                    have he : b=82 := by omega
                    subst b
                    change blockCheck caseLookup (64*82) Case1789.rowBlock00082=true
                    exact block_00082
              ·
                by_cases h85 : b<85
                ·
                  by_cases h84 : b<84
                  ·
                    have he : b=83 := by omega
                    subst b
                    change blockCheck caseLookup (64*83) Case1789.rowBlock00083=true
                    exact block_00083
                  ·
                    have he : b=84 := by omega
                    subst b
                    change blockCheck caseLookup (64*84) Case1789.rowBlock00084=true
                    exact block_00084
                ·
                  by_cases h86 : b<86
                  ·
                    have he : b=85 := by omega
                    subst b
                    change blockCheck caseLookup (64*85) Case1789.rowBlock00085=true
                    exact block_00085
                  ·
                    by_cases h87 : b<87
                    ·
                      have he : b=86 := by omega
                      subst b
                      change blockCheck caseLookup (64*86) Case1789.rowBlock00086=true
                      exact block_00086
                    ·
                      have he : b=87 := by omega
                      subst b
                      change blockCheck caseLookup (64*87) Case1789.rowBlock00087=true
                      exact block_00087
          ·
            by_cases h97 : b<97
            ·
              by_cases h92 : b<92
              ·
                by_cases h90 : b<90
                ·
                  by_cases h89 : b<89
                  ·
                    have he : b=88 := by omega
                    subst b
                    change blockCheck caseLookup (64*88) Case1789.rowBlock00088=true
                    exact block_00088
                  ·
                    have he : b=89 := by omega
                    subst b
                    change blockCheck caseLookup (64*89) Case1789.rowBlock00089=true
                    exact block_00089
                ·
                  by_cases h91 : b<91
                  ·
                    have he : b=90 := by omega
                    subst b
                    change blockCheck caseLookup (64*90) Case1789.rowBlock00090=true
                    exact block_00090
                  ·
                    have he : b=91 := by omega
                    subst b
                    change blockCheck caseLookup (64*91) Case1789.rowBlock00091=true
                    exact block_00091
              ·
                by_cases h94 : b<94
                ·
                  by_cases h93 : b<93
                  ·
                    have he : b=92 := by omega
                    subst b
                    change blockCheck caseLookup (64*92) Case1789.rowBlock00092=true
                    exact block_00092
                  ·
                    have he : b=93 := by omega
                    subst b
                    change blockCheck caseLookup (64*93) Case1789.rowBlock00093=true
                    exact block_00093
                ·
                  by_cases h95 : b<95
                  ·
                    have he : b=94 := by omega
                    subst b
                    change blockCheck caseLookup (64*94) Case1789.rowBlock00094=true
                    exact block_00094
                  ·
                    by_cases h96 : b<96
                    ·
                      have he : b=95 := by omega
                      subst b
                      change blockCheck caseLookup (64*95) Case1789.rowBlock00095=true
                      exact block_00095
                    ·
                      have he : b=96 := by omega
                      subst b
                      change blockCheck caseLookup (64*96) Case1789.rowBlock00096=true
                      exact block_00096
            ·
              by_cases h101 : b<101
              ·
                by_cases h99 : b<99
                ·
                  by_cases h98 : b<98
                  ·
                    have he : b=97 := by omega
                    subst b
                    change blockCheck caseLookup (64*97) Case1789.rowBlock00097=true
                    exact block_00097
                  ·
                    have he : b=98 := by omega
                    subst b
                    change blockCheck caseLookup (64*98) Case1789.rowBlock00098=true
                    exact block_00098
                ·
                  by_cases h100 : b<100
                  ·
                    have he : b=99 := by omega
                    subst b
                    change blockCheck caseLookup (64*99) Case1789.rowBlock00099=true
                    exact block_00099
                  ·
                    have he : b=100 := by omega
                    subst b
                    change blockCheck caseLookup (64*100) Case1789.rowBlock00100=true
                    exact block_00100
              ·
                by_cases h103 : b<103
                ·
                  by_cases h102 : b<102
                  ·
                    have he : b=101 := by omega
                    subst b
                    change blockCheck caseLookup (64*101) Case1789.rowBlock00101=true
                    exact block_00101
                  ·
                    have he : b=102 := by omega
                    subst b
                    change blockCheck caseLookup (64*102) Case1789.rowBlock00102=true
                    exact block_00102
                ·
                  by_cases h104 : b<104
                  ·
                    have he : b=103 := by omega
                    subst b
                    change blockCheck caseLookup (64*103) Case1789.rowBlock00103=true
                    exact block_00103
                  ·
                    by_cases h105 : b<105
                    ·
                      have he : b=104 := by omega
                      subst b
                      change blockCheck caseLookup (64*104) Case1789.rowBlock00104=true
                      exact block_00104
                    ·
                      have he : b=105 := by omega
                      subst b
                      change blockCheck caseLookup (64*105) Case1789.rowBlock00105=true
                      exact block_00105
        ·
          by_cases h124 : b<124
          ·
            by_cases h115 : b<115
            ·
              by_cases h110 : b<110
              ·
                by_cases h108 : b<108
                ·
                  by_cases h107 : b<107
                  ·
                    have he : b=106 := by omega
                    subst b
                    change blockCheck caseLookup (64*106) Case1789.rowBlock00106=true
                    exact block_00106
                  ·
                    have he : b=107 := by omega
                    subst b
                    change blockCheck caseLookup (64*107) Case1789.rowBlock00107=true
                    exact block_00107
                ·
                  by_cases h109 : b<109
                  ·
                    have he : b=108 := by omega
                    subst b
                    change blockCheck caseLookup (64*108) Case1789.rowBlock00108=true
                    exact block_00108
                  ·
                    have he : b=109 := by omega
                    subst b
                    change blockCheck caseLookup (64*109) Case1789.rowBlock00109=true
                    exact block_00109
              ·
                by_cases h112 : b<112
                ·
                  by_cases h111 : b<111
                  ·
                    have he : b=110 := by omega
                    subst b
                    change blockCheck caseLookup (64*110) Case1789.rowBlock00110=true
                    exact block_00110
                  ·
                    have he : b=111 := by omega
                    subst b
                    change blockCheck caseLookup (64*111) Case1789.rowBlock00111=true
                    exact block_00111
                ·
                  by_cases h113 : b<113
                  ·
                    have he : b=112 := by omega
                    subst b
                    change blockCheck caseLookup (64*112) Case1789.rowBlock00112=true
                    exact block_00112
                  ·
                    by_cases h114 : b<114
                    ·
                      have he : b=113 := by omega
                      subst b
                      change blockCheck caseLookup (64*113) Case1789.rowBlock00113=true
                      exact block_00113
                    ·
                      have he : b=114 := by omega
                      subst b
                      change blockCheck caseLookup (64*114) Case1789.rowBlock00114=true
                      exact block_00114
            ·
              by_cases h119 : b<119
              ·
                by_cases h117 : b<117
                ·
                  by_cases h116 : b<116
                  ·
                    have he : b=115 := by omega
                    subst b
                    change blockCheck caseLookup (64*115) Case1789.rowBlock00115=true
                    exact block_00115
                  ·
                    have he : b=116 := by omega
                    subst b
                    change blockCheck caseLookup (64*116) Case1789.rowBlock00116=true
                    exact block_00116
                ·
                  by_cases h118 : b<118
                  ·
                    have he : b=117 := by omega
                    subst b
                    change blockCheck caseLookup (64*117) Case1789.rowBlock00117=true
                    exact block_00117
                  ·
                    have he : b=118 := by omega
                    subst b
                    change blockCheck caseLookup (64*118) Case1789.rowBlock00118=true
                    exact block_00118
              ·
                by_cases h121 : b<121
                ·
                  by_cases h120 : b<120
                  ·
                    have he : b=119 := by omega
                    subst b
                    change blockCheck caseLookup (64*119) Case1789.rowBlock00119=true
                    exact block_00119
                  ·
                    have he : b=120 := by omega
                    subst b
                    change blockCheck caseLookup (64*120) Case1789.rowBlock00120=true
                    exact block_00120
                ·
                  by_cases h122 : b<122
                  ·
                    have he : b=121 := by omega
                    subst b
                    change blockCheck caseLookup (64*121) Case1789.rowBlock00121=true
                    exact block_00121
                  ·
                    by_cases h123 : b<123
                    ·
                      have he : b=122 := by omega
                      subst b
                      change blockCheck caseLookup (64*122) Case1789.rowBlock00122=true
                      exact block_00122
                    ·
                      have he : b=123 := by omega
                      subst b
                      change blockCheck caseLookup (64*123) Case1789.rowBlock00123=true
                      exact block_00123
          ·
            by_cases h133 : b<133
            ·
              by_cases h128 : b<128
              ·
                by_cases h126 : b<126
                ·
                  by_cases h125 : b<125
                  ·
                    have he : b=124 := by omega
                    subst b
                    change blockCheck caseLookup (64*124) Case1789.rowBlock00124=true
                    exact block_00124
                  ·
                    have he : b=125 := by omega
                    subst b
                    change blockCheck caseLookup (64*125) Case1789.rowBlock00125=true
                    exact block_00125
                ·
                  by_cases h127 : b<127
                  ·
                    have he : b=126 := by omega
                    subst b
                    change blockCheck caseLookup (64*126) Case1789.rowBlock00126=true
                    exact block_00126
                  ·
                    have he : b=127 := by omega
                    subst b
                    change blockCheck caseLookup (64*127) Case1789.rowBlock00127=true
                    exact block_00127
              ·
                by_cases h130 : b<130
                ·
                  by_cases h129 : b<129
                  ·
                    have he : b=128 := by omega
                    subst b
                    change blockCheck caseLookup (64*128) Case1789.rowBlock00128=true
                    exact block_00128
                  ·
                    have he : b=129 := by omega
                    subst b
                    change blockCheck caseLookup (64*129) Case1789.rowBlock00129=true
                    exact block_00129
                ·
                  by_cases h131 : b<131
                  ·
                    have he : b=130 := by omega
                    subst b
                    change blockCheck caseLookup (64*130) Case1789.rowBlock00130=true
                    exact block_00130
                  ·
                    by_cases h132 : b<132
                    ·
                      have he : b=131 := by omega
                      subst b
                      change blockCheck caseLookup (64*131) Case1789.rowBlock00131=true
                      exact block_00131
                    ·
                      have he : b=132 := by omega
                      subst b
                      change blockCheck caseLookup (64*132) Case1789.rowBlock00132=true
                      exact block_00132
            ·
              by_cases h137 : b<137
              ·
                by_cases h135 : b<135
                ·
                  by_cases h134 : b<134
                  ·
                    have he : b=133 := by omega
                    subst b
                    change blockCheck caseLookup (64*133) Case1789.rowBlock00133=true
                    exact block_00133
                  ·
                    have he : b=134 := by omega
                    subst b
                    change blockCheck caseLookup (64*134) Case1789.rowBlock00134=true
                    exact block_00134
                ·
                  by_cases h136 : b<136
                  ·
                    have he : b=135 := by omega
                    subst b
                    change blockCheck caseLookup (64*135) Case1789.rowBlock00135=true
                    exact block_00135
                  ·
                    have he : b=136 := by omega
                    subst b
                    change blockCheck caseLookup (64*136) Case1789.rowBlock00136=true
                    exact block_00136
              ·
                by_cases h139 : b<139
                ·
                  by_cases h138 : b<138
                  ·
                    have he : b=137 := by omega
                    subst b
                    change blockCheck caseLookup (64*137) Case1789.rowBlock00137=true
                    exact block_00137
                  ·
                    have he : b=138 := by omega
                    subst b
                    change blockCheck caseLookup (64*138) Case1789.rowBlock00138=true
                    exact block_00138
                ·
                  by_cases h140 : b<140
                  ·
                    have he : b=139 := by omega
                    subst b
                    change blockCheck caseLookup (64*139) Case1789.rowBlock00139=true
                    exact block_00139
                  ·
                    by_cases h141 : b<141
                    ·
                      have he : b=140 := by omega
                      subst b
                      change blockCheck caseLookup (64*140) Case1789.rowBlock00140=true
                      exact block_00140
                    ·
                      have he : b=141 := by omega
                      subst b
                      change blockCheck caseLookup (64*141) Case1789.rowBlock00141=true
                      exact block_00141
    ·
      by_cases h213 : b<213
      ·
        by_cases h177 : b<177
        ·
          by_cases h159 : b<159
          ·
            by_cases h150 : b<150
            ·
              by_cases h146 : b<146
              ·
                by_cases h144 : b<144
                ·
                  by_cases h143 : b<143
                  ·
                    have he : b=142 := by omega
                    subst b
                    change blockCheck caseLookup (64*142) Case1789.rowBlock00142=true
                    exact block_00142
                  ·
                    have he : b=143 := by omega
                    subst b
                    change blockCheck caseLookup (64*143) Case1789.rowBlock00143=true
                    exact block_00143
                ·
                  by_cases h145 : b<145
                  ·
                    have he : b=144 := by omega
                    subst b
                    change blockCheck caseLookup (64*144) Case1789.rowBlock00144=true
                    exact block_00144
                  ·
                    have he : b=145 := by omega
                    subst b
                    change blockCheck caseLookup (64*145) Case1789.rowBlock00145=true
                    exact block_00145
              ·
                by_cases h148 : b<148
                ·
                  by_cases h147 : b<147
                  ·
                    have he : b=146 := by omega
                    subst b
                    change blockCheck caseLookup (64*146) Case1789.rowBlock00146=true
                    exact block_00146
                  ·
                    have he : b=147 := by omega
                    subst b
                    change blockCheck caseLookup (64*147) Case1789.rowBlock00147=true
                    exact block_00147
                ·
                  by_cases h149 : b<149
                  ·
                    have he : b=148 := by omega
                    subst b
                    change blockCheck caseLookup (64*148) Case1789.rowBlock00148=true
                    exact block_00148
                  ·
                    have he : b=149 := by omega
                    subst b
                    change blockCheck caseLookup (64*149) Case1789.rowBlock00149=true
                    exact block_00149
            ·
              by_cases h154 : b<154
              ·
                by_cases h152 : b<152
                ·
                  by_cases h151 : b<151
                  ·
                    have he : b=150 := by omega
                    subst b
                    change blockCheck caseLookup (64*150) Case1789.rowBlock00150=true
                    exact block_00150
                  ·
                    have he : b=151 := by omega
                    subst b
                    change blockCheck caseLookup (64*151) Case1789.rowBlock00151=true
                    exact block_00151
                ·
                  by_cases h153 : b<153
                  ·
                    have he : b=152 := by omega
                    subst b
                    change blockCheck caseLookup (64*152) Case1789.rowBlock00152=true
                    exact block_00152
                  ·
                    have he : b=153 := by omega
                    subst b
                    change blockCheck caseLookup (64*153) Case1789.rowBlock00153=true
                    exact block_00153
              ·
                by_cases h156 : b<156
                ·
                  by_cases h155 : b<155
                  ·
                    have he : b=154 := by omega
                    subst b
                    change blockCheck caseLookup (64*154) Case1789.rowBlock00154=true
                    exact block_00154
                  ·
                    have he : b=155 := by omega
                    subst b
                    change blockCheck caseLookup (64*155) Case1789.rowBlock00155=true
                    exact block_00155
                ·
                  by_cases h157 : b<157
                  ·
                    have he : b=156 := by omega
                    subst b
                    change blockCheck caseLookup (64*156) Case1789.rowBlock00156=true
                    exact block_00156
                  ·
                    by_cases h158 : b<158
                    ·
                      have he : b=157 := by omega
                      subst b
                      change blockCheck caseLookup (64*157) Case1789.rowBlock00157=true
                      exact block_00157
                    ·
                      have he : b=158 := by omega
                      subst b
                      change blockCheck caseLookup (64*158) Case1789.rowBlock00158=true
                      exact block_00158
          ·
            by_cases h168 : b<168
            ·
              by_cases h163 : b<163
              ·
                by_cases h161 : b<161
                ·
                  by_cases h160 : b<160
                  ·
                    have he : b=159 := by omega
                    subst b
                    change blockCheck caseLookup (64*159) Case1789.rowBlock00159=true
                    exact block_00159
                  ·
                    have he : b=160 := by omega
                    subst b
                    change blockCheck caseLookup (64*160) Case1789.rowBlock00160=true
                    exact block_00160
                ·
                  by_cases h162 : b<162
                  ·
                    have he : b=161 := by omega
                    subst b
                    change blockCheck caseLookup (64*161) Case1789.rowBlock00161=true
                    exact block_00161
                  ·
                    have he : b=162 := by omega
                    subst b
                    change blockCheck caseLookup (64*162) Case1789.rowBlock00162=true
                    exact block_00162
              ·
                by_cases h165 : b<165
                ·
                  by_cases h164 : b<164
                  ·
                    have he : b=163 := by omega
                    subst b
                    change blockCheck caseLookup (64*163) Case1789.rowBlock00163=true
                    exact block_00163
                  ·
                    have he : b=164 := by omega
                    subst b
                    change blockCheck caseLookup (64*164) Case1789.rowBlock00164=true
                    exact block_00164
                ·
                  by_cases h166 : b<166
                  ·
                    have he : b=165 := by omega
                    subst b
                    change blockCheck caseLookup (64*165) Case1789.rowBlock00165=true
                    exact block_00165
                  ·
                    by_cases h167 : b<167
                    ·
                      have he : b=166 := by omega
                      subst b
                      change blockCheck caseLookup (64*166) Case1789.rowBlock00166=true
                      exact block_00166
                    ·
                      have he : b=167 := by omega
                      subst b
                      change blockCheck caseLookup (64*167) Case1789.rowBlock00167=true
                      exact block_00167
            ·
              by_cases h172 : b<172
              ·
                by_cases h170 : b<170
                ·
                  by_cases h169 : b<169
                  ·
                    have he : b=168 := by omega
                    subst b
                    change blockCheck caseLookup (64*168) Case1789.rowBlock00168=true
                    exact block_00168
                  ·
                    have he : b=169 := by omega
                    subst b
                    change blockCheck caseLookup (64*169) Case1789.rowBlock00169=true
                    exact block_00169
                ·
                  by_cases h171 : b<171
                  ·
                    have he : b=170 := by omega
                    subst b
                    change blockCheck caseLookup (64*170) Case1789.rowBlock00170=true
                    exact block_00170
                  ·
                    have he : b=171 := by omega
                    subst b
                    change blockCheck caseLookup (64*171) Case1789.rowBlock00171=true
                    exact block_00171
              ·
                by_cases h174 : b<174
                ·
                  by_cases h173 : b<173
                  ·
                    have he : b=172 := by omega
                    subst b
                    change blockCheck caseLookup (64*172) Case1789.rowBlock00172=true
                    exact block_00172
                  ·
                    have he : b=173 := by omega
                    subst b
                    change blockCheck caseLookup (64*173) Case1789.rowBlock00173=true
                    exact block_00173
                ·
                  by_cases h175 : b<175
                  ·
                    have he : b=174 := by omega
                    subst b
                    change blockCheck caseLookup (64*174) Case1789.rowBlock00174=true
                    exact block_00174
                  ·
                    by_cases h176 : b<176
                    ·
                      have he : b=175 := by omega
                      subst b
                      change blockCheck caseLookup (64*175) Case1789.rowBlock00175=true
                      exact block_00175
                    ·
                      have he : b=176 := by omega
                      subst b
                      change blockCheck caseLookup (64*176) Case1789.rowBlock00176=true
                      exact block_00176
        ·
          by_cases h195 : b<195
          ·
            by_cases h186 : b<186
            ·
              by_cases h181 : b<181
              ·
                by_cases h179 : b<179
                ·
                  by_cases h178 : b<178
                  ·
                    have he : b=177 := by omega
                    subst b
                    change blockCheck caseLookup (64*177) Case1789.rowBlock00177=true
                    exact block_00177
                  ·
                    have he : b=178 := by omega
                    subst b
                    change blockCheck caseLookup (64*178) Case1789.rowBlock00178=true
                    exact block_00178
                ·
                  by_cases h180 : b<180
                  ·
                    have he : b=179 := by omega
                    subst b
                    change blockCheck caseLookup (64*179) Case1789.rowBlock00179=true
                    exact block_00179
                  ·
                    have he : b=180 := by omega
                    subst b
                    change blockCheck caseLookup (64*180) Case1789.rowBlock00180=true
                    exact block_00180
              ·
                by_cases h183 : b<183
                ·
                  by_cases h182 : b<182
                  ·
                    have he : b=181 := by omega
                    subst b
                    change blockCheck caseLookup (64*181) Case1789.rowBlock00181=true
                    exact block_00181
                  ·
                    have he : b=182 := by omega
                    subst b
                    change blockCheck caseLookup (64*182) Case1789.rowBlock00182=true
                    exact block_00182
                ·
                  by_cases h184 : b<184
                  ·
                    have he : b=183 := by omega
                    subst b
                    change blockCheck caseLookup (64*183) Case1789.rowBlock00183=true
                    exact block_00183
                  ·
                    by_cases h185 : b<185
                    ·
                      have he : b=184 := by omega
                      subst b
                      change blockCheck caseLookup (64*184) Case1789.rowBlock00184=true
                      exact block_00184
                    ·
                      have he : b=185 := by omega
                      subst b
                      change blockCheck caseLookup (64*185) Case1789.rowBlock00185=true
                      exact block_00185
            ·
              by_cases h190 : b<190
              ·
                by_cases h188 : b<188
                ·
                  by_cases h187 : b<187
                  ·
                    have he : b=186 := by omega
                    subst b
                    change blockCheck caseLookup (64*186) Case1789.rowBlock00186=true
                    exact block_00186
                  ·
                    have he : b=187 := by omega
                    subst b
                    change blockCheck caseLookup (64*187) Case1789.rowBlock00187=true
                    exact block_00187
                ·
                  by_cases h189 : b<189
                  ·
                    have he : b=188 := by omega
                    subst b
                    change blockCheck caseLookup (64*188) Case1789.rowBlock00188=true
                    exact block_00188
                  ·
                    have he : b=189 := by omega
                    subst b
                    change blockCheck caseLookup (64*189) Case1789.rowBlock00189=true
                    exact block_00189
              ·
                by_cases h192 : b<192
                ·
                  by_cases h191 : b<191
                  ·
                    have he : b=190 := by omega
                    subst b
                    change blockCheck caseLookup (64*190) Case1789.rowBlock00190=true
                    exact block_00190
                  ·
                    have he : b=191 := by omega
                    subst b
                    change blockCheck caseLookup (64*191) Case1789.rowBlock00191=true
                    exact block_00191
                ·
                  by_cases h193 : b<193
                  ·
                    have he : b=192 := by omega
                    subst b
                    change blockCheck caseLookup (64*192) Case1789.rowBlock00192=true
                    exact block_00192
                  ·
                    by_cases h194 : b<194
                    ·
                      have he : b=193 := by omega
                      subst b
                      change blockCheck caseLookup (64*193) Case1789.rowBlock00193=true
                      exact block_00193
                    ·
                      have he : b=194 := by omega
                      subst b
                      change blockCheck caseLookup (64*194) Case1789.rowBlock00194=true
                      exact block_00194
          ·
            by_cases h204 : b<204
            ·
              by_cases h199 : b<199
              ·
                by_cases h197 : b<197
                ·
                  by_cases h196 : b<196
                  ·
                    have he : b=195 := by omega
                    subst b
                    change blockCheck caseLookup (64*195) Case1789.rowBlock00195=true
                    exact block_00195
                  ·
                    have he : b=196 := by omega
                    subst b
                    change blockCheck caseLookup (64*196) Case1789.rowBlock00196=true
                    exact block_00196
                ·
                  by_cases h198 : b<198
                  ·
                    have he : b=197 := by omega
                    subst b
                    change blockCheck caseLookup (64*197) Case1789.rowBlock00197=true
                    exact block_00197
                  ·
                    have he : b=198 := by omega
                    subst b
                    change blockCheck caseLookup (64*198) Case1789.rowBlock00198=true
                    exact block_00198
              ·
                by_cases h201 : b<201
                ·
                  by_cases h200 : b<200
                  ·
                    have he : b=199 := by omega
                    subst b
                    change blockCheck caseLookup (64*199) Case1789.rowBlock00199=true
                    exact block_00199
                  ·
                    have he : b=200 := by omega
                    subst b
                    change blockCheck caseLookup (64*200) Case1789.rowBlock00200=true
                    exact block_00200
                ·
                  by_cases h202 : b<202
                  ·
                    have he : b=201 := by omega
                    subst b
                    change blockCheck caseLookup (64*201) Case1789.rowBlock00201=true
                    exact block_00201
                  ·
                    by_cases h203 : b<203
                    ·
                      have he : b=202 := by omega
                      subst b
                      change blockCheck caseLookup (64*202) Case1789.rowBlock00202=true
                      exact block_00202
                    ·
                      have he : b=203 := by omega
                      subst b
                      change blockCheck caseLookup (64*203) Case1789.rowBlock00203=true
                      exact block_00203
            ·
              by_cases h208 : b<208
              ·
                by_cases h206 : b<206
                ·
                  by_cases h205 : b<205
                  ·
                    have he : b=204 := by omega
                    subst b
                    change blockCheck caseLookup (64*204) Case1789.rowBlock00204=true
                    exact block_00204
                  ·
                    have he : b=205 := by omega
                    subst b
                    change blockCheck caseLookup (64*205) Case1789.rowBlock00205=true
                    exact block_00205
                ·
                  by_cases h207 : b<207
                  ·
                    have he : b=206 := by omega
                    subst b
                    change blockCheck caseLookup (64*206) Case1789.rowBlock00206=true
                    exact block_00206
                  ·
                    have he : b=207 := by omega
                    subst b
                    change blockCheck caseLookup (64*207) Case1789.rowBlock00207=true
                    exact block_00207
              ·
                by_cases h210 : b<210
                ·
                  by_cases h209 : b<209
                  ·
                    have he : b=208 := by omega
                    subst b
                    change blockCheck caseLookup (64*208) Case1789.rowBlock00208=true
                    exact block_00208
                  ·
                    have he : b=209 := by omega
                    subst b
                    change blockCheck caseLookup (64*209) Case1789.rowBlock00209=true
                    exact block_00209
                ·
                  by_cases h211 : b<211
                  ·
                    have he : b=210 := by omega
                    subst b
                    change blockCheck caseLookup (64*210) Case1789.rowBlock00210=true
                    exact block_00210
                  ·
                    by_cases h212 : b<212
                    ·
                      have he : b=211 := by omega
                      subst b
                      change blockCheck caseLookup (64*211) Case1789.rowBlock00211=true
                      exact block_00211
                    ·
                      have he : b=212 := by omega
                      subst b
                      change blockCheck caseLookup (64*212) Case1789.rowBlock00212=true
                      exact block_00212
      ·
        by_cases h248 : b<248
        ·
          by_cases h230 : b<230
          ·
            by_cases h221 : b<221
            ·
              by_cases h217 : b<217
              ·
                by_cases h215 : b<215
                ·
                  by_cases h214 : b<214
                  ·
                    have he : b=213 := by omega
                    subst b
                    change blockCheck caseLookup (64*213) Case1789.rowBlock00213=true
                    exact block_00213
                  ·
                    have he : b=214 := by omega
                    subst b
                    change blockCheck caseLookup (64*214) Case1789.rowBlock00214=true
                    exact block_00214
                ·
                  by_cases h216 : b<216
                  ·
                    have he : b=215 := by omega
                    subst b
                    change blockCheck caseLookup (64*215) Case1789.rowBlock00215=true
                    exact block_00215
                  ·
                    have he : b=216 := by omega
                    subst b
                    change blockCheck caseLookup (64*216) Case1789.rowBlock00216=true
                    exact block_00216
              ·
                by_cases h219 : b<219
                ·
                  by_cases h218 : b<218
                  ·
                    have he : b=217 := by omega
                    subst b
                    change blockCheck caseLookup (64*217) Case1789.rowBlock00217=true
                    exact block_00217
                  ·
                    have he : b=218 := by omega
                    subst b
                    change blockCheck caseLookup (64*218) Case1789.rowBlock00218=true
                    exact block_00218
                ·
                  by_cases h220 : b<220
                  ·
                    have he : b=219 := by omega
                    subst b
                    change blockCheck caseLookup (64*219) Case1789.rowBlock00219=true
                    exact block_00219
                  ·
                    have he : b=220 := by omega
                    subst b
                    change blockCheck caseLookup (64*220) Case1789.rowBlock00220=true
                    exact block_00220
            ·
              by_cases h225 : b<225
              ·
                by_cases h223 : b<223
                ·
                  by_cases h222 : b<222
                  ·
                    have he : b=221 := by omega
                    subst b
                    change blockCheck caseLookup (64*221) Case1789.rowBlock00221=true
                    exact block_00221
                  ·
                    have he : b=222 := by omega
                    subst b
                    change blockCheck caseLookup (64*222) Case1789.rowBlock00222=true
                    exact block_00222
                ·
                  by_cases h224 : b<224
                  ·
                    have he : b=223 := by omega
                    subst b
                    change blockCheck caseLookup (64*223) Case1789.rowBlock00223=true
                    exact block_00223
                  ·
                    have he : b=224 := by omega
                    subst b
                    change blockCheck caseLookup (64*224) Case1789.rowBlock00224=true
                    exact block_00224
              ·
                by_cases h227 : b<227
                ·
                  by_cases h226 : b<226
                  ·
                    have he : b=225 := by omega
                    subst b
                    change blockCheck caseLookup (64*225) Case1789.rowBlock00225=true
                    exact block_00225
                  ·
                    have he : b=226 := by omega
                    subst b
                    change blockCheck caseLookup (64*226) Case1789.rowBlock00226=true
                    exact block_00226
                ·
                  by_cases h228 : b<228
                  ·
                    have he : b=227 := by omega
                    subst b
                    change blockCheck caseLookup (64*227) Case1789.rowBlock00227=true
                    exact block_00227
                  ·
                    by_cases h229 : b<229
                    ·
                      have he : b=228 := by omega
                      subst b
                      change blockCheck caseLookup (64*228) Case1789.rowBlock00228=true
                      exact block_00228
                    ·
                      have he : b=229 := by omega
                      subst b
                      change blockCheck caseLookup (64*229) Case1789.rowBlock00229=true
                      exact block_00229
          ·
            by_cases h239 : b<239
            ·
              by_cases h234 : b<234
              ·
                by_cases h232 : b<232
                ·
                  by_cases h231 : b<231
                  ·
                    have he : b=230 := by omega
                    subst b
                    change blockCheck caseLookup (64*230) Case1789.rowBlock00230=true
                    exact block_00230
                  ·
                    have he : b=231 := by omega
                    subst b
                    change blockCheck caseLookup (64*231) Case1789.rowBlock00231=true
                    exact block_00231
                ·
                  by_cases h233 : b<233
                  ·
                    have he : b=232 := by omega
                    subst b
                    change blockCheck caseLookup (64*232) Case1789.rowBlock00232=true
                    exact block_00232
                  ·
                    have he : b=233 := by omega
                    subst b
                    change blockCheck caseLookup (64*233) Case1789.rowBlock00233=true
                    exact block_00233
              ·
                by_cases h236 : b<236
                ·
                  by_cases h235 : b<235
                  ·
                    have he : b=234 := by omega
                    subst b
                    change blockCheck caseLookup (64*234) Case1789.rowBlock00234=true
                    exact block_00234
                  ·
                    have he : b=235 := by omega
                    subst b
                    change blockCheck caseLookup (64*235) Case1789.rowBlock00235=true
                    exact block_00235
                ·
                  by_cases h237 : b<237
                  ·
                    have he : b=236 := by omega
                    subst b
                    change blockCheck caseLookup (64*236) Case1789.rowBlock00236=true
                    exact block_00236
                  ·
                    by_cases h238 : b<238
                    ·
                      have he : b=237 := by omega
                      subst b
                      change blockCheck caseLookup (64*237) Case1789.rowBlock00237=true
                      exact block_00237
                    ·
                      have he : b=238 := by omega
                      subst b
                      change blockCheck caseLookup (64*238) Case1789.rowBlock00238=true
                      exact block_00238
            ·
              by_cases h243 : b<243
              ·
                by_cases h241 : b<241
                ·
                  by_cases h240 : b<240
                  ·
                    have he : b=239 := by omega
                    subst b
                    change blockCheck caseLookup (64*239) Case1789.rowBlock00239=true
                    exact block_00239
                  ·
                    have he : b=240 := by omega
                    subst b
                    change blockCheck caseLookup (64*240) Case1789.rowBlock00240=true
                    exact block_00240
                ·
                  by_cases h242 : b<242
                  ·
                    have he : b=241 := by omega
                    subst b
                    change blockCheck caseLookup (64*241) Case1789.rowBlock00241=true
                    exact block_00241
                  ·
                    have he : b=242 := by omega
                    subst b
                    change blockCheck caseLookup (64*242) Case1789.rowBlock00242=true
                    exact block_00242
              ·
                by_cases h245 : b<245
                ·
                  by_cases h244 : b<244
                  ·
                    have he : b=243 := by omega
                    subst b
                    change blockCheck caseLookup (64*243) Case1789.rowBlock00243=true
                    exact block_00243
                  ·
                    have he : b=244 := by omega
                    subst b
                    change blockCheck caseLookup (64*244) Case1789.rowBlock00244=true
                    exact block_00244
                ·
                  by_cases h246 : b<246
                  ·
                    have he : b=245 := by omega
                    subst b
                    change blockCheck caseLookup (64*245) Case1789.rowBlock00245=true
                    exact block_00245
                  ·
                    by_cases h247 : b<247
                    ·
                      have he : b=246 := by omega
                      subst b
                      change blockCheck caseLookup (64*246) Case1789.rowBlock00246=true
                      exact block_00246
                    ·
                      have he : b=247 := by omega
                      subst b
                      change blockCheck caseLookup (64*247) Case1789.rowBlock00247=true
                      exact block_00247
        ·
          by_cases h266 : b<266
          ·
            by_cases h257 : b<257
            ·
              by_cases h252 : b<252
              ·
                by_cases h250 : b<250
                ·
                  by_cases h249 : b<249
                  ·
                    have he : b=248 := by omega
                    subst b
                    change blockCheck caseLookup (64*248) Case1789.rowBlock00248=true
                    exact block_00248
                  ·
                    have he : b=249 := by omega
                    subst b
                    change blockCheck caseLookup (64*249) Case1789.rowBlock00249=true
                    exact block_00249
                ·
                  by_cases h251 : b<251
                  ·
                    have he : b=250 := by omega
                    subst b
                    change blockCheck caseLookup (64*250) Case1789.rowBlock00250=true
                    exact block_00250
                  ·
                    have he : b=251 := by omega
                    subst b
                    change blockCheck caseLookup (64*251) Case1789.rowBlock00251=true
                    exact block_00251
              ·
                by_cases h254 : b<254
                ·
                  by_cases h253 : b<253
                  ·
                    have he : b=252 := by omega
                    subst b
                    change blockCheck caseLookup (64*252) Case1789.rowBlock00252=true
                    exact block_00252
                  ·
                    have he : b=253 := by omega
                    subst b
                    change blockCheck caseLookup (64*253) Case1789.rowBlock00253=true
                    exact block_00253
                ·
                  by_cases h255 : b<255
                  ·
                    have he : b=254 := by omega
                    subst b
                    change blockCheck caseLookup (64*254) Case1789.rowBlock00254=true
                    exact block_00254
                  ·
                    by_cases h256 : b<256
                    ·
                      have he : b=255 := by omega
                      subst b
                      change blockCheck caseLookup (64*255) Case1789.rowBlock00255=true
                      exact block_00255
                    ·
                      have he : b=256 := by omega
                      subst b
                      change blockCheck caseLookup (64*256) Case1789.rowBlock00256=true
                      exact block_00256
            ·
              by_cases h261 : b<261
              ·
                by_cases h259 : b<259
                ·
                  by_cases h258 : b<258
                  ·
                    have he : b=257 := by omega
                    subst b
                    change blockCheck caseLookup (64*257) Case1789.rowBlock00257=true
                    exact block_00257
                  ·
                    have he : b=258 := by omega
                    subst b
                    change blockCheck caseLookup (64*258) Case1789.rowBlock00258=true
                    exact block_00258
                ·
                  by_cases h260 : b<260
                  ·
                    have he : b=259 := by omega
                    subst b
                    change blockCheck caseLookup (64*259) Case1789.rowBlock00259=true
                    exact block_00259
                  ·
                    have he : b=260 := by omega
                    subst b
                    change blockCheck caseLookup (64*260) Case1789.rowBlock00260=true
                    exact block_00260
              ·
                by_cases h263 : b<263
                ·
                  by_cases h262 : b<262
                  ·
                    have he : b=261 := by omega
                    subst b
                    change blockCheck caseLookup (64*261) Case1789.rowBlock00261=true
                    exact block_00261
                  ·
                    have he : b=262 := by omega
                    subst b
                    change blockCheck caseLookup (64*262) Case1789.rowBlock00262=true
                    exact block_00262
                ·
                  by_cases h264 : b<264
                  ·
                    have he : b=263 := by omega
                    subst b
                    change blockCheck caseLookup (64*263) Case1789.rowBlock00263=true
                    exact block_00263
                  ·
                    by_cases h265 : b<265
                    ·
                      have he : b=264 := by omega
                      subst b
                      change blockCheck caseLookup (64*264) Case1789.rowBlock00264=true
                      exact block_00264
                    ·
                      have he : b=265 := by omega
                      subst b
                      change blockCheck caseLookup (64*265) Case1789.rowBlock00265=true
                      exact block_00265
          ·
            by_cases h275 : b<275
            ·
              by_cases h270 : b<270
              ·
                by_cases h268 : b<268
                ·
                  by_cases h267 : b<267
                  ·
                    have he : b=266 := by omega
                    subst b
                    change blockCheck caseLookup (64*266) Case1789.rowBlock00266=true
                    exact block_00266
                  ·
                    have he : b=267 := by omega
                    subst b
                    change blockCheck caseLookup (64*267) Case1789.rowBlock00267=true
                    exact block_00267
                ·
                  by_cases h269 : b<269
                  ·
                    have he : b=268 := by omega
                    subst b
                    change blockCheck caseLookup (64*268) Case1789.rowBlock00268=true
                    exact block_00268
                  ·
                    have he : b=269 := by omega
                    subst b
                    change blockCheck caseLookup (64*269) Case1789.rowBlock00269=true
                    exact block_00269
              ·
                by_cases h272 : b<272
                ·
                  by_cases h271 : b<271
                  ·
                    have he : b=270 := by omega
                    subst b
                    change blockCheck caseLookup (64*270) Case1789.rowBlock00270=true
                    exact block_00270
                  ·
                    have he : b=271 := by omega
                    subst b
                    change blockCheck caseLookup (64*271) Case1789.rowBlock00271=true
                    exact block_00271
                ·
                  by_cases h273 : b<273
                  ·
                    have he : b=272 := by omega
                    subst b
                    change blockCheck caseLookup (64*272) Case1789.rowBlock00272=true
                    exact block_00272
                  ·
                    by_cases h274 : b<274
                    ·
                      have he : b=273 := by omega
                      subst b
                      change blockCheck caseLookup (64*273) Case1789.rowBlock00273=true
                      exact block_00273
                    ·
                      have he : b=274 := by omega
                      subst b
                      change blockCheck caseLookup (64*274) Case1789.rowBlock00274=true
                      exact block_00274
            ·
              by_cases h279 : b<279
              ·
                by_cases h277 : b<277
                ·
                  by_cases h276 : b<276
                  ·
                    have he : b=275 := by omega
                    subst b
                    change blockCheck caseLookup (64*275) Case1789.rowBlock00275=true
                    exact block_00275
                  ·
                    have he : b=276 := by omega
                    subst b
                    change blockCheck caseLookup (64*276) Case1789.rowBlock00276=true
                    exact block_00276
                ·
                  by_cases h278 : b<278
                  ·
                    have he : b=277 := by omega
                    subst b
                    change blockCheck caseLookup (64*277) Case1789.rowBlock00277=true
                    exact block_00277
                  ·
                    have he : b=278 := by omega
                    subst b
                    change blockCheck caseLookup (64*278) Case1789.rowBlock00278=true
                    exact block_00278
              ·
                by_cases h281 : b<281
                ·
                  by_cases h280 : b<280
                  ·
                    have he : b=279 := by omega
                    subst b
                    change blockCheck caseLookup (64*279) Case1789.rowBlock00279=true
                    exact block_00279
                  ·
                    have he : b=280 := by omega
                    subst b
                    change blockCheck caseLookup (64*280) Case1789.rowBlock00280=true
                    exact block_00280
                ·
                  by_cases h282 : b<282
                  ·
                    have he : b=281 := by omega
                    subst b
                    change blockCheck caseLookup (64*281) Case1789.rowBlock00281=true
                    exact block_00281
                  ·
                    by_cases h283 : b<283
                    ·
                      have he : b=282 := by omega
                      subst b
                      change blockCheck caseLookup (64*282) Case1789.rowBlock00282=true
                      exact block_00282
                    ·
                      have he : b=283 := by omega
                      subst b
                      change blockCheck caseLookup (64*283) Case1789.rowBlock00283=true
                      exact block_00283
  ·
    by_cases h426 : b<426
    ·
      by_cases h355 : b<355
      ·
        by_cases h319 : b<319
        ·
          by_cases h301 : b<301
          ·
            by_cases h292 : b<292
            ·
              by_cases h288 : b<288
              ·
                by_cases h286 : b<286
                ·
                  by_cases h285 : b<285
                  ·
                    have he : b=284 := by omega
                    subst b
                    change blockCheck caseLookup (64*284) Case1789.rowBlock00284=true
                    exact block_00284
                  ·
                    have he : b=285 := by omega
                    subst b
                    change blockCheck caseLookup (64*285) Case1789.rowBlock00285=true
                    exact block_00285
                ·
                  by_cases h287 : b<287
                  ·
                    have he : b=286 := by omega
                    subst b
                    change blockCheck caseLookup (64*286) Case1789.rowBlock00286=true
                    exact block_00286
                  ·
                    have he : b=287 := by omega
                    subst b
                    change blockCheck caseLookup (64*287) Case1789.rowBlock00287=true
                    exact block_00287
              ·
                by_cases h290 : b<290
                ·
                  by_cases h289 : b<289
                  ·
                    have he : b=288 := by omega
                    subst b
                    change blockCheck caseLookup (64*288) Case1789.rowBlock00288=true
                    exact block_00288
                  ·
                    have he : b=289 := by omega
                    subst b
                    change blockCheck caseLookup (64*289) Case1789.rowBlock00289=true
                    exact block_00289
                ·
                  by_cases h291 : b<291
                  ·
                    have he : b=290 := by omega
                    subst b
                    change blockCheck caseLookup (64*290) Case1789.rowBlock00290=true
                    exact block_00290
                  ·
                    have he : b=291 := by omega
                    subst b
                    change blockCheck caseLookup (64*291) Case1789.rowBlock00291=true
                    exact block_00291
            ·
              by_cases h296 : b<296
              ·
                by_cases h294 : b<294
                ·
                  by_cases h293 : b<293
                  ·
                    have he : b=292 := by omega
                    subst b
                    change blockCheck caseLookup (64*292) Case1789.rowBlock00292=true
                    exact block_00292
                  ·
                    have he : b=293 := by omega
                    subst b
                    change blockCheck caseLookup (64*293) Case1789.rowBlock00293=true
                    exact block_00293
                ·
                  by_cases h295 : b<295
                  ·
                    have he : b=294 := by omega
                    subst b
                    change blockCheck caseLookup (64*294) Case1789.rowBlock00294=true
                    exact block_00294
                  ·
                    have he : b=295 := by omega
                    subst b
                    change blockCheck caseLookup (64*295) Case1789.rowBlock00295=true
                    exact block_00295
              ·
                by_cases h298 : b<298
                ·
                  by_cases h297 : b<297
                  ·
                    have he : b=296 := by omega
                    subst b
                    change blockCheck caseLookup (64*296) Case1789.rowBlock00296=true
                    exact block_00296
                  ·
                    have he : b=297 := by omega
                    subst b
                    change blockCheck caseLookup (64*297) Case1789.rowBlock00297=true
                    exact block_00297
                ·
                  by_cases h299 : b<299
                  ·
                    have he : b=298 := by omega
                    subst b
                    change blockCheck caseLookup (64*298) Case1789.rowBlock00298=true
                    exact block_00298
                  ·
                    by_cases h300 : b<300
                    ·
                      have he : b=299 := by omega
                      subst b
                      change blockCheck caseLookup (64*299) Case1789.rowBlock00299=true
                      exact block_00299
                    ·
                      have he : b=300 := by omega
                      subst b
                      change blockCheck caseLookup (64*300) Case1789.rowBlock00300=true
                      exact block_00300
          ·
            by_cases h310 : b<310
            ·
              by_cases h305 : b<305
              ·
                by_cases h303 : b<303
                ·
                  by_cases h302 : b<302
                  ·
                    have he : b=301 := by omega
                    subst b
                    change blockCheck caseLookup (64*301) Case1789.rowBlock00301=true
                    exact block_00301
                  ·
                    have he : b=302 := by omega
                    subst b
                    change blockCheck caseLookup (64*302) Case1789.rowBlock00302=true
                    exact block_00302
                ·
                  by_cases h304 : b<304
                  ·
                    have he : b=303 := by omega
                    subst b
                    change blockCheck caseLookup (64*303) Case1789.rowBlock00303=true
                    exact block_00303
                  ·
                    have he : b=304 := by omega
                    subst b
                    change blockCheck caseLookup (64*304) Case1789.rowBlock00304=true
                    exact block_00304
              ·
                by_cases h307 : b<307
                ·
                  by_cases h306 : b<306
                  ·
                    have he : b=305 := by omega
                    subst b
                    change blockCheck caseLookup (64*305) Case1789.rowBlock00305=true
                    exact block_00305
                  ·
                    have he : b=306 := by omega
                    subst b
                    change blockCheck caseLookup (64*306) Case1789.rowBlock00306=true
                    exact block_00306
                ·
                  by_cases h308 : b<308
                  ·
                    have he : b=307 := by omega
                    subst b
                    change blockCheck caseLookup (64*307) Case1789.rowBlock00307=true
                    exact block_00307
                  ·
                    by_cases h309 : b<309
                    ·
                      have he : b=308 := by omega
                      subst b
                      change blockCheck caseLookup (64*308) Case1789.rowBlock00308=true
                      exact block_00308
                    ·
                      have he : b=309 := by omega
                      subst b
                      change blockCheck caseLookup (64*309) Case1789.rowBlock00309=true
                      exact block_00309
            ·
              by_cases h314 : b<314
              ·
                by_cases h312 : b<312
                ·
                  by_cases h311 : b<311
                  ·
                    have he : b=310 := by omega
                    subst b
                    change blockCheck caseLookup (64*310) Case1789.rowBlock00310=true
                    exact block_00310
                  ·
                    have he : b=311 := by omega
                    subst b
                    change blockCheck caseLookup (64*311) Case1789.rowBlock00311=true
                    exact block_00311
                ·
                  by_cases h313 : b<313
                  ·
                    have he : b=312 := by omega
                    subst b
                    change blockCheck caseLookup (64*312) Case1789.rowBlock00312=true
                    exact block_00312
                  ·
                    have he : b=313 := by omega
                    subst b
                    change blockCheck caseLookup (64*313) Case1789.rowBlock00313=true
                    exact block_00313
              ·
                by_cases h316 : b<316
                ·
                  by_cases h315 : b<315
                  ·
                    have he : b=314 := by omega
                    subst b
                    change blockCheck caseLookup (64*314) Case1789.rowBlock00314=true
                    exact block_00314
                  ·
                    have he : b=315 := by omega
                    subst b
                    change blockCheck caseLookup (64*315) Case1789.rowBlock00315=true
                    exact block_00315
                ·
                  by_cases h317 : b<317
                  ·
                    have he : b=316 := by omega
                    subst b
                    change blockCheck caseLookup (64*316) Case1789.rowBlock00316=true
                    exact block_00316
                  ·
                    by_cases h318 : b<318
                    ·
                      have he : b=317 := by omega
                      subst b
                      change blockCheck caseLookup (64*317) Case1789.rowBlock00317=true
                      exact block_00317
                    ·
                      have he : b=318 := by omega
                      subst b
                      change blockCheck caseLookup (64*318) Case1789.rowBlock00318=true
                      exact block_00318
        ·
          by_cases h337 : b<337
          ·
            by_cases h328 : b<328
            ·
              by_cases h323 : b<323
              ·
                by_cases h321 : b<321
                ·
                  by_cases h320 : b<320
                  ·
                    have he : b=319 := by omega
                    subst b
                    change blockCheck caseLookup (64*319) Case1789.rowBlock00319=true
                    exact block_00319
                  ·
                    have he : b=320 := by omega
                    subst b
                    change blockCheck caseLookup (64*320) Case1789.rowBlock00320=true
                    exact block_00320
                ·
                  by_cases h322 : b<322
                  ·
                    have he : b=321 := by omega
                    subst b
                    change blockCheck caseLookup (64*321) Case1789.rowBlock00321=true
                    exact block_00321
                  ·
                    have he : b=322 := by omega
                    subst b
                    change blockCheck caseLookup (64*322) Case1789.rowBlock00322=true
                    exact block_00322
              ·
                by_cases h325 : b<325
                ·
                  by_cases h324 : b<324
                  ·
                    have he : b=323 := by omega
                    subst b
                    change blockCheck caseLookup (64*323) Case1789.rowBlock00323=true
                    exact block_00323
                  ·
                    have he : b=324 := by omega
                    subst b
                    change blockCheck caseLookup (64*324) Case1789.rowBlock00324=true
                    exact block_00324
                ·
                  by_cases h326 : b<326
                  ·
                    have he : b=325 := by omega
                    subst b
                    change blockCheck caseLookup (64*325) Case1789.rowBlock00325=true
                    exact block_00325
                  ·
                    by_cases h327 : b<327
                    ·
                      have he : b=326 := by omega
                      subst b
                      change blockCheck caseLookup (64*326) Case1789.rowBlock00326=true
                      exact block_00326
                    ·
                      have he : b=327 := by omega
                      subst b
                      change blockCheck caseLookup (64*327) Case1789.rowBlock00327=true
                      exact block_00327
            ·
              by_cases h332 : b<332
              ·
                by_cases h330 : b<330
                ·
                  by_cases h329 : b<329
                  ·
                    have he : b=328 := by omega
                    subst b
                    change blockCheck caseLookup (64*328) Case1789.rowBlock00328=true
                    exact block_00328
                  ·
                    have he : b=329 := by omega
                    subst b
                    change blockCheck caseLookup (64*329) Case1789.rowBlock00329=true
                    exact block_00329
                ·
                  by_cases h331 : b<331
                  ·
                    have he : b=330 := by omega
                    subst b
                    change blockCheck caseLookup (64*330) Case1789.rowBlock00330=true
                    exact block_00330
                  ·
                    have he : b=331 := by omega
                    subst b
                    change blockCheck caseLookup (64*331) Case1789.rowBlock00331=true
                    exact block_00331
              ·
                by_cases h334 : b<334
                ·
                  by_cases h333 : b<333
                  ·
                    have he : b=332 := by omega
                    subst b
                    change blockCheck caseLookup (64*332) Case1789.rowBlock00332=true
                    exact block_00332
                  ·
                    have he : b=333 := by omega
                    subst b
                    change blockCheck caseLookup (64*333) Case1789.rowBlock00333=true
                    exact block_00333
                ·
                  by_cases h335 : b<335
                  ·
                    have he : b=334 := by omega
                    subst b
                    change blockCheck caseLookup (64*334) Case1789.rowBlock00334=true
                    exact block_00334
                  ·
                    by_cases h336 : b<336
                    ·
                      have he : b=335 := by omega
                      subst b
                      change blockCheck caseLookup (64*335) Case1789.rowBlock00335=true
                      exact block_00335
                    ·
                      have he : b=336 := by omega
                      subst b
                      change blockCheck caseLookup (64*336) Case1789.rowBlock00336=true
                      exact block_00336
          ·
            by_cases h346 : b<346
            ·
              by_cases h341 : b<341
              ·
                by_cases h339 : b<339
                ·
                  by_cases h338 : b<338
                  ·
                    have he : b=337 := by omega
                    subst b
                    change blockCheck caseLookup (64*337) Case1789.rowBlock00337=true
                    exact block_00337
                  ·
                    have he : b=338 := by omega
                    subst b
                    change blockCheck caseLookup (64*338) Case1789.rowBlock00338=true
                    exact block_00338
                ·
                  by_cases h340 : b<340
                  ·
                    have he : b=339 := by omega
                    subst b
                    change blockCheck caseLookup (64*339) Case1789.rowBlock00339=true
                    exact block_00339
                  ·
                    have he : b=340 := by omega
                    subst b
                    change blockCheck caseLookup (64*340) Case1789.rowBlock00340=true
                    exact block_00340
              ·
                by_cases h343 : b<343
                ·
                  by_cases h342 : b<342
                  ·
                    have he : b=341 := by omega
                    subst b
                    change blockCheck caseLookup (64*341) Case1789.rowBlock00341=true
                    exact block_00341
                  ·
                    have he : b=342 := by omega
                    subst b
                    change blockCheck caseLookup (64*342) Case1789.rowBlock00342=true
                    exact block_00342
                ·
                  by_cases h344 : b<344
                  ·
                    have he : b=343 := by omega
                    subst b
                    change blockCheck caseLookup (64*343) Case1789.rowBlock00343=true
                    exact block_00343
                  ·
                    by_cases h345 : b<345
                    ·
                      have he : b=344 := by omega
                      subst b
                      change blockCheck caseLookup (64*344) Case1789.rowBlock00344=true
                      exact block_00344
                    ·
                      have he : b=345 := by omega
                      subst b
                      change blockCheck caseLookup (64*345) Case1789.rowBlock00345=true
                      exact block_00345
            ·
              by_cases h350 : b<350
              ·
                by_cases h348 : b<348
                ·
                  by_cases h347 : b<347
                  ·
                    have he : b=346 := by omega
                    subst b
                    change blockCheck caseLookup (64*346) Case1789.rowBlock00346=true
                    exact block_00346
                  ·
                    have he : b=347 := by omega
                    subst b
                    change blockCheck caseLookup (64*347) Case1789.rowBlock00347=true
                    exact block_00347
                ·
                  by_cases h349 : b<349
                  ·
                    have he : b=348 := by omega
                    subst b
                    change blockCheck caseLookup (64*348) Case1789.rowBlock00348=true
                    exact block_00348
                  ·
                    have he : b=349 := by omega
                    subst b
                    change blockCheck caseLookup (64*349) Case1789.rowBlock00349=true
                    exact block_00349
              ·
                by_cases h352 : b<352
                ·
                  by_cases h351 : b<351
                  ·
                    have he : b=350 := by omega
                    subst b
                    change blockCheck caseLookup (64*350) Case1789.rowBlock00350=true
                    exact block_00350
                  ·
                    have he : b=351 := by omega
                    subst b
                    change blockCheck caseLookup (64*351) Case1789.rowBlock00351=true
                    exact block_00351
                ·
                  by_cases h353 : b<353
                  ·
                    have he : b=352 := by omega
                    subst b
                    change blockCheck caseLookup (64*352) Case1789.rowBlock00352=true
                    exact block_00352
                  ·
                    by_cases h354 : b<354
                    ·
                      have he : b=353 := by omega
                      subst b
                      change blockCheck caseLookup (64*353) Case1789.rowBlock00353=true
                      exact block_00353
                    ·
                      have he : b=354 := by omega
                      subst b
                      change blockCheck caseLookup (64*354) Case1789.rowBlock00354=true
                      exact block_00354
      ·
        by_cases h390 : b<390
        ·
          by_cases h372 : b<372
          ·
            by_cases h363 : b<363
            ·
              by_cases h359 : b<359
              ·
                by_cases h357 : b<357
                ·
                  by_cases h356 : b<356
                  ·
                    have he : b=355 := by omega
                    subst b
                    change blockCheck caseLookup (64*355) Case1789.rowBlock00355=true
                    exact block_00355
                  ·
                    have he : b=356 := by omega
                    subst b
                    change blockCheck caseLookup (64*356) Case1789.rowBlock00356=true
                    exact block_00356
                ·
                  by_cases h358 : b<358
                  ·
                    have he : b=357 := by omega
                    subst b
                    change blockCheck caseLookup (64*357) Case1789.rowBlock00357=true
                    exact block_00357
                  ·
                    have he : b=358 := by omega
                    subst b
                    change blockCheck caseLookup (64*358) Case1789.rowBlock00358=true
                    exact block_00358
              ·
                by_cases h361 : b<361
                ·
                  by_cases h360 : b<360
                  ·
                    have he : b=359 := by omega
                    subst b
                    change blockCheck caseLookup (64*359) Case1789.rowBlock00359=true
                    exact block_00359
                  ·
                    have he : b=360 := by omega
                    subst b
                    change blockCheck caseLookup (64*360) Case1789.rowBlock00360=true
                    exact block_00360
                ·
                  by_cases h362 : b<362
                  ·
                    have he : b=361 := by omega
                    subst b
                    change blockCheck caseLookup (64*361) Case1789.rowBlock00361=true
                    exact block_00361
                  ·
                    have he : b=362 := by omega
                    subst b
                    change blockCheck caseLookup (64*362) Case1789.rowBlock00362=true
                    exact block_00362
            ·
              by_cases h367 : b<367
              ·
                by_cases h365 : b<365
                ·
                  by_cases h364 : b<364
                  ·
                    have he : b=363 := by omega
                    subst b
                    change blockCheck caseLookup (64*363) Case1789.rowBlock00363=true
                    exact block_00363
                  ·
                    have he : b=364 := by omega
                    subst b
                    change blockCheck caseLookup (64*364) Case1789.rowBlock00364=true
                    exact block_00364
                ·
                  by_cases h366 : b<366
                  ·
                    have he : b=365 := by omega
                    subst b
                    change blockCheck caseLookup (64*365) Case1789.rowBlock00365=true
                    exact block_00365
                  ·
                    have he : b=366 := by omega
                    subst b
                    change blockCheck caseLookup (64*366) Case1789.rowBlock00366=true
                    exact block_00366
              ·
                by_cases h369 : b<369
                ·
                  by_cases h368 : b<368
                  ·
                    have he : b=367 := by omega
                    subst b
                    change blockCheck caseLookup (64*367) Case1789.rowBlock00367=true
                    exact block_00367
                  ·
                    have he : b=368 := by omega
                    subst b
                    change blockCheck caseLookup (64*368) Case1789.rowBlock00368=true
                    exact block_00368
                ·
                  by_cases h370 : b<370
                  ·
                    have he : b=369 := by omega
                    subst b
                    change blockCheck caseLookup (64*369) Case1789.rowBlock00369=true
                    exact block_00369
                  ·
                    by_cases h371 : b<371
                    ·
                      have he : b=370 := by omega
                      subst b
                      change blockCheck caseLookup (64*370) Case1789.rowBlock00370=true
                      exact block_00370
                    ·
                      have he : b=371 := by omega
                      subst b
                      change blockCheck caseLookup (64*371) Case1789.rowBlock00371=true
                      exact block_00371
          ·
            by_cases h381 : b<381
            ·
              by_cases h376 : b<376
              ·
                by_cases h374 : b<374
                ·
                  by_cases h373 : b<373
                  ·
                    have he : b=372 := by omega
                    subst b
                    change blockCheck caseLookup (64*372) Case1789.rowBlock00372=true
                    exact block_00372
                  ·
                    have he : b=373 := by omega
                    subst b
                    change blockCheck caseLookup (64*373) Case1789.rowBlock00373=true
                    exact block_00373
                ·
                  by_cases h375 : b<375
                  ·
                    have he : b=374 := by omega
                    subst b
                    change blockCheck caseLookup (64*374) Case1789.rowBlock00374=true
                    exact block_00374
                  ·
                    have he : b=375 := by omega
                    subst b
                    change blockCheck caseLookup (64*375) Case1789.rowBlock00375=true
                    exact block_00375
              ·
                by_cases h378 : b<378
                ·
                  by_cases h377 : b<377
                  ·
                    have he : b=376 := by omega
                    subst b
                    change blockCheck caseLookup (64*376) Case1789.rowBlock00376=true
                    exact block_00376
                  ·
                    have he : b=377 := by omega
                    subst b
                    change blockCheck caseLookup (64*377) Case1789.rowBlock00377=true
                    exact block_00377
                ·
                  by_cases h379 : b<379
                  ·
                    have he : b=378 := by omega
                    subst b
                    change blockCheck caseLookup (64*378) Case1789.rowBlock00378=true
                    exact block_00378
                  ·
                    by_cases h380 : b<380
                    ·
                      have he : b=379 := by omega
                      subst b
                      change blockCheck caseLookup (64*379) Case1789.rowBlock00379=true
                      exact block_00379
                    ·
                      have he : b=380 := by omega
                      subst b
                      change blockCheck caseLookup (64*380) Case1789.rowBlock00380=true
                      exact block_00380
            ·
              by_cases h385 : b<385
              ·
                by_cases h383 : b<383
                ·
                  by_cases h382 : b<382
                  ·
                    have he : b=381 := by omega
                    subst b
                    change blockCheck caseLookup (64*381) Case1789.rowBlock00381=true
                    exact block_00381
                  ·
                    have he : b=382 := by omega
                    subst b
                    change blockCheck caseLookup (64*382) Case1789.rowBlock00382=true
                    exact block_00382
                ·
                  by_cases h384 : b<384
                  ·
                    have he : b=383 := by omega
                    subst b
                    change blockCheck caseLookup (64*383) Case1789.rowBlock00383=true
                    exact block_00383
                  ·
                    have he : b=384 := by omega
                    subst b
                    change blockCheck caseLookup (64*384) Case1789.rowBlock00384=true
                    exact block_00384
              ·
                by_cases h387 : b<387
                ·
                  by_cases h386 : b<386
                  ·
                    have he : b=385 := by omega
                    subst b
                    change blockCheck caseLookup (64*385) Case1789.rowBlock00385=true
                    exact block_00385
                  ·
                    have he : b=386 := by omega
                    subst b
                    change blockCheck caseLookup (64*386) Case1789.rowBlock00386=true
                    exact block_00386
                ·
                  by_cases h388 : b<388
                  ·
                    have he : b=387 := by omega
                    subst b
                    change blockCheck caseLookup (64*387) Case1789.rowBlock00387=true
                    exact block_00387
                  ·
                    by_cases h389 : b<389
                    ·
                      have he : b=388 := by omega
                      subst b
                      change blockCheck caseLookup (64*388) Case1789.rowBlock00388=true
                      exact block_00388
                    ·
                      have he : b=389 := by omega
                      subst b
                      change blockCheck caseLookup (64*389) Case1789.rowBlock00389=true
                      exact block_00389
        ·
          by_cases h408 : b<408
          ·
            by_cases h399 : b<399
            ·
              by_cases h394 : b<394
              ·
                by_cases h392 : b<392
                ·
                  by_cases h391 : b<391
                  ·
                    have he : b=390 := by omega
                    subst b
                    change blockCheck caseLookup (64*390) Case1789.rowBlock00390=true
                    exact block_00390
                  ·
                    have he : b=391 := by omega
                    subst b
                    change blockCheck caseLookup (64*391) Case1789.rowBlock00391=true
                    exact block_00391
                ·
                  by_cases h393 : b<393
                  ·
                    have he : b=392 := by omega
                    subst b
                    change blockCheck caseLookup (64*392) Case1789.rowBlock00392=true
                    exact block_00392
                  ·
                    have he : b=393 := by omega
                    subst b
                    change blockCheck caseLookup (64*393) Case1789.rowBlock00393=true
                    exact block_00393
              ·
                by_cases h396 : b<396
                ·
                  by_cases h395 : b<395
                  ·
                    have he : b=394 := by omega
                    subst b
                    change blockCheck caseLookup (64*394) Case1789.rowBlock00394=true
                    exact block_00394
                  ·
                    have he : b=395 := by omega
                    subst b
                    change blockCheck caseLookup (64*395) Case1789.rowBlock00395=true
                    exact block_00395
                ·
                  by_cases h397 : b<397
                  ·
                    have he : b=396 := by omega
                    subst b
                    change blockCheck caseLookup (64*396) Case1789.rowBlock00396=true
                    exact block_00396
                  ·
                    by_cases h398 : b<398
                    ·
                      have he : b=397 := by omega
                      subst b
                      change blockCheck caseLookup (64*397) Case1789.rowBlock00397=true
                      exact block_00397
                    ·
                      have he : b=398 := by omega
                      subst b
                      change blockCheck caseLookup (64*398) Case1789.rowBlock00398=true
                      exact block_00398
            ·
              by_cases h403 : b<403
              ·
                by_cases h401 : b<401
                ·
                  by_cases h400 : b<400
                  ·
                    have he : b=399 := by omega
                    subst b
                    change blockCheck caseLookup (64*399) Case1789.rowBlock00399=true
                    exact block_00399
                  ·
                    have he : b=400 := by omega
                    subst b
                    change blockCheck caseLookup (64*400) Case1789.rowBlock00400=true
                    exact block_00400
                ·
                  by_cases h402 : b<402
                  ·
                    have he : b=401 := by omega
                    subst b
                    change blockCheck caseLookup (64*401) Case1789.rowBlock00401=true
                    exact block_00401
                  ·
                    have he : b=402 := by omega
                    subst b
                    change blockCheck caseLookup (64*402) Case1789.rowBlock00402=true
                    exact block_00402
              ·
                by_cases h405 : b<405
                ·
                  by_cases h404 : b<404
                  ·
                    have he : b=403 := by omega
                    subst b
                    change blockCheck caseLookup (64*403) Case1789.rowBlock00403=true
                    exact block_00403
                  ·
                    have he : b=404 := by omega
                    subst b
                    change blockCheck caseLookup (64*404) Case1789.rowBlock00404=true
                    exact block_00404
                ·
                  by_cases h406 : b<406
                  ·
                    have he : b=405 := by omega
                    subst b
                    change blockCheck caseLookup (64*405) Case1789.rowBlock00405=true
                    exact block_00405
                  ·
                    by_cases h407 : b<407
                    ·
                      have he : b=406 := by omega
                      subst b
                      change blockCheck caseLookup (64*406) Case1789.rowBlock00406=true
                      exact block_00406
                    ·
                      have he : b=407 := by omega
                      subst b
                      change blockCheck caseLookup (64*407) Case1789.rowBlock00407=true
                      exact block_00407
          ·
            by_cases h417 : b<417
            ·
              by_cases h412 : b<412
              ·
                by_cases h410 : b<410
                ·
                  by_cases h409 : b<409
                  ·
                    have he : b=408 := by omega
                    subst b
                    change blockCheck caseLookup (64*408) Case1789.rowBlock00408=true
                    exact block_00408
                  ·
                    have he : b=409 := by omega
                    subst b
                    change blockCheck caseLookup (64*409) Case1789.rowBlock00409=true
                    exact block_00409
                ·
                  by_cases h411 : b<411
                  ·
                    have he : b=410 := by omega
                    subst b
                    change blockCheck caseLookup (64*410) Case1789.rowBlock00410=true
                    exact block_00410
                  ·
                    have he : b=411 := by omega
                    subst b
                    change blockCheck caseLookup (64*411) Case1789.rowBlock00411=true
                    exact block_00411
              ·
                by_cases h414 : b<414
                ·
                  by_cases h413 : b<413
                  ·
                    have he : b=412 := by omega
                    subst b
                    change blockCheck caseLookup (64*412) Case1789.rowBlock00412=true
                    exact block_00412
                  ·
                    have he : b=413 := by omega
                    subst b
                    change blockCheck caseLookup (64*413) Case1789.rowBlock00413=true
                    exact block_00413
                ·
                  by_cases h415 : b<415
                  ·
                    have he : b=414 := by omega
                    subst b
                    change blockCheck caseLookup (64*414) Case1789.rowBlock00414=true
                    exact block_00414
                  ·
                    by_cases h416 : b<416
                    ·
                      have he : b=415 := by omega
                      subst b
                      change blockCheck caseLookup (64*415) Case1789.rowBlock00415=true
                      exact block_00415
                    ·
                      have he : b=416 := by omega
                      subst b
                      change blockCheck caseLookup (64*416) Case1789.rowBlock00416=true
                      exact block_00416
            ·
              by_cases h421 : b<421
              ·
                by_cases h419 : b<419
                ·
                  by_cases h418 : b<418
                  ·
                    have he : b=417 := by omega
                    subst b
                    change blockCheck caseLookup (64*417) Case1789.rowBlock00417=true
                    exact block_00417
                  ·
                    have he : b=418 := by omega
                    subst b
                    change blockCheck caseLookup (64*418) Case1789.rowBlock00418=true
                    exact block_00418
                ·
                  by_cases h420 : b<420
                  ·
                    have he : b=419 := by omega
                    subst b
                    change blockCheck caseLookup (64*419) Case1789.rowBlock00419=true
                    exact block_00419
                  ·
                    have he : b=420 := by omega
                    subst b
                    change blockCheck caseLookup (64*420) Case1789.rowBlock00420=true
                    exact block_00420
              ·
                by_cases h423 : b<423
                ·
                  by_cases h422 : b<422
                  ·
                    have he : b=421 := by omega
                    subst b
                    change blockCheck caseLookup (64*421) Case1789.rowBlock00421=true
                    exact block_00421
                  ·
                    have he : b=422 := by omega
                    subst b
                    change blockCheck caseLookup (64*422) Case1789.rowBlock00422=true
                    exact block_00422
                ·
                  by_cases h424 : b<424
                  ·
                    have he : b=423 := by omega
                    subst b
                    change blockCheck caseLookup (64*423) Case1789.rowBlock00423=true
                    exact block_00423
                  ·
                    by_cases h425 : b<425
                    ·
                      have he : b=424 := by omega
                      subst b
                      change blockCheck caseLookup (64*424) Case1789.rowBlock00424=true
                      exact block_00424
                    ·
                      have he : b=425 := by omega
                      subst b
                      change blockCheck caseLookup (64*425) Case1789.rowBlock00425=true
                      exact block_00425
    ·
      by_cases h497 : b<497
      ·
        by_cases h461 : b<461
        ·
          by_cases h443 : b<443
          ·
            by_cases h434 : b<434
            ·
              by_cases h430 : b<430
              ·
                by_cases h428 : b<428
                ·
                  by_cases h427 : b<427
                  ·
                    have he : b=426 := by omega
                    subst b
                    change blockCheck caseLookup (64*426) Case1789.rowBlock00426=true
                    exact block_00426
                  ·
                    have he : b=427 := by omega
                    subst b
                    change blockCheck caseLookup (64*427) Case1789.rowBlock00427=true
                    exact block_00427
                ·
                  by_cases h429 : b<429
                  ·
                    have he : b=428 := by omega
                    subst b
                    change blockCheck caseLookup (64*428) Case1789.rowBlock00428=true
                    exact block_00428
                  ·
                    have he : b=429 := by omega
                    subst b
                    change blockCheck caseLookup (64*429) Case1789.rowBlock00429=true
                    exact block_00429
              ·
                by_cases h432 : b<432
                ·
                  by_cases h431 : b<431
                  ·
                    have he : b=430 := by omega
                    subst b
                    change blockCheck caseLookup (64*430) Case1789.rowBlock00430=true
                    exact block_00430
                  ·
                    have he : b=431 := by omega
                    subst b
                    change blockCheck caseLookup (64*431) Case1789.rowBlock00431=true
                    exact block_00431
                ·
                  by_cases h433 : b<433
                  ·
                    have he : b=432 := by omega
                    subst b
                    change blockCheck caseLookup (64*432) Case1789.rowBlock00432=true
                    exact block_00432
                  ·
                    have he : b=433 := by omega
                    subst b
                    change blockCheck caseLookup (64*433) Case1789.rowBlock00433=true
                    exact block_00433
            ·
              by_cases h438 : b<438
              ·
                by_cases h436 : b<436
                ·
                  by_cases h435 : b<435
                  ·
                    have he : b=434 := by omega
                    subst b
                    change blockCheck caseLookup (64*434) Case1789.rowBlock00434=true
                    exact block_00434
                  ·
                    have he : b=435 := by omega
                    subst b
                    change blockCheck caseLookup (64*435) Case1789.rowBlock00435=true
                    exact block_00435
                ·
                  by_cases h437 : b<437
                  ·
                    have he : b=436 := by omega
                    subst b
                    change blockCheck caseLookup (64*436) Case1789.rowBlock00436=true
                    exact block_00436
                  ·
                    have he : b=437 := by omega
                    subst b
                    change blockCheck caseLookup (64*437) Case1789.rowBlock00437=true
                    exact block_00437
              ·
                by_cases h440 : b<440
                ·
                  by_cases h439 : b<439
                  ·
                    have he : b=438 := by omega
                    subst b
                    change blockCheck caseLookup (64*438) Case1789.rowBlock00438=true
                    exact block_00438
                  ·
                    have he : b=439 := by omega
                    subst b
                    change blockCheck caseLookup (64*439) Case1789.rowBlock00439=true
                    exact block_00439
                ·
                  by_cases h441 : b<441
                  ·
                    have he : b=440 := by omega
                    subst b
                    change blockCheck caseLookup (64*440) Case1789.rowBlock00440=true
                    exact block_00440
                  ·
                    by_cases h442 : b<442
                    ·
                      have he : b=441 := by omega
                      subst b
                      change blockCheck caseLookup (64*441) Case1789.rowBlock00441=true
                      exact block_00441
                    ·
                      have he : b=442 := by omega
                      subst b
                      change blockCheck caseLookup (64*442) Case1789.rowBlock00442=true
                      exact block_00442
          ·
            by_cases h452 : b<452
            ·
              by_cases h447 : b<447
              ·
                by_cases h445 : b<445
                ·
                  by_cases h444 : b<444
                  ·
                    have he : b=443 := by omega
                    subst b
                    change blockCheck caseLookup (64*443) Case1789.rowBlock00443=true
                    exact block_00443
                  ·
                    have he : b=444 := by omega
                    subst b
                    change blockCheck caseLookup (64*444) Case1789.rowBlock00444=true
                    exact block_00444
                ·
                  by_cases h446 : b<446
                  ·
                    have he : b=445 := by omega
                    subst b
                    change blockCheck caseLookup (64*445) Case1789.rowBlock00445=true
                    exact block_00445
                  ·
                    have he : b=446 := by omega
                    subst b
                    change blockCheck caseLookup (64*446) Case1789.rowBlock00446=true
                    exact block_00446
              ·
                by_cases h449 : b<449
                ·
                  by_cases h448 : b<448
                  ·
                    have he : b=447 := by omega
                    subst b
                    change blockCheck caseLookup (64*447) Case1789.rowBlock00447=true
                    exact block_00447
                  ·
                    have he : b=448 := by omega
                    subst b
                    change blockCheck caseLookup (64*448) Case1789.rowBlock00448=true
                    exact block_00448
                ·
                  by_cases h450 : b<450
                  ·
                    have he : b=449 := by omega
                    subst b
                    change blockCheck caseLookup (64*449) Case1789.rowBlock00449=true
                    exact block_00449
                  ·
                    by_cases h451 : b<451
                    ·
                      have he : b=450 := by omega
                      subst b
                      change blockCheck caseLookup (64*450) Case1789.rowBlock00450=true
                      exact block_00450
                    ·
                      have he : b=451 := by omega
                      subst b
                      change blockCheck caseLookup (64*451) Case1789.rowBlock00451=true
                      exact block_00451
            ·
              by_cases h456 : b<456
              ·
                by_cases h454 : b<454
                ·
                  by_cases h453 : b<453
                  ·
                    have he : b=452 := by omega
                    subst b
                    change blockCheck caseLookup (64*452) Case1789.rowBlock00452=true
                    exact block_00452
                  ·
                    have he : b=453 := by omega
                    subst b
                    change blockCheck caseLookup (64*453) Case1789.rowBlock00453=true
                    exact block_00453
                ·
                  by_cases h455 : b<455
                  ·
                    have he : b=454 := by omega
                    subst b
                    change blockCheck caseLookup (64*454) Case1789.rowBlock00454=true
                    exact block_00454
                  ·
                    have he : b=455 := by omega
                    subst b
                    change blockCheck caseLookup (64*455) Case1789.rowBlock00455=true
                    exact block_00455
              ·
                by_cases h458 : b<458
                ·
                  by_cases h457 : b<457
                  ·
                    have he : b=456 := by omega
                    subst b
                    change blockCheck caseLookup (64*456) Case1789.rowBlock00456=true
                    exact block_00456
                  ·
                    have he : b=457 := by omega
                    subst b
                    change blockCheck caseLookup (64*457) Case1789.rowBlock00457=true
                    exact block_00457
                ·
                  by_cases h459 : b<459
                  ·
                    have he : b=458 := by omega
                    subst b
                    change blockCheck caseLookup (64*458) Case1789.rowBlock00458=true
                    exact block_00458
                  ·
                    by_cases h460 : b<460
                    ·
                      have he : b=459 := by omega
                      subst b
                      change blockCheck caseLookup (64*459) Case1789.rowBlock00459=true
                      exact block_00459
                    ·
                      have he : b=460 := by omega
                      subst b
                      change blockCheck caseLookup (64*460) Case1789.rowBlock00460=true
                      exact block_00460
        ·
          by_cases h479 : b<479
          ·
            by_cases h470 : b<470
            ·
              by_cases h465 : b<465
              ·
                by_cases h463 : b<463
                ·
                  by_cases h462 : b<462
                  ·
                    have he : b=461 := by omega
                    subst b
                    change blockCheck caseLookup (64*461) Case1789.rowBlock00461=true
                    exact block_00461
                  ·
                    have he : b=462 := by omega
                    subst b
                    change blockCheck caseLookup (64*462) Case1789.rowBlock00462=true
                    exact block_00462
                ·
                  by_cases h464 : b<464
                  ·
                    have he : b=463 := by omega
                    subst b
                    change blockCheck caseLookup (64*463) Case1789.rowBlock00463=true
                    exact block_00463
                  ·
                    have he : b=464 := by omega
                    subst b
                    change blockCheck caseLookup (64*464) Case1789.rowBlock00464=true
                    exact block_00464
              ·
                by_cases h467 : b<467
                ·
                  by_cases h466 : b<466
                  ·
                    have he : b=465 := by omega
                    subst b
                    change blockCheck caseLookup (64*465) Case1789.rowBlock00465=true
                    exact block_00465
                  ·
                    have he : b=466 := by omega
                    subst b
                    change blockCheck caseLookup (64*466) Case1789.rowBlock00466=true
                    exact block_00466
                ·
                  by_cases h468 : b<468
                  ·
                    have he : b=467 := by omega
                    subst b
                    change blockCheck caseLookup (64*467) Case1789.rowBlock00467=true
                    exact block_00467
                  ·
                    by_cases h469 : b<469
                    ·
                      have he : b=468 := by omega
                      subst b
                      change blockCheck caseLookup (64*468) Case1789.rowBlock00468=true
                      exact block_00468
                    ·
                      have he : b=469 := by omega
                      subst b
                      change blockCheck caseLookup (64*469) Case1789.rowBlock00469=true
                      exact block_00469
            ·
              by_cases h474 : b<474
              ·
                by_cases h472 : b<472
                ·
                  by_cases h471 : b<471
                  ·
                    have he : b=470 := by omega
                    subst b
                    change blockCheck caseLookup (64*470) Case1789.rowBlock00470=true
                    exact block_00470
                  ·
                    have he : b=471 := by omega
                    subst b
                    change blockCheck caseLookup (64*471) Case1789.rowBlock00471=true
                    exact block_00471
                ·
                  by_cases h473 : b<473
                  ·
                    have he : b=472 := by omega
                    subst b
                    change blockCheck caseLookup (64*472) Case1789.rowBlock00472=true
                    exact block_00472
                  ·
                    have he : b=473 := by omega
                    subst b
                    change blockCheck caseLookup (64*473) Case1789.rowBlock00473=true
                    exact block_00473
              ·
                by_cases h476 : b<476
                ·
                  by_cases h475 : b<475
                  ·
                    have he : b=474 := by omega
                    subst b
                    change blockCheck caseLookup (64*474) Case1789.rowBlock00474=true
                    exact block_00474
                  ·
                    have he : b=475 := by omega
                    subst b
                    change blockCheck caseLookup (64*475) Case1789.rowBlock00475=true
                    exact block_00475
                ·
                  by_cases h477 : b<477
                  ·
                    have he : b=476 := by omega
                    subst b
                    change blockCheck caseLookup (64*476) Case1789.rowBlock00476=true
                    exact block_00476
                  ·
                    by_cases h478 : b<478
                    ·
                      have he : b=477 := by omega
                      subst b
                      change blockCheck caseLookup (64*477) Case1789.rowBlock00477=true
                      exact block_00477
                    ·
                      have he : b=478 := by omega
                      subst b
                      change blockCheck caseLookup (64*478) Case1789.rowBlock00478=true
                      exact block_00478
          ·
            by_cases h488 : b<488
            ·
              by_cases h483 : b<483
              ·
                by_cases h481 : b<481
                ·
                  by_cases h480 : b<480
                  ·
                    have he : b=479 := by omega
                    subst b
                    change blockCheck caseLookup (64*479) Case1789.rowBlock00479=true
                    exact block_00479
                  ·
                    have he : b=480 := by omega
                    subst b
                    change blockCheck caseLookup (64*480) Case1789.rowBlock00480=true
                    exact block_00480
                ·
                  by_cases h482 : b<482
                  ·
                    have he : b=481 := by omega
                    subst b
                    change blockCheck caseLookup (64*481) Case1789.rowBlock00481=true
                    exact block_00481
                  ·
                    have he : b=482 := by omega
                    subst b
                    change blockCheck caseLookup (64*482) Case1789.rowBlock00482=true
                    exact block_00482
              ·
                by_cases h485 : b<485
                ·
                  by_cases h484 : b<484
                  ·
                    have he : b=483 := by omega
                    subst b
                    change blockCheck caseLookup (64*483) Case1789.rowBlock00483=true
                    exact block_00483
                  ·
                    have he : b=484 := by omega
                    subst b
                    change blockCheck caseLookup (64*484) Case1789.rowBlock00484=true
                    exact block_00484
                ·
                  by_cases h486 : b<486
                  ·
                    have he : b=485 := by omega
                    subst b
                    change blockCheck caseLookup (64*485) Case1789.rowBlock00485=true
                    exact block_00485
                  ·
                    by_cases h487 : b<487
                    ·
                      have he : b=486 := by omega
                      subst b
                      change blockCheck caseLookup (64*486) Case1789.rowBlock00486=true
                      exact block_00486
                    ·
                      have he : b=487 := by omega
                      subst b
                      change blockCheck caseLookup (64*487) Case1789.rowBlock00487=true
                      exact block_00487
            ·
              by_cases h492 : b<492
              ·
                by_cases h490 : b<490
                ·
                  by_cases h489 : b<489
                  ·
                    have he : b=488 := by omega
                    subst b
                    change blockCheck caseLookup (64*488) Case1789.rowBlock00488=true
                    exact block_00488
                  ·
                    have he : b=489 := by omega
                    subst b
                    change blockCheck caseLookup (64*489) Case1789.rowBlock00489=true
                    exact block_00489
                ·
                  by_cases h491 : b<491
                  ·
                    have he : b=490 := by omega
                    subst b
                    change blockCheck caseLookup (64*490) Case1789.rowBlock00490=true
                    exact block_00490
                  ·
                    have he : b=491 := by omega
                    subst b
                    change blockCheck caseLookup (64*491) Case1789.rowBlock00491=true
                    exact block_00491
              ·
                by_cases h494 : b<494
                ·
                  by_cases h493 : b<493
                  ·
                    have he : b=492 := by omega
                    subst b
                    change blockCheck caseLookup (64*492) Case1789.rowBlock00492=true
                    exact block_00492
                  ·
                    have he : b=493 := by omega
                    subst b
                    change blockCheck caseLookup (64*493) Case1789.rowBlock00493=true
                    exact block_00493
                ·
                  by_cases h495 : b<495
                  ·
                    have he : b=494 := by omega
                    subst b
                    change blockCheck caseLookup (64*494) Case1789.rowBlock00494=true
                    exact block_00494
                  ·
                    by_cases h496 : b<496
                    ·
                      have he : b=495 := by omega
                      subst b
                      change blockCheck caseLookup (64*495) Case1789.rowBlock00495=true
                      exact block_00495
                    ·
                      have he : b=496 := by omega
                      subst b
                      change blockCheck caseLookup (64*496) Case1789.rowBlock00496=true
                      exact block_00496
      ·
        by_cases h533 : b<533
        ·
          by_cases h515 : b<515
          ·
            by_cases h506 : b<506
            ·
              by_cases h501 : b<501
              ·
                by_cases h499 : b<499
                ·
                  by_cases h498 : b<498
                  ·
                    have he : b=497 := by omega
                    subst b
                    change blockCheck caseLookup (64*497) Case1789.rowBlock00497=true
                    exact block_00497
                  ·
                    have he : b=498 := by omega
                    subst b
                    change blockCheck caseLookup (64*498) Case1789.rowBlock00498=true
                    exact block_00498
                ·
                  by_cases h500 : b<500
                  ·
                    have he : b=499 := by omega
                    subst b
                    change blockCheck caseLookup (64*499) Case1789.rowBlock00499=true
                    exact block_00499
                  ·
                    have he : b=500 := by omega
                    subst b
                    change blockCheck caseLookup (64*500) Case1789.rowBlock00500=true
                    exact block_00500
              ·
                by_cases h503 : b<503
                ·
                  by_cases h502 : b<502
                  ·
                    have he : b=501 := by omega
                    subst b
                    change blockCheck caseLookup (64*501) Case1789.rowBlock00501=true
                    exact block_00501
                  ·
                    have he : b=502 := by omega
                    subst b
                    change blockCheck caseLookup (64*502) Case1789.rowBlock00502=true
                    exact block_00502
                ·
                  by_cases h504 : b<504
                  ·
                    have he : b=503 := by omega
                    subst b
                    change blockCheck caseLookup (64*503) Case1789.rowBlock00503=true
                    exact block_00503
                  ·
                    by_cases h505 : b<505
                    ·
                      have he : b=504 := by omega
                      subst b
                      change blockCheck caseLookup (64*504) Case1789.rowBlock00504=true
                      exact block_00504
                    ·
                      have he : b=505 := by omega
                      subst b
                      change blockCheck caseLookup (64*505) Case1789.rowBlock00505=true
                      exact block_00505
            ·
              by_cases h510 : b<510
              ·
                by_cases h508 : b<508
                ·
                  by_cases h507 : b<507
                  ·
                    have he : b=506 := by omega
                    subst b
                    change blockCheck caseLookup (64*506) Case1789.rowBlock00506=true
                    exact block_00506
                  ·
                    have he : b=507 := by omega
                    subst b
                    change blockCheck caseLookup (64*507) Case1789.rowBlock00507=true
                    exact block_00507
                ·
                  by_cases h509 : b<509
                  ·
                    have he : b=508 := by omega
                    subst b
                    change blockCheck caseLookup (64*508) Case1789.rowBlock00508=true
                    exact block_00508
                  ·
                    have he : b=509 := by omega
                    subst b
                    change blockCheck caseLookup (64*509) Case1789.rowBlock00509=true
                    exact block_00509
              ·
                by_cases h512 : b<512
                ·
                  by_cases h511 : b<511
                  ·
                    have he : b=510 := by omega
                    subst b
                    change blockCheck caseLookup (64*510) Case1789.rowBlock00510=true
                    exact block_00510
                  ·
                    have he : b=511 := by omega
                    subst b
                    change blockCheck caseLookup (64*511) Case1789.rowBlock00511=true
                    exact block_00511
                ·
                  by_cases h513 : b<513
                  ·
                    have he : b=512 := by omega
                    subst b
                    change blockCheck caseLookup (64*512) Case1789.rowBlock00512=true
                    exact block_00512
                  ·
                    by_cases h514 : b<514
                    ·
                      have he : b=513 := by omega
                      subst b
                      change blockCheck caseLookup (64*513) Case1789.rowBlock00513=true
                      exact block_00513
                    ·
                      have he : b=514 := by omega
                      subst b
                      change blockCheck caseLookup (64*514) Case1789.rowBlock00514=true
                      exact block_00514
          ·
            by_cases h524 : b<524
            ·
              by_cases h519 : b<519
              ·
                by_cases h517 : b<517
                ·
                  by_cases h516 : b<516
                  ·
                    have he : b=515 := by omega
                    subst b
                    change blockCheck caseLookup (64*515) Case1789.rowBlock00515=true
                    exact block_00515
                  ·
                    have he : b=516 := by omega
                    subst b
                    change blockCheck caseLookup (64*516) Case1789.rowBlock00516=true
                    exact block_00516
                ·
                  by_cases h518 : b<518
                  ·
                    have he : b=517 := by omega
                    subst b
                    change blockCheck caseLookup (64*517) Case1789.rowBlock00517=true
                    exact block_00517
                  ·
                    have he : b=518 := by omega
                    subst b
                    change blockCheck caseLookup (64*518) Case1789.rowBlock00518=true
                    exact block_00518
              ·
                by_cases h521 : b<521
                ·
                  by_cases h520 : b<520
                  ·
                    have he : b=519 := by omega
                    subst b
                    change blockCheck caseLookup (64*519) Case1789.rowBlock00519=true
                    exact block_00519
                  ·
                    have he : b=520 := by omega
                    subst b
                    change blockCheck caseLookup (64*520) Case1789.rowBlock00520=true
                    exact block_00520
                ·
                  by_cases h522 : b<522
                  ·
                    have he : b=521 := by omega
                    subst b
                    change blockCheck caseLookup (64*521) Case1789.rowBlock00521=true
                    exact block_00521
                  ·
                    by_cases h523 : b<523
                    ·
                      have he : b=522 := by omega
                      subst b
                      change blockCheck caseLookup (64*522) Case1789.rowBlock00522=true
                      exact block_00522
                    ·
                      have he : b=523 := by omega
                      subst b
                      change blockCheck caseLookup (64*523) Case1789.rowBlock00523=true
                      exact block_00523
            ·
              by_cases h528 : b<528
              ·
                by_cases h526 : b<526
                ·
                  by_cases h525 : b<525
                  ·
                    have he : b=524 := by omega
                    subst b
                    change blockCheck caseLookup (64*524) Case1789.rowBlock00524=true
                    exact block_00524
                  ·
                    have he : b=525 := by omega
                    subst b
                    change blockCheck caseLookup (64*525) Case1789.rowBlock00525=true
                    exact block_00525
                ·
                  by_cases h527 : b<527
                  ·
                    have he : b=526 := by omega
                    subst b
                    change blockCheck caseLookup (64*526) Case1789.rowBlock00526=true
                    exact block_00526
                  ·
                    have he : b=527 := by omega
                    subst b
                    change blockCheck caseLookup (64*527) Case1789.rowBlock00527=true
                    exact block_00527
              ·
                by_cases h530 : b<530
                ·
                  by_cases h529 : b<529
                  ·
                    have he : b=528 := by omega
                    subst b
                    change blockCheck caseLookup (64*528) Case1789.rowBlock00528=true
                    exact block_00528
                  ·
                    have he : b=529 := by omega
                    subst b
                    change blockCheck caseLookup (64*529) Case1789.rowBlock00529=true
                    exact block_00529
                ·
                  by_cases h531 : b<531
                  ·
                    have he : b=530 := by omega
                    subst b
                    change blockCheck caseLookup (64*530) Case1789.rowBlock00530=true
                    exact block_00530
                  ·
                    by_cases h532 : b<532
                    ·
                      have he : b=531 := by omega
                      subst b
                      change blockCheck caseLookup (64*531) Case1789.rowBlock00531=true
                      exact block_00531
                    ·
                      have he : b=532 := by omega
                      subst b
                      change blockCheck caseLookup (64*532) Case1789.rowBlock00532=true
                      exact block_00532
        ·
          by_cases h551 : b<551
          ·
            by_cases h542 : b<542
            ·
              by_cases h537 : b<537
              ·
                by_cases h535 : b<535
                ·
                  by_cases h534 : b<534
                  ·
                    have he : b=533 := by omega
                    subst b
                    change blockCheck caseLookup (64*533) Case1789.rowBlock00533=true
                    exact block_00533
                  ·
                    have he : b=534 := by omega
                    subst b
                    change blockCheck caseLookup (64*534) Case1789.rowBlock00534=true
                    exact block_00534
                ·
                  by_cases h536 : b<536
                  ·
                    have he : b=535 := by omega
                    subst b
                    change blockCheck caseLookup (64*535) Case1789.rowBlock00535=true
                    exact block_00535
                  ·
                    have he : b=536 := by omega
                    subst b
                    change blockCheck caseLookup (64*536) Case1789.rowBlock00536=true
                    exact block_00536
              ·
                by_cases h539 : b<539
                ·
                  by_cases h538 : b<538
                  ·
                    have he : b=537 := by omega
                    subst b
                    change blockCheck caseLookup (64*537) Case1789.rowBlock00537=true
                    exact block_00537
                  ·
                    have he : b=538 := by omega
                    subst b
                    change blockCheck caseLookup (64*538) Case1789.rowBlock00538=true
                    exact block_00538
                ·
                  by_cases h540 : b<540
                  ·
                    have he : b=539 := by omega
                    subst b
                    change blockCheck caseLookup (64*539) Case1789.rowBlock00539=true
                    exact block_00539
                  ·
                    by_cases h541 : b<541
                    ·
                      have he : b=540 := by omega
                      subst b
                      change blockCheck caseLookup (64*540) Case1789.rowBlock00540=true
                      exact block_00540
                    ·
                      have he : b=541 := by omega
                      subst b
                      change blockCheck caseLookup (64*541) Case1789.rowBlock00541=true
                      exact block_00541
            ·
              by_cases h546 : b<546
              ·
                by_cases h544 : b<544
                ·
                  by_cases h543 : b<543
                  ·
                    have he : b=542 := by omega
                    subst b
                    change blockCheck caseLookup (64*542) Case1789.rowBlock00542=true
                    exact block_00542
                  ·
                    have he : b=543 := by omega
                    subst b
                    change blockCheck caseLookup (64*543) Case1789.rowBlock00543=true
                    exact block_00543
                ·
                  by_cases h545 : b<545
                  ·
                    have he : b=544 := by omega
                    subst b
                    change blockCheck caseLookup (64*544) Case1789.rowBlock00544=true
                    exact block_00544
                  ·
                    have he : b=545 := by omega
                    subst b
                    change blockCheck caseLookup (64*545) Case1789.rowBlock00545=true
                    exact block_00545
              ·
                by_cases h548 : b<548
                ·
                  by_cases h547 : b<547
                  ·
                    have he : b=546 := by omega
                    subst b
                    change blockCheck caseLookup (64*546) Case1789.rowBlock00546=true
                    exact block_00546
                  ·
                    have he : b=547 := by omega
                    subst b
                    change blockCheck caseLookup (64*547) Case1789.rowBlock00547=true
                    exact block_00547
                ·
                  by_cases h549 : b<549
                  ·
                    have he : b=548 := by omega
                    subst b
                    change blockCheck caseLookup (64*548) Case1789.rowBlock00548=true
                    exact block_00548
                  ·
                    by_cases h550 : b<550
                    ·
                      have he : b=549 := by omega
                      subst b
                      change blockCheck caseLookup (64*549) Case1789.rowBlock00549=true
                      exact block_00549
                    ·
                      have he : b=550 := by omega
                      subst b
                      change blockCheck caseLookup (64*550) Case1789.rowBlock00550=true
                      exact block_00550
          ·
            by_cases h560 : b<560
            ·
              by_cases h555 : b<555
              ·
                by_cases h553 : b<553
                ·
                  by_cases h552 : b<552
                  ·
                    have he : b=551 := by omega
                    subst b
                    change blockCheck caseLookup (64*551) Case1789.rowBlock00551=true
                    exact block_00551
                  ·
                    have he : b=552 := by omega
                    subst b
                    change blockCheck caseLookup (64*552) Case1789.rowBlock00552=true
                    exact block_00552
                ·
                  by_cases h554 : b<554
                  ·
                    have he : b=553 := by omega
                    subst b
                    change blockCheck caseLookup (64*553) Case1789.rowBlock00553=true
                    exact block_00553
                  ·
                    have he : b=554 := by omega
                    subst b
                    change blockCheck caseLookup (64*554) Case1789.rowBlock00554=true
                    exact block_00554
              ·
                by_cases h557 : b<557
                ·
                  by_cases h556 : b<556
                  ·
                    have he : b=555 := by omega
                    subst b
                    change blockCheck caseLookup (64*555) Case1789.rowBlock00555=true
                    exact block_00555
                  ·
                    have he : b=556 := by omega
                    subst b
                    change blockCheck caseLookup (64*556) Case1789.rowBlock00556=true
                    exact block_00556
                ·
                  by_cases h558 : b<558
                  ·
                    have he : b=557 := by omega
                    subst b
                    change blockCheck caseLookup (64*557) Case1789.rowBlock00557=true
                    exact block_00557
                  ·
                    by_cases h559 : b<559
                    ·
                      have he : b=558 := by omega
                      subst b
                      change blockCheck caseLookup (64*558) Case1789.rowBlock00558=true
                      exact block_00558
                    ·
                      have he : b=559 := by omega
                      subst b
                      change blockCheck caseLookup (64*559) Case1789.rowBlock00559=true
                      exact block_00559
            ·
              by_cases h564 : b<564
              ·
                by_cases h562 : b<562
                ·
                  by_cases h561 : b<561
                  ·
                    have he : b=560 := by omega
                    subst b
                    change blockCheck caseLookup (64*560) Case1789.rowBlock00560=true
                    exact block_00560
                  ·
                    have he : b=561 := by omega
                    subst b
                    change blockCheck caseLookup (64*561) Case1789.rowBlock00561=true
                    exact block_00561
                ·
                  by_cases h563 : b<563
                  ·
                    have he : b=562 := by omega
                    subst b
                    change blockCheck caseLookup (64*562) Case1789.rowBlock00562=true
                    exact block_00562
                  ·
                    have he : b=563 := by omega
                    subst b
                    change blockCheck caseLookup (64*563) Case1789.rowBlock00563=true
                    exact block_00563
              ·
                by_cases h566 : b<566
                ·
                  by_cases h565 : b<565
                  ·
                    have he : b=564 := by omega
                    subst b
                    change blockCheck caseLookup (64*564) Case1789.rowBlock00564=true
                    exact block_00564
                  ·
                    have he : b=565 := by omega
                    subst b
                    change blockCheck caseLookup (64*565) Case1789.rowBlock00565=true
                    exact block_00565
                ·
                  by_cases h567 : b<567
                  ·
                    have he : b=566 := by omega
                    subst b
                    change blockCheck caseLookup (64*566) Case1789.rowBlock00566=true
                    exact block_00566
                  ·
                    by_cases h568 : b<568
                    ·
                      have he : b=567 := by omega
                      subst b
                      change blockCheck caseLookup (64*567) Case1789.rowBlock00567=true
                      exact block_00567
                    ·
                      have he : b=568 := by omega
                      subst b
                      change blockCheck caseLookup (64*568) Case1789.rowBlock00568=true
                      exact block_00568
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1789.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1789.nodeCount Case1789.getRow Case1789.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1789.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1789.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1789.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1789
namespace TanukiP62.OutputGraphBranchCover.SplitCase1790
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1790.nodeCount Case1790.getRow Case1790.getWeight
theorem root_bound : Case1790.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1790.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1790.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1790.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1790.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1790.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1790.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1790.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1790.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1790.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1790.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1790.rowBlock b)=true := by
  change b<5 at hb
  by_cases h2 : b<2
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case1790.rowBlock00000=true
      exact block_00000
    ·
      have he : b=1 := by omega
      subst b
      change blockCheck caseLookup (64*1) Case1790.rowBlock00001=true
      exact block_00001
  ·
    by_cases h3 : b<3
    ·
      have he : b=2 := by omega
      subst b
      change blockCheck caseLookup (64*2) Case1790.rowBlock00002=true
      exact block_00002
    ·
      by_cases h4 : b<4
      ·
        have he : b=3 := by omega
        subst b
        change blockCheck caseLookup (64*3) Case1790.rowBlock00003=true
        exact block_00003
      ·
        have he : b=4 := by omega
        subst b
        change blockCheck caseLookup (64*4) Case1790.rowBlock00004=true
        exact block_00004
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1790.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1790.nodeCount Case1790.getRow Case1790.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1790.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1790.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1790.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1790
namespace TanukiP62.OutputGraphBranchCover.SplitCase1791
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1791.nodeCount Case1791.getRow Case1791.getWeight
theorem root_bound : Case1791.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1791.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1791.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1791.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1791.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1791.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1791.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1791.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1791.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1791.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1791.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1791.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case1791.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case1791.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case1791.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case1791.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case1791.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case1791.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case1791.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case1791.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case1791.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case1791.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case1791.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case1791.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case1791.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case1791.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case1791.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case1791.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case1791.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case1791.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case1791.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case1791.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case1791.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case1791.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case1791.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case1791.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case1791.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem block_00031 : blockCheck caseLookup 1984 Case1791.rowBlock00031=true := by decide +kernel
#print axioms block_00031
theorem block_00032 : blockCheck caseLookup 2048 Case1791.rowBlock00032=true := by decide +kernel
#print axioms block_00032
theorem block_00033 : blockCheck caseLookup 2112 Case1791.rowBlock00033=true := by decide +kernel
#print axioms block_00033
theorem block_00034 : blockCheck caseLookup 2176 Case1791.rowBlock00034=true := by decide +kernel
#print axioms block_00034
theorem block_00035 : blockCheck caseLookup 2240 Case1791.rowBlock00035=true := by decide +kernel
#print axioms block_00035
theorem block_00036 : blockCheck caseLookup 2304 Case1791.rowBlock00036=true := by decide +kernel
#print axioms block_00036
theorem block_00037 : blockCheck caseLookup 2368 Case1791.rowBlock00037=true := by decide +kernel
#print axioms block_00037
theorem block_00038 : blockCheck caseLookup 2432 Case1791.rowBlock00038=true := by decide +kernel
#print axioms block_00038
theorem block_00039 : blockCheck caseLookup 2496 Case1791.rowBlock00039=true := by decide +kernel
#print axioms block_00039
theorem block_00040 : blockCheck caseLookup 2560 Case1791.rowBlock00040=true := by decide +kernel
#print axioms block_00040
theorem block_00041 : blockCheck caseLookup 2624 Case1791.rowBlock00041=true := by decide +kernel
#print axioms block_00041
theorem block_00042 : blockCheck caseLookup 2688 Case1791.rowBlock00042=true := by decide +kernel
#print axioms block_00042
theorem block_00043 : blockCheck caseLookup 2752 Case1791.rowBlock00043=true := by decide +kernel
#print axioms block_00043
theorem block_00044 : blockCheck caseLookup 2816 Case1791.rowBlock00044=true := by decide +kernel
#print axioms block_00044
theorem block_00045 : blockCheck caseLookup 2880 Case1791.rowBlock00045=true := by decide +kernel
#print axioms block_00045
theorem block_00046 : blockCheck caseLookup 2944 Case1791.rowBlock00046=true := by decide +kernel
#print axioms block_00046
theorem block_00047 : blockCheck caseLookup 3008 Case1791.rowBlock00047=true := by decide +kernel
#print axioms block_00047
theorem block_00048 : blockCheck caseLookup 3072 Case1791.rowBlock00048=true := by decide +kernel
#print axioms block_00048
theorem block_00049 : blockCheck caseLookup 3136 Case1791.rowBlock00049=true := by decide +kernel
#print axioms block_00049
theorem block_00050 : blockCheck caseLookup 3200 Case1791.rowBlock00050=true := by decide +kernel
#print axioms block_00050
theorem block_00051 : blockCheck caseLookup 3264 Case1791.rowBlock00051=true := by decide +kernel
#print axioms block_00051
theorem block_00052 : blockCheck caseLookup 3328 Case1791.rowBlock00052=true := by decide +kernel
#print axioms block_00052
theorem block_00053 : blockCheck caseLookup 3392 Case1791.rowBlock00053=true := by decide +kernel
#print axioms block_00053
theorem block_00054 : blockCheck caseLookup 3456 Case1791.rowBlock00054=true := by decide +kernel
#print axioms block_00054
theorem block_00055 : blockCheck caseLookup 3520 Case1791.rowBlock00055=true := by decide +kernel
#print axioms block_00055
theorem block_00056 : blockCheck caseLookup 3584 Case1791.rowBlock00056=true := by decide +kernel
#print axioms block_00056
theorem block_00057 : blockCheck caseLookup 3648 Case1791.rowBlock00057=true := by decide +kernel
#print axioms block_00057
theorem block_00058 : blockCheck caseLookup 3712 Case1791.rowBlock00058=true := by decide +kernel
#print axioms block_00058
theorem block_00059 : blockCheck caseLookup 3776 Case1791.rowBlock00059=true := by decide +kernel
#print axioms block_00059
theorem block_00060 : blockCheck caseLookup 3840 Case1791.rowBlock00060=true := by decide +kernel
#print axioms block_00060
theorem block_00061 : blockCheck caseLookup 3904 Case1791.rowBlock00061=true := by decide +kernel
#print axioms block_00061
theorem block_00062 : blockCheck caseLookup 3968 Case1791.rowBlock00062=true := by decide +kernel
#print axioms block_00062
theorem block_00063 : blockCheck caseLookup 4032 Case1791.rowBlock00063=true := by decide +kernel
#print axioms block_00063
theorem block_00064 : blockCheck caseLookup 4096 Case1791.rowBlock00064=true := by decide +kernel
#print axioms block_00064
theorem block_00065 : blockCheck caseLookup 4160 Case1791.rowBlock00065=true := by decide +kernel
#print axioms block_00065
theorem block_00066 : blockCheck caseLookup 4224 Case1791.rowBlock00066=true := by decide +kernel
#print axioms block_00066
theorem block_00067 : blockCheck caseLookup 4288 Case1791.rowBlock00067=true := by decide +kernel
#print axioms block_00067
theorem block_00068 : blockCheck caseLookup 4352 Case1791.rowBlock00068=true := by decide +kernel
#print axioms block_00068
theorem block_00069 : blockCheck caseLookup 4416 Case1791.rowBlock00069=true := by decide +kernel
#print axioms block_00069
theorem block_00070 : blockCheck caseLookup 4480 Case1791.rowBlock00070=true := by decide +kernel
#print axioms block_00070
theorem block_00071 : blockCheck caseLookup 4544 Case1791.rowBlock00071=true := by decide +kernel
#print axioms block_00071
theorem block_00072 : blockCheck caseLookup 4608 Case1791.rowBlock00072=true := by decide +kernel
#print axioms block_00072
theorem block_00073 : blockCheck caseLookup 4672 Case1791.rowBlock00073=true := by decide +kernel
#print axioms block_00073
theorem block_00074 : blockCheck caseLookup 4736 Case1791.rowBlock00074=true := by decide +kernel
#print axioms block_00074
theorem block_00075 : blockCheck caseLookup 4800 Case1791.rowBlock00075=true := by decide +kernel
#print axioms block_00075
theorem block_00076 : blockCheck caseLookup 4864 Case1791.rowBlock00076=true := by decide +kernel
#print axioms block_00076
theorem block_00077 : blockCheck caseLookup 4928 Case1791.rowBlock00077=true := by decide +kernel
#print axioms block_00077
theorem block_00078 : blockCheck caseLookup 4992 Case1791.rowBlock00078=true := by decide +kernel
#print axioms block_00078
theorem block_00079 : blockCheck caseLookup 5056 Case1791.rowBlock00079=true := by decide +kernel
#print axioms block_00079
theorem block_00080 : blockCheck caseLookup 5120 Case1791.rowBlock00080=true := by decide +kernel
#print axioms block_00080
theorem block_00081 : blockCheck caseLookup 5184 Case1791.rowBlock00081=true := by decide +kernel
#print axioms block_00081
theorem block_00082 : blockCheck caseLookup 5248 Case1791.rowBlock00082=true := by decide +kernel
#print axioms block_00082
theorem block_00083 : blockCheck caseLookup 5312 Case1791.rowBlock00083=true := by decide +kernel
#print axioms block_00083
theorem block_00084 : blockCheck caseLookup 5376 Case1791.rowBlock00084=true := by decide +kernel
#print axioms block_00084
theorem block_00085 : blockCheck caseLookup 5440 Case1791.rowBlock00085=true := by decide +kernel
#print axioms block_00085
theorem block_00086 : blockCheck caseLookup 5504 Case1791.rowBlock00086=true := by decide +kernel
#print axioms block_00086
theorem block_00087 : blockCheck caseLookup 5568 Case1791.rowBlock00087=true := by decide +kernel
#print axioms block_00087
theorem block_00088 : blockCheck caseLookup 5632 Case1791.rowBlock00088=true := by decide +kernel
#print axioms block_00088
theorem block_00089 : blockCheck caseLookup 5696 Case1791.rowBlock00089=true := by decide +kernel
#print axioms block_00089
theorem block_00090 : blockCheck caseLookup 5760 Case1791.rowBlock00090=true := by decide +kernel
#print axioms block_00090
theorem block_00091 : blockCheck caseLookup 5824 Case1791.rowBlock00091=true := by decide +kernel
#print axioms block_00091
theorem block_00092 : blockCheck caseLookup 5888 Case1791.rowBlock00092=true := by decide +kernel
#print axioms block_00092
theorem block_00093 : blockCheck caseLookup 5952 Case1791.rowBlock00093=true := by decide +kernel
#print axioms block_00093
theorem block_00094 : blockCheck caseLookup 6016 Case1791.rowBlock00094=true := by decide +kernel
#print axioms block_00094
theorem block_00095 : blockCheck caseLookup 6080 Case1791.rowBlock00095=true := by decide +kernel
#print axioms block_00095
theorem block_00096 : blockCheck caseLookup 6144 Case1791.rowBlock00096=true := by decide +kernel
#print axioms block_00096
theorem block_00097 : blockCheck caseLookup 6208 Case1791.rowBlock00097=true := by decide +kernel
#print axioms block_00097
theorem block_00098 : blockCheck caseLookup 6272 Case1791.rowBlock00098=true := by decide +kernel
#print axioms block_00098
theorem block_00099 : blockCheck caseLookup 6336 Case1791.rowBlock00099=true := by decide +kernel
#print axioms block_00099
theorem block_00100 : blockCheck caseLookup 6400 Case1791.rowBlock00100=true := by decide +kernel
#print axioms block_00100
theorem block_00101 : blockCheck caseLookup 6464 Case1791.rowBlock00101=true := by decide +kernel
#print axioms block_00101
theorem block_00102 : blockCheck caseLookup 6528 Case1791.rowBlock00102=true := by decide +kernel
#print axioms block_00102
theorem block_00103 : blockCheck caseLookup 6592 Case1791.rowBlock00103=true := by decide +kernel
#print axioms block_00103
theorem block_00104 : blockCheck caseLookup 6656 Case1791.rowBlock00104=true := by decide +kernel
#print axioms block_00104
theorem block_00105 : blockCheck caseLookup 6720 Case1791.rowBlock00105=true := by decide +kernel
#print axioms block_00105
theorem block_00106 : blockCheck caseLookup 6784 Case1791.rowBlock00106=true := by decide +kernel
#print axioms block_00106
theorem block_00107 : blockCheck caseLookup 6848 Case1791.rowBlock00107=true := by decide +kernel
#print axioms block_00107
theorem block_00108 : blockCheck caseLookup 6912 Case1791.rowBlock00108=true := by decide +kernel
#print axioms block_00108
theorem block_00109 : blockCheck caseLookup 6976 Case1791.rowBlock00109=true := by decide +kernel
#print axioms block_00109
theorem block_00110 : blockCheck caseLookup 7040 Case1791.rowBlock00110=true := by decide +kernel
#print axioms block_00110
theorem block_00111 : blockCheck caseLookup 7104 Case1791.rowBlock00111=true := by decide +kernel
#print axioms block_00111
theorem block_00112 : blockCheck caseLookup 7168 Case1791.rowBlock00112=true := by decide +kernel
#print axioms block_00112
theorem block_00113 : blockCheck caseLookup 7232 Case1791.rowBlock00113=true := by decide +kernel
#print axioms block_00113
theorem block_00114 : blockCheck caseLookup 7296 Case1791.rowBlock00114=true := by decide +kernel
#print axioms block_00114
theorem block_00115 : blockCheck caseLookup 7360 Case1791.rowBlock00115=true := by decide +kernel
#print axioms block_00115
theorem block_00116 : blockCheck caseLookup 7424 Case1791.rowBlock00116=true := by decide +kernel
#print axioms block_00116
theorem block_00117 : blockCheck caseLookup 7488 Case1791.rowBlock00117=true := by decide +kernel
#print axioms block_00117
theorem block_00118 : blockCheck caseLookup 7552 Case1791.rowBlock00118=true := by decide +kernel
#print axioms block_00118
theorem block_00119 : blockCheck caseLookup 7616 Case1791.rowBlock00119=true := by decide +kernel
#print axioms block_00119
theorem block_00120 : blockCheck caseLookup 7680 Case1791.rowBlock00120=true := by decide +kernel
#print axioms block_00120
theorem block_00121 : blockCheck caseLookup 7744 Case1791.rowBlock00121=true := by decide +kernel
#print axioms block_00121
theorem block_00122 : blockCheck caseLookup 7808 Case1791.rowBlock00122=true := by decide +kernel
#print axioms block_00122
theorem block_00123 : blockCheck caseLookup 7872 Case1791.rowBlock00123=true := by decide +kernel
#print axioms block_00123
theorem block_00124 : blockCheck caseLookup 7936 Case1791.rowBlock00124=true := by decide +kernel
#print axioms block_00124
theorem block_00125 : blockCheck caseLookup 8000 Case1791.rowBlock00125=true := by decide +kernel
#print axioms block_00125
theorem block_00126 : blockCheck caseLookup 8064 Case1791.rowBlock00126=true := by decide +kernel
#print axioms block_00126
theorem block_00127 : blockCheck caseLookup 8128 Case1791.rowBlock00127=true := by decide +kernel
#print axioms block_00127
theorem block_00128 : blockCheck caseLookup 8192 Case1791.rowBlock00128=true := by decide +kernel
#print axioms block_00128
theorem block_00129 : blockCheck caseLookup 8256 Case1791.rowBlock00129=true := by decide +kernel
#print axioms block_00129
theorem block_00130 : blockCheck caseLookup 8320 Case1791.rowBlock00130=true := by decide +kernel
#print axioms block_00130
theorem block_00131 : blockCheck caseLookup 8384 Case1791.rowBlock00131=true := by decide +kernel
#print axioms block_00131
theorem block_00132 : blockCheck caseLookup 8448 Case1791.rowBlock00132=true := by decide +kernel
#print axioms block_00132
theorem block_00133 : blockCheck caseLookup 8512 Case1791.rowBlock00133=true := by decide +kernel
#print axioms block_00133
theorem block_00134 : blockCheck caseLookup 8576 Case1791.rowBlock00134=true := by decide +kernel
#print axioms block_00134
theorem block_00135 : blockCheck caseLookup 8640 Case1791.rowBlock00135=true := by decide +kernel
#print axioms block_00135
theorem block_00136 : blockCheck caseLookup 8704 Case1791.rowBlock00136=true := by decide +kernel
#print axioms block_00136
theorem block_00137 : blockCheck caseLookup 8768 Case1791.rowBlock00137=true := by decide +kernel
#print axioms block_00137
theorem block_00138 : blockCheck caseLookup 8832 Case1791.rowBlock00138=true := by decide +kernel
#print axioms block_00138
theorem block_00139 : blockCheck caseLookup 8896 Case1791.rowBlock00139=true := by decide +kernel
#print axioms block_00139
theorem block_00140 : blockCheck caseLookup 8960 Case1791.rowBlock00140=true := by decide +kernel
#print axioms block_00140
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1791.rowBlock b)=true := by
  change b<141 at hb
  by_cases h70 : b<70
  ·
    by_cases h35 : b<35
    ·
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
                change blockCheck caseLookup (64*0) Case1791.rowBlock00000=true
                exact block_00000
              ·
                have he : b=1 := by omega
                subst b
                change blockCheck caseLookup (64*1) Case1791.rowBlock00001=true
                exact block_00001
            ·
              by_cases h3 : b<3
              ·
                have he : b=2 := by omega
                subst b
                change blockCheck caseLookup (64*2) Case1791.rowBlock00002=true
                exact block_00002
              ·
                have he : b=3 := by omega
                subst b
                change blockCheck caseLookup (64*3) Case1791.rowBlock00003=true
                exact block_00003
          ·
            by_cases h6 : b<6
            ·
              by_cases h5 : b<5
              ·
                have he : b=4 := by omega
                subst b
                change blockCheck caseLookup (64*4) Case1791.rowBlock00004=true
                exact block_00004
              ·
                have he : b=5 := by omega
                subst b
                change blockCheck caseLookup (64*5) Case1791.rowBlock00005=true
                exact block_00005
            ·
              by_cases h7 : b<7
              ·
                have he : b=6 := by omega
                subst b
                change blockCheck caseLookup (64*6) Case1791.rowBlock00006=true
                exact block_00006
              ·
                have he : b=7 := by omega
                subst b
                change blockCheck caseLookup (64*7) Case1791.rowBlock00007=true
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
                change blockCheck caseLookup (64*8) Case1791.rowBlock00008=true
                exact block_00008
              ·
                have he : b=9 := by omega
                subst b
                change blockCheck caseLookup (64*9) Case1791.rowBlock00009=true
                exact block_00009
            ·
              by_cases h11 : b<11
              ·
                have he : b=10 := by omega
                subst b
                change blockCheck caseLookup (64*10) Case1791.rowBlock00010=true
                exact block_00010
              ·
                have he : b=11 := by omega
                subst b
                change blockCheck caseLookup (64*11) Case1791.rowBlock00011=true
                exact block_00011
          ·
            by_cases h14 : b<14
            ·
              by_cases h13 : b<13
              ·
                have he : b=12 := by omega
                subst b
                change blockCheck caseLookup (64*12) Case1791.rowBlock00012=true
                exact block_00012
              ·
                have he : b=13 := by omega
                subst b
                change blockCheck caseLookup (64*13) Case1791.rowBlock00013=true
                exact block_00013
            ·
              by_cases h15 : b<15
              ·
                have he : b=14 := by omega
                subst b
                change blockCheck caseLookup (64*14) Case1791.rowBlock00014=true
                exact block_00014
              ·
                by_cases h16 : b<16
                ·
                  have he : b=15 := by omega
                  subst b
                  change blockCheck caseLookup (64*15) Case1791.rowBlock00015=true
                  exact block_00015
                ·
                  have he : b=16 := by omega
                  subst b
                  change blockCheck caseLookup (64*16) Case1791.rowBlock00016=true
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
                change blockCheck caseLookup (64*17) Case1791.rowBlock00017=true
                exact block_00017
              ·
                have he : b=18 := by omega
                subst b
                change blockCheck caseLookup (64*18) Case1791.rowBlock00018=true
                exact block_00018
            ·
              by_cases h20 : b<20
              ·
                have he : b=19 := by omega
                subst b
                change blockCheck caseLookup (64*19) Case1791.rowBlock00019=true
                exact block_00019
              ·
                have he : b=20 := by omega
                subst b
                change blockCheck caseLookup (64*20) Case1791.rowBlock00020=true
                exact block_00020
          ·
            by_cases h23 : b<23
            ·
              by_cases h22 : b<22
              ·
                have he : b=21 := by omega
                subst b
                change blockCheck caseLookup (64*21) Case1791.rowBlock00021=true
                exact block_00021
              ·
                have he : b=22 := by omega
                subst b
                change blockCheck caseLookup (64*22) Case1791.rowBlock00022=true
                exact block_00022
            ·
              by_cases h24 : b<24
              ·
                have he : b=23 := by omega
                subst b
                change blockCheck caseLookup (64*23) Case1791.rowBlock00023=true
                exact block_00023
              ·
                by_cases h25 : b<25
                ·
                  have he : b=24 := by omega
                  subst b
                  change blockCheck caseLookup (64*24) Case1791.rowBlock00024=true
                  exact block_00024
                ·
                  have he : b=25 := by omega
                  subst b
                  change blockCheck caseLookup (64*25) Case1791.rowBlock00025=true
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
                change blockCheck caseLookup (64*26) Case1791.rowBlock00026=true
                exact block_00026
              ·
                have he : b=27 := by omega
                subst b
                change blockCheck caseLookup (64*27) Case1791.rowBlock00027=true
                exact block_00027
            ·
              by_cases h29 : b<29
              ·
                have he : b=28 := by omega
                subst b
                change blockCheck caseLookup (64*28) Case1791.rowBlock00028=true
                exact block_00028
              ·
                have he : b=29 := by omega
                subst b
                change blockCheck caseLookup (64*29) Case1791.rowBlock00029=true
                exact block_00029
          ·
            by_cases h32 : b<32
            ·
              by_cases h31 : b<31
              ·
                have he : b=30 := by omega
                subst b
                change blockCheck caseLookup (64*30) Case1791.rowBlock00030=true
                exact block_00030
              ·
                have he : b=31 := by omega
                subst b
                change blockCheck caseLookup (64*31) Case1791.rowBlock00031=true
                exact block_00031
            ·
              by_cases h33 : b<33
              ·
                have he : b=32 := by omega
                subst b
                change blockCheck caseLookup (64*32) Case1791.rowBlock00032=true
                exact block_00032
              ·
                by_cases h34 : b<34
                ·
                  have he : b=33 := by omega
                  subst b
                  change blockCheck caseLookup (64*33) Case1791.rowBlock00033=true
                  exact block_00033
                ·
                  have he : b=34 := by omega
                  subst b
                  change blockCheck caseLookup (64*34) Case1791.rowBlock00034=true
                  exact block_00034
    ·
      by_cases h52 : b<52
      ·
        by_cases h43 : b<43
        ·
          by_cases h39 : b<39
          ·
            by_cases h37 : b<37
            ·
              by_cases h36 : b<36
              ·
                have he : b=35 := by omega
                subst b
                change blockCheck caseLookup (64*35) Case1791.rowBlock00035=true
                exact block_00035
              ·
                have he : b=36 := by omega
                subst b
                change blockCheck caseLookup (64*36) Case1791.rowBlock00036=true
                exact block_00036
            ·
              by_cases h38 : b<38
              ·
                have he : b=37 := by omega
                subst b
                change blockCheck caseLookup (64*37) Case1791.rowBlock00037=true
                exact block_00037
              ·
                have he : b=38 := by omega
                subst b
                change blockCheck caseLookup (64*38) Case1791.rowBlock00038=true
                exact block_00038
          ·
            by_cases h41 : b<41
            ·
              by_cases h40 : b<40
              ·
                have he : b=39 := by omega
                subst b
                change blockCheck caseLookup (64*39) Case1791.rowBlock00039=true
                exact block_00039
              ·
                have he : b=40 := by omega
                subst b
                change blockCheck caseLookup (64*40) Case1791.rowBlock00040=true
                exact block_00040
            ·
              by_cases h42 : b<42
              ·
                have he : b=41 := by omega
                subst b
                change blockCheck caseLookup (64*41) Case1791.rowBlock00041=true
                exact block_00041
              ·
                have he : b=42 := by omega
                subst b
                change blockCheck caseLookup (64*42) Case1791.rowBlock00042=true
                exact block_00042
        ·
          by_cases h47 : b<47
          ·
            by_cases h45 : b<45
            ·
              by_cases h44 : b<44
              ·
                have he : b=43 := by omega
                subst b
                change blockCheck caseLookup (64*43) Case1791.rowBlock00043=true
                exact block_00043
              ·
                have he : b=44 := by omega
                subst b
                change blockCheck caseLookup (64*44) Case1791.rowBlock00044=true
                exact block_00044
            ·
              by_cases h46 : b<46
              ·
                have he : b=45 := by omega
                subst b
                change blockCheck caseLookup (64*45) Case1791.rowBlock00045=true
                exact block_00045
              ·
                have he : b=46 := by omega
                subst b
                change blockCheck caseLookup (64*46) Case1791.rowBlock00046=true
                exact block_00046
          ·
            by_cases h49 : b<49
            ·
              by_cases h48 : b<48
              ·
                have he : b=47 := by omega
                subst b
                change blockCheck caseLookup (64*47) Case1791.rowBlock00047=true
                exact block_00047
              ·
                have he : b=48 := by omega
                subst b
                change blockCheck caseLookup (64*48) Case1791.rowBlock00048=true
                exact block_00048
            ·
              by_cases h50 : b<50
              ·
                have he : b=49 := by omega
                subst b
                change blockCheck caseLookup (64*49) Case1791.rowBlock00049=true
                exact block_00049
              ·
                by_cases h51 : b<51
                ·
                  have he : b=50 := by omega
                  subst b
                  change blockCheck caseLookup (64*50) Case1791.rowBlock00050=true
                  exact block_00050
                ·
                  have he : b=51 := by omega
                  subst b
                  change blockCheck caseLookup (64*51) Case1791.rowBlock00051=true
                  exact block_00051
      ·
        by_cases h61 : b<61
        ·
          by_cases h56 : b<56
          ·
            by_cases h54 : b<54
            ·
              by_cases h53 : b<53
              ·
                have he : b=52 := by omega
                subst b
                change blockCheck caseLookup (64*52) Case1791.rowBlock00052=true
                exact block_00052
              ·
                have he : b=53 := by omega
                subst b
                change blockCheck caseLookup (64*53) Case1791.rowBlock00053=true
                exact block_00053
            ·
              by_cases h55 : b<55
              ·
                have he : b=54 := by omega
                subst b
                change blockCheck caseLookup (64*54) Case1791.rowBlock00054=true
                exact block_00054
              ·
                have he : b=55 := by omega
                subst b
                change blockCheck caseLookup (64*55) Case1791.rowBlock00055=true
                exact block_00055
          ·
            by_cases h58 : b<58
            ·
              by_cases h57 : b<57
              ·
                have he : b=56 := by omega
                subst b
                change blockCheck caseLookup (64*56) Case1791.rowBlock00056=true
                exact block_00056
              ·
                have he : b=57 := by omega
                subst b
                change blockCheck caseLookup (64*57) Case1791.rowBlock00057=true
                exact block_00057
            ·
              by_cases h59 : b<59
              ·
                have he : b=58 := by omega
                subst b
                change blockCheck caseLookup (64*58) Case1791.rowBlock00058=true
                exact block_00058
              ·
                by_cases h60 : b<60
                ·
                  have he : b=59 := by omega
                  subst b
                  change blockCheck caseLookup (64*59) Case1791.rowBlock00059=true
                  exact block_00059
                ·
                  have he : b=60 := by omega
                  subst b
                  change blockCheck caseLookup (64*60) Case1791.rowBlock00060=true
                  exact block_00060
        ·
          by_cases h65 : b<65
          ·
            by_cases h63 : b<63
            ·
              by_cases h62 : b<62
              ·
                have he : b=61 := by omega
                subst b
                change blockCheck caseLookup (64*61) Case1791.rowBlock00061=true
                exact block_00061
              ·
                have he : b=62 := by omega
                subst b
                change blockCheck caseLookup (64*62) Case1791.rowBlock00062=true
                exact block_00062
            ·
              by_cases h64 : b<64
              ·
                have he : b=63 := by omega
                subst b
                change blockCheck caseLookup (64*63) Case1791.rowBlock00063=true
                exact block_00063
              ·
                have he : b=64 := by omega
                subst b
                change blockCheck caseLookup (64*64) Case1791.rowBlock00064=true
                exact block_00064
          ·
            by_cases h67 : b<67
            ·
              by_cases h66 : b<66
              ·
                have he : b=65 := by omega
                subst b
                change blockCheck caseLookup (64*65) Case1791.rowBlock00065=true
                exact block_00065
              ·
                have he : b=66 := by omega
                subst b
                change blockCheck caseLookup (64*66) Case1791.rowBlock00066=true
                exact block_00066
            ·
              by_cases h68 : b<68
              ·
                have he : b=67 := by omega
                subst b
                change blockCheck caseLookup (64*67) Case1791.rowBlock00067=true
                exact block_00067
              ·
                by_cases h69 : b<69
                ·
                  have he : b=68 := by omega
                  subst b
                  change blockCheck caseLookup (64*68) Case1791.rowBlock00068=true
                  exact block_00068
                ·
                  have he : b=69 := by omega
                  subst b
                  change blockCheck caseLookup (64*69) Case1791.rowBlock00069=true
                  exact block_00069
  ·
    by_cases h105 : b<105
    ·
      by_cases h87 : b<87
      ·
        by_cases h78 : b<78
        ·
          by_cases h74 : b<74
          ·
            by_cases h72 : b<72
            ·
              by_cases h71 : b<71
              ·
                have he : b=70 := by omega
                subst b
                change blockCheck caseLookup (64*70) Case1791.rowBlock00070=true
                exact block_00070
              ·
                have he : b=71 := by omega
                subst b
                change blockCheck caseLookup (64*71) Case1791.rowBlock00071=true
                exact block_00071
            ·
              by_cases h73 : b<73
              ·
                have he : b=72 := by omega
                subst b
                change blockCheck caseLookup (64*72) Case1791.rowBlock00072=true
                exact block_00072
              ·
                have he : b=73 := by omega
                subst b
                change blockCheck caseLookup (64*73) Case1791.rowBlock00073=true
                exact block_00073
          ·
            by_cases h76 : b<76
            ·
              by_cases h75 : b<75
              ·
                have he : b=74 := by omega
                subst b
                change blockCheck caseLookup (64*74) Case1791.rowBlock00074=true
                exact block_00074
              ·
                have he : b=75 := by omega
                subst b
                change blockCheck caseLookup (64*75) Case1791.rowBlock00075=true
                exact block_00075
            ·
              by_cases h77 : b<77
              ·
                have he : b=76 := by omega
                subst b
                change blockCheck caseLookup (64*76) Case1791.rowBlock00076=true
                exact block_00076
              ·
                have he : b=77 := by omega
                subst b
                change blockCheck caseLookup (64*77) Case1791.rowBlock00077=true
                exact block_00077
        ·
          by_cases h82 : b<82
          ·
            by_cases h80 : b<80
            ·
              by_cases h79 : b<79
              ·
                have he : b=78 := by omega
                subst b
                change blockCheck caseLookup (64*78) Case1791.rowBlock00078=true
                exact block_00078
              ·
                have he : b=79 := by omega
                subst b
                change blockCheck caseLookup (64*79) Case1791.rowBlock00079=true
                exact block_00079
            ·
              by_cases h81 : b<81
              ·
                have he : b=80 := by omega
                subst b
                change blockCheck caseLookup (64*80) Case1791.rowBlock00080=true
                exact block_00080
              ·
                have he : b=81 := by omega
                subst b
                change blockCheck caseLookup (64*81) Case1791.rowBlock00081=true
                exact block_00081
          ·
            by_cases h84 : b<84
            ·
              by_cases h83 : b<83
              ·
                have he : b=82 := by omega
                subst b
                change blockCheck caseLookup (64*82) Case1791.rowBlock00082=true
                exact block_00082
              ·
                have he : b=83 := by omega
                subst b
                change blockCheck caseLookup (64*83) Case1791.rowBlock00083=true
                exact block_00083
            ·
              by_cases h85 : b<85
              ·
                have he : b=84 := by omega
                subst b
                change blockCheck caseLookup (64*84) Case1791.rowBlock00084=true
                exact block_00084
              ·
                by_cases h86 : b<86
                ·
                  have he : b=85 := by omega
                  subst b
                  change blockCheck caseLookup (64*85) Case1791.rowBlock00085=true
                  exact block_00085
                ·
                  have he : b=86 := by omega
                  subst b
                  change blockCheck caseLookup (64*86) Case1791.rowBlock00086=true
                  exact block_00086
      ·
        by_cases h96 : b<96
        ·
          by_cases h91 : b<91
          ·
            by_cases h89 : b<89
            ·
              by_cases h88 : b<88
              ·
                have he : b=87 := by omega
                subst b
                change blockCheck caseLookup (64*87) Case1791.rowBlock00087=true
                exact block_00087
              ·
                have he : b=88 := by omega
                subst b
                change blockCheck caseLookup (64*88) Case1791.rowBlock00088=true
                exact block_00088
            ·
              by_cases h90 : b<90
              ·
                have he : b=89 := by omega
                subst b
                change blockCheck caseLookup (64*89) Case1791.rowBlock00089=true
                exact block_00089
              ·
                have he : b=90 := by omega
                subst b
                change blockCheck caseLookup (64*90) Case1791.rowBlock00090=true
                exact block_00090
          ·
            by_cases h93 : b<93
            ·
              by_cases h92 : b<92
              ·
                have he : b=91 := by omega
                subst b
                change blockCheck caseLookup (64*91) Case1791.rowBlock00091=true
                exact block_00091
              ·
                have he : b=92 := by omega
                subst b
                change blockCheck caseLookup (64*92) Case1791.rowBlock00092=true
                exact block_00092
            ·
              by_cases h94 : b<94
              ·
                have he : b=93 := by omega
                subst b
                change blockCheck caseLookup (64*93) Case1791.rowBlock00093=true
                exact block_00093
              ·
                by_cases h95 : b<95
                ·
                  have he : b=94 := by omega
                  subst b
                  change blockCheck caseLookup (64*94) Case1791.rowBlock00094=true
                  exact block_00094
                ·
                  have he : b=95 := by omega
                  subst b
                  change blockCheck caseLookup (64*95) Case1791.rowBlock00095=true
                  exact block_00095
        ·
          by_cases h100 : b<100
          ·
            by_cases h98 : b<98
            ·
              by_cases h97 : b<97
              ·
                have he : b=96 := by omega
                subst b
                change blockCheck caseLookup (64*96) Case1791.rowBlock00096=true
                exact block_00096
              ·
                have he : b=97 := by omega
                subst b
                change blockCheck caseLookup (64*97) Case1791.rowBlock00097=true
                exact block_00097
            ·
              by_cases h99 : b<99
              ·
                have he : b=98 := by omega
                subst b
                change blockCheck caseLookup (64*98) Case1791.rowBlock00098=true
                exact block_00098
              ·
                have he : b=99 := by omega
                subst b
                change blockCheck caseLookup (64*99) Case1791.rowBlock00099=true
                exact block_00099
          ·
            by_cases h102 : b<102
            ·
              by_cases h101 : b<101
              ·
                have he : b=100 := by omega
                subst b
                change blockCheck caseLookup (64*100) Case1791.rowBlock00100=true
                exact block_00100
              ·
                have he : b=101 := by omega
                subst b
                change blockCheck caseLookup (64*101) Case1791.rowBlock00101=true
                exact block_00101
            ·
              by_cases h103 : b<103
              ·
                have he : b=102 := by omega
                subst b
                change blockCheck caseLookup (64*102) Case1791.rowBlock00102=true
                exact block_00102
              ·
                by_cases h104 : b<104
                ·
                  have he : b=103 := by omega
                  subst b
                  change blockCheck caseLookup (64*103) Case1791.rowBlock00103=true
                  exact block_00103
                ·
                  have he : b=104 := by omega
                  subst b
                  change blockCheck caseLookup (64*104) Case1791.rowBlock00104=true
                  exact block_00104
    ·
      by_cases h123 : b<123
      ·
        by_cases h114 : b<114
        ·
          by_cases h109 : b<109
          ·
            by_cases h107 : b<107
            ·
              by_cases h106 : b<106
              ·
                have he : b=105 := by omega
                subst b
                change blockCheck caseLookup (64*105) Case1791.rowBlock00105=true
                exact block_00105
              ·
                have he : b=106 := by omega
                subst b
                change blockCheck caseLookup (64*106) Case1791.rowBlock00106=true
                exact block_00106
            ·
              by_cases h108 : b<108
              ·
                have he : b=107 := by omega
                subst b
                change blockCheck caseLookup (64*107) Case1791.rowBlock00107=true
                exact block_00107
              ·
                have he : b=108 := by omega
                subst b
                change blockCheck caseLookup (64*108) Case1791.rowBlock00108=true
                exact block_00108
          ·
            by_cases h111 : b<111
            ·
              by_cases h110 : b<110
              ·
                have he : b=109 := by omega
                subst b
                change blockCheck caseLookup (64*109) Case1791.rowBlock00109=true
                exact block_00109
              ·
                have he : b=110 := by omega
                subst b
                change blockCheck caseLookup (64*110) Case1791.rowBlock00110=true
                exact block_00110
            ·
              by_cases h112 : b<112
              ·
                have he : b=111 := by omega
                subst b
                change blockCheck caseLookup (64*111) Case1791.rowBlock00111=true
                exact block_00111
              ·
                by_cases h113 : b<113
                ·
                  have he : b=112 := by omega
                  subst b
                  change blockCheck caseLookup (64*112) Case1791.rowBlock00112=true
                  exact block_00112
                ·
                  have he : b=113 := by omega
                  subst b
                  change blockCheck caseLookup (64*113) Case1791.rowBlock00113=true
                  exact block_00113
        ·
          by_cases h118 : b<118
          ·
            by_cases h116 : b<116
            ·
              by_cases h115 : b<115
              ·
                have he : b=114 := by omega
                subst b
                change blockCheck caseLookup (64*114) Case1791.rowBlock00114=true
                exact block_00114
              ·
                have he : b=115 := by omega
                subst b
                change blockCheck caseLookup (64*115) Case1791.rowBlock00115=true
                exact block_00115
            ·
              by_cases h117 : b<117
              ·
                have he : b=116 := by omega
                subst b
                change blockCheck caseLookup (64*116) Case1791.rowBlock00116=true
                exact block_00116
              ·
                have he : b=117 := by omega
                subst b
                change blockCheck caseLookup (64*117) Case1791.rowBlock00117=true
                exact block_00117
          ·
            by_cases h120 : b<120
            ·
              by_cases h119 : b<119
              ·
                have he : b=118 := by omega
                subst b
                change blockCheck caseLookup (64*118) Case1791.rowBlock00118=true
                exact block_00118
              ·
                have he : b=119 := by omega
                subst b
                change blockCheck caseLookup (64*119) Case1791.rowBlock00119=true
                exact block_00119
            ·
              by_cases h121 : b<121
              ·
                have he : b=120 := by omega
                subst b
                change blockCheck caseLookup (64*120) Case1791.rowBlock00120=true
                exact block_00120
              ·
                by_cases h122 : b<122
                ·
                  have he : b=121 := by omega
                  subst b
                  change blockCheck caseLookup (64*121) Case1791.rowBlock00121=true
                  exact block_00121
                ·
                  have he : b=122 := by omega
                  subst b
                  change blockCheck caseLookup (64*122) Case1791.rowBlock00122=true
                  exact block_00122
      ·
        by_cases h132 : b<132
        ·
          by_cases h127 : b<127
          ·
            by_cases h125 : b<125
            ·
              by_cases h124 : b<124
              ·
                have he : b=123 := by omega
                subst b
                change blockCheck caseLookup (64*123) Case1791.rowBlock00123=true
                exact block_00123
              ·
                have he : b=124 := by omega
                subst b
                change blockCheck caseLookup (64*124) Case1791.rowBlock00124=true
                exact block_00124
            ·
              by_cases h126 : b<126
              ·
                have he : b=125 := by omega
                subst b
                change blockCheck caseLookup (64*125) Case1791.rowBlock00125=true
                exact block_00125
              ·
                have he : b=126 := by omega
                subst b
                change blockCheck caseLookup (64*126) Case1791.rowBlock00126=true
                exact block_00126
          ·
            by_cases h129 : b<129
            ·
              by_cases h128 : b<128
              ·
                have he : b=127 := by omega
                subst b
                change blockCheck caseLookup (64*127) Case1791.rowBlock00127=true
                exact block_00127
              ·
                have he : b=128 := by omega
                subst b
                change blockCheck caseLookup (64*128) Case1791.rowBlock00128=true
                exact block_00128
            ·
              by_cases h130 : b<130
              ·
                have he : b=129 := by omega
                subst b
                change blockCheck caseLookup (64*129) Case1791.rowBlock00129=true
                exact block_00129
              ·
                by_cases h131 : b<131
                ·
                  have he : b=130 := by omega
                  subst b
                  change blockCheck caseLookup (64*130) Case1791.rowBlock00130=true
                  exact block_00130
                ·
                  have he : b=131 := by omega
                  subst b
                  change blockCheck caseLookup (64*131) Case1791.rowBlock00131=true
                  exact block_00131
        ·
          by_cases h136 : b<136
          ·
            by_cases h134 : b<134
            ·
              by_cases h133 : b<133
              ·
                have he : b=132 := by omega
                subst b
                change blockCheck caseLookup (64*132) Case1791.rowBlock00132=true
                exact block_00132
              ·
                have he : b=133 := by omega
                subst b
                change blockCheck caseLookup (64*133) Case1791.rowBlock00133=true
                exact block_00133
            ·
              by_cases h135 : b<135
              ·
                have he : b=134 := by omega
                subst b
                change blockCheck caseLookup (64*134) Case1791.rowBlock00134=true
                exact block_00134
              ·
                have he : b=135 := by omega
                subst b
                change blockCheck caseLookup (64*135) Case1791.rowBlock00135=true
                exact block_00135
          ·
            by_cases h138 : b<138
            ·
              by_cases h137 : b<137
              ·
                have he : b=136 := by omega
                subst b
                change blockCheck caseLookup (64*136) Case1791.rowBlock00136=true
                exact block_00136
              ·
                have he : b=137 := by omega
                subst b
                change blockCheck caseLookup (64*137) Case1791.rowBlock00137=true
                exact block_00137
            ·
              by_cases h139 : b<139
              ·
                have he : b=138 := by omega
                subst b
                change blockCheck caseLookup (64*138) Case1791.rowBlock00138=true
                exact block_00138
              ·
                by_cases h140 : b<140
                ·
                  have he : b=139 := by omega
                  subst b
                  change blockCheck caseLookup (64*139) Case1791.rowBlock00139=true
                  exact block_00139
                ·
                  have he : b=140 := by omega
                  subst b
                  change blockCheck caseLookup (64*140) Case1791.rowBlock00140=true
                  exact block_00140
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1791.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1791.nodeCount Case1791.getRow Case1791.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1791.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1791.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1791.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1791
end
