import P_6_2.output_graph_branch_cover_verification.CaseExclusion
import P_6_2.output_graph_branch_cover_verification.Case2080
import P_6_2.output_graph_branch_cover_verification.Case2080WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2081
import P_6_2.output_graph_branch_cover_verification.Case2081WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2082
import P_6_2.output_graph_branch_cover_verification.Case2082WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2083
import P_6_2.output_graph_branch_cover_verification.Case2083WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2084
import P_6_2.output_graph_branch_cover_verification.Case2084WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2085
import P_6_2.output_graph_branch_cover_verification.Case2085WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2086
import P_6_2.output_graph_branch_cover_verification.Case2086WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2087
import P_6_2.output_graph_branch_cover_verification.Case2087WeightBinding
open TanukiP62.BooleanField TanukiP62.DistinctOutputProfile TanukiP62.OutputGraphSymmetry
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace TanukiP62.OutputGraphBranchCover.SplitCase2080
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2080.nodeCount Case2080.getRow Case2080.getWeight
theorem root_bound : Case2080.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2080.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2080.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2080.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2080.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2080.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2080.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2080.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2080.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2080.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case2080.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case2080.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case2080.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case2080.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case2080.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case2080.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case2080.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case2080.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case2080.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case2080.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case2080.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case2080.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case2080.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case2080.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case2080.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case2080.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case2080.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case2080.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case2080.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case2080.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case2080.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case2080.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case2080.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case2080.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case2080.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case2080.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case2080.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem block_00031 : blockCheck caseLookup 1984 Case2080.rowBlock00031=true := by decide +kernel
#print axioms block_00031
theorem block_00032 : blockCheck caseLookup 2048 Case2080.rowBlock00032=true := by decide +kernel
#print axioms block_00032
theorem block_00033 : blockCheck caseLookup 2112 Case2080.rowBlock00033=true := by decide +kernel
#print axioms block_00033
theorem block_00034 : blockCheck caseLookup 2176 Case2080.rowBlock00034=true := by decide +kernel
#print axioms block_00034
theorem block_00035 : blockCheck caseLookup 2240 Case2080.rowBlock00035=true := by decide +kernel
#print axioms block_00035
theorem block_00036 : blockCheck caseLookup 2304 Case2080.rowBlock00036=true := by decide +kernel
#print axioms block_00036
theorem block_00037 : blockCheck caseLookup 2368 Case2080.rowBlock00037=true := by decide +kernel
#print axioms block_00037
theorem block_00038 : blockCheck caseLookup 2432 Case2080.rowBlock00038=true := by decide +kernel
#print axioms block_00038
theorem block_00039 : blockCheck caseLookup 2496 Case2080.rowBlock00039=true := by decide +kernel
#print axioms block_00039
theorem block_00040 : blockCheck caseLookup 2560 Case2080.rowBlock00040=true := by decide +kernel
#print axioms block_00040
theorem block_00041 : blockCheck caseLookup 2624 Case2080.rowBlock00041=true := by decide +kernel
#print axioms block_00041
theorem block_00042 : blockCheck caseLookup 2688 Case2080.rowBlock00042=true := by decide +kernel
#print axioms block_00042
theorem block_00043 : blockCheck caseLookup 2752 Case2080.rowBlock00043=true := by decide +kernel
#print axioms block_00043
theorem block_00044 : blockCheck caseLookup 2816 Case2080.rowBlock00044=true := by decide +kernel
#print axioms block_00044
theorem block_00045 : blockCheck caseLookup 2880 Case2080.rowBlock00045=true := by decide +kernel
#print axioms block_00045
theorem block_00046 : blockCheck caseLookup 2944 Case2080.rowBlock00046=true := by decide +kernel
#print axioms block_00046
theorem block_00047 : blockCheck caseLookup 3008 Case2080.rowBlock00047=true := by decide +kernel
#print axioms block_00047
theorem block_00048 : blockCheck caseLookup 3072 Case2080.rowBlock00048=true := by decide +kernel
#print axioms block_00048
theorem block_00049 : blockCheck caseLookup 3136 Case2080.rowBlock00049=true := by decide +kernel
#print axioms block_00049
theorem block_00050 : blockCheck caseLookup 3200 Case2080.rowBlock00050=true := by decide +kernel
#print axioms block_00050
theorem block_00051 : blockCheck caseLookup 3264 Case2080.rowBlock00051=true := by decide +kernel
#print axioms block_00051
theorem block_00052 : blockCheck caseLookup 3328 Case2080.rowBlock00052=true := by decide +kernel
#print axioms block_00052
theorem block_00053 : blockCheck caseLookup 3392 Case2080.rowBlock00053=true := by decide +kernel
#print axioms block_00053
theorem block_00054 : blockCheck caseLookup 3456 Case2080.rowBlock00054=true := by decide +kernel
#print axioms block_00054
theorem block_00055 : blockCheck caseLookup 3520 Case2080.rowBlock00055=true := by decide +kernel
#print axioms block_00055
theorem block_00056 : blockCheck caseLookup 3584 Case2080.rowBlock00056=true := by decide +kernel
#print axioms block_00056
theorem block_00057 : blockCheck caseLookup 3648 Case2080.rowBlock00057=true := by decide +kernel
#print axioms block_00057
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2080.rowBlock b)=true := by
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
            change blockCheck caseLookup (64*0) Case2080.rowBlock00000=true
            exact block_00000
          ·
            by_cases h2 : b<2
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck caseLookup (64*1) Case2080.rowBlock00001=true
              exact block_00001
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck caseLookup (64*2) Case2080.rowBlock00002=true
              exact block_00002
        ·
          by_cases h5 : b<5
          ·
            by_cases h4 : b<4
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck caseLookup (64*3) Case2080.rowBlock00003=true
              exact block_00003
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck caseLookup (64*4) Case2080.rowBlock00004=true
              exact block_00004
          ·
            by_cases h6 : b<6
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck caseLookup (64*5) Case2080.rowBlock00005=true
              exact block_00005
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck caseLookup (64*6) Case2080.rowBlock00006=true
              exact block_00006
      ·
        by_cases h10 : b<10
        ·
          by_cases h8 : b<8
          ·
            have he : b=7 := by omega
            subst b
            change blockCheck caseLookup (64*7) Case2080.rowBlock00007=true
            exact block_00007
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck caseLookup (64*8) Case2080.rowBlock00008=true
              exact block_00008
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck caseLookup (64*9) Case2080.rowBlock00009=true
              exact block_00009
        ·
          by_cases h12 : b<12
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck caseLookup (64*10) Case2080.rowBlock00010=true
              exact block_00010
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck caseLookup (64*11) Case2080.rowBlock00011=true
              exact block_00011
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck caseLookup (64*12) Case2080.rowBlock00012=true
              exact block_00012
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck caseLookup (64*13) Case2080.rowBlock00013=true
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
            change blockCheck caseLookup (64*14) Case2080.rowBlock00014=true
            exact block_00014
          ·
            by_cases h16 : b<16
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck caseLookup (64*15) Case2080.rowBlock00015=true
              exact block_00015
            ·
              have he : b=16 := by omega
              subst b
              change blockCheck caseLookup (64*16) Case2080.rowBlock00016=true
              exact block_00016
        ·
          by_cases h19 : b<19
          ·
            by_cases h18 : b<18
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck caseLookup (64*17) Case2080.rowBlock00017=true
              exact block_00017
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck caseLookup (64*18) Case2080.rowBlock00018=true
              exact block_00018
          ·
            by_cases h20 : b<20
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck caseLookup (64*19) Case2080.rowBlock00019=true
              exact block_00019
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck caseLookup (64*20) Case2080.rowBlock00020=true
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
              change blockCheck caseLookup (64*21) Case2080.rowBlock00021=true
              exact block_00021
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck caseLookup (64*22) Case2080.rowBlock00022=true
              exact block_00022
          ·
            by_cases h24 : b<24
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck caseLookup (64*23) Case2080.rowBlock00023=true
              exact block_00023
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck caseLookup (64*24) Case2080.rowBlock00024=true
              exact block_00024
        ·
          by_cases h27 : b<27
          ·
            by_cases h26 : b<26
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck caseLookup (64*25) Case2080.rowBlock00025=true
              exact block_00025
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck caseLookup (64*26) Case2080.rowBlock00026=true
              exact block_00026
          ·
            by_cases h28 : b<28
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck caseLookup (64*27) Case2080.rowBlock00027=true
              exact block_00027
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck caseLookup (64*28) Case2080.rowBlock00028=true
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
            change blockCheck caseLookup (64*29) Case2080.rowBlock00029=true
            exact block_00029
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck caseLookup (64*30) Case2080.rowBlock00030=true
              exact block_00030
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck caseLookup (64*31) Case2080.rowBlock00031=true
              exact block_00031
        ·
          by_cases h34 : b<34
          ·
            by_cases h33 : b<33
            ·
              have he : b=32 := by omega
              subst b
              change blockCheck caseLookup (64*32) Case2080.rowBlock00032=true
              exact block_00032
            ·
              have he : b=33 := by omega
              subst b
              change blockCheck caseLookup (64*33) Case2080.rowBlock00033=true
              exact block_00033
          ·
            by_cases h35 : b<35
            ·
              have he : b=34 := by omega
              subst b
              change blockCheck caseLookup (64*34) Case2080.rowBlock00034=true
              exact block_00034
            ·
              have he : b=35 := by omega
              subst b
              change blockCheck caseLookup (64*35) Case2080.rowBlock00035=true
              exact block_00035
      ·
        by_cases h39 : b<39
        ·
          by_cases h37 : b<37
          ·
            have he : b=36 := by omega
            subst b
            change blockCheck caseLookup (64*36) Case2080.rowBlock00036=true
            exact block_00036
          ·
            by_cases h38 : b<38
            ·
              have he : b=37 := by omega
              subst b
              change blockCheck caseLookup (64*37) Case2080.rowBlock00037=true
              exact block_00037
            ·
              have he : b=38 := by omega
              subst b
              change blockCheck caseLookup (64*38) Case2080.rowBlock00038=true
              exact block_00038
        ·
          by_cases h41 : b<41
          ·
            by_cases h40 : b<40
            ·
              have he : b=39 := by omega
              subst b
              change blockCheck caseLookup (64*39) Case2080.rowBlock00039=true
              exact block_00039
            ·
              have he : b=40 := by omega
              subst b
              change blockCheck caseLookup (64*40) Case2080.rowBlock00040=true
              exact block_00040
          ·
            by_cases h42 : b<42
            ·
              have he : b=41 := by omega
              subst b
              change blockCheck caseLookup (64*41) Case2080.rowBlock00041=true
              exact block_00041
            ·
              have he : b=42 := by omega
              subst b
              change blockCheck caseLookup (64*42) Case2080.rowBlock00042=true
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
            change blockCheck caseLookup (64*43) Case2080.rowBlock00043=true
            exact block_00043
          ·
            by_cases h45 : b<45
            ·
              have he : b=44 := by omega
              subst b
              change blockCheck caseLookup (64*44) Case2080.rowBlock00044=true
              exact block_00044
            ·
              have he : b=45 := by omega
              subst b
              change blockCheck caseLookup (64*45) Case2080.rowBlock00045=true
              exact block_00045
        ·
          by_cases h48 : b<48
          ·
            by_cases h47 : b<47
            ·
              have he : b=46 := by omega
              subst b
              change blockCheck caseLookup (64*46) Case2080.rowBlock00046=true
              exact block_00046
            ·
              have he : b=47 := by omega
              subst b
              change blockCheck caseLookup (64*47) Case2080.rowBlock00047=true
              exact block_00047
          ·
            by_cases h49 : b<49
            ·
              have he : b=48 := by omega
              subst b
              change blockCheck caseLookup (64*48) Case2080.rowBlock00048=true
              exact block_00048
            ·
              have he : b=49 := by omega
              subst b
              change blockCheck caseLookup (64*49) Case2080.rowBlock00049=true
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
              change blockCheck caseLookup (64*50) Case2080.rowBlock00050=true
              exact block_00050
            ·
              have he : b=51 := by omega
              subst b
              change blockCheck caseLookup (64*51) Case2080.rowBlock00051=true
              exact block_00051
          ·
            by_cases h53 : b<53
            ·
              have he : b=52 := by omega
              subst b
              change blockCheck caseLookup (64*52) Case2080.rowBlock00052=true
              exact block_00052
            ·
              have he : b=53 := by omega
              subst b
              change blockCheck caseLookup (64*53) Case2080.rowBlock00053=true
              exact block_00053
        ·
          by_cases h56 : b<56
          ·
            by_cases h55 : b<55
            ·
              have he : b=54 := by omega
              subst b
              change blockCheck caseLookup (64*54) Case2080.rowBlock00054=true
              exact block_00054
            ·
              have he : b=55 := by omega
              subst b
              change blockCheck caseLookup (64*55) Case2080.rowBlock00055=true
              exact block_00055
          ·
            by_cases h57 : b<57
            ·
              have he : b=56 := by omega
              subst b
              change blockCheck caseLookup (64*56) Case2080.rowBlock00056=true
              exact block_00056
            ·
              have he : b=57 := by omega
              subst b
              change blockCheck caseLookup (64*57) Case2080.rowBlock00057=true
              exact block_00057
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2080.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2080.nodeCount Case2080.getRow Case2080.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2080.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2080.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2080.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2080
namespace TanukiP62.OutputGraphBranchCover.SplitCase2081
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2081.nodeCount Case2081.getRow Case2081.getWeight
theorem root_bound : Case2081.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2081.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2081.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2081.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2081.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2081.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2081.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2081.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2081.rowBlock b)=true := by
  change b<2 at hb
  by_cases h1 : b<1
  ·
    have he : b=0 := by omega
    subst b
    change blockCheck caseLookup (64*0) Case2081.rowBlock00000=true
    exact block_00000
  ·
    have he : b=1 := by omega
    subst b
    change blockCheck caseLookup (64*1) Case2081.rowBlock00001=true
    exact block_00001
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2081.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2081.nodeCount Case2081.getRow Case2081.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2081.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2081.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2081.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2081
namespace TanukiP62.OutputGraphBranchCover.SplitCase2082
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2082.nodeCount Case2082.getRow Case2082.getWeight
theorem root_bound : Case2082.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2082.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2082.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2082.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2082.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2082.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2082.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2082.rowBlock b)=true := by
  change b<1 at hb
  have he : b=0 := by omega
  subst b
  change blockCheck caseLookup (64*0) Case2082.rowBlock00000=true
  exact block_00000
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2082.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2082.nodeCount Case2082.getRow Case2082.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2082.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2082.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2082.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2082
namespace TanukiP62.OutputGraphBranchCover.SplitCase2083
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2083.nodeCount Case2083.getRow Case2083.getWeight
theorem root_bound : Case2083.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2083.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2083.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2083.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2083.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2083.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2083.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2083.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2083.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2083.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case2083.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case2083.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case2083.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case2083.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case2083.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case2083.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case2083.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case2083.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case2083.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case2083.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case2083.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case2083.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case2083.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case2083.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case2083.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case2083.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case2083.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case2083.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case2083.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case2083.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case2083.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case2083.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2083.rowBlock b)=true := by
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
          change blockCheck caseLookup (64*0) Case2083.rowBlock00000=true
          exact block_00000
        ·
          by_cases h2 : b<2
          ·
            have he : b=1 := by omega
            subst b
            change blockCheck caseLookup (64*1) Case2083.rowBlock00001=true
            exact block_00001
          ·
            have he : b=2 := by omega
            subst b
            change blockCheck caseLookup (64*2) Case2083.rowBlock00002=true
            exact block_00002
      ·
        by_cases h4 : b<4
        ·
          have he : b=3 := by omega
          subst b
          change blockCheck caseLookup (64*3) Case2083.rowBlock00003=true
          exact block_00003
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change blockCheck caseLookup (64*4) Case2083.rowBlock00004=true
            exact block_00004
          ·
            have he : b=5 := by omega
            subst b
            change blockCheck caseLookup (64*5) Case2083.rowBlock00005=true
            exact block_00005
    ·
      by_cases h9 : b<9
      ·
        by_cases h7 : b<7
        ·
          have he : b=6 := by omega
          subst b
          change blockCheck caseLookup (64*6) Case2083.rowBlock00006=true
          exact block_00006
        ·
          by_cases h8 : b<8
          ·
            have he : b=7 := by omega
            subst b
            change blockCheck caseLookup (64*7) Case2083.rowBlock00007=true
            exact block_00007
          ·
            have he : b=8 := by omega
            subst b
            change blockCheck caseLookup (64*8) Case2083.rowBlock00008=true
            exact block_00008
      ·
        by_cases h11 : b<11
        ·
          by_cases h10 : b<10
          ·
            have he : b=9 := by omega
            subst b
            change blockCheck caseLookup (64*9) Case2083.rowBlock00009=true
            exact block_00009
          ·
            have he : b=10 := by omega
            subst b
            change blockCheck caseLookup (64*10) Case2083.rowBlock00010=true
            exact block_00010
        ·
          by_cases h12 : b<12
          ·
            have he : b=11 := by omega
            subst b
            change blockCheck caseLookup (64*11) Case2083.rowBlock00011=true
            exact block_00011
          ·
            have he : b=12 := by omega
            subst b
            change blockCheck caseLookup (64*12) Case2083.rowBlock00012=true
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
          change blockCheck caseLookup (64*13) Case2083.rowBlock00013=true
          exact block_00013
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change blockCheck caseLookup (64*14) Case2083.rowBlock00014=true
            exact block_00014
          ·
            have he : b=15 := by omega
            subst b
            change blockCheck caseLookup (64*15) Case2083.rowBlock00015=true
            exact block_00015
      ·
        by_cases h17 : b<17
        ·
          have he : b=16 := by omega
          subst b
          change blockCheck caseLookup (64*16) Case2083.rowBlock00016=true
          exact block_00016
        ·
          by_cases h18 : b<18
          ·
            have he : b=17 := by omega
            subst b
            change blockCheck caseLookup (64*17) Case2083.rowBlock00017=true
            exact block_00017
          ·
            have he : b=18 := by omega
            subst b
            change blockCheck caseLookup (64*18) Case2083.rowBlock00018=true
            exact block_00018
    ·
      by_cases h22 : b<22
      ·
        by_cases h20 : b<20
        ·
          have he : b=19 := by omega
          subst b
          change blockCheck caseLookup (64*19) Case2083.rowBlock00019=true
          exact block_00019
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change blockCheck caseLookup (64*20) Case2083.rowBlock00020=true
            exact block_00020
          ·
            have he : b=21 := by omega
            subst b
            change blockCheck caseLookup (64*21) Case2083.rowBlock00021=true
            exact block_00021
      ·
        by_cases h24 : b<24
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change blockCheck caseLookup (64*22) Case2083.rowBlock00022=true
            exact block_00022
          ·
            have he : b=23 := by omega
            subst b
            change blockCheck caseLookup (64*23) Case2083.rowBlock00023=true
            exact block_00023
        ·
          by_cases h25 : b<25
          ·
            have he : b=24 := by omega
            subst b
            change blockCheck caseLookup (64*24) Case2083.rowBlock00024=true
            exact block_00024
          ·
            have he : b=25 := by omega
            subst b
            change blockCheck caseLookup (64*25) Case2083.rowBlock00025=true
            exact block_00025
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2083.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2083.nodeCount Case2083.getRow Case2083.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2083.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2083.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2083.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2083
namespace TanukiP62.OutputGraphBranchCover.SplitCase2084
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2084.nodeCount Case2084.getRow Case2084.getWeight
theorem root_bound : Case2084.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2084.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2084.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2084.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2084.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2084.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2084.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2084.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2084.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2084.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case2084.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case2084.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case2084.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case2084.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case2084.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case2084.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case2084.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case2084.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case2084.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case2084.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case2084.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case2084.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case2084.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case2084.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case2084.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case2084.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case2084.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case2084.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case2084.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case2084.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case2084.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case2084.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2084.rowBlock b)=true := by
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
          change blockCheck caseLookup (64*0) Case2084.rowBlock00000=true
          exact block_00000
        ·
          by_cases h2 : b<2
          ·
            have he : b=1 := by omega
            subst b
            change blockCheck caseLookup (64*1) Case2084.rowBlock00001=true
            exact block_00001
          ·
            have he : b=2 := by omega
            subst b
            change blockCheck caseLookup (64*2) Case2084.rowBlock00002=true
            exact block_00002
      ·
        by_cases h4 : b<4
        ·
          have he : b=3 := by omega
          subst b
          change blockCheck caseLookup (64*3) Case2084.rowBlock00003=true
          exact block_00003
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change blockCheck caseLookup (64*4) Case2084.rowBlock00004=true
            exact block_00004
          ·
            have he : b=5 := by omega
            subst b
            change blockCheck caseLookup (64*5) Case2084.rowBlock00005=true
            exact block_00005
    ·
      by_cases h9 : b<9
      ·
        by_cases h7 : b<7
        ·
          have he : b=6 := by omega
          subst b
          change blockCheck caseLookup (64*6) Case2084.rowBlock00006=true
          exact block_00006
        ·
          by_cases h8 : b<8
          ·
            have he : b=7 := by omega
            subst b
            change blockCheck caseLookup (64*7) Case2084.rowBlock00007=true
            exact block_00007
          ·
            have he : b=8 := by omega
            subst b
            change blockCheck caseLookup (64*8) Case2084.rowBlock00008=true
            exact block_00008
      ·
        by_cases h11 : b<11
        ·
          by_cases h10 : b<10
          ·
            have he : b=9 := by omega
            subst b
            change blockCheck caseLookup (64*9) Case2084.rowBlock00009=true
            exact block_00009
          ·
            have he : b=10 := by omega
            subst b
            change blockCheck caseLookup (64*10) Case2084.rowBlock00010=true
            exact block_00010
        ·
          by_cases h12 : b<12
          ·
            have he : b=11 := by omega
            subst b
            change blockCheck caseLookup (64*11) Case2084.rowBlock00011=true
            exact block_00011
          ·
            have he : b=12 := by omega
            subst b
            change blockCheck caseLookup (64*12) Case2084.rowBlock00012=true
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
          change blockCheck caseLookup (64*13) Case2084.rowBlock00013=true
          exact block_00013
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change blockCheck caseLookup (64*14) Case2084.rowBlock00014=true
            exact block_00014
          ·
            have he : b=15 := by omega
            subst b
            change blockCheck caseLookup (64*15) Case2084.rowBlock00015=true
            exact block_00015
      ·
        by_cases h17 : b<17
        ·
          have he : b=16 := by omega
          subst b
          change blockCheck caseLookup (64*16) Case2084.rowBlock00016=true
          exact block_00016
        ·
          by_cases h18 : b<18
          ·
            have he : b=17 := by omega
            subst b
            change blockCheck caseLookup (64*17) Case2084.rowBlock00017=true
            exact block_00017
          ·
            have he : b=18 := by omega
            subst b
            change blockCheck caseLookup (64*18) Case2084.rowBlock00018=true
            exact block_00018
    ·
      by_cases h22 : b<22
      ·
        by_cases h20 : b<20
        ·
          have he : b=19 := by omega
          subst b
          change blockCheck caseLookup (64*19) Case2084.rowBlock00019=true
          exact block_00019
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change blockCheck caseLookup (64*20) Case2084.rowBlock00020=true
            exact block_00020
          ·
            have he : b=21 := by omega
            subst b
            change blockCheck caseLookup (64*21) Case2084.rowBlock00021=true
            exact block_00021
      ·
        by_cases h24 : b<24
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change blockCheck caseLookup (64*22) Case2084.rowBlock00022=true
            exact block_00022
          ·
            have he : b=23 := by omega
            subst b
            change blockCheck caseLookup (64*23) Case2084.rowBlock00023=true
            exact block_00023
        ·
          by_cases h25 : b<25
          ·
            have he : b=24 := by omega
            subst b
            change blockCheck caseLookup (64*24) Case2084.rowBlock00024=true
            exact block_00024
          ·
            have he : b=25 := by omega
            subst b
            change blockCheck caseLookup (64*25) Case2084.rowBlock00025=true
            exact block_00025
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2084.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2084.nodeCount Case2084.getRow Case2084.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2084.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2084.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2084.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2084
namespace TanukiP62.OutputGraphBranchCover.SplitCase2085
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2085.nodeCount Case2085.getRow Case2085.getWeight
theorem root_bound : Case2085.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2085.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2085.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2085.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2085.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2085.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2085.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2085.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2085.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2085.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case2085.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case2085.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case2085.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case2085.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case2085.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case2085.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case2085.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case2085.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case2085.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case2085.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case2085.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case2085.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case2085.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case2085.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case2085.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case2085.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case2085.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case2085.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case2085.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case2085.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case2085.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case2085.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case2085.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case2085.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case2085.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case2085.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case2085.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem block_00031 : blockCheck caseLookup 1984 Case2085.rowBlock00031=true := by decide +kernel
#print axioms block_00031
theorem block_00032 : blockCheck caseLookup 2048 Case2085.rowBlock00032=true := by decide +kernel
#print axioms block_00032
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2085.rowBlock b)=true := by
  change b<33 at hb
  by_cases h16 : b<16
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
            change blockCheck caseLookup (64*0) Case2085.rowBlock00000=true
            exact block_00000
          ·
            have he : b=1 := by omega
            subst b
            change blockCheck caseLookup (64*1) Case2085.rowBlock00001=true
            exact block_00001
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change blockCheck caseLookup (64*2) Case2085.rowBlock00002=true
            exact block_00002
          ·
            have he : b=3 := by omega
            subst b
            change blockCheck caseLookup (64*3) Case2085.rowBlock00003=true
            exact block_00003
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change blockCheck caseLookup (64*4) Case2085.rowBlock00004=true
            exact block_00004
          ·
            have he : b=5 := by omega
            subst b
            change blockCheck caseLookup (64*5) Case2085.rowBlock00005=true
            exact block_00005
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change blockCheck caseLookup (64*6) Case2085.rowBlock00006=true
            exact block_00006
          ·
            have he : b=7 := by omega
            subst b
            change blockCheck caseLookup (64*7) Case2085.rowBlock00007=true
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
            change blockCheck caseLookup (64*8) Case2085.rowBlock00008=true
            exact block_00008
          ·
            have he : b=9 := by omega
            subst b
            change blockCheck caseLookup (64*9) Case2085.rowBlock00009=true
            exact block_00009
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change blockCheck caseLookup (64*10) Case2085.rowBlock00010=true
            exact block_00010
          ·
            have he : b=11 := by omega
            subst b
            change blockCheck caseLookup (64*11) Case2085.rowBlock00011=true
            exact block_00011
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change blockCheck caseLookup (64*12) Case2085.rowBlock00012=true
            exact block_00012
          ·
            have he : b=13 := by omega
            subst b
            change blockCheck caseLookup (64*13) Case2085.rowBlock00013=true
            exact block_00013
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change blockCheck caseLookup (64*14) Case2085.rowBlock00014=true
            exact block_00014
          ·
            have he : b=15 := by omega
            subst b
            change blockCheck caseLookup (64*15) Case2085.rowBlock00015=true
            exact block_00015
  ·
    by_cases h24 : b<24
    ·
      by_cases h20 : b<20
      ·
        by_cases h18 : b<18
        ·
          by_cases h17 : b<17
          ·
            have he : b=16 := by omega
            subst b
            change blockCheck caseLookup (64*16) Case2085.rowBlock00016=true
            exact block_00016
          ·
            have he : b=17 := by omega
            subst b
            change blockCheck caseLookup (64*17) Case2085.rowBlock00017=true
            exact block_00017
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change blockCheck caseLookup (64*18) Case2085.rowBlock00018=true
            exact block_00018
          ·
            have he : b=19 := by omega
            subst b
            change blockCheck caseLookup (64*19) Case2085.rowBlock00019=true
            exact block_00019
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change blockCheck caseLookup (64*20) Case2085.rowBlock00020=true
            exact block_00020
          ·
            have he : b=21 := by omega
            subst b
            change blockCheck caseLookup (64*21) Case2085.rowBlock00021=true
            exact block_00021
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change blockCheck caseLookup (64*22) Case2085.rowBlock00022=true
            exact block_00022
          ·
            have he : b=23 := by omega
            subst b
            change blockCheck caseLookup (64*23) Case2085.rowBlock00023=true
            exact block_00023
    ·
      by_cases h28 : b<28
      ·
        by_cases h26 : b<26
        ·
          by_cases h25 : b<25
          ·
            have he : b=24 := by omega
            subst b
            change blockCheck caseLookup (64*24) Case2085.rowBlock00024=true
            exact block_00024
          ·
            have he : b=25 := by omega
            subst b
            change blockCheck caseLookup (64*25) Case2085.rowBlock00025=true
            exact block_00025
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change blockCheck caseLookup (64*26) Case2085.rowBlock00026=true
            exact block_00026
          ·
            have he : b=27 := by omega
            subst b
            change blockCheck caseLookup (64*27) Case2085.rowBlock00027=true
            exact block_00027
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change blockCheck caseLookup (64*28) Case2085.rowBlock00028=true
            exact block_00028
          ·
            have he : b=29 := by omega
            subst b
            change blockCheck caseLookup (64*29) Case2085.rowBlock00029=true
            exact block_00029
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change blockCheck caseLookup (64*30) Case2085.rowBlock00030=true
            exact block_00030
          ·
            by_cases h32 : b<32
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck caseLookup (64*31) Case2085.rowBlock00031=true
              exact block_00031
            ·
              have he : b=32 := by omega
              subst b
              change blockCheck caseLookup (64*32) Case2085.rowBlock00032=true
              exact block_00032
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2085.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2085.nodeCount Case2085.getRow Case2085.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2085.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2085.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2085.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2085
namespace TanukiP62.OutputGraphBranchCover.SplitCase2086
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2086.nodeCount Case2086.getRow Case2086.getWeight
theorem root_bound : Case2086.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2086.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2086.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2086.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2086.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2086.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2086.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2086.rowBlock b)=true := by
  change b<1 at hb
  have he : b=0 := by omega
  subst b
  change blockCheck caseLookup (64*0) Case2086.rowBlock00000=true
  exact block_00000
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2086.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2086.nodeCount Case2086.getRow Case2086.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2086.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2086.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2086.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2086
namespace TanukiP62.OutputGraphBranchCover.SplitCase2087
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2087.nodeCount Case2087.getRow Case2087.getWeight
theorem root_bound : Case2087.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2087.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2087.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2087.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2087.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2087.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2087.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2087.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2087.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2087.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case2087.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case2087.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case2087.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case2087.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case2087.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case2087.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case2087.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case2087.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case2087.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case2087.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case2087.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case2087.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case2087.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case2087.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case2087.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case2087.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case2087.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case2087.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case2087.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case2087.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case2087.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case2087.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case2087.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case2087.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case2087.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case2087.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case2087.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem block_00031 : blockCheck caseLookup 1984 Case2087.rowBlock00031=true := by decide +kernel
#print axioms block_00031
theorem block_00032 : blockCheck caseLookup 2048 Case2087.rowBlock00032=true := by decide +kernel
#print axioms block_00032
theorem block_00033 : blockCheck caseLookup 2112 Case2087.rowBlock00033=true := by decide +kernel
#print axioms block_00033
theorem block_00034 : blockCheck caseLookup 2176 Case2087.rowBlock00034=true := by decide +kernel
#print axioms block_00034
theorem block_00035 : blockCheck caseLookup 2240 Case2087.rowBlock00035=true := by decide +kernel
#print axioms block_00035
theorem block_00036 : blockCheck caseLookup 2304 Case2087.rowBlock00036=true := by decide +kernel
#print axioms block_00036
theorem block_00037 : blockCheck caseLookup 2368 Case2087.rowBlock00037=true := by decide +kernel
#print axioms block_00037
theorem block_00038 : blockCheck caseLookup 2432 Case2087.rowBlock00038=true := by decide +kernel
#print axioms block_00038
theorem block_00039 : blockCheck caseLookup 2496 Case2087.rowBlock00039=true := by decide +kernel
#print axioms block_00039
theorem block_00040 : blockCheck caseLookup 2560 Case2087.rowBlock00040=true := by decide +kernel
#print axioms block_00040
theorem block_00041 : blockCheck caseLookup 2624 Case2087.rowBlock00041=true := by decide +kernel
#print axioms block_00041
theorem block_00042 : blockCheck caseLookup 2688 Case2087.rowBlock00042=true := by decide +kernel
#print axioms block_00042
theorem block_00043 : blockCheck caseLookup 2752 Case2087.rowBlock00043=true := by decide +kernel
#print axioms block_00043
theorem block_00044 : blockCheck caseLookup 2816 Case2087.rowBlock00044=true := by decide +kernel
#print axioms block_00044
theorem block_00045 : blockCheck caseLookup 2880 Case2087.rowBlock00045=true := by decide +kernel
#print axioms block_00045
theorem block_00046 : blockCheck caseLookup 2944 Case2087.rowBlock00046=true := by decide +kernel
#print axioms block_00046
theorem block_00047 : blockCheck caseLookup 3008 Case2087.rowBlock00047=true := by decide +kernel
#print axioms block_00047
theorem block_00048 : blockCheck caseLookup 3072 Case2087.rowBlock00048=true := by decide +kernel
#print axioms block_00048
theorem block_00049 : blockCheck caseLookup 3136 Case2087.rowBlock00049=true := by decide +kernel
#print axioms block_00049
theorem block_00050 : blockCheck caseLookup 3200 Case2087.rowBlock00050=true := by decide +kernel
#print axioms block_00050
theorem block_00051 : blockCheck caseLookup 3264 Case2087.rowBlock00051=true := by decide +kernel
#print axioms block_00051
theorem block_00052 : blockCheck caseLookup 3328 Case2087.rowBlock00052=true := by decide +kernel
#print axioms block_00052
theorem block_00053 : blockCheck caseLookup 3392 Case2087.rowBlock00053=true := by decide +kernel
#print axioms block_00053
theorem block_00054 : blockCheck caseLookup 3456 Case2087.rowBlock00054=true := by decide +kernel
#print axioms block_00054
theorem block_00055 : blockCheck caseLookup 3520 Case2087.rowBlock00055=true := by decide +kernel
#print axioms block_00055
theorem block_00056 : blockCheck caseLookup 3584 Case2087.rowBlock00056=true := by decide +kernel
#print axioms block_00056
theorem block_00057 : blockCheck caseLookup 3648 Case2087.rowBlock00057=true := by decide +kernel
#print axioms block_00057
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2087.rowBlock b)=true := by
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
            change blockCheck caseLookup (64*0) Case2087.rowBlock00000=true
            exact block_00000
          ·
            by_cases h2 : b<2
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck caseLookup (64*1) Case2087.rowBlock00001=true
              exact block_00001
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck caseLookup (64*2) Case2087.rowBlock00002=true
              exact block_00002
        ·
          by_cases h5 : b<5
          ·
            by_cases h4 : b<4
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck caseLookup (64*3) Case2087.rowBlock00003=true
              exact block_00003
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck caseLookup (64*4) Case2087.rowBlock00004=true
              exact block_00004
          ·
            by_cases h6 : b<6
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck caseLookup (64*5) Case2087.rowBlock00005=true
              exact block_00005
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck caseLookup (64*6) Case2087.rowBlock00006=true
              exact block_00006
      ·
        by_cases h10 : b<10
        ·
          by_cases h8 : b<8
          ·
            have he : b=7 := by omega
            subst b
            change blockCheck caseLookup (64*7) Case2087.rowBlock00007=true
            exact block_00007
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck caseLookup (64*8) Case2087.rowBlock00008=true
              exact block_00008
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck caseLookup (64*9) Case2087.rowBlock00009=true
              exact block_00009
        ·
          by_cases h12 : b<12
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck caseLookup (64*10) Case2087.rowBlock00010=true
              exact block_00010
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck caseLookup (64*11) Case2087.rowBlock00011=true
              exact block_00011
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck caseLookup (64*12) Case2087.rowBlock00012=true
              exact block_00012
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck caseLookup (64*13) Case2087.rowBlock00013=true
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
            change blockCheck caseLookup (64*14) Case2087.rowBlock00014=true
            exact block_00014
          ·
            by_cases h16 : b<16
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck caseLookup (64*15) Case2087.rowBlock00015=true
              exact block_00015
            ·
              have he : b=16 := by omega
              subst b
              change blockCheck caseLookup (64*16) Case2087.rowBlock00016=true
              exact block_00016
        ·
          by_cases h19 : b<19
          ·
            by_cases h18 : b<18
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck caseLookup (64*17) Case2087.rowBlock00017=true
              exact block_00017
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck caseLookup (64*18) Case2087.rowBlock00018=true
              exact block_00018
          ·
            by_cases h20 : b<20
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck caseLookup (64*19) Case2087.rowBlock00019=true
              exact block_00019
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck caseLookup (64*20) Case2087.rowBlock00020=true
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
              change blockCheck caseLookup (64*21) Case2087.rowBlock00021=true
              exact block_00021
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck caseLookup (64*22) Case2087.rowBlock00022=true
              exact block_00022
          ·
            by_cases h24 : b<24
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck caseLookup (64*23) Case2087.rowBlock00023=true
              exact block_00023
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck caseLookup (64*24) Case2087.rowBlock00024=true
              exact block_00024
        ·
          by_cases h27 : b<27
          ·
            by_cases h26 : b<26
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck caseLookup (64*25) Case2087.rowBlock00025=true
              exact block_00025
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck caseLookup (64*26) Case2087.rowBlock00026=true
              exact block_00026
          ·
            by_cases h28 : b<28
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck caseLookup (64*27) Case2087.rowBlock00027=true
              exact block_00027
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck caseLookup (64*28) Case2087.rowBlock00028=true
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
            change blockCheck caseLookup (64*29) Case2087.rowBlock00029=true
            exact block_00029
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck caseLookup (64*30) Case2087.rowBlock00030=true
              exact block_00030
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck caseLookup (64*31) Case2087.rowBlock00031=true
              exact block_00031
        ·
          by_cases h34 : b<34
          ·
            by_cases h33 : b<33
            ·
              have he : b=32 := by omega
              subst b
              change blockCheck caseLookup (64*32) Case2087.rowBlock00032=true
              exact block_00032
            ·
              have he : b=33 := by omega
              subst b
              change blockCheck caseLookup (64*33) Case2087.rowBlock00033=true
              exact block_00033
          ·
            by_cases h35 : b<35
            ·
              have he : b=34 := by omega
              subst b
              change blockCheck caseLookup (64*34) Case2087.rowBlock00034=true
              exact block_00034
            ·
              have he : b=35 := by omega
              subst b
              change blockCheck caseLookup (64*35) Case2087.rowBlock00035=true
              exact block_00035
      ·
        by_cases h39 : b<39
        ·
          by_cases h37 : b<37
          ·
            have he : b=36 := by omega
            subst b
            change blockCheck caseLookup (64*36) Case2087.rowBlock00036=true
            exact block_00036
          ·
            by_cases h38 : b<38
            ·
              have he : b=37 := by omega
              subst b
              change blockCheck caseLookup (64*37) Case2087.rowBlock00037=true
              exact block_00037
            ·
              have he : b=38 := by omega
              subst b
              change blockCheck caseLookup (64*38) Case2087.rowBlock00038=true
              exact block_00038
        ·
          by_cases h41 : b<41
          ·
            by_cases h40 : b<40
            ·
              have he : b=39 := by omega
              subst b
              change blockCheck caseLookup (64*39) Case2087.rowBlock00039=true
              exact block_00039
            ·
              have he : b=40 := by omega
              subst b
              change blockCheck caseLookup (64*40) Case2087.rowBlock00040=true
              exact block_00040
          ·
            by_cases h42 : b<42
            ·
              have he : b=41 := by omega
              subst b
              change blockCheck caseLookup (64*41) Case2087.rowBlock00041=true
              exact block_00041
            ·
              have he : b=42 := by omega
              subst b
              change blockCheck caseLookup (64*42) Case2087.rowBlock00042=true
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
            change blockCheck caseLookup (64*43) Case2087.rowBlock00043=true
            exact block_00043
          ·
            by_cases h45 : b<45
            ·
              have he : b=44 := by omega
              subst b
              change blockCheck caseLookup (64*44) Case2087.rowBlock00044=true
              exact block_00044
            ·
              have he : b=45 := by omega
              subst b
              change blockCheck caseLookup (64*45) Case2087.rowBlock00045=true
              exact block_00045
        ·
          by_cases h48 : b<48
          ·
            by_cases h47 : b<47
            ·
              have he : b=46 := by omega
              subst b
              change blockCheck caseLookup (64*46) Case2087.rowBlock00046=true
              exact block_00046
            ·
              have he : b=47 := by omega
              subst b
              change blockCheck caseLookup (64*47) Case2087.rowBlock00047=true
              exact block_00047
          ·
            by_cases h49 : b<49
            ·
              have he : b=48 := by omega
              subst b
              change blockCheck caseLookup (64*48) Case2087.rowBlock00048=true
              exact block_00048
            ·
              have he : b=49 := by omega
              subst b
              change blockCheck caseLookup (64*49) Case2087.rowBlock00049=true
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
              change blockCheck caseLookup (64*50) Case2087.rowBlock00050=true
              exact block_00050
            ·
              have he : b=51 := by omega
              subst b
              change blockCheck caseLookup (64*51) Case2087.rowBlock00051=true
              exact block_00051
          ·
            by_cases h53 : b<53
            ·
              have he : b=52 := by omega
              subst b
              change blockCheck caseLookup (64*52) Case2087.rowBlock00052=true
              exact block_00052
            ·
              have he : b=53 := by omega
              subst b
              change blockCheck caseLookup (64*53) Case2087.rowBlock00053=true
              exact block_00053
        ·
          by_cases h56 : b<56
          ·
            by_cases h55 : b<55
            ·
              have he : b=54 := by omega
              subst b
              change blockCheck caseLookup (64*54) Case2087.rowBlock00054=true
              exact block_00054
            ·
              have he : b=55 := by omega
              subst b
              change blockCheck caseLookup (64*55) Case2087.rowBlock00055=true
              exact block_00055
          ·
            by_cases h57 : b<57
            ·
              have he : b=56 := by omega
              subst b
              change blockCheck caseLookup (64*56) Case2087.rowBlock00056=true
              exact block_00056
            ·
              have he : b=57 := by omega
              subst b
              change blockCheck caseLookup (64*57) Case2087.rowBlock00057=true
              exact block_00057
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2087.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2087.nodeCount Case2087.getRow Case2087.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2087.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2087.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2087.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2087
end
