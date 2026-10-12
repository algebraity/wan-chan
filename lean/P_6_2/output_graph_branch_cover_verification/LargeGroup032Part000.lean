import P_6_2.output_graph_branch_cover_verification.CaseExclusion
import P_6_2.output_graph_branch_cover_verification.Case2048
import P_6_2.output_graph_branch_cover_verification.Case2048WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2049
import P_6_2.output_graph_branch_cover_verification.Case2049WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2050
import P_6_2.output_graph_branch_cover_verification.Case2050WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2051
import P_6_2.output_graph_branch_cover_verification.Case2051WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2052
import P_6_2.output_graph_branch_cover_verification.Case2052WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2053
import P_6_2.output_graph_branch_cover_verification.Case2053WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2054
import P_6_2.output_graph_branch_cover_verification.Case2054WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2055
import P_6_2.output_graph_branch_cover_verification.Case2055WeightBinding
open TanukiP62.BooleanField TanukiP62.DistinctOutputProfile TanukiP62.OutputGraphSymmetry
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace TanukiP62.OutputGraphBranchCover.SplitCase2048
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2048.nodeCount Case2048.getRow Case2048.getWeight
theorem root_bound : Case2048.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2048.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2048.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2048.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2048.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2048.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2048.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2048.rowBlock b)=true := by
  change b<1 at hb
  have he : b=0 := by omega
  subst b
  change blockCheck caseLookup (64*0) Case2048.rowBlock00000=true
  exact block_00000
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2048.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2048.nodeCount Case2048.getRow Case2048.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2048.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2048.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2048.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2048
namespace TanukiP62.OutputGraphBranchCover.SplitCase2049
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2049.nodeCount Case2049.getRow Case2049.getWeight
theorem root_bound : Case2049.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2049.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2049.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2049.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2049.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2049.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2049.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2049.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2049.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2049.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case2049.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case2049.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case2049.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case2049.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case2049.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case2049.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case2049.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case2049.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case2049.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case2049.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case2049.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case2049.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case2049.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case2049.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case2049.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case2049.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case2049.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case2049.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case2049.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case2049.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case2049.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case2049.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case2049.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case2049.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case2049.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case2049.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case2049.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem block_00031 : blockCheck caseLookup 1984 Case2049.rowBlock00031=true := by decide +kernel
#print axioms block_00031
theorem block_00032 : blockCheck caseLookup 2048 Case2049.rowBlock00032=true := by decide +kernel
#print axioms block_00032
theorem block_00033 : blockCheck caseLookup 2112 Case2049.rowBlock00033=true := by decide +kernel
#print axioms block_00033
theorem block_00034 : blockCheck caseLookup 2176 Case2049.rowBlock00034=true := by decide +kernel
#print axioms block_00034
theorem block_00035 : blockCheck caseLookup 2240 Case2049.rowBlock00035=true := by decide +kernel
#print axioms block_00035
theorem block_00036 : blockCheck caseLookup 2304 Case2049.rowBlock00036=true := by decide +kernel
#print axioms block_00036
theorem block_00037 : blockCheck caseLookup 2368 Case2049.rowBlock00037=true := by decide +kernel
#print axioms block_00037
theorem block_00038 : blockCheck caseLookup 2432 Case2049.rowBlock00038=true := by decide +kernel
#print axioms block_00038
theorem block_00039 : blockCheck caseLookup 2496 Case2049.rowBlock00039=true := by decide +kernel
#print axioms block_00039
theorem block_00040 : blockCheck caseLookup 2560 Case2049.rowBlock00040=true := by decide +kernel
#print axioms block_00040
theorem block_00041 : blockCheck caseLookup 2624 Case2049.rowBlock00041=true := by decide +kernel
#print axioms block_00041
theorem block_00042 : blockCheck caseLookup 2688 Case2049.rowBlock00042=true := by decide +kernel
#print axioms block_00042
theorem block_00043 : blockCheck caseLookup 2752 Case2049.rowBlock00043=true := by decide +kernel
#print axioms block_00043
theorem block_00044 : blockCheck caseLookup 2816 Case2049.rowBlock00044=true := by decide +kernel
#print axioms block_00044
theorem block_00045 : blockCheck caseLookup 2880 Case2049.rowBlock00045=true := by decide +kernel
#print axioms block_00045
theorem block_00046 : blockCheck caseLookup 2944 Case2049.rowBlock00046=true := by decide +kernel
#print axioms block_00046
theorem block_00047 : blockCheck caseLookup 3008 Case2049.rowBlock00047=true := by decide +kernel
#print axioms block_00047
theorem block_00048 : blockCheck caseLookup 3072 Case2049.rowBlock00048=true := by decide +kernel
#print axioms block_00048
theorem block_00049 : blockCheck caseLookup 3136 Case2049.rowBlock00049=true := by decide +kernel
#print axioms block_00049
theorem block_00050 : blockCheck caseLookup 3200 Case2049.rowBlock00050=true := by decide +kernel
#print axioms block_00050
theorem block_00051 : blockCheck caseLookup 3264 Case2049.rowBlock00051=true := by decide +kernel
#print axioms block_00051
theorem block_00052 : blockCheck caseLookup 3328 Case2049.rowBlock00052=true := by decide +kernel
#print axioms block_00052
theorem block_00053 : blockCheck caseLookup 3392 Case2049.rowBlock00053=true := by decide +kernel
#print axioms block_00053
theorem block_00054 : blockCheck caseLookup 3456 Case2049.rowBlock00054=true := by decide +kernel
#print axioms block_00054
theorem block_00055 : blockCheck caseLookup 3520 Case2049.rowBlock00055=true := by decide +kernel
#print axioms block_00055
theorem block_00056 : blockCheck caseLookup 3584 Case2049.rowBlock00056=true := by decide +kernel
#print axioms block_00056
theorem block_00057 : blockCheck caseLookup 3648 Case2049.rowBlock00057=true := by decide +kernel
#print axioms block_00057
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2049.rowBlock b)=true := by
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
            change blockCheck caseLookup (64*0) Case2049.rowBlock00000=true
            exact block_00000
          ·
            by_cases h2 : b<2
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck caseLookup (64*1) Case2049.rowBlock00001=true
              exact block_00001
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck caseLookup (64*2) Case2049.rowBlock00002=true
              exact block_00002
        ·
          by_cases h5 : b<5
          ·
            by_cases h4 : b<4
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck caseLookup (64*3) Case2049.rowBlock00003=true
              exact block_00003
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck caseLookup (64*4) Case2049.rowBlock00004=true
              exact block_00004
          ·
            by_cases h6 : b<6
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck caseLookup (64*5) Case2049.rowBlock00005=true
              exact block_00005
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck caseLookup (64*6) Case2049.rowBlock00006=true
              exact block_00006
      ·
        by_cases h10 : b<10
        ·
          by_cases h8 : b<8
          ·
            have he : b=7 := by omega
            subst b
            change blockCheck caseLookup (64*7) Case2049.rowBlock00007=true
            exact block_00007
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck caseLookup (64*8) Case2049.rowBlock00008=true
              exact block_00008
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck caseLookup (64*9) Case2049.rowBlock00009=true
              exact block_00009
        ·
          by_cases h12 : b<12
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck caseLookup (64*10) Case2049.rowBlock00010=true
              exact block_00010
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck caseLookup (64*11) Case2049.rowBlock00011=true
              exact block_00011
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck caseLookup (64*12) Case2049.rowBlock00012=true
              exact block_00012
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck caseLookup (64*13) Case2049.rowBlock00013=true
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
            change blockCheck caseLookup (64*14) Case2049.rowBlock00014=true
            exact block_00014
          ·
            by_cases h16 : b<16
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck caseLookup (64*15) Case2049.rowBlock00015=true
              exact block_00015
            ·
              have he : b=16 := by omega
              subst b
              change blockCheck caseLookup (64*16) Case2049.rowBlock00016=true
              exact block_00016
        ·
          by_cases h19 : b<19
          ·
            by_cases h18 : b<18
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck caseLookup (64*17) Case2049.rowBlock00017=true
              exact block_00017
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck caseLookup (64*18) Case2049.rowBlock00018=true
              exact block_00018
          ·
            by_cases h20 : b<20
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck caseLookup (64*19) Case2049.rowBlock00019=true
              exact block_00019
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck caseLookup (64*20) Case2049.rowBlock00020=true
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
              change blockCheck caseLookup (64*21) Case2049.rowBlock00021=true
              exact block_00021
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck caseLookup (64*22) Case2049.rowBlock00022=true
              exact block_00022
          ·
            by_cases h24 : b<24
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck caseLookup (64*23) Case2049.rowBlock00023=true
              exact block_00023
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck caseLookup (64*24) Case2049.rowBlock00024=true
              exact block_00024
        ·
          by_cases h27 : b<27
          ·
            by_cases h26 : b<26
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck caseLookup (64*25) Case2049.rowBlock00025=true
              exact block_00025
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck caseLookup (64*26) Case2049.rowBlock00026=true
              exact block_00026
          ·
            by_cases h28 : b<28
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck caseLookup (64*27) Case2049.rowBlock00027=true
              exact block_00027
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck caseLookup (64*28) Case2049.rowBlock00028=true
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
            change blockCheck caseLookup (64*29) Case2049.rowBlock00029=true
            exact block_00029
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck caseLookup (64*30) Case2049.rowBlock00030=true
              exact block_00030
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck caseLookup (64*31) Case2049.rowBlock00031=true
              exact block_00031
        ·
          by_cases h34 : b<34
          ·
            by_cases h33 : b<33
            ·
              have he : b=32 := by omega
              subst b
              change blockCheck caseLookup (64*32) Case2049.rowBlock00032=true
              exact block_00032
            ·
              have he : b=33 := by omega
              subst b
              change blockCheck caseLookup (64*33) Case2049.rowBlock00033=true
              exact block_00033
          ·
            by_cases h35 : b<35
            ·
              have he : b=34 := by omega
              subst b
              change blockCheck caseLookup (64*34) Case2049.rowBlock00034=true
              exact block_00034
            ·
              have he : b=35 := by omega
              subst b
              change blockCheck caseLookup (64*35) Case2049.rowBlock00035=true
              exact block_00035
      ·
        by_cases h39 : b<39
        ·
          by_cases h37 : b<37
          ·
            have he : b=36 := by omega
            subst b
            change blockCheck caseLookup (64*36) Case2049.rowBlock00036=true
            exact block_00036
          ·
            by_cases h38 : b<38
            ·
              have he : b=37 := by omega
              subst b
              change blockCheck caseLookup (64*37) Case2049.rowBlock00037=true
              exact block_00037
            ·
              have he : b=38 := by omega
              subst b
              change blockCheck caseLookup (64*38) Case2049.rowBlock00038=true
              exact block_00038
        ·
          by_cases h41 : b<41
          ·
            by_cases h40 : b<40
            ·
              have he : b=39 := by omega
              subst b
              change blockCheck caseLookup (64*39) Case2049.rowBlock00039=true
              exact block_00039
            ·
              have he : b=40 := by omega
              subst b
              change blockCheck caseLookup (64*40) Case2049.rowBlock00040=true
              exact block_00040
          ·
            by_cases h42 : b<42
            ·
              have he : b=41 := by omega
              subst b
              change blockCheck caseLookup (64*41) Case2049.rowBlock00041=true
              exact block_00041
            ·
              have he : b=42 := by omega
              subst b
              change blockCheck caseLookup (64*42) Case2049.rowBlock00042=true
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
            change blockCheck caseLookup (64*43) Case2049.rowBlock00043=true
            exact block_00043
          ·
            by_cases h45 : b<45
            ·
              have he : b=44 := by omega
              subst b
              change blockCheck caseLookup (64*44) Case2049.rowBlock00044=true
              exact block_00044
            ·
              have he : b=45 := by omega
              subst b
              change blockCheck caseLookup (64*45) Case2049.rowBlock00045=true
              exact block_00045
        ·
          by_cases h48 : b<48
          ·
            by_cases h47 : b<47
            ·
              have he : b=46 := by omega
              subst b
              change blockCheck caseLookup (64*46) Case2049.rowBlock00046=true
              exact block_00046
            ·
              have he : b=47 := by omega
              subst b
              change blockCheck caseLookup (64*47) Case2049.rowBlock00047=true
              exact block_00047
          ·
            by_cases h49 : b<49
            ·
              have he : b=48 := by omega
              subst b
              change blockCheck caseLookup (64*48) Case2049.rowBlock00048=true
              exact block_00048
            ·
              have he : b=49 := by omega
              subst b
              change blockCheck caseLookup (64*49) Case2049.rowBlock00049=true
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
              change blockCheck caseLookup (64*50) Case2049.rowBlock00050=true
              exact block_00050
            ·
              have he : b=51 := by omega
              subst b
              change blockCheck caseLookup (64*51) Case2049.rowBlock00051=true
              exact block_00051
          ·
            by_cases h53 : b<53
            ·
              have he : b=52 := by omega
              subst b
              change blockCheck caseLookup (64*52) Case2049.rowBlock00052=true
              exact block_00052
            ·
              have he : b=53 := by omega
              subst b
              change blockCheck caseLookup (64*53) Case2049.rowBlock00053=true
              exact block_00053
        ·
          by_cases h56 : b<56
          ·
            by_cases h55 : b<55
            ·
              have he : b=54 := by omega
              subst b
              change blockCheck caseLookup (64*54) Case2049.rowBlock00054=true
              exact block_00054
            ·
              have he : b=55 := by omega
              subst b
              change blockCheck caseLookup (64*55) Case2049.rowBlock00055=true
              exact block_00055
          ·
            by_cases h57 : b<57
            ·
              have he : b=56 := by omega
              subst b
              change blockCheck caseLookup (64*56) Case2049.rowBlock00056=true
              exact block_00056
            ·
              have he : b=57 := by omega
              subst b
              change blockCheck caseLookup (64*57) Case2049.rowBlock00057=true
              exact block_00057
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2049.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2049.nodeCount Case2049.getRow Case2049.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2049.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2049.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2049.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2049
namespace TanukiP62.OutputGraphBranchCover.SplitCase2050
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2050.nodeCount Case2050.getRow Case2050.getWeight
theorem root_bound : Case2050.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2050.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2050.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2050.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2050.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2050.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2050.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2050.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2050.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2050.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case2050.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case2050.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case2050.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case2050.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case2050.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case2050.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case2050.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case2050.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case2050.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case2050.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case2050.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case2050.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case2050.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case2050.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case2050.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case2050.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case2050.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case2050.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case2050.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case2050.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case2050.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case2050.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case2050.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case2050.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case2050.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case2050.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case2050.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem block_00031 : blockCheck caseLookup 1984 Case2050.rowBlock00031=true := by decide +kernel
#print axioms block_00031
theorem block_00032 : blockCheck caseLookup 2048 Case2050.rowBlock00032=true := by decide +kernel
#print axioms block_00032
theorem block_00033 : blockCheck caseLookup 2112 Case2050.rowBlock00033=true := by decide +kernel
#print axioms block_00033
theorem block_00034 : blockCheck caseLookup 2176 Case2050.rowBlock00034=true := by decide +kernel
#print axioms block_00034
theorem block_00035 : blockCheck caseLookup 2240 Case2050.rowBlock00035=true := by decide +kernel
#print axioms block_00035
theorem block_00036 : blockCheck caseLookup 2304 Case2050.rowBlock00036=true := by decide +kernel
#print axioms block_00036
theorem block_00037 : blockCheck caseLookup 2368 Case2050.rowBlock00037=true := by decide +kernel
#print axioms block_00037
theorem block_00038 : blockCheck caseLookup 2432 Case2050.rowBlock00038=true := by decide +kernel
#print axioms block_00038
theorem block_00039 : blockCheck caseLookup 2496 Case2050.rowBlock00039=true := by decide +kernel
#print axioms block_00039
theorem block_00040 : blockCheck caseLookup 2560 Case2050.rowBlock00040=true := by decide +kernel
#print axioms block_00040
theorem block_00041 : blockCheck caseLookup 2624 Case2050.rowBlock00041=true := by decide +kernel
#print axioms block_00041
theorem block_00042 : blockCheck caseLookup 2688 Case2050.rowBlock00042=true := by decide +kernel
#print axioms block_00042
theorem block_00043 : blockCheck caseLookup 2752 Case2050.rowBlock00043=true := by decide +kernel
#print axioms block_00043
theorem block_00044 : blockCheck caseLookup 2816 Case2050.rowBlock00044=true := by decide +kernel
#print axioms block_00044
theorem block_00045 : blockCheck caseLookup 2880 Case2050.rowBlock00045=true := by decide +kernel
#print axioms block_00045
theorem block_00046 : blockCheck caseLookup 2944 Case2050.rowBlock00046=true := by decide +kernel
#print axioms block_00046
theorem block_00047 : blockCheck caseLookup 3008 Case2050.rowBlock00047=true := by decide +kernel
#print axioms block_00047
theorem block_00048 : blockCheck caseLookup 3072 Case2050.rowBlock00048=true := by decide +kernel
#print axioms block_00048
theorem block_00049 : blockCheck caseLookup 3136 Case2050.rowBlock00049=true := by decide +kernel
#print axioms block_00049
theorem block_00050 : blockCheck caseLookup 3200 Case2050.rowBlock00050=true := by decide +kernel
#print axioms block_00050
theorem block_00051 : blockCheck caseLookup 3264 Case2050.rowBlock00051=true := by decide +kernel
#print axioms block_00051
theorem block_00052 : blockCheck caseLookup 3328 Case2050.rowBlock00052=true := by decide +kernel
#print axioms block_00052
theorem block_00053 : blockCheck caseLookup 3392 Case2050.rowBlock00053=true := by decide +kernel
#print axioms block_00053
theorem block_00054 : blockCheck caseLookup 3456 Case2050.rowBlock00054=true := by decide +kernel
#print axioms block_00054
theorem block_00055 : blockCheck caseLookup 3520 Case2050.rowBlock00055=true := by decide +kernel
#print axioms block_00055
theorem block_00056 : blockCheck caseLookup 3584 Case2050.rowBlock00056=true := by decide +kernel
#print axioms block_00056
theorem block_00057 : blockCheck caseLookup 3648 Case2050.rowBlock00057=true := by decide +kernel
#print axioms block_00057
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2050.rowBlock b)=true := by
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
            change blockCheck caseLookup (64*0) Case2050.rowBlock00000=true
            exact block_00000
          ·
            by_cases h2 : b<2
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck caseLookup (64*1) Case2050.rowBlock00001=true
              exact block_00001
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck caseLookup (64*2) Case2050.rowBlock00002=true
              exact block_00002
        ·
          by_cases h5 : b<5
          ·
            by_cases h4 : b<4
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck caseLookup (64*3) Case2050.rowBlock00003=true
              exact block_00003
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck caseLookup (64*4) Case2050.rowBlock00004=true
              exact block_00004
          ·
            by_cases h6 : b<6
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck caseLookup (64*5) Case2050.rowBlock00005=true
              exact block_00005
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck caseLookup (64*6) Case2050.rowBlock00006=true
              exact block_00006
      ·
        by_cases h10 : b<10
        ·
          by_cases h8 : b<8
          ·
            have he : b=7 := by omega
            subst b
            change blockCheck caseLookup (64*7) Case2050.rowBlock00007=true
            exact block_00007
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck caseLookup (64*8) Case2050.rowBlock00008=true
              exact block_00008
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck caseLookup (64*9) Case2050.rowBlock00009=true
              exact block_00009
        ·
          by_cases h12 : b<12
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck caseLookup (64*10) Case2050.rowBlock00010=true
              exact block_00010
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck caseLookup (64*11) Case2050.rowBlock00011=true
              exact block_00011
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck caseLookup (64*12) Case2050.rowBlock00012=true
              exact block_00012
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck caseLookup (64*13) Case2050.rowBlock00013=true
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
            change blockCheck caseLookup (64*14) Case2050.rowBlock00014=true
            exact block_00014
          ·
            by_cases h16 : b<16
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck caseLookup (64*15) Case2050.rowBlock00015=true
              exact block_00015
            ·
              have he : b=16 := by omega
              subst b
              change blockCheck caseLookup (64*16) Case2050.rowBlock00016=true
              exact block_00016
        ·
          by_cases h19 : b<19
          ·
            by_cases h18 : b<18
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck caseLookup (64*17) Case2050.rowBlock00017=true
              exact block_00017
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck caseLookup (64*18) Case2050.rowBlock00018=true
              exact block_00018
          ·
            by_cases h20 : b<20
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck caseLookup (64*19) Case2050.rowBlock00019=true
              exact block_00019
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck caseLookup (64*20) Case2050.rowBlock00020=true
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
              change blockCheck caseLookup (64*21) Case2050.rowBlock00021=true
              exact block_00021
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck caseLookup (64*22) Case2050.rowBlock00022=true
              exact block_00022
          ·
            by_cases h24 : b<24
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck caseLookup (64*23) Case2050.rowBlock00023=true
              exact block_00023
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck caseLookup (64*24) Case2050.rowBlock00024=true
              exact block_00024
        ·
          by_cases h27 : b<27
          ·
            by_cases h26 : b<26
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck caseLookup (64*25) Case2050.rowBlock00025=true
              exact block_00025
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck caseLookup (64*26) Case2050.rowBlock00026=true
              exact block_00026
          ·
            by_cases h28 : b<28
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck caseLookup (64*27) Case2050.rowBlock00027=true
              exact block_00027
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck caseLookup (64*28) Case2050.rowBlock00028=true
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
            change blockCheck caseLookup (64*29) Case2050.rowBlock00029=true
            exact block_00029
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck caseLookup (64*30) Case2050.rowBlock00030=true
              exact block_00030
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck caseLookup (64*31) Case2050.rowBlock00031=true
              exact block_00031
        ·
          by_cases h34 : b<34
          ·
            by_cases h33 : b<33
            ·
              have he : b=32 := by omega
              subst b
              change blockCheck caseLookup (64*32) Case2050.rowBlock00032=true
              exact block_00032
            ·
              have he : b=33 := by omega
              subst b
              change blockCheck caseLookup (64*33) Case2050.rowBlock00033=true
              exact block_00033
          ·
            by_cases h35 : b<35
            ·
              have he : b=34 := by omega
              subst b
              change blockCheck caseLookup (64*34) Case2050.rowBlock00034=true
              exact block_00034
            ·
              have he : b=35 := by omega
              subst b
              change blockCheck caseLookup (64*35) Case2050.rowBlock00035=true
              exact block_00035
      ·
        by_cases h39 : b<39
        ·
          by_cases h37 : b<37
          ·
            have he : b=36 := by omega
            subst b
            change blockCheck caseLookup (64*36) Case2050.rowBlock00036=true
            exact block_00036
          ·
            by_cases h38 : b<38
            ·
              have he : b=37 := by omega
              subst b
              change blockCheck caseLookup (64*37) Case2050.rowBlock00037=true
              exact block_00037
            ·
              have he : b=38 := by omega
              subst b
              change blockCheck caseLookup (64*38) Case2050.rowBlock00038=true
              exact block_00038
        ·
          by_cases h41 : b<41
          ·
            by_cases h40 : b<40
            ·
              have he : b=39 := by omega
              subst b
              change blockCheck caseLookup (64*39) Case2050.rowBlock00039=true
              exact block_00039
            ·
              have he : b=40 := by omega
              subst b
              change blockCheck caseLookup (64*40) Case2050.rowBlock00040=true
              exact block_00040
          ·
            by_cases h42 : b<42
            ·
              have he : b=41 := by omega
              subst b
              change blockCheck caseLookup (64*41) Case2050.rowBlock00041=true
              exact block_00041
            ·
              have he : b=42 := by omega
              subst b
              change blockCheck caseLookup (64*42) Case2050.rowBlock00042=true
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
            change blockCheck caseLookup (64*43) Case2050.rowBlock00043=true
            exact block_00043
          ·
            by_cases h45 : b<45
            ·
              have he : b=44 := by omega
              subst b
              change blockCheck caseLookup (64*44) Case2050.rowBlock00044=true
              exact block_00044
            ·
              have he : b=45 := by omega
              subst b
              change blockCheck caseLookup (64*45) Case2050.rowBlock00045=true
              exact block_00045
        ·
          by_cases h48 : b<48
          ·
            by_cases h47 : b<47
            ·
              have he : b=46 := by omega
              subst b
              change blockCheck caseLookup (64*46) Case2050.rowBlock00046=true
              exact block_00046
            ·
              have he : b=47 := by omega
              subst b
              change blockCheck caseLookup (64*47) Case2050.rowBlock00047=true
              exact block_00047
          ·
            by_cases h49 : b<49
            ·
              have he : b=48 := by omega
              subst b
              change blockCheck caseLookup (64*48) Case2050.rowBlock00048=true
              exact block_00048
            ·
              have he : b=49 := by omega
              subst b
              change blockCheck caseLookup (64*49) Case2050.rowBlock00049=true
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
              change blockCheck caseLookup (64*50) Case2050.rowBlock00050=true
              exact block_00050
            ·
              have he : b=51 := by omega
              subst b
              change blockCheck caseLookup (64*51) Case2050.rowBlock00051=true
              exact block_00051
          ·
            by_cases h53 : b<53
            ·
              have he : b=52 := by omega
              subst b
              change blockCheck caseLookup (64*52) Case2050.rowBlock00052=true
              exact block_00052
            ·
              have he : b=53 := by omega
              subst b
              change blockCheck caseLookup (64*53) Case2050.rowBlock00053=true
              exact block_00053
        ·
          by_cases h56 : b<56
          ·
            by_cases h55 : b<55
            ·
              have he : b=54 := by omega
              subst b
              change blockCheck caseLookup (64*54) Case2050.rowBlock00054=true
              exact block_00054
            ·
              have he : b=55 := by omega
              subst b
              change blockCheck caseLookup (64*55) Case2050.rowBlock00055=true
              exact block_00055
          ·
            by_cases h57 : b<57
            ·
              have he : b=56 := by omega
              subst b
              change blockCheck caseLookup (64*56) Case2050.rowBlock00056=true
              exact block_00056
            ·
              have he : b=57 := by omega
              subst b
              change blockCheck caseLookup (64*57) Case2050.rowBlock00057=true
              exact block_00057
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2050.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2050.nodeCount Case2050.getRow Case2050.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2050.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2050.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2050.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2050
namespace TanukiP62.OutputGraphBranchCover.SplitCase2051
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2051.nodeCount Case2051.getRow Case2051.getWeight
theorem root_bound : Case2051.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2051.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2051.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2051.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2051.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2051.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2051.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2051.rowBlock b)=true := by
  change b<1 at hb
  have he : b=0 := by omega
  subst b
  change blockCheck caseLookup (64*0) Case2051.rowBlock00000=true
  exact block_00000
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2051.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2051.nodeCount Case2051.getRow Case2051.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2051.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2051.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2051.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2051
namespace TanukiP62.OutputGraphBranchCover.SplitCase2052
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2052.nodeCount Case2052.getRow Case2052.getWeight
theorem root_bound : Case2052.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2052.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2052.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2052.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2052.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2052.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2052.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2052.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2052.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2052.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case2052.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case2052.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case2052.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case2052.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case2052.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case2052.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case2052.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case2052.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case2052.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case2052.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case2052.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case2052.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case2052.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case2052.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case2052.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case2052.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case2052.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case2052.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case2052.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case2052.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case2052.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case2052.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case2052.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case2052.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case2052.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case2052.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case2052.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem block_00031 : blockCheck caseLookup 1984 Case2052.rowBlock00031=true := by decide +kernel
#print axioms block_00031
theorem block_00032 : blockCheck caseLookup 2048 Case2052.rowBlock00032=true := by decide +kernel
#print axioms block_00032
theorem block_00033 : blockCheck caseLookup 2112 Case2052.rowBlock00033=true := by decide +kernel
#print axioms block_00033
theorem block_00034 : blockCheck caseLookup 2176 Case2052.rowBlock00034=true := by decide +kernel
#print axioms block_00034
theorem block_00035 : blockCheck caseLookup 2240 Case2052.rowBlock00035=true := by decide +kernel
#print axioms block_00035
theorem block_00036 : blockCheck caseLookup 2304 Case2052.rowBlock00036=true := by decide +kernel
#print axioms block_00036
theorem block_00037 : blockCheck caseLookup 2368 Case2052.rowBlock00037=true := by decide +kernel
#print axioms block_00037
theorem block_00038 : blockCheck caseLookup 2432 Case2052.rowBlock00038=true := by decide +kernel
#print axioms block_00038
theorem block_00039 : blockCheck caseLookup 2496 Case2052.rowBlock00039=true := by decide +kernel
#print axioms block_00039
theorem block_00040 : blockCheck caseLookup 2560 Case2052.rowBlock00040=true := by decide +kernel
#print axioms block_00040
theorem block_00041 : blockCheck caseLookup 2624 Case2052.rowBlock00041=true := by decide +kernel
#print axioms block_00041
theorem block_00042 : blockCheck caseLookup 2688 Case2052.rowBlock00042=true := by decide +kernel
#print axioms block_00042
theorem block_00043 : blockCheck caseLookup 2752 Case2052.rowBlock00043=true := by decide +kernel
#print axioms block_00043
theorem block_00044 : blockCheck caseLookup 2816 Case2052.rowBlock00044=true := by decide +kernel
#print axioms block_00044
theorem block_00045 : blockCheck caseLookup 2880 Case2052.rowBlock00045=true := by decide +kernel
#print axioms block_00045
theorem block_00046 : blockCheck caseLookup 2944 Case2052.rowBlock00046=true := by decide +kernel
#print axioms block_00046
theorem block_00047 : blockCheck caseLookup 3008 Case2052.rowBlock00047=true := by decide +kernel
#print axioms block_00047
theorem block_00048 : blockCheck caseLookup 3072 Case2052.rowBlock00048=true := by decide +kernel
#print axioms block_00048
theorem block_00049 : blockCheck caseLookup 3136 Case2052.rowBlock00049=true := by decide +kernel
#print axioms block_00049
theorem block_00050 : blockCheck caseLookup 3200 Case2052.rowBlock00050=true := by decide +kernel
#print axioms block_00050
theorem block_00051 : blockCheck caseLookup 3264 Case2052.rowBlock00051=true := by decide +kernel
#print axioms block_00051
theorem block_00052 : blockCheck caseLookup 3328 Case2052.rowBlock00052=true := by decide +kernel
#print axioms block_00052
theorem block_00053 : blockCheck caseLookup 3392 Case2052.rowBlock00053=true := by decide +kernel
#print axioms block_00053
theorem block_00054 : blockCheck caseLookup 3456 Case2052.rowBlock00054=true := by decide +kernel
#print axioms block_00054
theorem block_00055 : blockCheck caseLookup 3520 Case2052.rowBlock00055=true := by decide +kernel
#print axioms block_00055
theorem block_00056 : blockCheck caseLookup 3584 Case2052.rowBlock00056=true := by decide +kernel
#print axioms block_00056
theorem block_00057 : blockCheck caseLookup 3648 Case2052.rowBlock00057=true := by decide +kernel
#print axioms block_00057
theorem block_00058 : blockCheck caseLookup 3712 Case2052.rowBlock00058=true := by decide +kernel
#print axioms block_00058
theorem block_00059 : blockCheck caseLookup 3776 Case2052.rowBlock00059=true := by decide +kernel
#print axioms block_00059
theorem block_00060 : blockCheck caseLookup 3840 Case2052.rowBlock00060=true := by decide +kernel
#print axioms block_00060
theorem block_00061 : blockCheck caseLookup 3904 Case2052.rowBlock00061=true := by decide +kernel
#print axioms block_00061
theorem block_00062 : blockCheck caseLookup 3968 Case2052.rowBlock00062=true := by decide +kernel
#print axioms block_00062
theorem block_00063 : blockCheck caseLookup 4032 Case2052.rowBlock00063=true := by decide +kernel
#print axioms block_00063
theorem block_00064 : blockCheck caseLookup 4096 Case2052.rowBlock00064=true := by decide +kernel
#print axioms block_00064
theorem block_00065 : blockCheck caseLookup 4160 Case2052.rowBlock00065=true := by decide +kernel
#print axioms block_00065
theorem block_00066 : blockCheck caseLookup 4224 Case2052.rowBlock00066=true := by decide +kernel
#print axioms block_00066
theorem block_00067 : blockCheck caseLookup 4288 Case2052.rowBlock00067=true := by decide +kernel
#print axioms block_00067
theorem block_00068 : blockCheck caseLookup 4352 Case2052.rowBlock00068=true := by decide +kernel
#print axioms block_00068
theorem block_00069 : blockCheck caseLookup 4416 Case2052.rowBlock00069=true := by decide +kernel
#print axioms block_00069
theorem block_00070 : blockCheck caseLookup 4480 Case2052.rowBlock00070=true := by decide +kernel
#print axioms block_00070
theorem block_00071 : blockCheck caseLookup 4544 Case2052.rowBlock00071=true := by decide +kernel
#print axioms block_00071
theorem block_00072 : blockCheck caseLookup 4608 Case2052.rowBlock00072=true := by decide +kernel
#print axioms block_00072
theorem block_00073 : blockCheck caseLookup 4672 Case2052.rowBlock00073=true := by decide +kernel
#print axioms block_00073
theorem block_00074 : blockCheck caseLookup 4736 Case2052.rowBlock00074=true := by decide +kernel
#print axioms block_00074
theorem block_00075 : blockCheck caseLookup 4800 Case2052.rowBlock00075=true := by decide +kernel
#print axioms block_00075
theorem block_00076 : blockCheck caseLookup 4864 Case2052.rowBlock00076=true := by decide +kernel
#print axioms block_00076
theorem block_00077 : blockCheck caseLookup 4928 Case2052.rowBlock00077=true := by decide +kernel
#print axioms block_00077
theorem block_00078 : blockCheck caseLookup 4992 Case2052.rowBlock00078=true := by decide +kernel
#print axioms block_00078
theorem block_00079 : blockCheck caseLookup 5056 Case2052.rowBlock00079=true := by decide +kernel
#print axioms block_00079
theorem block_00080 : blockCheck caseLookup 5120 Case2052.rowBlock00080=true := by decide +kernel
#print axioms block_00080
theorem block_00081 : blockCheck caseLookup 5184 Case2052.rowBlock00081=true := by decide +kernel
#print axioms block_00081
theorem block_00082 : blockCheck caseLookup 5248 Case2052.rowBlock00082=true := by decide +kernel
#print axioms block_00082
theorem block_00083 : blockCheck caseLookup 5312 Case2052.rowBlock00083=true := by decide +kernel
#print axioms block_00083
theorem block_00084 : blockCheck caseLookup 5376 Case2052.rowBlock00084=true := by decide +kernel
#print axioms block_00084
theorem block_00085 : blockCheck caseLookup 5440 Case2052.rowBlock00085=true := by decide +kernel
#print axioms block_00085
theorem block_00086 : blockCheck caseLookup 5504 Case2052.rowBlock00086=true := by decide +kernel
#print axioms block_00086
theorem block_00087 : blockCheck caseLookup 5568 Case2052.rowBlock00087=true := by decide +kernel
#print axioms block_00087
theorem block_00088 : blockCheck caseLookup 5632 Case2052.rowBlock00088=true := by decide +kernel
#print axioms block_00088
theorem block_00089 : blockCheck caseLookup 5696 Case2052.rowBlock00089=true := by decide +kernel
#print axioms block_00089
theorem block_00090 : blockCheck caseLookup 5760 Case2052.rowBlock00090=true := by decide +kernel
#print axioms block_00090
theorem block_00091 : blockCheck caseLookup 5824 Case2052.rowBlock00091=true := by decide +kernel
#print axioms block_00091
theorem block_00092 : blockCheck caseLookup 5888 Case2052.rowBlock00092=true := by decide +kernel
#print axioms block_00092
theorem block_00093 : blockCheck caseLookup 5952 Case2052.rowBlock00093=true := by decide +kernel
#print axioms block_00093
theorem block_00094 : blockCheck caseLookup 6016 Case2052.rowBlock00094=true := by decide +kernel
#print axioms block_00094
theorem block_00095 : blockCheck caseLookup 6080 Case2052.rowBlock00095=true := by decide +kernel
#print axioms block_00095
theorem block_00096 : blockCheck caseLookup 6144 Case2052.rowBlock00096=true := by decide +kernel
#print axioms block_00096
theorem block_00097 : blockCheck caseLookup 6208 Case2052.rowBlock00097=true := by decide +kernel
#print axioms block_00097
theorem block_00098 : blockCheck caseLookup 6272 Case2052.rowBlock00098=true := by decide +kernel
#print axioms block_00098
theorem block_00099 : blockCheck caseLookup 6336 Case2052.rowBlock00099=true := by decide +kernel
#print axioms block_00099
theorem block_00100 : blockCheck caseLookup 6400 Case2052.rowBlock00100=true := by decide +kernel
#print axioms block_00100
theorem block_00101 : blockCheck caseLookup 6464 Case2052.rowBlock00101=true := by decide +kernel
#print axioms block_00101
theorem block_00102 : blockCheck caseLookup 6528 Case2052.rowBlock00102=true := by decide +kernel
#print axioms block_00102
theorem block_00103 : blockCheck caseLookup 6592 Case2052.rowBlock00103=true := by decide +kernel
#print axioms block_00103
theorem block_00104 : blockCheck caseLookup 6656 Case2052.rowBlock00104=true := by decide +kernel
#print axioms block_00104
theorem block_00105 : blockCheck caseLookup 6720 Case2052.rowBlock00105=true := by decide +kernel
#print axioms block_00105
theorem block_00106 : blockCheck caseLookup 6784 Case2052.rowBlock00106=true := by decide +kernel
#print axioms block_00106
theorem block_00107 : blockCheck caseLookup 6848 Case2052.rowBlock00107=true := by decide +kernel
#print axioms block_00107
theorem block_00108 : blockCheck caseLookup 6912 Case2052.rowBlock00108=true := by decide +kernel
#print axioms block_00108
theorem block_00109 : blockCheck caseLookup 6976 Case2052.rowBlock00109=true := by decide +kernel
#print axioms block_00109
theorem block_00110 : blockCheck caseLookup 7040 Case2052.rowBlock00110=true := by decide +kernel
#print axioms block_00110
theorem block_00111 : blockCheck caseLookup 7104 Case2052.rowBlock00111=true := by decide +kernel
#print axioms block_00111
theorem block_00112 : blockCheck caseLookup 7168 Case2052.rowBlock00112=true := by decide +kernel
#print axioms block_00112
theorem block_00113 : blockCheck caseLookup 7232 Case2052.rowBlock00113=true := by decide +kernel
#print axioms block_00113
theorem block_00114 : blockCheck caseLookup 7296 Case2052.rowBlock00114=true := by decide +kernel
#print axioms block_00114
theorem block_00115 : blockCheck caseLookup 7360 Case2052.rowBlock00115=true := by decide +kernel
#print axioms block_00115
theorem block_00116 : blockCheck caseLookup 7424 Case2052.rowBlock00116=true := by decide +kernel
#print axioms block_00116
theorem block_00117 : blockCheck caseLookup 7488 Case2052.rowBlock00117=true := by decide +kernel
#print axioms block_00117
theorem block_00118 : blockCheck caseLookup 7552 Case2052.rowBlock00118=true := by decide +kernel
#print axioms block_00118
theorem block_00119 : blockCheck caseLookup 7616 Case2052.rowBlock00119=true := by decide +kernel
#print axioms block_00119
theorem block_00120 : blockCheck caseLookup 7680 Case2052.rowBlock00120=true := by decide +kernel
#print axioms block_00120
theorem block_00121 : blockCheck caseLookup 7744 Case2052.rowBlock00121=true := by decide +kernel
#print axioms block_00121
theorem block_00122 : blockCheck caseLookup 7808 Case2052.rowBlock00122=true := by decide +kernel
#print axioms block_00122
theorem block_00123 : blockCheck caseLookup 7872 Case2052.rowBlock00123=true := by decide +kernel
#print axioms block_00123
theorem block_00124 : blockCheck caseLookup 7936 Case2052.rowBlock00124=true := by decide +kernel
#print axioms block_00124
theorem block_00125 : blockCheck caseLookup 8000 Case2052.rowBlock00125=true := by decide +kernel
#print axioms block_00125
theorem block_00126 : blockCheck caseLookup 8064 Case2052.rowBlock00126=true := by decide +kernel
#print axioms block_00126
theorem block_00127 : blockCheck caseLookup 8128 Case2052.rowBlock00127=true := by decide +kernel
#print axioms block_00127
theorem block_00128 : blockCheck caseLookup 8192 Case2052.rowBlock00128=true := by decide +kernel
#print axioms block_00128
theorem block_00129 : blockCheck caseLookup 8256 Case2052.rowBlock00129=true := by decide +kernel
#print axioms block_00129
theorem block_00130 : blockCheck caseLookup 8320 Case2052.rowBlock00130=true := by decide +kernel
#print axioms block_00130
theorem block_00131 : blockCheck caseLookup 8384 Case2052.rowBlock00131=true := by decide +kernel
#print axioms block_00131
theorem block_00132 : blockCheck caseLookup 8448 Case2052.rowBlock00132=true := by decide +kernel
#print axioms block_00132
theorem block_00133 : blockCheck caseLookup 8512 Case2052.rowBlock00133=true := by decide +kernel
#print axioms block_00133
theorem block_00134 : blockCheck caseLookup 8576 Case2052.rowBlock00134=true := by decide +kernel
#print axioms block_00134
theorem block_00135 : blockCheck caseLookup 8640 Case2052.rowBlock00135=true := by decide +kernel
#print axioms block_00135
theorem block_00136 : blockCheck caseLookup 8704 Case2052.rowBlock00136=true := by decide +kernel
#print axioms block_00136
theorem block_00137 : blockCheck caseLookup 8768 Case2052.rowBlock00137=true := by decide +kernel
#print axioms block_00137
theorem block_00138 : blockCheck caseLookup 8832 Case2052.rowBlock00138=true := by decide +kernel
#print axioms block_00138
theorem block_00139 : blockCheck caseLookup 8896 Case2052.rowBlock00139=true := by decide +kernel
#print axioms block_00139
theorem block_00140 : blockCheck caseLookup 8960 Case2052.rowBlock00140=true := by decide +kernel
#print axioms block_00140
theorem block_00141 : blockCheck caseLookup 9024 Case2052.rowBlock00141=true := by decide +kernel
#print axioms block_00141
theorem block_00142 : blockCheck caseLookup 9088 Case2052.rowBlock00142=true := by decide +kernel
#print axioms block_00142
theorem block_00143 : blockCheck caseLookup 9152 Case2052.rowBlock00143=true := by decide +kernel
#print axioms block_00143
theorem block_00144 : blockCheck caseLookup 9216 Case2052.rowBlock00144=true := by decide +kernel
#print axioms block_00144
theorem block_00145 : blockCheck caseLookup 9280 Case2052.rowBlock00145=true := by decide +kernel
#print axioms block_00145
theorem block_00146 : blockCheck caseLookup 9344 Case2052.rowBlock00146=true := by decide +kernel
#print axioms block_00146
theorem block_00147 : blockCheck caseLookup 9408 Case2052.rowBlock00147=true := by decide +kernel
#print axioms block_00147
theorem block_00148 : blockCheck caseLookup 9472 Case2052.rowBlock00148=true := by decide +kernel
#print axioms block_00148
theorem block_00149 : blockCheck caseLookup 9536 Case2052.rowBlock00149=true := by decide +kernel
#print axioms block_00149
theorem block_00150 : blockCheck caseLookup 9600 Case2052.rowBlock00150=true := by decide +kernel
#print axioms block_00150
theorem block_00151 : blockCheck caseLookup 9664 Case2052.rowBlock00151=true := by decide +kernel
#print axioms block_00151
theorem block_00152 : blockCheck caseLookup 9728 Case2052.rowBlock00152=true := by decide +kernel
#print axioms block_00152
theorem block_00153 : blockCheck caseLookup 9792 Case2052.rowBlock00153=true := by decide +kernel
#print axioms block_00153
theorem block_00154 : blockCheck caseLookup 9856 Case2052.rowBlock00154=true := by decide +kernel
#print axioms block_00154
theorem block_00155 : blockCheck caseLookup 9920 Case2052.rowBlock00155=true := by decide +kernel
#print axioms block_00155
theorem block_00156 : blockCheck caseLookup 9984 Case2052.rowBlock00156=true := by decide +kernel
#print axioms block_00156
theorem block_00157 : blockCheck caseLookup 10048 Case2052.rowBlock00157=true := by decide +kernel
#print axioms block_00157
theorem block_00158 : blockCheck caseLookup 10112 Case2052.rowBlock00158=true := by decide +kernel
#print axioms block_00158
theorem block_00159 : blockCheck caseLookup 10176 Case2052.rowBlock00159=true := by decide +kernel
#print axioms block_00159
theorem block_00160 : blockCheck caseLookup 10240 Case2052.rowBlock00160=true := by decide +kernel
#print axioms block_00160
theorem block_00161 : blockCheck caseLookup 10304 Case2052.rowBlock00161=true := by decide +kernel
#print axioms block_00161
theorem block_00162 : blockCheck caseLookup 10368 Case2052.rowBlock00162=true := by decide +kernel
#print axioms block_00162
theorem block_00163 : blockCheck caseLookup 10432 Case2052.rowBlock00163=true := by decide +kernel
#print axioms block_00163
theorem block_00164 : blockCheck caseLookup 10496 Case2052.rowBlock00164=true := by decide +kernel
#print axioms block_00164
theorem block_00165 : blockCheck caseLookup 10560 Case2052.rowBlock00165=true := by decide +kernel
#print axioms block_00165
theorem block_00166 : blockCheck caseLookup 10624 Case2052.rowBlock00166=true := by decide +kernel
#print axioms block_00166
theorem block_00167 : blockCheck caseLookup 10688 Case2052.rowBlock00167=true := by decide +kernel
#print axioms block_00167
theorem block_00168 : blockCheck caseLookup 10752 Case2052.rowBlock00168=true := by decide +kernel
#print axioms block_00168
theorem block_00169 : blockCheck caseLookup 10816 Case2052.rowBlock00169=true := by decide +kernel
#print axioms block_00169
theorem block_00170 : blockCheck caseLookup 10880 Case2052.rowBlock00170=true := by decide +kernel
#print axioms block_00170
theorem block_00171 : blockCheck caseLookup 10944 Case2052.rowBlock00171=true := by decide +kernel
#print axioms block_00171
theorem block_00172 : blockCheck caseLookup 11008 Case2052.rowBlock00172=true := by decide +kernel
#print axioms block_00172
theorem block_00173 : blockCheck caseLookup 11072 Case2052.rowBlock00173=true := by decide +kernel
#print axioms block_00173
theorem block_00174 : blockCheck caseLookup 11136 Case2052.rowBlock00174=true := by decide +kernel
#print axioms block_00174
theorem block_00175 : blockCheck caseLookup 11200 Case2052.rowBlock00175=true := by decide +kernel
#print axioms block_00175
theorem block_00176 : blockCheck caseLookup 11264 Case2052.rowBlock00176=true := by decide +kernel
#print axioms block_00176
theorem block_00177 : blockCheck caseLookup 11328 Case2052.rowBlock00177=true := by decide +kernel
#print axioms block_00177
theorem block_00178 : blockCheck caseLookup 11392 Case2052.rowBlock00178=true := by decide +kernel
#print axioms block_00178
theorem block_00179 : blockCheck caseLookup 11456 Case2052.rowBlock00179=true := by decide +kernel
#print axioms block_00179
theorem block_00180 : blockCheck caseLookup 11520 Case2052.rowBlock00180=true := by decide +kernel
#print axioms block_00180
theorem block_00181 : blockCheck caseLookup 11584 Case2052.rowBlock00181=true := by decide +kernel
#print axioms block_00181
theorem block_00182 : blockCheck caseLookup 11648 Case2052.rowBlock00182=true := by decide +kernel
#print axioms block_00182
theorem block_00183 : blockCheck caseLookup 11712 Case2052.rowBlock00183=true := by decide +kernel
#print axioms block_00183
theorem block_00184 : blockCheck caseLookup 11776 Case2052.rowBlock00184=true := by decide +kernel
#print axioms block_00184
theorem block_00185 : blockCheck caseLookup 11840 Case2052.rowBlock00185=true := by decide +kernel
#print axioms block_00185
theorem block_00186 : blockCheck caseLookup 11904 Case2052.rowBlock00186=true := by decide +kernel
#print axioms block_00186
theorem block_00187 : blockCheck caseLookup 11968 Case2052.rowBlock00187=true := by decide +kernel
#print axioms block_00187
theorem block_00188 : blockCheck caseLookup 12032 Case2052.rowBlock00188=true := by decide +kernel
#print axioms block_00188
theorem block_00189 : blockCheck caseLookup 12096 Case2052.rowBlock00189=true := by decide +kernel
#print axioms block_00189
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2052.rowBlock b)=true := by
  change b<190 at hb
  by_cases h95 : b<95
  ·
    by_cases h47 : b<47
    ·
      by_cases h23 : b<23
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
                change blockCheck caseLookup (64*0) Case2052.rowBlock00000=true
                exact block_00000
              ·
                have he : b=1 := by omega
                subst b
                change blockCheck caseLookup (64*1) Case2052.rowBlock00001=true
                exact block_00001
            ·
              by_cases h3 : b<3
              ·
                have he : b=2 := by omega
                subst b
                change blockCheck caseLookup (64*2) Case2052.rowBlock00002=true
                exact block_00002
              ·
                by_cases h4 : b<4
                ·
                  have he : b=3 := by omega
                  subst b
                  change blockCheck caseLookup (64*3) Case2052.rowBlock00003=true
                  exact block_00003
                ·
                  have he : b=4 := by omega
                  subst b
                  change blockCheck caseLookup (64*4) Case2052.rowBlock00004=true
                  exact block_00004
          ·
            by_cases h8 : b<8
            ·
              by_cases h6 : b<6
              ·
                have he : b=5 := by omega
                subst b
                change blockCheck caseLookup (64*5) Case2052.rowBlock00005=true
                exact block_00005
              ·
                by_cases h7 : b<7
                ·
                  have he : b=6 := by omega
                  subst b
                  change blockCheck caseLookup (64*6) Case2052.rowBlock00006=true
                  exact block_00006
                ·
                  have he : b=7 := by omega
                  subst b
                  change blockCheck caseLookup (64*7) Case2052.rowBlock00007=true
                  exact block_00007
            ·
              by_cases h9 : b<9
              ·
                have he : b=8 := by omega
                subst b
                change blockCheck caseLookup (64*8) Case2052.rowBlock00008=true
                exact block_00008
              ·
                by_cases h10 : b<10
                ·
                  have he : b=9 := by omega
                  subst b
                  change blockCheck caseLookup (64*9) Case2052.rowBlock00009=true
                  exact block_00009
                ·
                  have he : b=10 := by omega
                  subst b
                  change blockCheck caseLookup (64*10) Case2052.rowBlock00010=true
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
                change blockCheck caseLookup (64*11) Case2052.rowBlock00011=true
                exact block_00011
              ·
                by_cases h13 : b<13
                ·
                  have he : b=12 := by omega
                  subst b
                  change blockCheck caseLookup (64*12) Case2052.rowBlock00012=true
                  exact block_00012
                ·
                  have he : b=13 := by omega
                  subst b
                  change blockCheck caseLookup (64*13) Case2052.rowBlock00013=true
                  exact block_00013
            ·
              by_cases h15 : b<15
              ·
                have he : b=14 := by omega
                subst b
                change blockCheck caseLookup (64*14) Case2052.rowBlock00014=true
                exact block_00014
              ·
                by_cases h16 : b<16
                ·
                  have he : b=15 := by omega
                  subst b
                  change blockCheck caseLookup (64*15) Case2052.rowBlock00015=true
                  exact block_00015
                ·
                  have he : b=16 := by omega
                  subst b
                  change blockCheck caseLookup (64*16) Case2052.rowBlock00016=true
                  exact block_00016
          ·
            by_cases h20 : b<20
            ·
              by_cases h18 : b<18
              ·
                have he : b=17 := by omega
                subst b
                change blockCheck caseLookup (64*17) Case2052.rowBlock00017=true
                exact block_00017
              ·
                by_cases h19 : b<19
                ·
                  have he : b=18 := by omega
                  subst b
                  change blockCheck caseLookup (64*18) Case2052.rowBlock00018=true
                  exact block_00018
                ·
                  have he : b=19 := by omega
                  subst b
                  change blockCheck caseLookup (64*19) Case2052.rowBlock00019=true
                  exact block_00019
            ·
              by_cases h21 : b<21
              ·
                have he : b=20 := by omega
                subst b
                change blockCheck caseLookup (64*20) Case2052.rowBlock00020=true
                exact block_00020
              ·
                by_cases h22 : b<22
                ·
                  have he : b=21 := by omega
                  subst b
                  change blockCheck caseLookup (64*21) Case2052.rowBlock00021=true
                  exact block_00021
                ·
                  have he : b=22 := by omega
                  subst b
                  change blockCheck caseLookup (64*22) Case2052.rowBlock00022=true
                  exact block_00022
      ·
        by_cases h35 : b<35
        ·
          by_cases h29 : b<29
          ·
            by_cases h26 : b<26
            ·
              by_cases h24 : b<24
              ·
                have he : b=23 := by omega
                subst b
                change blockCheck caseLookup (64*23) Case2052.rowBlock00023=true
                exact block_00023
              ·
                by_cases h25 : b<25
                ·
                  have he : b=24 := by omega
                  subst b
                  change blockCheck caseLookup (64*24) Case2052.rowBlock00024=true
                  exact block_00024
                ·
                  have he : b=25 := by omega
                  subst b
                  change blockCheck caseLookup (64*25) Case2052.rowBlock00025=true
                  exact block_00025
            ·
              by_cases h27 : b<27
              ·
                have he : b=26 := by omega
                subst b
                change blockCheck caseLookup (64*26) Case2052.rowBlock00026=true
                exact block_00026
              ·
                by_cases h28 : b<28
                ·
                  have he : b=27 := by omega
                  subst b
                  change blockCheck caseLookup (64*27) Case2052.rowBlock00027=true
                  exact block_00027
                ·
                  have he : b=28 := by omega
                  subst b
                  change blockCheck caseLookup (64*28) Case2052.rowBlock00028=true
                  exact block_00028
          ·
            by_cases h32 : b<32
            ·
              by_cases h30 : b<30
              ·
                have he : b=29 := by omega
                subst b
                change blockCheck caseLookup (64*29) Case2052.rowBlock00029=true
                exact block_00029
              ·
                by_cases h31 : b<31
                ·
                  have he : b=30 := by omega
                  subst b
                  change blockCheck caseLookup (64*30) Case2052.rowBlock00030=true
                  exact block_00030
                ·
                  have he : b=31 := by omega
                  subst b
                  change blockCheck caseLookup (64*31) Case2052.rowBlock00031=true
                  exact block_00031
            ·
              by_cases h33 : b<33
              ·
                have he : b=32 := by omega
                subst b
                change blockCheck caseLookup (64*32) Case2052.rowBlock00032=true
                exact block_00032
              ·
                by_cases h34 : b<34
                ·
                  have he : b=33 := by omega
                  subst b
                  change blockCheck caseLookup (64*33) Case2052.rowBlock00033=true
                  exact block_00033
                ·
                  have he : b=34 := by omega
                  subst b
                  change blockCheck caseLookup (64*34) Case2052.rowBlock00034=true
                  exact block_00034
        ·
          by_cases h41 : b<41
          ·
            by_cases h38 : b<38
            ·
              by_cases h36 : b<36
              ·
                have he : b=35 := by omega
                subst b
                change blockCheck caseLookup (64*35) Case2052.rowBlock00035=true
                exact block_00035
              ·
                by_cases h37 : b<37
                ·
                  have he : b=36 := by omega
                  subst b
                  change blockCheck caseLookup (64*36) Case2052.rowBlock00036=true
                  exact block_00036
                ·
                  have he : b=37 := by omega
                  subst b
                  change blockCheck caseLookup (64*37) Case2052.rowBlock00037=true
                  exact block_00037
            ·
              by_cases h39 : b<39
              ·
                have he : b=38 := by omega
                subst b
                change blockCheck caseLookup (64*38) Case2052.rowBlock00038=true
                exact block_00038
              ·
                by_cases h40 : b<40
                ·
                  have he : b=39 := by omega
                  subst b
                  change blockCheck caseLookup (64*39) Case2052.rowBlock00039=true
                  exact block_00039
                ·
                  have he : b=40 := by omega
                  subst b
                  change blockCheck caseLookup (64*40) Case2052.rowBlock00040=true
                  exact block_00040
          ·
            by_cases h44 : b<44
            ·
              by_cases h42 : b<42
              ·
                have he : b=41 := by omega
                subst b
                change blockCheck caseLookup (64*41) Case2052.rowBlock00041=true
                exact block_00041
              ·
                by_cases h43 : b<43
                ·
                  have he : b=42 := by omega
                  subst b
                  change blockCheck caseLookup (64*42) Case2052.rowBlock00042=true
                  exact block_00042
                ·
                  have he : b=43 := by omega
                  subst b
                  change blockCheck caseLookup (64*43) Case2052.rowBlock00043=true
                  exact block_00043
            ·
              by_cases h45 : b<45
              ·
                have he : b=44 := by omega
                subst b
                change blockCheck caseLookup (64*44) Case2052.rowBlock00044=true
                exact block_00044
              ·
                by_cases h46 : b<46
                ·
                  have he : b=45 := by omega
                  subst b
                  change blockCheck caseLookup (64*45) Case2052.rowBlock00045=true
                  exact block_00045
                ·
                  have he : b=46 := by omega
                  subst b
                  change blockCheck caseLookup (64*46) Case2052.rowBlock00046=true
                  exact block_00046
    ·
      by_cases h71 : b<71
      ·
        by_cases h59 : b<59
        ·
          by_cases h53 : b<53
          ·
            by_cases h50 : b<50
            ·
              by_cases h48 : b<48
              ·
                have he : b=47 := by omega
                subst b
                change blockCheck caseLookup (64*47) Case2052.rowBlock00047=true
                exact block_00047
              ·
                by_cases h49 : b<49
                ·
                  have he : b=48 := by omega
                  subst b
                  change blockCheck caseLookup (64*48) Case2052.rowBlock00048=true
                  exact block_00048
                ·
                  have he : b=49 := by omega
                  subst b
                  change blockCheck caseLookup (64*49) Case2052.rowBlock00049=true
                  exact block_00049
            ·
              by_cases h51 : b<51
              ·
                have he : b=50 := by omega
                subst b
                change blockCheck caseLookup (64*50) Case2052.rowBlock00050=true
                exact block_00050
              ·
                by_cases h52 : b<52
                ·
                  have he : b=51 := by omega
                  subst b
                  change blockCheck caseLookup (64*51) Case2052.rowBlock00051=true
                  exact block_00051
                ·
                  have he : b=52 := by omega
                  subst b
                  change blockCheck caseLookup (64*52) Case2052.rowBlock00052=true
                  exact block_00052
          ·
            by_cases h56 : b<56
            ·
              by_cases h54 : b<54
              ·
                have he : b=53 := by omega
                subst b
                change blockCheck caseLookup (64*53) Case2052.rowBlock00053=true
                exact block_00053
              ·
                by_cases h55 : b<55
                ·
                  have he : b=54 := by omega
                  subst b
                  change blockCheck caseLookup (64*54) Case2052.rowBlock00054=true
                  exact block_00054
                ·
                  have he : b=55 := by omega
                  subst b
                  change blockCheck caseLookup (64*55) Case2052.rowBlock00055=true
                  exact block_00055
            ·
              by_cases h57 : b<57
              ·
                have he : b=56 := by omega
                subst b
                change blockCheck caseLookup (64*56) Case2052.rowBlock00056=true
                exact block_00056
              ·
                by_cases h58 : b<58
                ·
                  have he : b=57 := by omega
                  subst b
                  change blockCheck caseLookup (64*57) Case2052.rowBlock00057=true
                  exact block_00057
                ·
                  have he : b=58 := by omega
                  subst b
                  change blockCheck caseLookup (64*58) Case2052.rowBlock00058=true
                  exact block_00058
        ·
          by_cases h65 : b<65
          ·
            by_cases h62 : b<62
            ·
              by_cases h60 : b<60
              ·
                have he : b=59 := by omega
                subst b
                change blockCheck caseLookup (64*59) Case2052.rowBlock00059=true
                exact block_00059
              ·
                by_cases h61 : b<61
                ·
                  have he : b=60 := by omega
                  subst b
                  change blockCheck caseLookup (64*60) Case2052.rowBlock00060=true
                  exact block_00060
                ·
                  have he : b=61 := by omega
                  subst b
                  change blockCheck caseLookup (64*61) Case2052.rowBlock00061=true
                  exact block_00061
            ·
              by_cases h63 : b<63
              ·
                have he : b=62 := by omega
                subst b
                change blockCheck caseLookup (64*62) Case2052.rowBlock00062=true
                exact block_00062
              ·
                by_cases h64 : b<64
                ·
                  have he : b=63 := by omega
                  subst b
                  change blockCheck caseLookup (64*63) Case2052.rowBlock00063=true
                  exact block_00063
                ·
                  have he : b=64 := by omega
                  subst b
                  change blockCheck caseLookup (64*64) Case2052.rowBlock00064=true
                  exact block_00064
          ·
            by_cases h68 : b<68
            ·
              by_cases h66 : b<66
              ·
                have he : b=65 := by omega
                subst b
                change blockCheck caseLookup (64*65) Case2052.rowBlock00065=true
                exact block_00065
              ·
                by_cases h67 : b<67
                ·
                  have he : b=66 := by omega
                  subst b
                  change blockCheck caseLookup (64*66) Case2052.rowBlock00066=true
                  exact block_00066
                ·
                  have he : b=67 := by omega
                  subst b
                  change blockCheck caseLookup (64*67) Case2052.rowBlock00067=true
                  exact block_00067
            ·
              by_cases h69 : b<69
              ·
                have he : b=68 := by omega
                subst b
                change blockCheck caseLookup (64*68) Case2052.rowBlock00068=true
                exact block_00068
              ·
                by_cases h70 : b<70
                ·
                  have he : b=69 := by omega
                  subst b
                  change blockCheck caseLookup (64*69) Case2052.rowBlock00069=true
                  exact block_00069
                ·
                  have he : b=70 := by omega
                  subst b
                  change blockCheck caseLookup (64*70) Case2052.rowBlock00070=true
                  exact block_00070
      ·
        by_cases h83 : b<83
        ·
          by_cases h77 : b<77
          ·
            by_cases h74 : b<74
            ·
              by_cases h72 : b<72
              ·
                have he : b=71 := by omega
                subst b
                change blockCheck caseLookup (64*71) Case2052.rowBlock00071=true
                exact block_00071
              ·
                by_cases h73 : b<73
                ·
                  have he : b=72 := by omega
                  subst b
                  change blockCheck caseLookup (64*72) Case2052.rowBlock00072=true
                  exact block_00072
                ·
                  have he : b=73 := by omega
                  subst b
                  change blockCheck caseLookup (64*73) Case2052.rowBlock00073=true
                  exact block_00073
            ·
              by_cases h75 : b<75
              ·
                have he : b=74 := by omega
                subst b
                change blockCheck caseLookup (64*74) Case2052.rowBlock00074=true
                exact block_00074
              ·
                by_cases h76 : b<76
                ·
                  have he : b=75 := by omega
                  subst b
                  change blockCheck caseLookup (64*75) Case2052.rowBlock00075=true
                  exact block_00075
                ·
                  have he : b=76 := by omega
                  subst b
                  change blockCheck caseLookup (64*76) Case2052.rowBlock00076=true
                  exact block_00076
          ·
            by_cases h80 : b<80
            ·
              by_cases h78 : b<78
              ·
                have he : b=77 := by omega
                subst b
                change blockCheck caseLookup (64*77) Case2052.rowBlock00077=true
                exact block_00077
              ·
                by_cases h79 : b<79
                ·
                  have he : b=78 := by omega
                  subst b
                  change blockCheck caseLookup (64*78) Case2052.rowBlock00078=true
                  exact block_00078
                ·
                  have he : b=79 := by omega
                  subst b
                  change blockCheck caseLookup (64*79) Case2052.rowBlock00079=true
                  exact block_00079
            ·
              by_cases h81 : b<81
              ·
                have he : b=80 := by omega
                subst b
                change blockCheck caseLookup (64*80) Case2052.rowBlock00080=true
                exact block_00080
              ·
                by_cases h82 : b<82
                ·
                  have he : b=81 := by omega
                  subst b
                  change blockCheck caseLookup (64*81) Case2052.rowBlock00081=true
                  exact block_00081
                ·
                  have he : b=82 := by omega
                  subst b
                  change blockCheck caseLookup (64*82) Case2052.rowBlock00082=true
                  exact block_00082
        ·
          by_cases h89 : b<89
          ·
            by_cases h86 : b<86
            ·
              by_cases h84 : b<84
              ·
                have he : b=83 := by omega
                subst b
                change blockCheck caseLookup (64*83) Case2052.rowBlock00083=true
                exact block_00083
              ·
                by_cases h85 : b<85
                ·
                  have he : b=84 := by omega
                  subst b
                  change blockCheck caseLookup (64*84) Case2052.rowBlock00084=true
                  exact block_00084
                ·
                  have he : b=85 := by omega
                  subst b
                  change blockCheck caseLookup (64*85) Case2052.rowBlock00085=true
                  exact block_00085
            ·
              by_cases h87 : b<87
              ·
                have he : b=86 := by omega
                subst b
                change blockCheck caseLookup (64*86) Case2052.rowBlock00086=true
                exact block_00086
              ·
                by_cases h88 : b<88
                ·
                  have he : b=87 := by omega
                  subst b
                  change blockCheck caseLookup (64*87) Case2052.rowBlock00087=true
                  exact block_00087
                ·
                  have he : b=88 := by omega
                  subst b
                  change blockCheck caseLookup (64*88) Case2052.rowBlock00088=true
                  exact block_00088
          ·
            by_cases h92 : b<92
            ·
              by_cases h90 : b<90
              ·
                have he : b=89 := by omega
                subst b
                change blockCheck caseLookup (64*89) Case2052.rowBlock00089=true
                exact block_00089
              ·
                by_cases h91 : b<91
                ·
                  have he : b=90 := by omega
                  subst b
                  change blockCheck caseLookup (64*90) Case2052.rowBlock00090=true
                  exact block_00090
                ·
                  have he : b=91 := by omega
                  subst b
                  change blockCheck caseLookup (64*91) Case2052.rowBlock00091=true
                  exact block_00091
            ·
              by_cases h93 : b<93
              ·
                have he : b=92 := by omega
                subst b
                change blockCheck caseLookup (64*92) Case2052.rowBlock00092=true
                exact block_00092
              ·
                by_cases h94 : b<94
                ·
                  have he : b=93 := by omega
                  subst b
                  change blockCheck caseLookup (64*93) Case2052.rowBlock00093=true
                  exact block_00093
                ·
                  have he : b=94 := by omega
                  subst b
                  change blockCheck caseLookup (64*94) Case2052.rowBlock00094=true
                  exact block_00094
  ·
    by_cases h142 : b<142
    ·
      by_cases h118 : b<118
      ·
        by_cases h106 : b<106
        ·
          by_cases h100 : b<100
          ·
            by_cases h97 : b<97
            ·
              by_cases h96 : b<96
              ·
                have he : b=95 := by omega
                subst b
                change blockCheck caseLookup (64*95) Case2052.rowBlock00095=true
                exact block_00095
              ·
                have he : b=96 := by omega
                subst b
                change blockCheck caseLookup (64*96) Case2052.rowBlock00096=true
                exact block_00096
            ·
              by_cases h98 : b<98
              ·
                have he : b=97 := by omega
                subst b
                change blockCheck caseLookup (64*97) Case2052.rowBlock00097=true
                exact block_00097
              ·
                by_cases h99 : b<99
                ·
                  have he : b=98 := by omega
                  subst b
                  change blockCheck caseLookup (64*98) Case2052.rowBlock00098=true
                  exact block_00098
                ·
                  have he : b=99 := by omega
                  subst b
                  change blockCheck caseLookup (64*99) Case2052.rowBlock00099=true
                  exact block_00099
          ·
            by_cases h103 : b<103
            ·
              by_cases h101 : b<101
              ·
                have he : b=100 := by omega
                subst b
                change blockCheck caseLookup (64*100) Case2052.rowBlock00100=true
                exact block_00100
              ·
                by_cases h102 : b<102
                ·
                  have he : b=101 := by omega
                  subst b
                  change blockCheck caseLookup (64*101) Case2052.rowBlock00101=true
                  exact block_00101
                ·
                  have he : b=102 := by omega
                  subst b
                  change blockCheck caseLookup (64*102) Case2052.rowBlock00102=true
                  exact block_00102
            ·
              by_cases h104 : b<104
              ·
                have he : b=103 := by omega
                subst b
                change blockCheck caseLookup (64*103) Case2052.rowBlock00103=true
                exact block_00103
              ·
                by_cases h105 : b<105
                ·
                  have he : b=104 := by omega
                  subst b
                  change blockCheck caseLookup (64*104) Case2052.rowBlock00104=true
                  exact block_00104
                ·
                  have he : b=105 := by omega
                  subst b
                  change blockCheck caseLookup (64*105) Case2052.rowBlock00105=true
                  exact block_00105
        ·
          by_cases h112 : b<112
          ·
            by_cases h109 : b<109
            ·
              by_cases h107 : b<107
              ·
                have he : b=106 := by omega
                subst b
                change blockCheck caseLookup (64*106) Case2052.rowBlock00106=true
                exact block_00106
              ·
                by_cases h108 : b<108
                ·
                  have he : b=107 := by omega
                  subst b
                  change blockCheck caseLookup (64*107) Case2052.rowBlock00107=true
                  exact block_00107
                ·
                  have he : b=108 := by omega
                  subst b
                  change blockCheck caseLookup (64*108) Case2052.rowBlock00108=true
                  exact block_00108
            ·
              by_cases h110 : b<110
              ·
                have he : b=109 := by omega
                subst b
                change blockCheck caseLookup (64*109) Case2052.rowBlock00109=true
                exact block_00109
              ·
                by_cases h111 : b<111
                ·
                  have he : b=110 := by omega
                  subst b
                  change blockCheck caseLookup (64*110) Case2052.rowBlock00110=true
                  exact block_00110
                ·
                  have he : b=111 := by omega
                  subst b
                  change blockCheck caseLookup (64*111) Case2052.rowBlock00111=true
                  exact block_00111
          ·
            by_cases h115 : b<115
            ·
              by_cases h113 : b<113
              ·
                have he : b=112 := by omega
                subst b
                change blockCheck caseLookup (64*112) Case2052.rowBlock00112=true
                exact block_00112
              ·
                by_cases h114 : b<114
                ·
                  have he : b=113 := by omega
                  subst b
                  change blockCheck caseLookup (64*113) Case2052.rowBlock00113=true
                  exact block_00113
                ·
                  have he : b=114 := by omega
                  subst b
                  change blockCheck caseLookup (64*114) Case2052.rowBlock00114=true
                  exact block_00114
            ·
              by_cases h116 : b<116
              ·
                have he : b=115 := by omega
                subst b
                change blockCheck caseLookup (64*115) Case2052.rowBlock00115=true
                exact block_00115
              ·
                by_cases h117 : b<117
                ·
                  have he : b=116 := by omega
                  subst b
                  change blockCheck caseLookup (64*116) Case2052.rowBlock00116=true
                  exact block_00116
                ·
                  have he : b=117 := by omega
                  subst b
                  change blockCheck caseLookup (64*117) Case2052.rowBlock00117=true
                  exact block_00117
      ·
        by_cases h130 : b<130
        ·
          by_cases h124 : b<124
          ·
            by_cases h121 : b<121
            ·
              by_cases h119 : b<119
              ·
                have he : b=118 := by omega
                subst b
                change blockCheck caseLookup (64*118) Case2052.rowBlock00118=true
                exact block_00118
              ·
                by_cases h120 : b<120
                ·
                  have he : b=119 := by omega
                  subst b
                  change blockCheck caseLookup (64*119) Case2052.rowBlock00119=true
                  exact block_00119
                ·
                  have he : b=120 := by omega
                  subst b
                  change blockCheck caseLookup (64*120) Case2052.rowBlock00120=true
                  exact block_00120
            ·
              by_cases h122 : b<122
              ·
                have he : b=121 := by omega
                subst b
                change blockCheck caseLookup (64*121) Case2052.rowBlock00121=true
                exact block_00121
              ·
                by_cases h123 : b<123
                ·
                  have he : b=122 := by omega
                  subst b
                  change blockCheck caseLookup (64*122) Case2052.rowBlock00122=true
                  exact block_00122
                ·
                  have he : b=123 := by omega
                  subst b
                  change blockCheck caseLookup (64*123) Case2052.rowBlock00123=true
                  exact block_00123
          ·
            by_cases h127 : b<127
            ·
              by_cases h125 : b<125
              ·
                have he : b=124 := by omega
                subst b
                change blockCheck caseLookup (64*124) Case2052.rowBlock00124=true
                exact block_00124
              ·
                by_cases h126 : b<126
                ·
                  have he : b=125 := by omega
                  subst b
                  change blockCheck caseLookup (64*125) Case2052.rowBlock00125=true
                  exact block_00125
                ·
                  have he : b=126 := by omega
                  subst b
                  change blockCheck caseLookup (64*126) Case2052.rowBlock00126=true
                  exact block_00126
            ·
              by_cases h128 : b<128
              ·
                have he : b=127 := by omega
                subst b
                change blockCheck caseLookup (64*127) Case2052.rowBlock00127=true
                exact block_00127
              ·
                by_cases h129 : b<129
                ·
                  have he : b=128 := by omega
                  subst b
                  change blockCheck caseLookup (64*128) Case2052.rowBlock00128=true
                  exact block_00128
                ·
                  have he : b=129 := by omega
                  subst b
                  change blockCheck caseLookup (64*129) Case2052.rowBlock00129=true
                  exact block_00129
        ·
          by_cases h136 : b<136
          ·
            by_cases h133 : b<133
            ·
              by_cases h131 : b<131
              ·
                have he : b=130 := by omega
                subst b
                change blockCheck caseLookup (64*130) Case2052.rowBlock00130=true
                exact block_00130
              ·
                by_cases h132 : b<132
                ·
                  have he : b=131 := by omega
                  subst b
                  change blockCheck caseLookup (64*131) Case2052.rowBlock00131=true
                  exact block_00131
                ·
                  have he : b=132 := by omega
                  subst b
                  change blockCheck caseLookup (64*132) Case2052.rowBlock00132=true
                  exact block_00132
            ·
              by_cases h134 : b<134
              ·
                have he : b=133 := by omega
                subst b
                change blockCheck caseLookup (64*133) Case2052.rowBlock00133=true
                exact block_00133
              ·
                by_cases h135 : b<135
                ·
                  have he : b=134 := by omega
                  subst b
                  change blockCheck caseLookup (64*134) Case2052.rowBlock00134=true
                  exact block_00134
                ·
                  have he : b=135 := by omega
                  subst b
                  change blockCheck caseLookup (64*135) Case2052.rowBlock00135=true
                  exact block_00135
          ·
            by_cases h139 : b<139
            ·
              by_cases h137 : b<137
              ·
                have he : b=136 := by omega
                subst b
                change blockCheck caseLookup (64*136) Case2052.rowBlock00136=true
                exact block_00136
              ·
                by_cases h138 : b<138
                ·
                  have he : b=137 := by omega
                  subst b
                  change blockCheck caseLookup (64*137) Case2052.rowBlock00137=true
                  exact block_00137
                ·
                  have he : b=138 := by omega
                  subst b
                  change blockCheck caseLookup (64*138) Case2052.rowBlock00138=true
                  exact block_00138
            ·
              by_cases h140 : b<140
              ·
                have he : b=139 := by omega
                subst b
                change blockCheck caseLookup (64*139) Case2052.rowBlock00139=true
                exact block_00139
              ·
                by_cases h141 : b<141
                ·
                  have he : b=140 := by omega
                  subst b
                  change blockCheck caseLookup (64*140) Case2052.rowBlock00140=true
                  exact block_00140
                ·
                  have he : b=141 := by omega
                  subst b
                  change blockCheck caseLookup (64*141) Case2052.rowBlock00141=true
                  exact block_00141
    ·
      by_cases h166 : b<166
      ·
        by_cases h154 : b<154
        ·
          by_cases h148 : b<148
          ·
            by_cases h145 : b<145
            ·
              by_cases h143 : b<143
              ·
                have he : b=142 := by omega
                subst b
                change blockCheck caseLookup (64*142) Case2052.rowBlock00142=true
                exact block_00142
              ·
                by_cases h144 : b<144
                ·
                  have he : b=143 := by omega
                  subst b
                  change blockCheck caseLookup (64*143) Case2052.rowBlock00143=true
                  exact block_00143
                ·
                  have he : b=144 := by omega
                  subst b
                  change blockCheck caseLookup (64*144) Case2052.rowBlock00144=true
                  exact block_00144
            ·
              by_cases h146 : b<146
              ·
                have he : b=145 := by omega
                subst b
                change blockCheck caseLookup (64*145) Case2052.rowBlock00145=true
                exact block_00145
              ·
                by_cases h147 : b<147
                ·
                  have he : b=146 := by omega
                  subst b
                  change blockCheck caseLookup (64*146) Case2052.rowBlock00146=true
                  exact block_00146
                ·
                  have he : b=147 := by omega
                  subst b
                  change blockCheck caseLookup (64*147) Case2052.rowBlock00147=true
                  exact block_00147
          ·
            by_cases h151 : b<151
            ·
              by_cases h149 : b<149
              ·
                have he : b=148 := by omega
                subst b
                change blockCheck caseLookup (64*148) Case2052.rowBlock00148=true
                exact block_00148
              ·
                by_cases h150 : b<150
                ·
                  have he : b=149 := by omega
                  subst b
                  change blockCheck caseLookup (64*149) Case2052.rowBlock00149=true
                  exact block_00149
                ·
                  have he : b=150 := by omega
                  subst b
                  change blockCheck caseLookup (64*150) Case2052.rowBlock00150=true
                  exact block_00150
            ·
              by_cases h152 : b<152
              ·
                have he : b=151 := by omega
                subst b
                change blockCheck caseLookup (64*151) Case2052.rowBlock00151=true
                exact block_00151
              ·
                by_cases h153 : b<153
                ·
                  have he : b=152 := by omega
                  subst b
                  change blockCheck caseLookup (64*152) Case2052.rowBlock00152=true
                  exact block_00152
                ·
                  have he : b=153 := by omega
                  subst b
                  change blockCheck caseLookup (64*153) Case2052.rowBlock00153=true
                  exact block_00153
        ·
          by_cases h160 : b<160
          ·
            by_cases h157 : b<157
            ·
              by_cases h155 : b<155
              ·
                have he : b=154 := by omega
                subst b
                change blockCheck caseLookup (64*154) Case2052.rowBlock00154=true
                exact block_00154
              ·
                by_cases h156 : b<156
                ·
                  have he : b=155 := by omega
                  subst b
                  change blockCheck caseLookup (64*155) Case2052.rowBlock00155=true
                  exact block_00155
                ·
                  have he : b=156 := by omega
                  subst b
                  change blockCheck caseLookup (64*156) Case2052.rowBlock00156=true
                  exact block_00156
            ·
              by_cases h158 : b<158
              ·
                have he : b=157 := by omega
                subst b
                change blockCheck caseLookup (64*157) Case2052.rowBlock00157=true
                exact block_00157
              ·
                by_cases h159 : b<159
                ·
                  have he : b=158 := by omega
                  subst b
                  change blockCheck caseLookup (64*158) Case2052.rowBlock00158=true
                  exact block_00158
                ·
                  have he : b=159 := by omega
                  subst b
                  change blockCheck caseLookup (64*159) Case2052.rowBlock00159=true
                  exact block_00159
          ·
            by_cases h163 : b<163
            ·
              by_cases h161 : b<161
              ·
                have he : b=160 := by omega
                subst b
                change blockCheck caseLookup (64*160) Case2052.rowBlock00160=true
                exact block_00160
              ·
                by_cases h162 : b<162
                ·
                  have he : b=161 := by omega
                  subst b
                  change blockCheck caseLookup (64*161) Case2052.rowBlock00161=true
                  exact block_00161
                ·
                  have he : b=162 := by omega
                  subst b
                  change blockCheck caseLookup (64*162) Case2052.rowBlock00162=true
                  exact block_00162
            ·
              by_cases h164 : b<164
              ·
                have he : b=163 := by omega
                subst b
                change blockCheck caseLookup (64*163) Case2052.rowBlock00163=true
                exact block_00163
              ·
                by_cases h165 : b<165
                ·
                  have he : b=164 := by omega
                  subst b
                  change blockCheck caseLookup (64*164) Case2052.rowBlock00164=true
                  exact block_00164
                ·
                  have he : b=165 := by omega
                  subst b
                  change blockCheck caseLookup (64*165) Case2052.rowBlock00165=true
                  exact block_00165
      ·
        by_cases h178 : b<178
        ·
          by_cases h172 : b<172
          ·
            by_cases h169 : b<169
            ·
              by_cases h167 : b<167
              ·
                have he : b=166 := by omega
                subst b
                change blockCheck caseLookup (64*166) Case2052.rowBlock00166=true
                exact block_00166
              ·
                by_cases h168 : b<168
                ·
                  have he : b=167 := by omega
                  subst b
                  change blockCheck caseLookup (64*167) Case2052.rowBlock00167=true
                  exact block_00167
                ·
                  have he : b=168 := by omega
                  subst b
                  change blockCheck caseLookup (64*168) Case2052.rowBlock00168=true
                  exact block_00168
            ·
              by_cases h170 : b<170
              ·
                have he : b=169 := by omega
                subst b
                change blockCheck caseLookup (64*169) Case2052.rowBlock00169=true
                exact block_00169
              ·
                by_cases h171 : b<171
                ·
                  have he : b=170 := by omega
                  subst b
                  change blockCheck caseLookup (64*170) Case2052.rowBlock00170=true
                  exact block_00170
                ·
                  have he : b=171 := by omega
                  subst b
                  change blockCheck caseLookup (64*171) Case2052.rowBlock00171=true
                  exact block_00171
          ·
            by_cases h175 : b<175
            ·
              by_cases h173 : b<173
              ·
                have he : b=172 := by omega
                subst b
                change blockCheck caseLookup (64*172) Case2052.rowBlock00172=true
                exact block_00172
              ·
                by_cases h174 : b<174
                ·
                  have he : b=173 := by omega
                  subst b
                  change blockCheck caseLookup (64*173) Case2052.rowBlock00173=true
                  exact block_00173
                ·
                  have he : b=174 := by omega
                  subst b
                  change blockCheck caseLookup (64*174) Case2052.rowBlock00174=true
                  exact block_00174
            ·
              by_cases h176 : b<176
              ·
                have he : b=175 := by omega
                subst b
                change blockCheck caseLookup (64*175) Case2052.rowBlock00175=true
                exact block_00175
              ·
                by_cases h177 : b<177
                ·
                  have he : b=176 := by omega
                  subst b
                  change blockCheck caseLookup (64*176) Case2052.rowBlock00176=true
                  exact block_00176
                ·
                  have he : b=177 := by omega
                  subst b
                  change blockCheck caseLookup (64*177) Case2052.rowBlock00177=true
                  exact block_00177
        ·
          by_cases h184 : b<184
          ·
            by_cases h181 : b<181
            ·
              by_cases h179 : b<179
              ·
                have he : b=178 := by omega
                subst b
                change blockCheck caseLookup (64*178) Case2052.rowBlock00178=true
                exact block_00178
              ·
                by_cases h180 : b<180
                ·
                  have he : b=179 := by omega
                  subst b
                  change blockCheck caseLookup (64*179) Case2052.rowBlock00179=true
                  exact block_00179
                ·
                  have he : b=180 := by omega
                  subst b
                  change blockCheck caseLookup (64*180) Case2052.rowBlock00180=true
                  exact block_00180
            ·
              by_cases h182 : b<182
              ·
                have he : b=181 := by omega
                subst b
                change blockCheck caseLookup (64*181) Case2052.rowBlock00181=true
                exact block_00181
              ·
                by_cases h183 : b<183
                ·
                  have he : b=182 := by omega
                  subst b
                  change blockCheck caseLookup (64*182) Case2052.rowBlock00182=true
                  exact block_00182
                ·
                  have he : b=183 := by omega
                  subst b
                  change blockCheck caseLookup (64*183) Case2052.rowBlock00183=true
                  exact block_00183
          ·
            by_cases h187 : b<187
            ·
              by_cases h185 : b<185
              ·
                have he : b=184 := by omega
                subst b
                change blockCheck caseLookup (64*184) Case2052.rowBlock00184=true
                exact block_00184
              ·
                by_cases h186 : b<186
                ·
                  have he : b=185 := by omega
                  subst b
                  change blockCheck caseLookup (64*185) Case2052.rowBlock00185=true
                  exact block_00185
                ·
                  have he : b=186 := by omega
                  subst b
                  change blockCheck caseLookup (64*186) Case2052.rowBlock00186=true
                  exact block_00186
            ·
              by_cases h188 : b<188
              ·
                have he : b=187 := by omega
                subst b
                change blockCheck caseLookup (64*187) Case2052.rowBlock00187=true
                exact block_00187
              ·
                by_cases h189 : b<189
                ·
                  have he : b=188 := by omega
                  subst b
                  change blockCheck caseLookup (64*188) Case2052.rowBlock00188=true
                  exact block_00188
                ·
                  have he : b=189 := by omega
                  subst b
                  change blockCheck caseLookup (64*189) Case2052.rowBlock00189=true
                  exact block_00189
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2052.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2052.nodeCount Case2052.getRow Case2052.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2052.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2052.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2052.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2052
namespace TanukiP62.OutputGraphBranchCover.SplitCase2053
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2053.nodeCount Case2053.getRow Case2053.getWeight
theorem root_bound : Case2053.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2053.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2053.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2053.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2053.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2053.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2053.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2053.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2053.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2053.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case2053.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case2053.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case2053.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case2053.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case2053.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case2053.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case2053.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case2053.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case2053.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case2053.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case2053.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case2053.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case2053.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case2053.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case2053.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case2053.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case2053.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case2053.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case2053.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case2053.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case2053.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case2053.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case2053.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case2053.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case2053.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case2053.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case2053.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem block_00031 : blockCheck caseLookup 1984 Case2053.rowBlock00031=true := by decide +kernel
#print axioms block_00031
theorem block_00032 : blockCheck caseLookup 2048 Case2053.rowBlock00032=true := by decide +kernel
#print axioms block_00032
theorem block_00033 : blockCheck caseLookup 2112 Case2053.rowBlock00033=true := by decide +kernel
#print axioms block_00033
theorem block_00034 : blockCheck caseLookup 2176 Case2053.rowBlock00034=true := by decide +kernel
#print axioms block_00034
theorem block_00035 : blockCheck caseLookup 2240 Case2053.rowBlock00035=true := by decide +kernel
#print axioms block_00035
theorem block_00036 : blockCheck caseLookup 2304 Case2053.rowBlock00036=true := by decide +kernel
#print axioms block_00036
theorem block_00037 : blockCheck caseLookup 2368 Case2053.rowBlock00037=true := by decide +kernel
#print axioms block_00037
theorem block_00038 : blockCheck caseLookup 2432 Case2053.rowBlock00038=true := by decide +kernel
#print axioms block_00038
theorem block_00039 : blockCheck caseLookup 2496 Case2053.rowBlock00039=true := by decide +kernel
#print axioms block_00039
theorem block_00040 : blockCheck caseLookup 2560 Case2053.rowBlock00040=true := by decide +kernel
#print axioms block_00040
theorem block_00041 : blockCheck caseLookup 2624 Case2053.rowBlock00041=true := by decide +kernel
#print axioms block_00041
theorem block_00042 : blockCheck caseLookup 2688 Case2053.rowBlock00042=true := by decide +kernel
#print axioms block_00042
theorem block_00043 : blockCheck caseLookup 2752 Case2053.rowBlock00043=true := by decide +kernel
#print axioms block_00043
theorem block_00044 : blockCheck caseLookup 2816 Case2053.rowBlock00044=true := by decide +kernel
#print axioms block_00044
theorem block_00045 : blockCheck caseLookup 2880 Case2053.rowBlock00045=true := by decide +kernel
#print axioms block_00045
theorem block_00046 : blockCheck caseLookup 2944 Case2053.rowBlock00046=true := by decide +kernel
#print axioms block_00046
theorem block_00047 : blockCheck caseLookup 3008 Case2053.rowBlock00047=true := by decide +kernel
#print axioms block_00047
theorem block_00048 : blockCheck caseLookup 3072 Case2053.rowBlock00048=true := by decide +kernel
#print axioms block_00048
theorem block_00049 : blockCheck caseLookup 3136 Case2053.rowBlock00049=true := by decide +kernel
#print axioms block_00049
theorem block_00050 : blockCheck caseLookup 3200 Case2053.rowBlock00050=true := by decide +kernel
#print axioms block_00050
theorem block_00051 : blockCheck caseLookup 3264 Case2053.rowBlock00051=true := by decide +kernel
#print axioms block_00051
theorem block_00052 : blockCheck caseLookup 3328 Case2053.rowBlock00052=true := by decide +kernel
#print axioms block_00052
theorem block_00053 : blockCheck caseLookup 3392 Case2053.rowBlock00053=true := by decide +kernel
#print axioms block_00053
theorem block_00054 : blockCheck caseLookup 3456 Case2053.rowBlock00054=true := by decide +kernel
#print axioms block_00054
theorem block_00055 : blockCheck caseLookup 3520 Case2053.rowBlock00055=true := by decide +kernel
#print axioms block_00055
theorem block_00056 : blockCheck caseLookup 3584 Case2053.rowBlock00056=true := by decide +kernel
#print axioms block_00056
theorem block_00057 : blockCheck caseLookup 3648 Case2053.rowBlock00057=true := by decide +kernel
#print axioms block_00057
theorem block_00058 : blockCheck caseLookup 3712 Case2053.rowBlock00058=true := by decide +kernel
#print axioms block_00058
theorem block_00059 : blockCheck caseLookup 3776 Case2053.rowBlock00059=true := by decide +kernel
#print axioms block_00059
theorem block_00060 : blockCheck caseLookup 3840 Case2053.rowBlock00060=true := by decide +kernel
#print axioms block_00060
theorem block_00061 : blockCheck caseLookup 3904 Case2053.rowBlock00061=true := by decide +kernel
#print axioms block_00061
theorem block_00062 : blockCheck caseLookup 3968 Case2053.rowBlock00062=true := by decide +kernel
#print axioms block_00062
theorem block_00063 : blockCheck caseLookup 4032 Case2053.rowBlock00063=true := by decide +kernel
#print axioms block_00063
theorem block_00064 : blockCheck caseLookup 4096 Case2053.rowBlock00064=true := by decide +kernel
#print axioms block_00064
theorem block_00065 : blockCheck caseLookup 4160 Case2053.rowBlock00065=true := by decide +kernel
#print axioms block_00065
theorem block_00066 : blockCheck caseLookup 4224 Case2053.rowBlock00066=true := by decide +kernel
#print axioms block_00066
theorem block_00067 : blockCheck caseLookup 4288 Case2053.rowBlock00067=true := by decide +kernel
#print axioms block_00067
theorem block_00068 : blockCheck caseLookup 4352 Case2053.rowBlock00068=true := by decide +kernel
#print axioms block_00068
theorem block_00069 : blockCheck caseLookup 4416 Case2053.rowBlock00069=true := by decide +kernel
#print axioms block_00069
theorem block_00070 : blockCheck caseLookup 4480 Case2053.rowBlock00070=true := by decide +kernel
#print axioms block_00070
theorem block_00071 : blockCheck caseLookup 4544 Case2053.rowBlock00071=true := by decide +kernel
#print axioms block_00071
theorem block_00072 : blockCheck caseLookup 4608 Case2053.rowBlock00072=true := by decide +kernel
#print axioms block_00072
theorem block_00073 : blockCheck caseLookup 4672 Case2053.rowBlock00073=true := by decide +kernel
#print axioms block_00073
theorem block_00074 : blockCheck caseLookup 4736 Case2053.rowBlock00074=true := by decide +kernel
#print axioms block_00074
theorem block_00075 : blockCheck caseLookup 4800 Case2053.rowBlock00075=true := by decide +kernel
#print axioms block_00075
theorem block_00076 : blockCheck caseLookup 4864 Case2053.rowBlock00076=true := by decide +kernel
#print axioms block_00076
theorem block_00077 : blockCheck caseLookup 4928 Case2053.rowBlock00077=true := by decide +kernel
#print axioms block_00077
theorem block_00078 : blockCheck caseLookup 4992 Case2053.rowBlock00078=true := by decide +kernel
#print axioms block_00078
theorem block_00079 : blockCheck caseLookup 5056 Case2053.rowBlock00079=true := by decide +kernel
#print axioms block_00079
theorem block_00080 : blockCheck caseLookup 5120 Case2053.rowBlock00080=true := by decide +kernel
#print axioms block_00080
theorem block_00081 : blockCheck caseLookup 5184 Case2053.rowBlock00081=true := by decide +kernel
#print axioms block_00081
theorem block_00082 : blockCheck caseLookup 5248 Case2053.rowBlock00082=true := by decide +kernel
#print axioms block_00082
theorem block_00083 : blockCheck caseLookup 5312 Case2053.rowBlock00083=true := by decide +kernel
#print axioms block_00083
theorem block_00084 : blockCheck caseLookup 5376 Case2053.rowBlock00084=true := by decide +kernel
#print axioms block_00084
theorem block_00085 : blockCheck caseLookup 5440 Case2053.rowBlock00085=true := by decide +kernel
#print axioms block_00085
theorem block_00086 : blockCheck caseLookup 5504 Case2053.rowBlock00086=true := by decide +kernel
#print axioms block_00086
theorem block_00087 : blockCheck caseLookup 5568 Case2053.rowBlock00087=true := by decide +kernel
#print axioms block_00087
theorem block_00088 : blockCheck caseLookup 5632 Case2053.rowBlock00088=true := by decide +kernel
#print axioms block_00088
theorem block_00089 : blockCheck caseLookup 5696 Case2053.rowBlock00089=true := by decide +kernel
#print axioms block_00089
theorem block_00090 : blockCheck caseLookup 5760 Case2053.rowBlock00090=true := by decide +kernel
#print axioms block_00090
theorem block_00091 : blockCheck caseLookup 5824 Case2053.rowBlock00091=true := by decide +kernel
#print axioms block_00091
theorem block_00092 : blockCheck caseLookup 5888 Case2053.rowBlock00092=true := by decide +kernel
#print axioms block_00092
theorem block_00093 : blockCheck caseLookup 5952 Case2053.rowBlock00093=true := by decide +kernel
#print axioms block_00093
theorem block_00094 : blockCheck caseLookup 6016 Case2053.rowBlock00094=true := by decide +kernel
#print axioms block_00094
theorem block_00095 : blockCheck caseLookup 6080 Case2053.rowBlock00095=true := by decide +kernel
#print axioms block_00095
theorem block_00096 : blockCheck caseLookup 6144 Case2053.rowBlock00096=true := by decide +kernel
#print axioms block_00096
theorem block_00097 : blockCheck caseLookup 6208 Case2053.rowBlock00097=true := by decide +kernel
#print axioms block_00097
theorem block_00098 : blockCheck caseLookup 6272 Case2053.rowBlock00098=true := by decide +kernel
#print axioms block_00098
theorem block_00099 : blockCheck caseLookup 6336 Case2053.rowBlock00099=true := by decide +kernel
#print axioms block_00099
theorem block_00100 : blockCheck caseLookup 6400 Case2053.rowBlock00100=true := by decide +kernel
#print axioms block_00100
theorem block_00101 : blockCheck caseLookup 6464 Case2053.rowBlock00101=true := by decide +kernel
#print axioms block_00101
theorem block_00102 : blockCheck caseLookup 6528 Case2053.rowBlock00102=true := by decide +kernel
#print axioms block_00102
theorem block_00103 : blockCheck caseLookup 6592 Case2053.rowBlock00103=true := by decide +kernel
#print axioms block_00103
theorem block_00104 : blockCheck caseLookup 6656 Case2053.rowBlock00104=true := by decide +kernel
#print axioms block_00104
theorem block_00105 : blockCheck caseLookup 6720 Case2053.rowBlock00105=true := by decide +kernel
#print axioms block_00105
theorem block_00106 : blockCheck caseLookup 6784 Case2053.rowBlock00106=true := by decide +kernel
#print axioms block_00106
theorem block_00107 : blockCheck caseLookup 6848 Case2053.rowBlock00107=true := by decide +kernel
#print axioms block_00107
theorem block_00108 : blockCheck caseLookup 6912 Case2053.rowBlock00108=true := by decide +kernel
#print axioms block_00108
theorem block_00109 : blockCheck caseLookup 6976 Case2053.rowBlock00109=true := by decide +kernel
#print axioms block_00109
theorem block_00110 : blockCheck caseLookup 7040 Case2053.rowBlock00110=true := by decide +kernel
#print axioms block_00110
theorem block_00111 : blockCheck caseLookup 7104 Case2053.rowBlock00111=true := by decide +kernel
#print axioms block_00111
theorem block_00112 : blockCheck caseLookup 7168 Case2053.rowBlock00112=true := by decide +kernel
#print axioms block_00112
theorem block_00113 : blockCheck caseLookup 7232 Case2053.rowBlock00113=true := by decide +kernel
#print axioms block_00113
theorem block_00114 : blockCheck caseLookup 7296 Case2053.rowBlock00114=true := by decide +kernel
#print axioms block_00114
theorem block_00115 : blockCheck caseLookup 7360 Case2053.rowBlock00115=true := by decide +kernel
#print axioms block_00115
theorem block_00116 : blockCheck caseLookup 7424 Case2053.rowBlock00116=true := by decide +kernel
#print axioms block_00116
theorem block_00117 : blockCheck caseLookup 7488 Case2053.rowBlock00117=true := by decide +kernel
#print axioms block_00117
theorem block_00118 : blockCheck caseLookup 7552 Case2053.rowBlock00118=true := by decide +kernel
#print axioms block_00118
theorem block_00119 : blockCheck caseLookup 7616 Case2053.rowBlock00119=true := by decide +kernel
#print axioms block_00119
theorem block_00120 : blockCheck caseLookup 7680 Case2053.rowBlock00120=true := by decide +kernel
#print axioms block_00120
theorem block_00121 : blockCheck caseLookup 7744 Case2053.rowBlock00121=true := by decide +kernel
#print axioms block_00121
theorem block_00122 : blockCheck caseLookup 7808 Case2053.rowBlock00122=true := by decide +kernel
#print axioms block_00122
theorem block_00123 : blockCheck caseLookup 7872 Case2053.rowBlock00123=true := by decide +kernel
#print axioms block_00123
theorem block_00124 : blockCheck caseLookup 7936 Case2053.rowBlock00124=true := by decide +kernel
#print axioms block_00124
theorem block_00125 : blockCheck caseLookup 8000 Case2053.rowBlock00125=true := by decide +kernel
#print axioms block_00125
theorem block_00126 : blockCheck caseLookup 8064 Case2053.rowBlock00126=true := by decide +kernel
#print axioms block_00126
theorem block_00127 : blockCheck caseLookup 8128 Case2053.rowBlock00127=true := by decide +kernel
#print axioms block_00127
theorem block_00128 : blockCheck caseLookup 8192 Case2053.rowBlock00128=true := by decide +kernel
#print axioms block_00128
theorem block_00129 : blockCheck caseLookup 8256 Case2053.rowBlock00129=true := by decide +kernel
#print axioms block_00129
theorem block_00130 : blockCheck caseLookup 8320 Case2053.rowBlock00130=true := by decide +kernel
#print axioms block_00130
theorem block_00131 : blockCheck caseLookup 8384 Case2053.rowBlock00131=true := by decide +kernel
#print axioms block_00131
theorem block_00132 : blockCheck caseLookup 8448 Case2053.rowBlock00132=true := by decide +kernel
#print axioms block_00132
theorem block_00133 : blockCheck caseLookup 8512 Case2053.rowBlock00133=true := by decide +kernel
#print axioms block_00133
theorem block_00134 : blockCheck caseLookup 8576 Case2053.rowBlock00134=true := by decide +kernel
#print axioms block_00134
theorem block_00135 : blockCheck caseLookup 8640 Case2053.rowBlock00135=true := by decide +kernel
#print axioms block_00135
theorem block_00136 : blockCheck caseLookup 8704 Case2053.rowBlock00136=true := by decide +kernel
#print axioms block_00136
theorem block_00137 : blockCheck caseLookup 8768 Case2053.rowBlock00137=true := by decide +kernel
#print axioms block_00137
theorem block_00138 : blockCheck caseLookup 8832 Case2053.rowBlock00138=true := by decide +kernel
#print axioms block_00138
theorem block_00139 : blockCheck caseLookup 8896 Case2053.rowBlock00139=true := by decide +kernel
#print axioms block_00139
theorem block_00140 : blockCheck caseLookup 8960 Case2053.rowBlock00140=true := by decide +kernel
#print axioms block_00140
theorem block_00141 : blockCheck caseLookup 9024 Case2053.rowBlock00141=true := by decide +kernel
#print axioms block_00141
theorem block_00142 : blockCheck caseLookup 9088 Case2053.rowBlock00142=true := by decide +kernel
#print axioms block_00142
theorem block_00143 : blockCheck caseLookup 9152 Case2053.rowBlock00143=true := by decide +kernel
#print axioms block_00143
theorem block_00144 : blockCheck caseLookup 9216 Case2053.rowBlock00144=true := by decide +kernel
#print axioms block_00144
theorem block_00145 : blockCheck caseLookup 9280 Case2053.rowBlock00145=true := by decide +kernel
#print axioms block_00145
theorem block_00146 : blockCheck caseLookup 9344 Case2053.rowBlock00146=true := by decide +kernel
#print axioms block_00146
theorem block_00147 : blockCheck caseLookup 9408 Case2053.rowBlock00147=true := by decide +kernel
#print axioms block_00147
theorem block_00148 : blockCheck caseLookup 9472 Case2053.rowBlock00148=true := by decide +kernel
#print axioms block_00148
theorem block_00149 : blockCheck caseLookup 9536 Case2053.rowBlock00149=true := by decide +kernel
#print axioms block_00149
theorem block_00150 : blockCheck caseLookup 9600 Case2053.rowBlock00150=true := by decide +kernel
#print axioms block_00150
theorem block_00151 : blockCheck caseLookup 9664 Case2053.rowBlock00151=true := by decide +kernel
#print axioms block_00151
theorem block_00152 : blockCheck caseLookup 9728 Case2053.rowBlock00152=true := by decide +kernel
#print axioms block_00152
theorem block_00153 : blockCheck caseLookup 9792 Case2053.rowBlock00153=true := by decide +kernel
#print axioms block_00153
theorem block_00154 : blockCheck caseLookup 9856 Case2053.rowBlock00154=true := by decide +kernel
#print axioms block_00154
theorem block_00155 : blockCheck caseLookup 9920 Case2053.rowBlock00155=true := by decide +kernel
#print axioms block_00155
theorem block_00156 : blockCheck caseLookup 9984 Case2053.rowBlock00156=true := by decide +kernel
#print axioms block_00156
theorem block_00157 : blockCheck caseLookup 10048 Case2053.rowBlock00157=true := by decide +kernel
#print axioms block_00157
theorem block_00158 : blockCheck caseLookup 10112 Case2053.rowBlock00158=true := by decide +kernel
#print axioms block_00158
theorem block_00159 : blockCheck caseLookup 10176 Case2053.rowBlock00159=true := by decide +kernel
#print axioms block_00159
theorem block_00160 : blockCheck caseLookup 10240 Case2053.rowBlock00160=true := by decide +kernel
#print axioms block_00160
theorem block_00161 : blockCheck caseLookup 10304 Case2053.rowBlock00161=true := by decide +kernel
#print axioms block_00161
theorem block_00162 : blockCheck caseLookup 10368 Case2053.rowBlock00162=true := by decide +kernel
#print axioms block_00162
theorem block_00163 : blockCheck caseLookup 10432 Case2053.rowBlock00163=true := by decide +kernel
#print axioms block_00163
theorem block_00164 : blockCheck caseLookup 10496 Case2053.rowBlock00164=true := by decide +kernel
#print axioms block_00164
theorem block_00165 : blockCheck caseLookup 10560 Case2053.rowBlock00165=true := by decide +kernel
#print axioms block_00165
theorem block_00166 : blockCheck caseLookup 10624 Case2053.rowBlock00166=true := by decide +kernel
#print axioms block_00166
theorem block_00167 : blockCheck caseLookup 10688 Case2053.rowBlock00167=true := by decide +kernel
#print axioms block_00167
theorem block_00168 : blockCheck caseLookup 10752 Case2053.rowBlock00168=true := by decide +kernel
#print axioms block_00168
theorem block_00169 : blockCheck caseLookup 10816 Case2053.rowBlock00169=true := by decide +kernel
#print axioms block_00169
theorem block_00170 : blockCheck caseLookup 10880 Case2053.rowBlock00170=true := by decide +kernel
#print axioms block_00170
theorem block_00171 : blockCheck caseLookup 10944 Case2053.rowBlock00171=true := by decide +kernel
#print axioms block_00171
theorem block_00172 : blockCheck caseLookup 11008 Case2053.rowBlock00172=true := by decide +kernel
#print axioms block_00172
theorem block_00173 : blockCheck caseLookup 11072 Case2053.rowBlock00173=true := by decide +kernel
#print axioms block_00173
theorem block_00174 : blockCheck caseLookup 11136 Case2053.rowBlock00174=true := by decide +kernel
#print axioms block_00174
theorem block_00175 : blockCheck caseLookup 11200 Case2053.rowBlock00175=true := by decide +kernel
#print axioms block_00175
theorem block_00176 : blockCheck caseLookup 11264 Case2053.rowBlock00176=true := by decide +kernel
#print axioms block_00176
theorem block_00177 : blockCheck caseLookup 11328 Case2053.rowBlock00177=true := by decide +kernel
#print axioms block_00177
theorem block_00178 : blockCheck caseLookup 11392 Case2053.rowBlock00178=true := by decide +kernel
#print axioms block_00178
theorem block_00179 : blockCheck caseLookup 11456 Case2053.rowBlock00179=true := by decide +kernel
#print axioms block_00179
theorem block_00180 : blockCheck caseLookup 11520 Case2053.rowBlock00180=true := by decide +kernel
#print axioms block_00180
theorem block_00181 : blockCheck caseLookup 11584 Case2053.rowBlock00181=true := by decide +kernel
#print axioms block_00181
theorem block_00182 : blockCheck caseLookup 11648 Case2053.rowBlock00182=true := by decide +kernel
#print axioms block_00182
theorem block_00183 : blockCheck caseLookup 11712 Case2053.rowBlock00183=true := by decide +kernel
#print axioms block_00183
theorem block_00184 : blockCheck caseLookup 11776 Case2053.rowBlock00184=true := by decide +kernel
#print axioms block_00184
theorem block_00185 : blockCheck caseLookup 11840 Case2053.rowBlock00185=true := by decide +kernel
#print axioms block_00185
theorem block_00186 : blockCheck caseLookup 11904 Case2053.rowBlock00186=true := by decide +kernel
#print axioms block_00186
theorem block_00187 : blockCheck caseLookup 11968 Case2053.rowBlock00187=true := by decide +kernel
#print axioms block_00187
theorem block_00188 : blockCheck caseLookup 12032 Case2053.rowBlock00188=true := by decide +kernel
#print axioms block_00188
theorem block_00189 : blockCheck caseLookup 12096 Case2053.rowBlock00189=true := by decide +kernel
#print axioms block_00189
theorem block_00190 : blockCheck caseLookup 12160 Case2053.rowBlock00190=true := by decide +kernel
#print axioms block_00190
theorem block_00191 : blockCheck caseLookup 12224 Case2053.rowBlock00191=true := by decide +kernel
#print axioms block_00191
theorem block_00192 : blockCheck caseLookup 12288 Case2053.rowBlock00192=true := by decide +kernel
#print axioms block_00192
theorem block_00193 : blockCheck caseLookup 12352 Case2053.rowBlock00193=true := by decide +kernel
#print axioms block_00193
theorem block_00194 : blockCheck caseLookup 12416 Case2053.rowBlock00194=true := by decide +kernel
#print axioms block_00194
theorem block_00195 : blockCheck caseLookup 12480 Case2053.rowBlock00195=true := by decide +kernel
#print axioms block_00195
theorem block_00196 : blockCheck caseLookup 12544 Case2053.rowBlock00196=true := by decide +kernel
#print axioms block_00196
theorem block_00197 : blockCheck caseLookup 12608 Case2053.rowBlock00197=true := by decide +kernel
#print axioms block_00197
theorem block_00198 : blockCheck caseLookup 12672 Case2053.rowBlock00198=true := by decide +kernel
#print axioms block_00198
theorem block_00199 : blockCheck caseLookup 12736 Case2053.rowBlock00199=true := by decide +kernel
#print axioms block_00199
theorem block_00200 : blockCheck caseLookup 12800 Case2053.rowBlock00200=true := by decide +kernel
#print axioms block_00200
theorem block_00201 : blockCheck caseLookup 12864 Case2053.rowBlock00201=true := by decide +kernel
#print axioms block_00201
theorem block_00202 : blockCheck caseLookup 12928 Case2053.rowBlock00202=true := by decide +kernel
#print axioms block_00202
theorem block_00203 : blockCheck caseLookup 12992 Case2053.rowBlock00203=true := by decide +kernel
#print axioms block_00203
theorem block_00204 : blockCheck caseLookup 13056 Case2053.rowBlock00204=true := by decide +kernel
#print axioms block_00204
theorem block_00205 : blockCheck caseLookup 13120 Case2053.rowBlock00205=true := by decide +kernel
#print axioms block_00205
theorem block_00206 : blockCheck caseLookup 13184 Case2053.rowBlock00206=true := by decide +kernel
#print axioms block_00206
theorem block_00207 : blockCheck caseLookup 13248 Case2053.rowBlock00207=true := by decide +kernel
#print axioms block_00207
theorem block_00208 : blockCheck caseLookup 13312 Case2053.rowBlock00208=true := by decide +kernel
#print axioms block_00208
theorem block_00209 : blockCheck caseLookup 13376 Case2053.rowBlock00209=true := by decide +kernel
#print axioms block_00209
theorem block_00210 : blockCheck caseLookup 13440 Case2053.rowBlock00210=true := by decide +kernel
#print axioms block_00210
theorem block_00211 : blockCheck caseLookup 13504 Case2053.rowBlock00211=true := by decide +kernel
#print axioms block_00211
theorem block_00212 : blockCheck caseLookup 13568 Case2053.rowBlock00212=true := by decide +kernel
#print axioms block_00212
theorem block_00213 : blockCheck caseLookup 13632 Case2053.rowBlock00213=true := by decide +kernel
#print axioms block_00213
theorem block_00214 : blockCheck caseLookup 13696 Case2053.rowBlock00214=true := by decide +kernel
#print axioms block_00214
theorem block_00215 : blockCheck caseLookup 13760 Case2053.rowBlock00215=true := by decide +kernel
#print axioms block_00215
theorem block_00216 : blockCheck caseLookup 13824 Case2053.rowBlock00216=true := by decide +kernel
#print axioms block_00216
theorem block_00217 : blockCheck caseLookup 13888 Case2053.rowBlock00217=true := by decide +kernel
#print axioms block_00217
theorem block_00218 : blockCheck caseLookup 13952 Case2053.rowBlock00218=true := by decide +kernel
#print axioms block_00218
theorem block_00219 : blockCheck caseLookup 14016 Case2053.rowBlock00219=true := by decide +kernel
#print axioms block_00219
theorem block_00220 : blockCheck caseLookup 14080 Case2053.rowBlock00220=true := by decide +kernel
#print axioms block_00220
theorem block_00221 : blockCheck caseLookup 14144 Case2053.rowBlock00221=true := by decide +kernel
#print axioms block_00221
theorem block_00222 : blockCheck caseLookup 14208 Case2053.rowBlock00222=true := by decide +kernel
#print axioms block_00222
theorem block_00223 : blockCheck caseLookup 14272 Case2053.rowBlock00223=true := by decide +kernel
#print axioms block_00223
theorem block_00224 : blockCheck caseLookup 14336 Case2053.rowBlock00224=true := by decide +kernel
#print axioms block_00224
theorem block_00225 : blockCheck caseLookup 14400 Case2053.rowBlock00225=true := by decide +kernel
#print axioms block_00225
theorem block_00226 : blockCheck caseLookup 14464 Case2053.rowBlock00226=true := by decide +kernel
#print axioms block_00226
theorem block_00227 : blockCheck caseLookup 14528 Case2053.rowBlock00227=true := by decide +kernel
#print axioms block_00227
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2053.rowBlock b)=true := by
  change b<228 at hb
  by_cases h114 : b<114
  ·
    by_cases h57 : b<57
    ·
      by_cases h28 : b<28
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
                change blockCheck caseLookup (64*0) Case2053.rowBlock00000=true
                exact block_00000
              ·
                by_cases h2 : b<2
                ·
                  have he : b=1 := by omega
                  subst b
                  change blockCheck caseLookup (64*1) Case2053.rowBlock00001=true
                  exact block_00001
                ·
                  have he : b=2 := by omega
                  subst b
                  change blockCheck caseLookup (64*2) Case2053.rowBlock00002=true
                  exact block_00002
            ·
              by_cases h5 : b<5
              ·
                by_cases h4 : b<4
                ·
                  have he : b=3 := by omega
                  subst b
                  change blockCheck caseLookup (64*3) Case2053.rowBlock00003=true
                  exact block_00003
                ·
                  have he : b=4 := by omega
                  subst b
                  change blockCheck caseLookup (64*4) Case2053.rowBlock00004=true
                  exact block_00004
              ·
                by_cases h6 : b<6
                ·
                  have he : b=5 := by omega
                  subst b
                  change blockCheck caseLookup (64*5) Case2053.rowBlock00005=true
                  exact block_00005
                ·
                  have he : b=6 := by omega
                  subst b
                  change blockCheck caseLookup (64*6) Case2053.rowBlock00006=true
                  exact block_00006
          ·
            by_cases h10 : b<10
            ·
              by_cases h8 : b<8
              ·
                have he : b=7 := by omega
                subst b
                change blockCheck caseLookup (64*7) Case2053.rowBlock00007=true
                exact block_00007
              ·
                by_cases h9 : b<9
                ·
                  have he : b=8 := by omega
                  subst b
                  change blockCheck caseLookup (64*8) Case2053.rowBlock00008=true
                  exact block_00008
                ·
                  have he : b=9 := by omega
                  subst b
                  change blockCheck caseLookup (64*9) Case2053.rowBlock00009=true
                  exact block_00009
            ·
              by_cases h12 : b<12
              ·
                by_cases h11 : b<11
                ·
                  have he : b=10 := by omega
                  subst b
                  change blockCheck caseLookup (64*10) Case2053.rowBlock00010=true
                  exact block_00010
                ·
                  have he : b=11 := by omega
                  subst b
                  change blockCheck caseLookup (64*11) Case2053.rowBlock00011=true
                  exact block_00011
              ·
                by_cases h13 : b<13
                ·
                  have he : b=12 := by omega
                  subst b
                  change blockCheck caseLookup (64*12) Case2053.rowBlock00012=true
                  exact block_00012
                ·
                  have he : b=13 := by omega
                  subst b
                  change blockCheck caseLookup (64*13) Case2053.rowBlock00013=true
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
                change blockCheck caseLookup (64*14) Case2053.rowBlock00014=true
                exact block_00014
              ·
                by_cases h16 : b<16
                ·
                  have he : b=15 := by omega
                  subst b
                  change blockCheck caseLookup (64*15) Case2053.rowBlock00015=true
                  exact block_00015
                ·
                  have he : b=16 := by omega
                  subst b
                  change blockCheck caseLookup (64*16) Case2053.rowBlock00016=true
                  exact block_00016
            ·
              by_cases h19 : b<19
              ·
                by_cases h18 : b<18
                ·
                  have he : b=17 := by omega
                  subst b
                  change blockCheck caseLookup (64*17) Case2053.rowBlock00017=true
                  exact block_00017
                ·
                  have he : b=18 := by omega
                  subst b
                  change blockCheck caseLookup (64*18) Case2053.rowBlock00018=true
                  exact block_00018
              ·
                by_cases h20 : b<20
                ·
                  have he : b=19 := by omega
                  subst b
                  change blockCheck caseLookup (64*19) Case2053.rowBlock00019=true
                  exact block_00019
                ·
                  have he : b=20 := by omega
                  subst b
                  change blockCheck caseLookup (64*20) Case2053.rowBlock00020=true
                  exact block_00020
          ·
            by_cases h24 : b<24
            ·
              by_cases h22 : b<22
              ·
                have he : b=21 := by omega
                subst b
                change blockCheck caseLookup (64*21) Case2053.rowBlock00021=true
                exact block_00021
              ·
                by_cases h23 : b<23
                ·
                  have he : b=22 := by omega
                  subst b
                  change blockCheck caseLookup (64*22) Case2053.rowBlock00022=true
                  exact block_00022
                ·
                  have he : b=23 := by omega
                  subst b
                  change blockCheck caseLookup (64*23) Case2053.rowBlock00023=true
                  exact block_00023
            ·
              by_cases h26 : b<26
              ·
                by_cases h25 : b<25
                ·
                  have he : b=24 := by omega
                  subst b
                  change blockCheck caseLookup (64*24) Case2053.rowBlock00024=true
                  exact block_00024
                ·
                  have he : b=25 := by omega
                  subst b
                  change blockCheck caseLookup (64*25) Case2053.rowBlock00025=true
                  exact block_00025
              ·
                by_cases h27 : b<27
                ·
                  have he : b=26 := by omega
                  subst b
                  change blockCheck caseLookup (64*26) Case2053.rowBlock00026=true
                  exact block_00026
                ·
                  have he : b=27 := by omega
                  subst b
                  change blockCheck caseLookup (64*27) Case2053.rowBlock00027=true
                  exact block_00027
      ·
        by_cases h42 : b<42
        ·
          by_cases h35 : b<35
          ·
            by_cases h31 : b<31
            ·
              by_cases h29 : b<29
              ·
                have he : b=28 := by omega
                subst b
                change blockCheck caseLookup (64*28) Case2053.rowBlock00028=true
                exact block_00028
              ·
                by_cases h30 : b<30
                ·
                  have he : b=29 := by omega
                  subst b
                  change blockCheck caseLookup (64*29) Case2053.rowBlock00029=true
                  exact block_00029
                ·
                  have he : b=30 := by omega
                  subst b
                  change blockCheck caseLookup (64*30) Case2053.rowBlock00030=true
                  exact block_00030
            ·
              by_cases h33 : b<33
              ·
                by_cases h32 : b<32
                ·
                  have he : b=31 := by omega
                  subst b
                  change blockCheck caseLookup (64*31) Case2053.rowBlock00031=true
                  exact block_00031
                ·
                  have he : b=32 := by omega
                  subst b
                  change blockCheck caseLookup (64*32) Case2053.rowBlock00032=true
                  exact block_00032
              ·
                by_cases h34 : b<34
                ·
                  have he : b=33 := by omega
                  subst b
                  change blockCheck caseLookup (64*33) Case2053.rowBlock00033=true
                  exact block_00033
                ·
                  have he : b=34 := by omega
                  subst b
                  change blockCheck caseLookup (64*34) Case2053.rowBlock00034=true
                  exact block_00034
          ·
            by_cases h38 : b<38
            ·
              by_cases h36 : b<36
              ·
                have he : b=35 := by omega
                subst b
                change blockCheck caseLookup (64*35) Case2053.rowBlock00035=true
                exact block_00035
              ·
                by_cases h37 : b<37
                ·
                  have he : b=36 := by omega
                  subst b
                  change blockCheck caseLookup (64*36) Case2053.rowBlock00036=true
                  exact block_00036
                ·
                  have he : b=37 := by omega
                  subst b
                  change blockCheck caseLookup (64*37) Case2053.rowBlock00037=true
                  exact block_00037
            ·
              by_cases h40 : b<40
              ·
                by_cases h39 : b<39
                ·
                  have he : b=38 := by omega
                  subst b
                  change blockCheck caseLookup (64*38) Case2053.rowBlock00038=true
                  exact block_00038
                ·
                  have he : b=39 := by omega
                  subst b
                  change blockCheck caseLookup (64*39) Case2053.rowBlock00039=true
                  exact block_00039
              ·
                by_cases h41 : b<41
                ·
                  have he : b=40 := by omega
                  subst b
                  change blockCheck caseLookup (64*40) Case2053.rowBlock00040=true
                  exact block_00040
                ·
                  have he : b=41 := by omega
                  subst b
                  change blockCheck caseLookup (64*41) Case2053.rowBlock00041=true
                  exact block_00041
        ·
          by_cases h49 : b<49
          ·
            by_cases h45 : b<45
            ·
              by_cases h43 : b<43
              ·
                have he : b=42 := by omega
                subst b
                change blockCheck caseLookup (64*42) Case2053.rowBlock00042=true
                exact block_00042
              ·
                by_cases h44 : b<44
                ·
                  have he : b=43 := by omega
                  subst b
                  change blockCheck caseLookup (64*43) Case2053.rowBlock00043=true
                  exact block_00043
                ·
                  have he : b=44 := by omega
                  subst b
                  change blockCheck caseLookup (64*44) Case2053.rowBlock00044=true
                  exact block_00044
            ·
              by_cases h47 : b<47
              ·
                by_cases h46 : b<46
                ·
                  have he : b=45 := by omega
                  subst b
                  change blockCheck caseLookup (64*45) Case2053.rowBlock00045=true
                  exact block_00045
                ·
                  have he : b=46 := by omega
                  subst b
                  change blockCheck caseLookup (64*46) Case2053.rowBlock00046=true
                  exact block_00046
              ·
                by_cases h48 : b<48
                ·
                  have he : b=47 := by omega
                  subst b
                  change blockCheck caseLookup (64*47) Case2053.rowBlock00047=true
                  exact block_00047
                ·
                  have he : b=48 := by omega
                  subst b
                  change blockCheck caseLookup (64*48) Case2053.rowBlock00048=true
                  exact block_00048
          ·
            by_cases h53 : b<53
            ·
              by_cases h51 : b<51
              ·
                by_cases h50 : b<50
                ·
                  have he : b=49 := by omega
                  subst b
                  change blockCheck caseLookup (64*49) Case2053.rowBlock00049=true
                  exact block_00049
                ·
                  have he : b=50 := by omega
                  subst b
                  change blockCheck caseLookup (64*50) Case2053.rowBlock00050=true
                  exact block_00050
              ·
                by_cases h52 : b<52
                ·
                  have he : b=51 := by omega
                  subst b
                  change blockCheck caseLookup (64*51) Case2053.rowBlock00051=true
                  exact block_00051
                ·
                  have he : b=52 := by omega
                  subst b
                  change blockCheck caseLookup (64*52) Case2053.rowBlock00052=true
                  exact block_00052
            ·
              by_cases h55 : b<55
              ·
                by_cases h54 : b<54
                ·
                  have he : b=53 := by omega
                  subst b
                  change blockCheck caseLookup (64*53) Case2053.rowBlock00053=true
                  exact block_00053
                ·
                  have he : b=54 := by omega
                  subst b
                  change blockCheck caseLookup (64*54) Case2053.rowBlock00054=true
                  exact block_00054
              ·
                by_cases h56 : b<56
                ·
                  have he : b=55 := by omega
                  subst b
                  change blockCheck caseLookup (64*55) Case2053.rowBlock00055=true
                  exact block_00055
                ·
                  have he : b=56 := by omega
                  subst b
                  change blockCheck caseLookup (64*56) Case2053.rowBlock00056=true
                  exact block_00056
    ·
      by_cases h85 : b<85
      ·
        by_cases h71 : b<71
        ·
          by_cases h64 : b<64
          ·
            by_cases h60 : b<60
            ·
              by_cases h58 : b<58
              ·
                have he : b=57 := by omega
                subst b
                change blockCheck caseLookup (64*57) Case2053.rowBlock00057=true
                exact block_00057
              ·
                by_cases h59 : b<59
                ·
                  have he : b=58 := by omega
                  subst b
                  change blockCheck caseLookup (64*58) Case2053.rowBlock00058=true
                  exact block_00058
                ·
                  have he : b=59 := by omega
                  subst b
                  change blockCheck caseLookup (64*59) Case2053.rowBlock00059=true
                  exact block_00059
            ·
              by_cases h62 : b<62
              ·
                by_cases h61 : b<61
                ·
                  have he : b=60 := by omega
                  subst b
                  change blockCheck caseLookup (64*60) Case2053.rowBlock00060=true
                  exact block_00060
                ·
                  have he : b=61 := by omega
                  subst b
                  change blockCheck caseLookup (64*61) Case2053.rowBlock00061=true
                  exact block_00061
              ·
                by_cases h63 : b<63
                ·
                  have he : b=62 := by omega
                  subst b
                  change blockCheck caseLookup (64*62) Case2053.rowBlock00062=true
                  exact block_00062
                ·
                  have he : b=63 := by omega
                  subst b
                  change blockCheck caseLookup (64*63) Case2053.rowBlock00063=true
                  exact block_00063
          ·
            by_cases h67 : b<67
            ·
              by_cases h65 : b<65
              ·
                have he : b=64 := by omega
                subst b
                change blockCheck caseLookup (64*64) Case2053.rowBlock00064=true
                exact block_00064
              ·
                by_cases h66 : b<66
                ·
                  have he : b=65 := by omega
                  subst b
                  change blockCheck caseLookup (64*65) Case2053.rowBlock00065=true
                  exact block_00065
                ·
                  have he : b=66 := by omega
                  subst b
                  change blockCheck caseLookup (64*66) Case2053.rowBlock00066=true
                  exact block_00066
            ·
              by_cases h69 : b<69
              ·
                by_cases h68 : b<68
                ·
                  have he : b=67 := by omega
                  subst b
                  change blockCheck caseLookup (64*67) Case2053.rowBlock00067=true
                  exact block_00067
                ·
                  have he : b=68 := by omega
                  subst b
                  change blockCheck caseLookup (64*68) Case2053.rowBlock00068=true
                  exact block_00068
              ·
                by_cases h70 : b<70
                ·
                  have he : b=69 := by omega
                  subst b
                  change blockCheck caseLookup (64*69) Case2053.rowBlock00069=true
                  exact block_00069
                ·
                  have he : b=70 := by omega
                  subst b
                  change blockCheck caseLookup (64*70) Case2053.rowBlock00070=true
                  exact block_00070
        ·
          by_cases h78 : b<78
          ·
            by_cases h74 : b<74
            ·
              by_cases h72 : b<72
              ·
                have he : b=71 := by omega
                subst b
                change blockCheck caseLookup (64*71) Case2053.rowBlock00071=true
                exact block_00071
              ·
                by_cases h73 : b<73
                ·
                  have he : b=72 := by omega
                  subst b
                  change blockCheck caseLookup (64*72) Case2053.rowBlock00072=true
                  exact block_00072
                ·
                  have he : b=73 := by omega
                  subst b
                  change blockCheck caseLookup (64*73) Case2053.rowBlock00073=true
                  exact block_00073
            ·
              by_cases h76 : b<76
              ·
                by_cases h75 : b<75
                ·
                  have he : b=74 := by omega
                  subst b
                  change blockCheck caseLookup (64*74) Case2053.rowBlock00074=true
                  exact block_00074
                ·
                  have he : b=75 := by omega
                  subst b
                  change blockCheck caseLookup (64*75) Case2053.rowBlock00075=true
                  exact block_00075
              ·
                by_cases h77 : b<77
                ·
                  have he : b=76 := by omega
                  subst b
                  change blockCheck caseLookup (64*76) Case2053.rowBlock00076=true
                  exact block_00076
                ·
                  have he : b=77 := by omega
                  subst b
                  change blockCheck caseLookup (64*77) Case2053.rowBlock00077=true
                  exact block_00077
          ·
            by_cases h81 : b<81
            ·
              by_cases h79 : b<79
              ·
                have he : b=78 := by omega
                subst b
                change blockCheck caseLookup (64*78) Case2053.rowBlock00078=true
                exact block_00078
              ·
                by_cases h80 : b<80
                ·
                  have he : b=79 := by omega
                  subst b
                  change blockCheck caseLookup (64*79) Case2053.rowBlock00079=true
                  exact block_00079
                ·
                  have he : b=80 := by omega
                  subst b
                  change blockCheck caseLookup (64*80) Case2053.rowBlock00080=true
                  exact block_00080
            ·
              by_cases h83 : b<83
              ·
                by_cases h82 : b<82
                ·
                  have he : b=81 := by omega
                  subst b
                  change blockCheck caseLookup (64*81) Case2053.rowBlock00081=true
                  exact block_00081
                ·
                  have he : b=82 := by omega
                  subst b
                  change blockCheck caseLookup (64*82) Case2053.rowBlock00082=true
                  exact block_00082
              ·
                by_cases h84 : b<84
                ·
                  have he : b=83 := by omega
                  subst b
                  change blockCheck caseLookup (64*83) Case2053.rowBlock00083=true
                  exact block_00083
                ·
                  have he : b=84 := by omega
                  subst b
                  change blockCheck caseLookup (64*84) Case2053.rowBlock00084=true
                  exact block_00084
      ·
        by_cases h99 : b<99
        ·
          by_cases h92 : b<92
          ·
            by_cases h88 : b<88
            ·
              by_cases h86 : b<86
              ·
                have he : b=85 := by omega
                subst b
                change blockCheck caseLookup (64*85) Case2053.rowBlock00085=true
                exact block_00085
              ·
                by_cases h87 : b<87
                ·
                  have he : b=86 := by omega
                  subst b
                  change blockCheck caseLookup (64*86) Case2053.rowBlock00086=true
                  exact block_00086
                ·
                  have he : b=87 := by omega
                  subst b
                  change blockCheck caseLookup (64*87) Case2053.rowBlock00087=true
                  exact block_00087
            ·
              by_cases h90 : b<90
              ·
                by_cases h89 : b<89
                ·
                  have he : b=88 := by omega
                  subst b
                  change blockCheck caseLookup (64*88) Case2053.rowBlock00088=true
                  exact block_00088
                ·
                  have he : b=89 := by omega
                  subst b
                  change blockCheck caseLookup (64*89) Case2053.rowBlock00089=true
                  exact block_00089
              ·
                by_cases h91 : b<91
                ·
                  have he : b=90 := by omega
                  subst b
                  change blockCheck caseLookup (64*90) Case2053.rowBlock00090=true
                  exact block_00090
                ·
                  have he : b=91 := by omega
                  subst b
                  change blockCheck caseLookup (64*91) Case2053.rowBlock00091=true
                  exact block_00091
          ·
            by_cases h95 : b<95
            ·
              by_cases h93 : b<93
              ·
                have he : b=92 := by omega
                subst b
                change blockCheck caseLookup (64*92) Case2053.rowBlock00092=true
                exact block_00092
              ·
                by_cases h94 : b<94
                ·
                  have he : b=93 := by omega
                  subst b
                  change blockCheck caseLookup (64*93) Case2053.rowBlock00093=true
                  exact block_00093
                ·
                  have he : b=94 := by omega
                  subst b
                  change blockCheck caseLookup (64*94) Case2053.rowBlock00094=true
                  exact block_00094
            ·
              by_cases h97 : b<97
              ·
                by_cases h96 : b<96
                ·
                  have he : b=95 := by omega
                  subst b
                  change blockCheck caseLookup (64*95) Case2053.rowBlock00095=true
                  exact block_00095
                ·
                  have he : b=96 := by omega
                  subst b
                  change blockCheck caseLookup (64*96) Case2053.rowBlock00096=true
                  exact block_00096
              ·
                by_cases h98 : b<98
                ·
                  have he : b=97 := by omega
                  subst b
                  change blockCheck caseLookup (64*97) Case2053.rowBlock00097=true
                  exact block_00097
                ·
                  have he : b=98 := by omega
                  subst b
                  change blockCheck caseLookup (64*98) Case2053.rowBlock00098=true
                  exact block_00098
        ·
          by_cases h106 : b<106
          ·
            by_cases h102 : b<102
            ·
              by_cases h100 : b<100
              ·
                have he : b=99 := by omega
                subst b
                change blockCheck caseLookup (64*99) Case2053.rowBlock00099=true
                exact block_00099
              ·
                by_cases h101 : b<101
                ·
                  have he : b=100 := by omega
                  subst b
                  change blockCheck caseLookup (64*100) Case2053.rowBlock00100=true
                  exact block_00100
                ·
                  have he : b=101 := by omega
                  subst b
                  change blockCheck caseLookup (64*101) Case2053.rowBlock00101=true
                  exact block_00101
            ·
              by_cases h104 : b<104
              ·
                by_cases h103 : b<103
                ·
                  have he : b=102 := by omega
                  subst b
                  change blockCheck caseLookup (64*102) Case2053.rowBlock00102=true
                  exact block_00102
                ·
                  have he : b=103 := by omega
                  subst b
                  change blockCheck caseLookup (64*103) Case2053.rowBlock00103=true
                  exact block_00103
              ·
                by_cases h105 : b<105
                ·
                  have he : b=104 := by omega
                  subst b
                  change blockCheck caseLookup (64*104) Case2053.rowBlock00104=true
                  exact block_00104
                ·
                  have he : b=105 := by omega
                  subst b
                  change blockCheck caseLookup (64*105) Case2053.rowBlock00105=true
                  exact block_00105
          ·
            by_cases h110 : b<110
            ·
              by_cases h108 : b<108
              ·
                by_cases h107 : b<107
                ·
                  have he : b=106 := by omega
                  subst b
                  change blockCheck caseLookup (64*106) Case2053.rowBlock00106=true
                  exact block_00106
                ·
                  have he : b=107 := by omega
                  subst b
                  change blockCheck caseLookup (64*107) Case2053.rowBlock00107=true
                  exact block_00107
              ·
                by_cases h109 : b<109
                ·
                  have he : b=108 := by omega
                  subst b
                  change blockCheck caseLookup (64*108) Case2053.rowBlock00108=true
                  exact block_00108
                ·
                  have he : b=109 := by omega
                  subst b
                  change blockCheck caseLookup (64*109) Case2053.rowBlock00109=true
                  exact block_00109
            ·
              by_cases h112 : b<112
              ·
                by_cases h111 : b<111
                ·
                  have he : b=110 := by omega
                  subst b
                  change blockCheck caseLookup (64*110) Case2053.rowBlock00110=true
                  exact block_00110
                ·
                  have he : b=111 := by omega
                  subst b
                  change blockCheck caseLookup (64*111) Case2053.rowBlock00111=true
                  exact block_00111
              ·
                by_cases h113 : b<113
                ·
                  have he : b=112 := by omega
                  subst b
                  change blockCheck caseLookup (64*112) Case2053.rowBlock00112=true
                  exact block_00112
                ·
                  have he : b=113 := by omega
                  subst b
                  change blockCheck caseLookup (64*113) Case2053.rowBlock00113=true
                  exact block_00113
  ·
    by_cases h171 : b<171
    ·
      by_cases h142 : b<142
      ·
        by_cases h128 : b<128
        ·
          by_cases h121 : b<121
          ·
            by_cases h117 : b<117
            ·
              by_cases h115 : b<115
              ·
                have he : b=114 := by omega
                subst b
                change blockCheck caseLookup (64*114) Case2053.rowBlock00114=true
                exact block_00114
              ·
                by_cases h116 : b<116
                ·
                  have he : b=115 := by omega
                  subst b
                  change blockCheck caseLookup (64*115) Case2053.rowBlock00115=true
                  exact block_00115
                ·
                  have he : b=116 := by omega
                  subst b
                  change blockCheck caseLookup (64*116) Case2053.rowBlock00116=true
                  exact block_00116
            ·
              by_cases h119 : b<119
              ·
                by_cases h118 : b<118
                ·
                  have he : b=117 := by omega
                  subst b
                  change blockCheck caseLookup (64*117) Case2053.rowBlock00117=true
                  exact block_00117
                ·
                  have he : b=118 := by omega
                  subst b
                  change blockCheck caseLookup (64*118) Case2053.rowBlock00118=true
                  exact block_00118
              ·
                by_cases h120 : b<120
                ·
                  have he : b=119 := by omega
                  subst b
                  change blockCheck caseLookup (64*119) Case2053.rowBlock00119=true
                  exact block_00119
                ·
                  have he : b=120 := by omega
                  subst b
                  change blockCheck caseLookup (64*120) Case2053.rowBlock00120=true
                  exact block_00120
          ·
            by_cases h124 : b<124
            ·
              by_cases h122 : b<122
              ·
                have he : b=121 := by omega
                subst b
                change blockCheck caseLookup (64*121) Case2053.rowBlock00121=true
                exact block_00121
              ·
                by_cases h123 : b<123
                ·
                  have he : b=122 := by omega
                  subst b
                  change blockCheck caseLookup (64*122) Case2053.rowBlock00122=true
                  exact block_00122
                ·
                  have he : b=123 := by omega
                  subst b
                  change blockCheck caseLookup (64*123) Case2053.rowBlock00123=true
                  exact block_00123
            ·
              by_cases h126 : b<126
              ·
                by_cases h125 : b<125
                ·
                  have he : b=124 := by omega
                  subst b
                  change blockCheck caseLookup (64*124) Case2053.rowBlock00124=true
                  exact block_00124
                ·
                  have he : b=125 := by omega
                  subst b
                  change blockCheck caseLookup (64*125) Case2053.rowBlock00125=true
                  exact block_00125
              ·
                by_cases h127 : b<127
                ·
                  have he : b=126 := by omega
                  subst b
                  change blockCheck caseLookup (64*126) Case2053.rowBlock00126=true
                  exact block_00126
                ·
                  have he : b=127 := by omega
                  subst b
                  change blockCheck caseLookup (64*127) Case2053.rowBlock00127=true
                  exact block_00127
        ·
          by_cases h135 : b<135
          ·
            by_cases h131 : b<131
            ·
              by_cases h129 : b<129
              ·
                have he : b=128 := by omega
                subst b
                change blockCheck caseLookup (64*128) Case2053.rowBlock00128=true
                exact block_00128
              ·
                by_cases h130 : b<130
                ·
                  have he : b=129 := by omega
                  subst b
                  change blockCheck caseLookup (64*129) Case2053.rowBlock00129=true
                  exact block_00129
                ·
                  have he : b=130 := by omega
                  subst b
                  change blockCheck caseLookup (64*130) Case2053.rowBlock00130=true
                  exact block_00130
            ·
              by_cases h133 : b<133
              ·
                by_cases h132 : b<132
                ·
                  have he : b=131 := by omega
                  subst b
                  change blockCheck caseLookup (64*131) Case2053.rowBlock00131=true
                  exact block_00131
                ·
                  have he : b=132 := by omega
                  subst b
                  change blockCheck caseLookup (64*132) Case2053.rowBlock00132=true
                  exact block_00132
              ·
                by_cases h134 : b<134
                ·
                  have he : b=133 := by omega
                  subst b
                  change blockCheck caseLookup (64*133) Case2053.rowBlock00133=true
                  exact block_00133
                ·
                  have he : b=134 := by omega
                  subst b
                  change blockCheck caseLookup (64*134) Case2053.rowBlock00134=true
                  exact block_00134
          ·
            by_cases h138 : b<138
            ·
              by_cases h136 : b<136
              ·
                have he : b=135 := by omega
                subst b
                change blockCheck caseLookup (64*135) Case2053.rowBlock00135=true
                exact block_00135
              ·
                by_cases h137 : b<137
                ·
                  have he : b=136 := by omega
                  subst b
                  change blockCheck caseLookup (64*136) Case2053.rowBlock00136=true
                  exact block_00136
                ·
                  have he : b=137 := by omega
                  subst b
                  change blockCheck caseLookup (64*137) Case2053.rowBlock00137=true
                  exact block_00137
            ·
              by_cases h140 : b<140
              ·
                by_cases h139 : b<139
                ·
                  have he : b=138 := by omega
                  subst b
                  change blockCheck caseLookup (64*138) Case2053.rowBlock00138=true
                  exact block_00138
                ·
                  have he : b=139 := by omega
                  subst b
                  change blockCheck caseLookup (64*139) Case2053.rowBlock00139=true
                  exact block_00139
              ·
                by_cases h141 : b<141
                ·
                  have he : b=140 := by omega
                  subst b
                  change blockCheck caseLookup (64*140) Case2053.rowBlock00140=true
                  exact block_00140
                ·
                  have he : b=141 := by omega
                  subst b
                  change blockCheck caseLookup (64*141) Case2053.rowBlock00141=true
                  exact block_00141
      ·
        by_cases h156 : b<156
        ·
          by_cases h149 : b<149
          ·
            by_cases h145 : b<145
            ·
              by_cases h143 : b<143
              ·
                have he : b=142 := by omega
                subst b
                change blockCheck caseLookup (64*142) Case2053.rowBlock00142=true
                exact block_00142
              ·
                by_cases h144 : b<144
                ·
                  have he : b=143 := by omega
                  subst b
                  change blockCheck caseLookup (64*143) Case2053.rowBlock00143=true
                  exact block_00143
                ·
                  have he : b=144 := by omega
                  subst b
                  change blockCheck caseLookup (64*144) Case2053.rowBlock00144=true
                  exact block_00144
            ·
              by_cases h147 : b<147
              ·
                by_cases h146 : b<146
                ·
                  have he : b=145 := by omega
                  subst b
                  change blockCheck caseLookup (64*145) Case2053.rowBlock00145=true
                  exact block_00145
                ·
                  have he : b=146 := by omega
                  subst b
                  change blockCheck caseLookup (64*146) Case2053.rowBlock00146=true
                  exact block_00146
              ·
                by_cases h148 : b<148
                ·
                  have he : b=147 := by omega
                  subst b
                  change blockCheck caseLookup (64*147) Case2053.rowBlock00147=true
                  exact block_00147
                ·
                  have he : b=148 := by omega
                  subst b
                  change blockCheck caseLookup (64*148) Case2053.rowBlock00148=true
                  exact block_00148
          ·
            by_cases h152 : b<152
            ·
              by_cases h150 : b<150
              ·
                have he : b=149 := by omega
                subst b
                change blockCheck caseLookup (64*149) Case2053.rowBlock00149=true
                exact block_00149
              ·
                by_cases h151 : b<151
                ·
                  have he : b=150 := by omega
                  subst b
                  change blockCheck caseLookup (64*150) Case2053.rowBlock00150=true
                  exact block_00150
                ·
                  have he : b=151 := by omega
                  subst b
                  change blockCheck caseLookup (64*151) Case2053.rowBlock00151=true
                  exact block_00151
            ·
              by_cases h154 : b<154
              ·
                by_cases h153 : b<153
                ·
                  have he : b=152 := by omega
                  subst b
                  change blockCheck caseLookup (64*152) Case2053.rowBlock00152=true
                  exact block_00152
                ·
                  have he : b=153 := by omega
                  subst b
                  change blockCheck caseLookup (64*153) Case2053.rowBlock00153=true
                  exact block_00153
              ·
                by_cases h155 : b<155
                ·
                  have he : b=154 := by omega
                  subst b
                  change blockCheck caseLookup (64*154) Case2053.rowBlock00154=true
                  exact block_00154
                ·
                  have he : b=155 := by omega
                  subst b
                  change blockCheck caseLookup (64*155) Case2053.rowBlock00155=true
                  exact block_00155
        ·
          by_cases h163 : b<163
          ·
            by_cases h159 : b<159
            ·
              by_cases h157 : b<157
              ·
                have he : b=156 := by omega
                subst b
                change blockCheck caseLookup (64*156) Case2053.rowBlock00156=true
                exact block_00156
              ·
                by_cases h158 : b<158
                ·
                  have he : b=157 := by omega
                  subst b
                  change blockCheck caseLookup (64*157) Case2053.rowBlock00157=true
                  exact block_00157
                ·
                  have he : b=158 := by omega
                  subst b
                  change blockCheck caseLookup (64*158) Case2053.rowBlock00158=true
                  exact block_00158
            ·
              by_cases h161 : b<161
              ·
                by_cases h160 : b<160
                ·
                  have he : b=159 := by omega
                  subst b
                  change blockCheck caseLookup (64*159) Case2053.rowBlock00159=true
                  exact block_00159
                ·
                  have he : b=160 := by omega
                  subst b
                  change blockCheck caseLookup (64*160) Case2053.rowBlock00160=true
                  exact block_00160
              ·
                by_cases h162 : b<162
                ·
                  have he : b=161 := by omega
                  subst b
                  change blockCheck caseLookup (64*161) Case2053.rowBlock00161=true
                  exact block_00161
                ·
                  have he : b=162 := by omega
                  subst b
                  change blockCheck caseLookup (64*162) Case2053.rowBlock00162=true
                  exact block_00162
          ·
            by_cases h167 : b<167
            ·
              by_cases h165 : b<165
              ·
                by_cases h164 : b<164
                ·
                  have he : b=163 := by omega
                  subst b
                  change blockCheck caseLookup (64*163) Case2053.rowBlock00163=true
                  exact block_00163
                ·
                  have he : b=164 := by omega
                  subst b
                  change blockCheck caseLookup (64*164) Case2053.rowBlock00164=true
                  exact block_00164
              ·
                by_cases h166 : b<166
                ·
                  have he : b=165 := by omega
                  subst b
                  change blockCheck caseLookup (64*165) Case2053.rowBlock00165=true
                  exact block_00165
                ·
                  have he : b=166 := by omega
                  subst b
                  change blockCheck caseLookup (64*166) Case2053.rowBlock00166=true
                  exact block_00166
            ·
              by_cases h169 : b<169
              ·
                by_cases h168 : b<168
                ·
                  have he : b=167 := by omega
                  subst b
                  change blockCheck caseLookup (64*167) Case2053.rowBlock00167=true
                  exact block_00167
                ·
                  have he : b=168 := by omega
                  subst b
                  change blockCheck caseLookup (64*168) Case2053.rowBlock00168=true
                  exact block_00168
              ·
                by_cases h170 : b<170
                ·
                  have he : b=169 := by omega
                  subst b
                  change blockCheck caseLookup (64*169) Case2053.rowBlock00169=true
                  exact block_00169
                ·
                  have he : b=170 := by omega
                  subst b
                  change blockCheck caseLookup (64*170) Case2053.rowBlock00170=true
                  exact block_00170
    ·
      by_cases h199 : b<199
      ·
        by_cases h185 : b<185
        ·
          by_cases h178 : b<178
          ·
            by_cases h174 : b<174
            ·
              by_cases h172 : b<172
              ·
                have he : b=171 := by omega
                subst b
                change blockCheck caseLookup (64*171) Case2053.rowBlock00171=true
                exact block_00171
              ·
                by_cases h173 : b<173
                ·
                  have he : b=172 := by omega
                  subst b
                  change blockCheck caseLookup (64*172) Case2053.rowBlock00172=true
                  exact block_00172
                ·
                  have he : b=173 := by omega
                  subst b
                  change blockCheck caseLookup (64*173) Case2053.rowBlock00173=true
                  exact block_00173
            ·
              by_cases h176 : b<176
              ·
                by_cases h175 : b<175
                ·
                  have he : b=174 := by omega
                  subst b
                  change blockCheck caseLookup (64*174) Case2053.rowBlock00174=true
                  exact block_00174
                ·
                  have he : b=175 := by omega
                  subst b
                  change blockCheck caseLookup (64*175) Case2053.rowBlock00175=true
                  exact block_00175
              ·
                by_cases h177 : b<177
                ·
                  have he : b=176 := by omega
                  subst b
                  change blockCheck caseLookup (64*176) Case2053.rowBlock00176=true
                  exact block_00176
                ·
                  have he : b=177 := by omega
                  subst b
                  change blockCheck caseLookup (64*177) Case2053.rowBlock00177=true
                  exact block_00177
          ·
            by_cases h181 : b<181
            ·
              by_cases h179 : b<179
              ·
                have he : b=178 := by omega
                subst b
                change blockCheck caseLookup (64*178) Case2053.rowBlock00178=true
                exact block_00178
              ·
                by_cases h180 : b<180
                ·
                  have he : b=179 := by omega
                  subst b
                  change blockCheck caseLookup (64*179) Case2053.rowBlock00179=true
                  exact block_00179
                ·
                  have he : b=180 := by omega
                  subst b
                  change blockCheck caseLookup (64*180) Case2053.rowBlock00180=true
                  exact block_00180
            ·
              by_cases h183 : b<183
              ·
                by_cases h182 : b<182
                ·
                  have he : b=181 := by omega
                  subst b
                  change blockCheck caseLookup (64*181) Case2053.rowBlock00181=true
                  exact block_00181
                ·
                  have he : b=182 := by omega
                  subst b
                  change blockCheck caseLookup (64*182) Case2053.rowBlock00182=true
                  exact block_00182
              ·
                by_cases h184 : b<184
                ·
                  have he : b=183 := by omega
                  subst b
                  change blockCheck caseLookup (64*183) Case2053.rowBlock00183=true
                  exact block_00183
                ·
                  have he : b=184 := by omega
                  subst b
                  change blockCheck caseLookup (64*184) Case2053.rowBlock00184=true
                  exact block_00184
        ·
          by_cases h192 : b<192
          ·
            by_cases h188 : b<188
            ·
              by_cases h186 : b<186
              ·
                have he : b=185 := by omega
                subst b
                change blockCheck caseLookup (64*185) Case2053.rowBlock00185=true
                exact block_00185
              ·
                by_cases h187 : b<187
                ·
                  have he : b=186 := by omega
                  subst b
                  change blockCheck caseLookup (64*186) Case2053.rowBlock00186=true
                  exact block_00186
                ·
                  have he : b=187 := by omega
                  subst b
                  change blockCheck caseLookup (64*187) Case2053.rowBlock00187=true
                  exact block_00187
            ·
              by_cases h190 : b<190
              ·
                by_cases h189 : b<189
                ·
                  have he : b=188 := by omega
                  subst b
                  change blockCheck caseLookup (64*188) Case2053.rowBlock00188=true
                  exact block_00188
                ·
                  have he : b=189 := by omega
                  subst b
                  change blockCheck caseLookup (64*189) Case2053.rowBlock00189=true
                  exact block_00189
              ·
                by_cases h191 : b<191
                ·
                  have he : b=190 := by omega
                  subst b
                  change blockCheck caseLookup (64*190) Case2053.rowBlock00190=true
                  exact block_00190
                ·
                  have he : b=191 := by omega
                  subst b
                  change blockCheck caseLookup (64*191) Case2053.rowBlock00191=true
                  exact block_00191
          ·
            by_cases h195 : b<195
            ·
              by_cases h193 : b<193
              ·
                have he : b=192 := by omega
                subst b
                change blockCheck caseLookup (64*192) Case2053.rowBlock00192=true
                exact block_00192
              ·
                by_cases h194 : b<194
                ·
                  have he : b=193 := by omega
                  subst b
                  change blockCheck caseLookup (64*193) Case2053.rowBlock00193=true
                  exact block_00193
                ·
                  have he : b=194 := by omega
                  subst b
                  change blockCheck caseLookup (64*194) Case2053.rowBlock00194=true
                  exact block_00194
            ·
              by_cases h197 : b<197
              ·
                by_cases h196 : b<196
                ·
                  have he : b=195 := by omega
                  subst b
                  change blockCheck caseLookup (64*195) Case2053.rowBlock00195=true
                  exact block_00195
                ·
                  have he : b=196 := by omega
                  subst b
                  change blockCheck caseLookup (64*196) Case2053.rowBlock00196=true
                  exact block_00196
              ·
                by_cases h198 : b<198
                ·
                  have he : b=197 := by omega
                  subst b
                  change blockCheck caseLookup (64*197) Case2053.rowBlock00197=true
                  exact block_00197
                ·
                  have he : b=198 := by omega
                  subst b
                  change blockCheck caseLookup (64*198) Case2053.rowBlock00198=true
                  exact block_00198
      ·
        by_cases h213 : b<213
        ·
          by_cases h206 : b<206
          ·
            by_cases h202 : b<202
            ·
              by_cases h200 : b<200
              ·
                have he : b=199 := by omega
                subst b
                change blockCheck caseLookup (64*199) Case2053.rowBlock00199=true
                exact block_00199
              ·
                by_cases h201 : b<201
                ·
                  have he : b=200 := by omega
                  subst b
                  change blockCheck caseLookup (64*200) Case2053.rowBlock00200=true
                  exact block_00200
                ·
                  have he : b=201 := by omega
                  subst b
                  change blockCheck caseLookup (64*201) Case2053.rowBlock00201=true
                  exact block_00201
            ·
              by_cases h204 : b<204
              ·
                by_cases h203 : b<203
                ·
                  have he : b=202 := by omega
                  subst b
                  change blockCheck caseLookup (64*202) Case2053.rowBlock00202=true
                  exact block_00202
                ·
                  have he : b=203 := by omega
                  subst b
                  change blockCheck caseLookup (64*203) Case2053.rowBlock00203=true
                  exact block_00203
              ·
                by_cases h205 : b<205
                ·
                  have he : b=204 := by omega
                  subst b
                  change blockCheck caseLookup (64*204) Case2053.rowBlock00204=true
                  exact block_00204
                ·
                  have he : b=205 := by omega
                  subst b
                  change blockCheck caseLookup (64*205) Case2053.rowBlock00205=true
                  exact block_00205
          ·
            by_cases h209 : b<209
            ·
              by_cases h207 : b<207
              ·
                have he : b=206 := by omega
                subst b
                change blockCheck caseLookup (64*206) Case2053.rowBlock00206=true
                exact block_00206
              ·
                by_cases h208 : b<208
                ·
                  have he : b=207 := by omega
                  subst b
                  change blockCheck caseLookup (64*207) Case2053.rowBlock00207=true
                  exact block_00207
                ·
                  have he : b=208 := by omega
                  subst b
                  change blockCheck caseLookup (64*208) Case2053.rowBlock00208=true
                  exact block_00208
            ·
              by_cases h211 : b<211
              ·
                by_cases h210 : b<210
                ·
                  have he : b=209 := by omega
                  subst b
                  change blockCheck caseLookup (64*209) Case2053.rowBlock00209=true
                  exact block_00209
                ·
                  have he : b=210 := by omega
                  subst b
                  change blockCheck caseLookup (64*210) Case2053.rowBlock00210=true
                  exact block_00210
              ·
                by_cases h212 : b<212
                ·
                  have he : b=211 := by omega
                  subst b
                  change blockCheck caseLookup (64*211) Case2053.rowBlock00211=true
                  exact block_00211
                ·
                  have he : b=212 := by omega
                  subst b
                  change blockCheck caseLookup (64*212) Case2053.rowBlock00212=true
                  exact block_00212
        ·
          by_cases h220 : b<220
          ·
            by_cases h216 : b<216
            ·
              by_cases h214 : b<214
              ·
                have he : b=213 := by omega
                subst b
                change blockCheck caseLookup (64*213) Case2053.rowBlock00213=true
                exact block_00213
              ·
                by_cases h215 : b<215
                ·
                  have he : b=214 := by omega
                  subst b
                  change blockCheck caseLookup (64*214) Case2053.rowBlock00214=true
                  exact block_00214
                ·
                  have he : b=215 := by omega
                  subst b
                  change blockCheck caseLookup (64*215) Case2053.rowBlock00215=true
                  exact block_00215
            ·
              by_cases h218 : b<218
              ·
                by_cases h217 : b<217
                ·
                  have he : b=216 := by omega
                  subst b
                  change blockCheck caseLookup (64*216) Case2053.rowBlock00216=true
                  exact block_00216
                ·
                  have he : b=217 := by omega
                  subst b
                  change blockCheck caseLookup (64*217) Case2053.rowBlock00217=true
                  exact block_00217
              ·
                by_cases h219 : b<219
                ·
                  have he : b=218 := by omega
                  subst b
                  change blockCheck caseLookup (64*218) Case2053.rowBlock00218=true
                  exact block_00218
                ·
                  have he : b=219 := by omega
                  subst b
                  change blockCheck caseLookup (64*219) Case2053.rowBlock00219=true
                  exact block_00219
          ·
            by_cases h224 : b<224
            ·
              by_cases h222 : b<222
              ·
                by_cases h221 : b<221
                ·
                  have he : b=220 := by omega
                  subst b
                  change blockCheck caseLookup (64*220) Case2053.rowBlock00220=true
                  exact block_00220
                ·
                  have he : b=221 := by omega
                  subst b
                  change blockCheck caseLookup (64*221) Case2053.rowBlock00221=true
                  exact block_00221
              ·
                by_cases h223 : b<223
                ·
                  have he : b=222 := by omega
                  subst b
                  change blockCheck caseLookup (64*222) Case2053.rowBlock00222=true
                  exact block_00222
                ·
                  have he : b=223 := by omega
                  subst b
                  change blockCheck caseLookup (64*223) Case2053.rowBlock00223=true
                  exact block_00223
            ·
              by_cases h226 : b<226
              ·
                by_cases h225 : b<225
                ·
                  have he : b=224 := by omega
                  subst b
                  change blockCheck caseLookup (64*224) Case2053.rowBlock00224=true
                  exact block_00224
                ·
                  have he : b=225 := by omega
                  subst b
                  change blockCheck caseLookup (64*225) Case2053.rowBlock00225=true
                  exact block_00225
              ·
                by_cases h227 : b<227
                ·
                  have he : b=226 := by omega
                  subst b
                  change blockCheck caseLookup (64*226) Case2053.rowBlock00226=true
                  exact block_00226
                ·
                  have he : b=227 := by omega
                  subst b
                  change blockCheck caseLookup (64*227) Case2053.rowBlock00227=true
                  exact block_00227
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2053.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2053.nodeCount Case2053.getRow Case2053.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2053.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2053.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2053.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2053
namespace TanukiP62.OutputGraphBranchCover.SplitCase2054
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2054.nodeCount Case2054.getRow Case2054.getWeight
theorem root_bound : Case2054.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2054.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2054.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2054.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2054.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2054.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2054.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2054.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2054.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2054.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case2054.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case2054.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case2054.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case2054.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case2054.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case2054.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case2054.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case2054.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case2054.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case2054.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case2054.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case2054.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case2054.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case2054.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case2054.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case2054.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case2054.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case2054.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case2054.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case2054.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case2054.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case2054.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case2054.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case2054.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case2054.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case2054.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case2054.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem block_00031 : blockCheck caseLookup 1984 Case2054.rowBlock00031=true := by decide +kernel
#print axioms block_00031
theorem block_00032 : blockCheck caseLookup 2048 Case2054.rowBlock00032=true := by decide +kernel
#print axioms block_00032
theorem block_00033 : blockCheck caseLookup 2112 Case2054.rowBlock00033=true := by decide +kernel
#print axioms block_00033
theorem block_00034 : blockCheck caseLookup 2176 Case2054.rowBlock00034=true := by decide +kernel
#print axioms block_00034
theorem block_00035 : blockCheck caseLookup 2240 Case2054.rowBlock00035=true := by decide +kernel
#print axioms block_00035
theorem block_00036 : blockCheck caseLookup 2304 Case2054.rowBlock00036=true := by decide +kernel
#print axioms block_00036
theorem block_00037 : blockCheck caseLookup 2368 Case2054.rowBlock00037=true := by decide +kernel
#print axioms block_00037
theorem block_00038 : blockCheck caseLookup 2432 Case2054.rowBlock00038=true := by decide +kernel
#print axioms block_00038
theorem block_00039 : blockCheck caseLookup 2496 Case2054.rowBlock00039=true := by decide +kernel
#print axioms block_00039
theorem block_00040 : blockCheck caseLookup 2560 Case2054.rowBlock00040=true := by decide +kernel
#print axioms block_00040
theorem block_00041 : blockCheck caseLookup 2624 Case2054.rowBlock00041=true := by decide +kernel
#print axioms block_00041
theorem block_00042 : blockCheck caseLookup 2688 Case2054.rowBlock00042=true := by decide +kernel
#print axioms block_00042
theorem block_00043 : blockCheck caseLookup 2752 Case2054.rowBlock00043=true := by decide +kernel
#print axioms block_00043
theorem block_00044 : blockCheck caseLookup 2816 Case2054.rowBlock00044=true := by decide +kernel
#print axioms block_00044
theorem block_00045 : blockCheck caseLookup 2880 Case2054.rowBlock00045=true := by decide +kernel
#print axioms block_00045
theorem block_00046 : blockCheck caseLookup 2944 Case2054.rowBlock00046=true := by decide +kernel
#print axioms block_00046
theorem block_00047 : blockCheck caseLookup 3008 Case2054.rowBlock00047=true := by decide +kernel
#print axioms block_00047
theorem block_00048 : blockCheck caseLookup 3072 Case2054.rowBlock00048=true := by decide +kernel
#print axioms block_00048
theorem block_00049 : blockCheck caseLookup 3136 Case2054.rowBlock00049=true := by decide +kernel
#print axioms block_00049
theorem block_00050 : blockCheck caseLookup 3200 Case2054.rowBlock00050=true := by decide +kernel
#print axioms block_00050
theorem block_00051 : blockCheck caseLookup 3264 Case2054.rowBlock00051=true := by decide +kernel
#print axioms block_00051
theorem block_00052 : blockCheck caseLookup 3328 Case2054.rowBlock00052=true := by decide +kernel
#print axioms block_00052
theorem block_00053 : blockCheck caseLookup 3392 Case2054.rowBlock00053=true := by decide +kernel
#print axioms block_00053
theorem block_00054 : blockCheck caseLookup 3456 Case2054.rowBlock00054=true := by decide +kernel
#print axioms block_00054
theorem block_00055 : blockCheck caseLookup 3520 Case2054.rowBlock00055=true := by decide +kernel
#print axioms block_00055
theorem block_00056 : blockCheck caseLookup 3584 Case2054.rowBlock00056=true := by decide +kernel
#print axioms block_00056
theorem block_00057 : blockCheck caseLookup 3648 Case2054.rowBlock00057=true := by decide +kernel
#print axioms block_00057
theorem block_00058 : blockCheck caseLookup 3712 Case2054.rowBlock00058=true := by decide +kernel
#print axioms block_00058
theorem block_00059 : blockCheck caseLookup 3776 Case2054.rowBlock00059=true := by decide +kernel
#print axioms block_00059
theorem block_00060 : blockCheck caseLookup 3840 Case2054.rowBlock00060=true := by decide +kernel
#print axioms block_00060
theorem block_00061 : blockCheck caseLookup 3904 Case2054.rowBlock00061=true := by decide +kernel
#print axioms block_00061
theorem block_00062 : blockCheck caseLookup 3968 Case2054.rowBlock00062=true := by decide +kernel
#print axioms block_00062
theorem block_00063 : blockCheck caseLookup 4032 Case2054.rowBlock00063=true := by decide +kernel
#print axioms block_00063
theorem block_00064 : blockCheck caseLookup 4096 Case2054.rowBlock00064=true := by decide +kernel
#print axioms block_00064
theorem block_00065 : blockCheck caseLookup 4160 Case2054.rowBlock00065=true := by decide +kernel
#print axioms block_00065
theorem block_00066 : blockCheck caseLookup 4224 Case2054.rowBlock00066=true := by decide +kernel
#print axioms block_00066
theorem block_00067 : blockCheck caseLookup 4288 Case2054.rowBlock00067=true := by decide +kernel
#print axioms block_00067
theorem block_00068 : blockCheck caseLookup 4352 Case2054.rowBlock00068=true := by decide +kernel
#print axioms block_00068
theorem block_00069 : blockCheck caseLookup 4416 Case2054.rowBlock00069=true := by decide +kernel
#print axioms block_00069
theorem block_00070 : blockCheck caseLookup 4480 Case2054.rowBlock00070=true := by decide +kernel
#print axioms block_00070
theorem block_00071 : blockCheck caseLookup 4544 Case2054.rowBlock00071=true := by decide +kernel
#print axioms block_00071
theorem block_00072 : blockCheck caseLookup 4608 Case2054.rowBlock00072=true := by decide +kernel
#print axioms block_00072
theorem block_00073 : blockCheck caseLookup 4672 Case2054.rowBlock00073=true := by decide +kernel
#print axioms block_00073
theorem block_00074 : blockCheck caseLookup 4736 Case2054.rowBlock00074=true := by decide +kernel
#print axioms block_00074
theorem block_00075 : blockCheck caseLookup 4800 Case2054.rowBlock00075=true := by decide +kernel
#print axioms block_00075
theorem block_00076 : blockCheck caseLookup 4864 Case2054.rowBlock00076=true := by decide +kernel
#print axioms block_00076
theorem block_00077 : blockCheck caseLookup 4928 Case2054.rowBlock00077=true := by decide +kernel
#print axioms block_00077
theorem block_00078 : blockCheck caseLookup 4992 Case2054.rowBlock00078=true := by decide +kernel
#print axioms block_00078
theorem block_00079 : blockCheck caseLookup 5056 Case2054.rowBlock00079=true := by decide +kernel
#print axioms block_00079
theorem block_00080 : blockCheck caseLookup 5120 Case2054.rowBlock00080=true := by decide +kernel
#print axioms block_00080
theorem block_00081 : blockCheck caseLookup 5184 Case2054.rowBlock00081=true := by decide +kernel
#print axioms block_00081
theorem block_00082 : blockCheck caseLookup 5248 Case2054.rowBlock00082=true := by decide +kernel
#print axioms block_00082
theorem block_00083 : blockCheck caseLookup 5312 Case2054.rowBlock00083=true := by decide +kernel
#print axioms block_00083
theorem block_00084 : blockCheck caseLookup 5376 Case2054.rowBlock00084=true := by decide +kernel
#print axioms block_00084
theorem block_00085 : blockCheck caseLookup 5440 Case2054.rowBlock00085=true := by decide +kernel
#print axioms block_00085
theorem block_00086 : blockCheck caseLookup 5504 Case2054.rowBlock00086=true := by decide +kernel
#print axioms block_00086
theorem block_00087 : blockCheck caseLookup 5568 Case2054.rowBlock00087=true := by decide +kernel
#print axioms block_00087
theorem block_00088 : blockCheck caseLookup 5632 Case2054.rowBlock00088=true := by decide +kernel
#print axioms block_00088
theorem block_00089 : blockCheck caseLookup 5696 Case2054.rowBlock00089=true := by decide +kernel
#print axioms block_00089
theorem block_00090 : blockCheck caseLookup 5760 Case2054.rowBlock00090=true := by decide +kernel
#print axioms block_00090
theorem block_00091 : blockCheck caseLookup 5824 Case2054.rowBlock00091=true := by decide +kernel
#print axioms block_00091
theorem block_00092 : blockCheck caseLookup 5888 Case2054.rowBlock00092=true := by decide +kernel
#print axioms block_00092
theorem block_00093 : blockCheck caseLookup 5952 Case2054.rowBlock00093=true := by decide +kernel
#print axioms block_00093
theorem block_00094 : blockCheck caseLookup 6016 Case2054.rowBlock00094=true := by decide +kernel
#print axioms block_00094
theorem block_00095 : blockCheck caseLookup 6080 Case2054.rowBlock00095=true := by decide +kernel
#print axioms block_00095
theorem block_00096 : blockCheck caseLookup 6144 Case2054.rowBlock00096=true := by decide +kernel
#print axioms block_00096
theorem block_00097 : blockCheck caseLookup 6208 Case2054.rowBlock00097=true := by decide +kernel
#print axioms block_00097
theorem block_00098 : blockCheck caseLookup 6272 Case2054.rowBlock00098=true := by decide +kernel
#print axioms block_00098
theorem block_00099 : blockCheck caseLookup 6336 Case2054.rowBlock00099=true := by decide +kernel
#print axioms block_00099
theorem block_00100 : blockCheck caseLookup 6400 Case2054.rowBlock00100=true := by decide +kernel
#print axioms block_00100
theorem block_00101 : blockCheck caseLookup 6464 Case2054.rowBlock00101=true := by decide +kernel
#print axioms block_00101
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2054.rowBlock b)=true := by
  change b<102 at hb
  by_cases h51 : b<51
  ·
    by_cases h25 : b<25
    ·
      by_cases h12 : b<12
      ·
        by_cases h6 : b<6
        ·
          by_cases h3 : b<3
          ·
            by_cases h1 : b<1
            ·
              have he : b=0 := by omega
              subst b
              change blockCheck caseLookup (64*0) Case2054.rowBlock00000=true
              exact block_00000
            ·
              by_cases h2 : b<2
              ·
                have he : b=1 := by omega
                subst b
                change blockCheck caseLookup (64*1) Case2054.rowBlock00001=true
                exact block_00001
              ·
                have he : b=2 := by omega
                subst b
                change blockCheck caseLookup (64*2) Case2054.rowBlock00002=true
                exact block_00002
          ·
            by_cases h4 : b<4
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck caseLookup (64*3) Case2054.rowBlock00003=true
              exact block_00003
            ·
              by_cases h5 : b<5
              ·
                have he : b=4 := by omega
                subst b
                change blockCheck caseLookup (64*4) Case2054.rowBlock00004=true
                exact block_00004
              ·
                have he : b=5 := by omega
                subst b
                change blockCheck caseLookup (64*5) Case2054.rowBlock00005=true
                exact block_00005
        ·
          by_cases h9 : b<9
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck caseLookup (64*6) Case2054.rowBlock00006=true
              exact block_00006
            ·
              by_cases h8 : b<8
              ·
                have he : b=7 := by omega
                subst b
                change blockCheck caseLookup (64*7) Case2054.rowBlock00007=true
                exact block_00007
              ·
                have he : b=8 := by omega
                subst b
                change blockCheck caseLookup (64*8) Case2054.rowBlock00008=true
                exact block_00008
          ·
            by_cases h10 : b<10
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck caseLookup (64*9) Case2054.rowBlock00009=true
              exact block_00009
            ·
              by_cases h11 : b<11
              ·
                have he : b=10 := by omega
                subst b
                change blockCheck caseLookup (64*10) Case2054.rowBlock00010=true
                exact block_00010
              ·
                have he : b=11 := by omega
                subst b
                change blockCheck caseLookup (64*11) Case2054.rowBlock00011=true
                exact block_00011
      ·
        by_cases h18 : b<18
        ·
          by_cases h15 : b<15
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck caseLookup (64*12) Case2054.rowBlock00012=true
              exact block_00012
            ·
              by_cases h14 : b<14
              ·
                have he : b=13 := by omega
                subst b
                change blockCheck caseLookup (64*13) Case2054.rowBlock00013=true
                exact block_00013
              ·
                have he : b=14 := by omega
                subst b
                change blockCheck caseLookup (64*14) Case2054.rowBlock00014=true
                exact block_00014
          ·
            by_cases h16 : b<16
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck caseLookup (64*15) Case2054.rowBlock00015=true
              exact block_00015
            ·
              by_cases h17 : b<17
              ·
                have he : b=16 := by omega
                subst b
                change blockCheck caseLookup (64*16) Case2054.rowBlock00016=true
                exact block_00016
              ·
                have he : b=17 := by omega
                subst b
                change blockCheck caseLookup (64*17) Case2054.rowBlock00017=true
                exact block_00017
        ·
          by_cases h21 : b<21
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck caseLookup (64*18) Case2054.rowBlock00018=true
              exact block_00018
            ·
              by_cases h20 : b<20
              ·
                have he : b=19 := by omega
                subst b
                change blockCheck caseLookup (64*19) Case2054.rowBlock00019=true
                exact block_00019
              ·
                have he : b=20 := by omega
                subst b
                change blockCheck caseLookup (64*20) Case2054.rowBlock00020=true
                exact block_00020
          ·
            by_cases h23 : b<23
            ·
              by_cases h22 : b<22
              ·
                have he : b=21 := by omega
                subst b
                change blockCheck caseLookup (64*21) Case2054.rowBlock00021=true
                exact block_00021
              ·
                have he : b=22 := by omega
                subst b
                change blockCheck caseLookup (64*22) Case2054.rowBlock00022=true
                exact block_00022
            ·
              by_cases h24 : b<24
              ·
                have he : b=23 := by omega
                subst b
                change blockCheck caseLookup (64*23) Case2054.rowBlock00023=true
                exact block_00023
              ·
                have he : b=24 := by omega
                subst b
                change blockCheck caseLookup (64*24) Case2054.rowBlock00024=true
                exact block_00024
    ·
      by_cases h38 : b<38
      ·
        by_cases h31 : b<31
        ·
          by_cases h28 : b<28
          ·
            by_cases h26 : b<26
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck caseLookup (64*25) Case2054.rowBlock00025=true
              exact block_00025
            ·
              by_cases h27 : b<27
              ·
                have he : b=26 := by omega
                subst b
                change blockCheck caseLookup (64*26) Case2054.rowBlock00026=true
                exact block_00026
              ·
                have he : b=27 := by omega
                subst b
                change blockCheck caseLookup (64*27) Case2054.rowBlock00027=true
                exact block_00027
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck caseLookup (64*28) Case2054.rowBlock00028=true
              exact block_00028
            ·
              by_cases h30 : b<30
              ·
                have he : b=29 := by omega
                subst b
                change blockCheck caseLookup (64*29) Case2054.rowBlock00029=true
                exact block_00029
              ·
                have he : b=30 := by omega
                subst b
                change blockCheck caseLookup (64*30) Case2054.rowBlock00030=true
                exact block_00030
        ·
          by_cases h34 : b<34
          ·
            by_cases h32 : b<32
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck caseLookup (64*31) Case2054.rowBlock00031=true
              exact block_00031
            ·
              by_cases h33 : b<33
              ·
                have he : b=32 := by omega
                subst b
                change blockCheck caseLookup (64*32) Case2054.rowBlock00032=true
                exact block_00032
              ·
                have he : b=33 := by omega
                subst b
                change blockCheck caseLookup (64*33) Case2054.rowBlock00033=true
                exact block_00033
          ·
            by_cases h36 : b<36
            ·
              by_cases h35 : b<35
              ·
                have he : b=34 := by omega
                subst b
                change blockCheck caseLookup (64*34) Case2054.rowBlock00034=true
                exact block_00034
              ·
                have he : b=35 := by omega
                subst b
                change blockCheck caseLookup (64*35) Case2054.rowBlock00035=true
                exact block_00035
            ·
              by_cases h37 : b<37
              ·
                have he : b=36 := by omega
                subst b
                change blockCheck caseLookup (64*36) Case2054.rowBlock00036=true
                exact block_00036
              ·
                have he : b=37 := by omega
                subst b
                change blockCheck caseLookup (64*37) Case2054.rowBlock00037=true
                exact block_00037
      ·
        by_cases h44 : b<44
        ·
          by_cases h41 : b<41
          ·
            by_cases h39 : b<39
            ·
              have he : b=38 := by omega
              subst b
              change blockCheck caseLookup (64*38) Case2054.rowBlock00038=true
              exact block_00038
            ·
              by_cases h40 : b<40
              ·
                have he : b=39 := by omega
                subst b
                change blockCheck caseLookup (64*39) Case2054.rowBlock00039=true
                exact block_00039
              ·
                have he : b=40 := by omega
                subst b
                change blockCheck caseLookup (64*40) Case2054.rowBlock00040=true
                exact block_00040
          ·
            by_cases h42 : b<42
            ·
              have he : b=41 := by omega
              subst b
              change blockCheck caseLookup (64*41) Case2054.rowBlock00041=true
              exact block_00041
            ·
              by_cases h43 : b<43
              ·
                have he : b=42 := by omega
                subst b
                change blockCheck caseLookup (64*42) Case2054.rowBlock00042=true
                exact block_00042
              ·
                have he : b=43 := by omega
                subst b
                change blockCheck caseLookup (64*43) Case2054.rowBlock00043=true
                exact block_00043
        ·
          by_cases h47 : b<47
          ·
            by_cases h45 : b<45
            ·
              have he : b=44 := by omega
              subst b
              change blockCheck caseLookup (64*44) Case2054.rowBlock00044=true
              exact block_00044
            ·
              by_cases h46 : b<46
              ·
                have he : b=45 := by omega
                subst b
                change blockCheck caseLookup (64*45) Case2054.rowBlock00045=true
                exact block_00045
              ·
                have he : b=46 := by omega
                subst b
                change blockCheck caseLookup (64*46) Case2054.rowBlock00046=true
                exact block_00046
          ·
            by_cases h49 : b<49
            ·
              by_cases h48 : b<48
              ·
                have he : b=47 := by omega
                subst b
                change blockCheck caseLookup (64*47) Case2054.rowBlock00047=true
                exact block_00047
              ·
                have he : b=48 := by omega
                subst b
                change blockCheck caseLookup (64*48) Case2054.rowBlock00048=true
                exact block_00048
            ·
              by_cases h50 : b<50
              ·
                have he : b=49 := by omega
                subst b
                change blockCheck caseLookup (64*49) Case2054.rowBlock00049=true
                exact block_00049
              ·
                have he : b=50 := by omega
                subst b
                change blockCheck caseLookup (64*50) Case2054.rowBlock00050=true
                exact block_00050
  ·
    by_cases h76 : b<76
    ·
      by_cases h63 : b<63
      ·
        by_cases h57 : b<57
        ·
          by_cases h54 : b<54
          ·
            by_cases h52 : b<52
            ·
              have he : b=51 := by omega
              subst b
              change blockCheck caseLookup (64*51) Case2054.rowBlock00051=true
              exact block_00051
            ·
              by_cases h53 : b<53
              ·
                have he : b=52 := by omega
                subst b
                change blockCheck caseLookup (64*52) Case2054.rowBlock00052=true
                exact block_00052
              ·
                have he : b=53 := by omega
                subst b
                change blockCheck caseLookup (64*53) Case2054.rowBlock00053=true
                exact block_00053
          ·
            by_cases h55 : b<55
            ·
              have he : b=54 := by omega
              subst b
              change blockCheck caseLookup (64*54) Case2054.rowBlock00054=true
              exact block_00054
            ·
              by_cases h56 : b<56
              ·
                have he : b=55 := by omega
                subst b
                change blockCheck caseLookup (64*55) Case2054.rowBlock00055=true
                exact block_00055
              ·
                have he : b=56 := by omega
                subst b
                change blockCheck caseLookup (64*56) Case2054.rowBlock00056=true
                exact block_00056
        ·
          by_cases h60 : b<60
          ·
            by_cases h58 : b<58
            ·
              have he : b=57 := by omega
              subst b
              change blockCheck caseLookup (64*57) Case2054.rowBlock00057=true
              exact block_00057
            ·
              by_cases h59 : b<59
              ·
                have he : b=58 := by omega
                subst b
                change blockCheck caseLookup (64*58) Case2054.rowBlock00058=true
                exact block_00058
              ·
                have he : b=59 := by omega
                subst b
                change blockCheck caseLookup (64*59) Case2054.rowBlock00059=true
                exact block_00059
          ·
            by_cases h61 : b<61
            ·
              have he : b=60 := by omega
              subst b
              change blockCheck caseLookup (64*60) Case2054.rowBlock00060=true
              exact block_00060
            ·
              by_cases h62 : b<62
              ·
                have he : b=61 := by omega
                subst b
                change blockCheck caseLookup (64*61) Case2054.rowBlock00061=true
                exact block_00061
              ·
                have he : b=62 := by omega
                subst b
                change blockCheck caseLookup (64*62) Case2054.rowBlock00062=true
                exact block_00062
      ·
        by_cases h69 : b<69
        ·
          by_cases h66 : b<66
          ·
            by_cases h64 : b<64
            ·
              have he : b=63 := by omega
              subst b
              change blockCheck caseLookup (64*63) Case2054.rowBlock00063=true
              exact block_00063
            ·
              by_cases h65 : b<65
              ·
                have he : b=64 := by omega
                subst b
                change blockCheck caseLookup (64*64) Case2054.rowBlock00064=true
                exact block_00064
              ·
                have he : b=65 := by omega
                subst b
                change blockCheck caseLookup (64*65) Case2054.rowBlock00065=true
                exact block_00065
          ·
            by_cases h67 : b<67
            ·
              have he : b=66 := by omega
              subst b
              change blockCheck caseLookup (64*66) Case2054.rowBlock00066=true
              exact block_00066
            ·
              by_cases h68 : b<68
              ·
                have he : b=67 := by omega
                subst b
                change blockCheck caseLookup (64*67) Case2054.rowBlock00067=true
                exact block_00067
              ·
                have he : b=68 := by omega
                subst b
                change blockCheck caseLookup (64*68) Case2054.rowBlock00068=true
                exact block_00068
        ·
          by_cases h72 : b<72
          ·
            by_cases h70 : b<70
            ·
              have he : b=69 := by omega
              subst b
              change blockCheck caseLookup (64*69) Case2054.rowBlock00069=true
              exact block_00069
            ·
              by_cases h71 : b<71
              ·
                have he : b=70 := by omega
                subst b
                change blockCheck caseLookup (64*70) Case2054.rowBlock00070=true
                exact block_00070
              ·
                have he : b=71 := by omega
                subst b
                change blockCheck caseLookup (64*71) Case2054.rowBlock00071=true
                exact block_00071
          ·
            by_cases h74 : b<74
            ·
              by_cases h73 : b<73
              ·
                have he : b=72 := by omega
                subst b
                change blockCheck caseLookup (64*72) Case2054.rowBlock00072=true
                exact block_00072
              ·
                have he : b=73 := by omega
                subst b
                change blockCheck caseLookup (64*73) Case2054.rowBlock00073=true
                exact block_00073
            ·
              by_cases h75 : b<75
              ·
                have he : b=74 := by omega
                subst b
                change blockCheck caseLookup (64*74) Case2054.rowBlock00074=true
                exact block_00074
              ·
                have he : b=75 := by omega
                subst b
                change blockCheck caseLookup (64*75) Case2054.rowBlock00075=true
                exact block_00075
    ·
      by_cases h89 : b<89
      ·
        by_cases h82 : b<82
        ·
          by_cases h79 : b<79
          ·
            by_cases h77 : b<77
            ·
              have he : b=76 := by omega
              subst b
              change blockCheck caseLookup (64*76) Case2054.rowBlock00076=true
              exact block_00076
            ·
              by_cases h78 : b<78
              ·
                have he : b=77 := by omega
                subst b
                change blockCheck caseLookup (64*77) Case2054.rowBlock00077=true
                exact block_00077
              ·
                have he : b=78 := by omega
                subst b
                change blockCheck caseLookup (64*78) Case2054.rowBlock00078=true
                exact block_00078
          ·
            by_cases h80 : b<80
            ·
              have he : b=79 := by omega
              subst b
              change blockCheck caseLookup (64*79) Case2054.rowBlock00079=true
              exact block_00079
            ·
              by_cases h81 : b<81
              ·
                have he : b=80 := by omega
                subst b
                change blockCheck caseLookup (64*80) Case2054.rowBlock00080=true
                exact block_00080
              ·
                have he : b=81 := by omega
                subst b
                change blockCheck caseLookup (64*81) Case2054.rowBlock00081=true
                exact block_00081
        ·
          by_cases h85 : b<85
          ·
            by_cases h83 : b<83
            ·
              have he : b=82 := by omega
              subst b
              change blockCheck caseLookup (64*82) Case2054.rowBlock00082=true
              exact block_00082
            ·
              by_cases h84 : b<84
              ·
                have he : b=83 := by omega
                subst b
                change blockCheck caseLookup (64*83) Case2054.rowBlock00083=true
                exact block_00083
              ·
                have he : b=84 := by omega
                subst b
                change blockCheck caseLookup (64*84) Case2054.rowBlock00084=true
                exact block_00084
          ·
            by_cases h87 : b<87
            ·
              by_cases h86 : b<86
              ·
                have he : b=85 := by omega
                subst b
                change blockCheck caseLookup (64*85) Case2054.rowBlock00085=true
                exact block_00085
              ·
                have he : b=86 := by omega
                subst b
                change blockCheck caseLookup (64*86) Case2054.rowBlock00086=true
                exact block_00086
            ·
              by_cases h88 : b<88
              ·
                have he : b=87 := by omega
                subst b
                change blockCheck caseLookup (64*87) Case2054.rowBlock00087=true
                exact block_00087
              ·
                have he : b=88 := by omega
                subst b
                change blockCheck caseLookup (64*88) Case2054.rowBlock00088=true
                exact block_00088
      ·
        by_cases h95 : b<95
        ·
          by_cases h92 : b<92
          ·
            by_cases h90 : b<90
            ·
              have he : b=89 := by omega
              subst b
              change blockCheck caseLookup (64*89) Case2054.rowBlock00089=true
              exact block_00089
            ·
              by_cases h91 : b<91
              ·
                have he : b=90 := by omega
                subst b
                change blockCheck caseLookup (64*90) Case2054.rowBlock00090=true
                exact block_00090
              ·
                have he : b=91 := by omega
                subst b
                change blockCheck caseLookup (64*91) Case2054.rowBlock00091=true
                exact block_00091
          ·
            by_cases h93 : b<93
            ·
              have he : b=92 := by omega
              subst b
              change blockCheck caseLookup (64*92) Case2054.rowBlock00092=true
              exact block_00092
            ·
              by_cases h94 : b<94
              ·
                have he : b=93 := by omega
                subst b
                change blockCheck caseLookup (64*93) Case2054.rowBlock00093=true
                exact block_00093
              ·
                have he : b=94 := by omega
                subst b
                change blockCheck caseLookup (64*94) Case2054.rowBlock00094=true
                exact block_00094
        ·
          by_cases h98 : b<98
          ·
            by_cases h96 : b<96
            ·
              have he : b=95 := by omega
              subst b
              change blockCheck caseLookup (64*95) Case2054.rowBlock00095=true
              exact block_00095
            ·
              by_cases h97 : b<97
              ·
                have he : b=96 := by omega
                subst b
                change blockCheck caseLookup (64*96) Case2054.rowBlock00096=true
                exact block_00096
              ·
                have he : b=97 := by omega
                subst b
                change blockCheck caseLookup (64*97) Case2054.rowBlock00097=true
                exact block_00097
          ·
            by_cases h100 : b<100
            ·
              by_cases h99 : b<99
              ·
                have he : b=98 := by omega
                subst b
                change blockCheck caseLookup (64*98) Case2054.rowBlock00098=true
                exact block_00098
              ·
                have he : b=99 := by omega
                subst b
                change blockCheck caseLookup (64*99) Case2054.rowBlock00099=true
                exact block_00099
            ·
              by_cases h101 : b<101
              ·
                have he : b=100 := by omega
                subst b
                change blockCheck caseLookup (64*100) Case2054.rowBlock00100=true
                exact block_00100
              ·
                have he : b=101 := by omega
                subst b
                change blockCheck caseLookup (64*101) Case2054.rowBlock00101=true
                exact block_00101
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2054.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2054.nodeCount Case2054.getRow Case2054.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2054.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2054.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2054.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2054
namespace TanukiP62.OutputGraphBranchCover.SplitCase2055
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2055.nodeCount Case2055.getRow Case2055.getWeight
theorem root_bound : Case2055.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2055.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2055.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2055.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2055.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2055.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2055.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2055.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2055.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2055.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case2055.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case2055.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case2055.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case2055.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case2055.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case2055.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case2055.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case2055.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case2055.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case2055.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case2055.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case2055.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case2055.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case2055.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case2055.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case2055.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case2055.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case2055.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case2055.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case2055.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case2055.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case2055.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case2055.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case2055.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case2055.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case2055.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case2055.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem block_00031 : blockCheck caseLookup 1984 Case2055.rowBlock00031=true := by decide +kernel
#print axioms block_00031
theorem block_00032 : blockCheck caseLookup 2048 Case2055.rowBlock00032=true := by decide +kernel
#print axioms block_00032
theorem block_00033 : blockCheck caseLookup 2112 Case2055.rowBlock00033=true := by decide +kernel
#print axioms block_00033
theorem block_00034 : blockCheck caseLookup 2176 Case2055.rowBlock00034=true := by decide +kernel
#print axioms block_00034
theorem block_00035 : blockCheck caseLookup 2240 Case2055.rowBlock00035=true := by decide +kernel
#print axioms block_00035
theorem block_00036 : blockCheck caseLookup 2304 Case2055.rowBlock00036=true := by decide +kernel
#print axioms block_00036
theorem block_00037 : blockCheck caseLookup 2368 Case2055.rowBlock00037=true := by decide +kernel
#print axioms block_00037
theorem block_00038 : blockCheck caseLookup 2432 Case2055.rowBlock00038=true := by decide +kernel
#print axioms block_00038
theorem block_00039 : blockCheck caseLookup 2496 Case2055.rowBlock00039=true := by decide +kernel
#print axioms block_00039
theorem block_00040 : blockCheck caseLookup 2560 Case2055.rowBlock00040=true := by decide +kernel
#print axioms block_00040
theorem block_00041 : blockCheck caseLookup 2624 Case2055.rowBlock00041=true := by decide +kernel
#print axioms block_00041
theorem block_00042 : blockCheck caseLookup 2688 Case2055.rowBlock00042=true := by decide +kernel
#print axioms block_00042
theorem block_00043 : blockCheck caseLookup 2752 Case2055.rowBlock00043=true := by decide +kernel
#print axioms block_00043
theorem block_00044 : blockCheck caseLookup 2816 Case2055.rowBlock00044=true := by decide +kernel
#print axioms block_00044
theorem block_00045 : blockCheck caseLookup 2880 Case2055.rowBlock00045=true := by decide +kernel
#print axioms block_00045
theorem block_00046 : blockCheck caseLookup 2944 Case2055.rowBlock00046=true := by decide +kernel
#print axioms block_00046
theorem block_00047 : blockCheck caseLookup 3008 Case2055.rowBlock00047=true := by decide +kernel
#print axioms block_00047
theorem block_00048 : blockCheck caseLookup 3072 Case2055.rowBlock00048=true := by decide +kernel
#print axioms block_00048
theorem block_00049 : blockCheck caseLookup 3136 Case2055.rowBlock00049=true := by decide +kernel
#print axioms block_00049
theorem block_00050 : blockCheck caseLookup 3200 Case2055.rowBlock00050=true := by decide +kernel
#print axioms block_00050
theorem block_00051 : blockCheck caseLookup 3264 Case2055.rowBlock00051=true := by decide +kernel
#print axioms block_00051
theorem block_00052 : blockCheck caseLookup 3328 Case2055.rowBlock00052=true := by decide +kernel
#print axioms block_00052
theorem block_00053 : blockCheck caseLookup 3392 Case2055.rowBlock00053=true := by decide +kernel
#print axioms block_00053
theorem block_00054 : blockCheck caseLookup 3456 Case2055.rowBlock00054=true := by decide +kernel
#print axioms block_00054
theorem block_00055 : blockCheck caseLookup 3520 Case2055.rowBlock00055=true := by decide +kernel
#print axioms block_00055
theorem block_00056 : blockCheck caseLookup 3584 Case2055.rowBlock00056=true := by decide +kernel
#print axioms block_00056
theorem block_00057 : blockCheck caseLookup 3648 Case2055.rowBlock00057=true := by decide +kernel
#print axioms block_00057
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2055.rowBlock b)=true := by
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
            change blockCheck caseLookup (64*0) Case2055.rowBlock00000=true
            exact block_00000
          ·
            by_cases h2 : b<2
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck caseLookup (64*1) Case2055.rowBlock00001=true
              exact block_00001
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck caseLookup (64*2) Case2055.rowBlock00002=true
              exact block_00002
        ·
          by_cases h5 : b<5
          ·
            by_cases h4 : b<4
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck caseLookup (64*3) Case2055.rowBlock00003=true
              exact block_00003
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck caseLookup (64*4) Case2055.rowBlock00004=true
              exact block_00004
          ·
            by_cases h6 : b<6
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck caseLookup (64*5) Case2055.rowBlock00005=true
              exact block_00005
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck caseLookup (64*6) Case2055.rowBlock00006=true
              exact block_00006
      ·
        by_cases h10 : b<10
        ·
          by_cases h8 : b<8
          ·
            have he : b=7 := by omega
            subst b
            change blockCheck caseLookup (64*7) Case2055.rowBlock00007=true
            exact block_00007
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck caseLookup (64*8) Case2055.rowBlock00008=true
              exact block_00008
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck caseLookup (64*9) Case2055.rowBlock00009=true
              exact block_00009
        ·
          by_cases h12 : b<12
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck caseLookup (64*10) Case2055.rowBlock00010=true
              exact block_00010
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck caseLookup (64*11) Case2055.rowBlock00011=true
              exact block_00011
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck caseLookup (64*12) Case2055.rowBlock00012=true
              exact block_00012
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck caseLookup (64*13) Case2055.rowBlock00013=true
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
            change blockCheck caseLookup (64*14) Case2055.rowBlock00014=true
            exact block_00014
          ·
            by_cases h16 : b<16
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck caseLookup (64*15) Case2055.rowBlock00015=true
              exact block_00015
            ·
              have he : b=16 := by omega
              subst b
              change blockCheck caseLookup (64*16) Case2055.rowBlock00016=true
              exact block_00016
        ·
          by_cases h19 : b<19
          ·
            by_cases h18 : b<18
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck caseLookup (64*17) Case2055.rowBlock00017=true
              exact block_00017
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck caseLookup (64*18) Case2055.rowBlock00018=true
              exact block_00018
          ·
            by_cases h20 : b<20
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck caseLookup (64*19) Case2055.rowBlock00019=true
              exact block_00019
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck caseLookup (64*20) Case2055.rowBlock00020=true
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
              change blockCheck caseLookup (64*21) Case2055.rowBlock00021=true
              exact block_00021
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck caseLookup (64*22) Case2055.rowBlock00022=true
              exact block_00022
          ·
            by_cases h24 : b<24
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck caseLookup (64*23) Case2055.rowBlock00023=true
              exact block_00023
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck caseLookup (64*24) Case2055.rowBlock00024=true
              exact block_00024
        ·
          by_cases h27 : b<27
          ·
            by_cases h26 : b<26
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck caseLookup (64*25) Case2055.rowBlock00025=true
              exact block_00025
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck caseLookup (64*26) Case2055.rowBlock00026=true
              exact block_00026
          ·
            by_cases h28 : b<28
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck caseLookup (64*27) Case2055.rowBlock00027=true
              exact block_00027
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck caseLookup (64*28) Case2055.rowBlock00028=true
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
            change blockCheck caseLookup (64*29) Case2055.rowBlock00029=true
            exact block_00029
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck caseLookup (64*30) Case2055.rowBlock00030=true
              exact block_00030
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck caseLookup (64*31) Case2055.rowBlock00031=true
              exact block_00031
        ·
          by_cases h34 : b<34
          ·
            by_cases h33 : b<33
            ·
              have he : b=32 := by omega
              subst b
              change blockCheck caseLookup (64*32) Case2055.rowBlock00032=true
              exact block_00032
            ·
              have he : b=33 := by omega
              subst b
              change blockCheck caseLookup (64*33) Case2055.rowBlock00033=true
              exact block_00033
          ·
            by_cases h35 : b<35
            ·
              have he : b=34 := by omega
              subst b
              change blockCheck caseLookup (64*34) Case2055.rowBlock00034=true
              exact block_00034
            ·
              have he : b=35 := by omega
              subst b
              change blockCheck caseLookup (64*35) Case2055.rowBlock00035=true
              exact block_00035
      ·
        by_cases h39 : b<39
        ·
          by_cases h37 : b<37
          ·
            have he : b=36 := by omega
            subst b
            change blockCheck caseLookup (64*36) Case2055.rowBlock00036=true
            exact block_00036
          ·
            by_cases h38 : b<38
            ·
              have he : b=37 := by omega
              subst b
              change blockCheck caseLookup (64*37) Case2055.rowBlock00037=true
              exact block_00037
            ·
              have he : b=38 := by omega
              subst b
              change blockCheck caseLookup (64*38) Case2055.rowBlock00038=true
              exact block_00038
        ·
          by_cases h41 : b<41
          ·
            by_cases h40 : b<40
            ·
              have he : b=39 := by omega
              subst b
              change blockCheck caseLookup (64*39) Case2055.rowBlock00039=true
              exact block_00039
            ·
              have he : b=40 := by omega
              subst b
              change blockCheck caseLookup (64*40) Case2055.rowBlock00040=true
              exact block_00040
          ·
            by_cases h42 : b<42
            ·
              have he : b=41 := by omega
              subst b
              change blockCheck caseLookup (64*41) Case2055.rowBlock00041=true
              exact block_00041
            ·
              have he : b=42 := by omega
              subst b
              change blockCheck caseLookup (64*42) Case2055.rowBlock00042=true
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
            change blockCheck caseLookup (64*43) Case2055.rowBlock00043=true
            exact block_00043
          ·
            by_cases h45 : b<45
            ·
              have he : b=44 := by omega
              subst b
              change blockCheck caseLookup (64*44) Case2055.rowBlock00044=true
              exact block_00044
            ·
              have he : b=45 := by omega
              subst b
              change blockCheck caseLookup (64*45) Case2055.rowBlock00045=true
              exact block_00045
        ·
          by_cases h48 : b<48
          ·
            by_cases h47 : b<47
            ·
              have he : b=46 := by omega
              subst b
              change blockCheck caseLookup (64*46) Case2055.rowBlock00046=true
              exact block_00046
            ·
              have he : b=47 := by omega
              subst b
              change blockCheck caseLookup (64*47) Case2055.rowBlock00047=true
              exact block_00047
          ·
            by_cases h49 : b<49
            ·
              have he : b=48 := by omega
              subst b
              change blockCheck caseLookup (64*48) Case2055.rowBlock00048=true
              exact block_00048
            ·
              have he : b=49 := by omega
              subst b
              change blockCheck caseLookup (64*49) Case2055.rowBlock00049=true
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
              change blockCheck caseLookup (64*50) Case2055.rowBlock00050=true
              exact block_00050
            ·
              have he : b=51 := by omega
              subst b
              change blockCheck caseLookup (64*51) Case2055.rowBlock00051=true
              exact block_00051
          ·
            by_cases h53 : b<53
            ·
              have he : b=52 := by omega
              subst b
              change blockCheck caseLookup (64*52) Case2055.rowBlock00052=true
              exact block_00052
            ·
              have he : b=53 := by omega
              subst b
              change blockCheck caseLookup (64*53) Case2055.rowBlock00053=true
              exact block_00053
        ·
          by_cases h56 : b<56
          ·
            by_cases h55 : b<55
            ·
              have he : b=54 := by omega
              subst b
              change blockCheck caseLookup (64*54) Case2055.rowBlock00054=true
              exact block_00054
            ·
              have he : b=55 := by omega
              subst b
              change blockCheck caseLookup (64*55) Case2055.rowBlock00055=true
              exact block_00055
          ·
            by_cases h57 : b<57
            ·
              have he : b=56 := by omega
              subst b
              change blockCheck caseLookup (64*56) Case2055.rowBlock00056=true
              exact block_00056
            ·
              have he : b=57 := by omega
              subst b
              change blockCheck caseLookup (64*57) Case2055.rowBlock00057=true
              exact block_00057
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2055.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2055.nodeCount Case2055.getRow Case2055.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2055.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2055.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2055.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2055
end
