import P_6_2.output_graph_branch_cover_verification.CaseExclusion
import P_6_2.output_graph_branch_cover_verification.Case1992
import P_6_2.output_graph_branch_cover_verification.Case1992WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1993
import P_6_2.output_graph_branch_cover_verification.Case1993WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1994
import P_6_2.output_graph_branch_cover_verification.Case1994WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1995
import P_6_2.output_graph_branch_cover_verification.Case1995WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1996
import P_6_2.output_graph_branch_cover_verification.Case1996WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1997
import P_6_2.output_graph_branch_cover_verification.Case1997WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1998
import P_6_2.output_graph_branch_cover_verification.Case1998WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case1999
import P_6_2.output_graph_branch_cover_verification.Case1999WeightBinding
open TanukiP62.BooleanField TanukiP62.DistinctOutputProfile TanukiP62.OutputGraphSymmetry
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace TanukiP62.OutputGraphBranchCover.SplitCase1992
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1992.nodeCount Case1992.getRow Case1992.getWeight
theorem root_bound : Case1992.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1992.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1992.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1992.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1992.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1992.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1992.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1992.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1992.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1992.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case1992.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case1992.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case1992.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case1992.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case1992.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case1992.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case1992.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case1992.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case1992.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case1992.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case1992.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case1992.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case1992.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case1992.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case1992.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case1992.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case1992.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case1992.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case1992.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case1992.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case1992.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case1992.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case1992.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case1992.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case1992.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case1992.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case1992.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem block_00031 : blockCheck caseLookup 1984 Case1992.rowBlock00031=true := by decide +kernel
#print axioms block_00031
theorem block_00032 : blockCheck caseLookup 2048 Case1992.rowBlock00032=true := by decide +kernel
#print axioms block_00032
theorem block_00033 : blockCheck caseLookup 2112 Case1992.rowBlock00033=true := by decide +kernel
#print axioms block_00033
theorem block_00034 : blockCheck caseLookup 2176 Case1992.rowBlock00034=true := by decide +kernel
#print axioms block_00034
theorem block_00035 : blockCheck caseLookup 2240 Case1992.rowBlock00035=true := by decide +kernel
#print axioms block_00035
theorem block_00036 : blockCheck caseLookup 2304 Case1992.rowBlock00036=true := by decide +kernel
#print axioms block_00036
theorem block_00037 : blockCheck caseLookup 2368 Case1992.rowBlock00037=true := by decide +kernel
#print axioms block_00037
theorem block_00038 : blockCheck caseLookup 2432 Case1992.rowBlock00038=true := by decide +kernel
#print axioms block_00038
theorem block_00039 : blockCheck caseLookup 2496 Case1992.rowBlock00039=true := by decide +kernel
#print axioms block_00039
theorem block_00040 : blockCheck caseLookup 2560 Case1992.rowBlock00040=true := by decide +kernel
#print axioms block_00040
theorem block_00041 : blockCheck caseLookup 2624 Case1992.rowBlock00041=true := by decide +kernel
#print axioms block_00041
theorem block_00042 : blockCheck caseLookup 2688 Case1992.rowBlock00042=true := by decide +kernel
#print axioms block_00042
theorem block_00043 : blockCheck caseLookup 2752 Case1992.rowBlock00043=true := by decide +kernel
#print axioms block_00043
theorem block_00044 : blockCheck caseLookup 2816 Case1992.rowBlock00044=true := by decide +kernel
#print axioms block_00044
theorem block_00045 : blockCheck caseLookup 2880 Case1992.rowBlock00045=true := by decide +kernel
#print axioms block_00045
theorem block_00046 : blockCheck caseLookup 2944 Case1992.rowBlock00046=true := by decide +kernel
#print axioms block_00046
theorem block_00047 : blockCheck caseLookup 3008 Case1992.rowBlock00047=true := by decide +kernel
#print axioms block_00047
theorem block_00048 : blockCheck caseLookup 3072 Case1992.rowBlock00048=true := by decide +kernel
#print axioms block_00048
theorem block_00049 : blockCheck caseLookup 3136 Case1992.rowBlock00049=true := by decide +kernel
#print axioms block_00049
theorem block_00050 : blockCheck caseLookup 3200 Case1992.rowBlock00050=true := by decide +kernel
#print axioms block_00050
theorem block_00051 : blockCheck caseLookup 3264 Case1992.rowBlock00051=true := by decide +kernel
#print axioms block_00051
theorem block_00052 : blockCheck caseLookup 3328 Case1992.rowBlock00052=true := by decide +kernel
#print axioms block_00052
theorem block_00053 : blockCheck caseLookup 3392 Case1992.rowBlock00053=true := by decide +kernel
#print axioms block_00053
theorem block_00054 : blockCheck caseLookup 3456 Case1992.rowBlock00054=true := by decide +kernel
#print axioms block_00054
theorem block_00055 : blockCheck caseLookup 3520 Case1992.rowBlock00055=true := by decide +kernel
#print axioms block_00055
theorem block_00056 : blockCheck caseLookup 3584 Case1992.rowBlock00056=true := by decide +kernel
#print axioms block_00056
theorem block_00057 : blockCheck caseLookup 3648 Case1992.rowBlock00057=true := by decide +kernel
#print axioms block_00057
theorem block_00058 : blockCheck caseLookup 3712 Case1992.rowBlock00058=true := by decide +kernel
#print axioms block_00058
theorem block_00059 : blockCheck caseLookup 3776 Case1992.rowBlock00059=true := by decide +kernel
#print axioms block_00059
theorem block_00060 : blockCheck caseLookup 3840 Case1992.rowBlock00060=true := by decide +kernel
#print axioms block_00060
theorem block_00061 : blockCheck caseLookup 3904 Case1992.rowBlock00061=true := by decide +kernel
#print axioms block_00061
theorem block_00062 : blockCheck caseLookup 3968 Case1992.rowBlock00062=true := by decide +kernel
#print axioms block_00062
theorem block_00063 : blockCheck caseLookup 4032 Case1992.rowBlock00063=true := by decide +kernel
#print axioms block_00063
theorem block_00064 : blockCheck caseLookup 4096 Case1992.rowBlock00064=true := by decide +kernel
#print axioms block_00064
theorem block_00065 : blockCheck caseLookup 4160 Case1992.rowBlock00065=true := by decide +kernel
#print axioms block_00065
theorem block_00066 : blockCheck caseLookup 4224 Case1992.rowBlock00066=true := by decide +kernel
#print axioms block_00066
theorem block_00067 : blockCheck caseLookup 4288 Case1992.rowBlock00067=true := by decide +kernel
#print axioms block_00067
theorem block_00068 : blockCheck caseLookup 4352 Case1992.rowBlock00068=true := by decide +kernel
#print axioms block_00068
theorem block_00069 : blockCheck caseLookup 4416 Case1992.rowBlock00069=true := by decide +kernel
#print axioms block_00069
theorem block_00070 : blockCheck caseLookup 4480 Case1992.rowBlock00070=true := by decide +kernel
#print axioms block_00070
theorem block_00071 : blockCheck caseLookup 4544 Case1992.rowBlock00071=true := by decide +kernel
#print axioms block_00071
theorem block_00072 : blockCheck caseLookup 4608 Case1992.rowBlock00072=true := by decide +kernel
#print axioms block_00072
theorem block_00073 : blockCheck caseLookup 4672 Case1992.rowBlock00073=true := by decide +kernel
#print axioms block_00073
theorem block_00074 : blockCheck caseLookup 4736 Case1992.rowBlock00074=true := by decide +kernel
#print axioms block_00074
theorem block_00075 : blockCheck caseLookup 4800 Case1992.rowBlock00075=true := by decide +kernel
#print axioms block_00075
theorem block_00076 : blockCheck caseLookup 4864 Case1992.rowBlock00076=true := by decide +kernel
#print axioms block_00076
theorem block_00077 : blockCheck caseLookup 4928 Case1992.rowBlock00077=true := by decide +kernel
#print axioms block_00077
theorem block_00078 : blockCheck caseLookup 4992 Case1992.rowBlock00078=true := by decide +kernel
#print axioms block_00078
theorem block_00079 : blockCheck caseLookup 5056 Case1992.rowBlock00079=true := by decide +kernel
#print axioms block_00079
theorem block_00080 : blockCheck caseLookup 5120 Case1992.rowBlock00080=true := by decide +kernel
#print axioms block_00080
theorem block_00081 : blockCheck caseLookup 5184 Case1992.rowBlock00081=true := by decide +kernel
#print axioms block_00081
theorem block_00082 : blockCheck caseLookup 5248 Case1992.rowBlock00082=true := by decide +kernel
#print axioms block_00082
theorem block_00083 : blockCheck caseLookup 5312 Case1992.rowBlock00083=true := by decide +kernel
#print axioms block_00083
theorem block_00084 : blockCheck caseLookup 5376 Case1992.rowBlock00084=true := by decide +kernel
#print axioms block_00084
theorem block_00085 : blockCheck caseLookup 5440 Case1992.rowBlock00085=true := by decide +kernel
#print axioms block_00085
theorem block_00086 : blockCheck caseLookup 5504 Case1992.rowBlock00086=true := by decide +kernel
#print axioms block_00086
theorem block_00087 : blockCheck caseLookup 5568 Case1992.rowBlock00087=true := by decide +kernel
#print axioms block_00087
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1992.rowBlock b)=true := by
  change b<88 at hb
  by_cases h44 : b<44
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
              change blockCheck caseLookup (64*0) Case1992.rowBlock00000=true
              exact block_00000
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck caseLookup (64*1) Case1992.rowBlock00001=true
              exact block_00001
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck caseLookup (64*2) Case1992.rowBlock00002=true
              exact block_00002
            ·
              by_cases h4 : b<4
              ·
                have he : b=3 := by omega
                subst b
                change blockCheck caseLookup (64*3) Case1992.rowBlock00003=true
                exact block_00003
              ·
                have he : b=4 := by omega
                subst b
                change blockCheck caseLookup (64*4) Case1992.rowBlock00004=true
                exact block_00004
        ·
          by_cases h8 : b<8
          ·
            by_cases h6 : b<6
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck caseLookup (64*5) Case1992.rowBlock00005=true
              exact block_00005
            ·
              by_cases h7 : b<7
              ·
                have he : b=6 := by omega
                subst b
                change blockCheck caseLookup (64*6) Case1992.rowBlock00006=true
                exact block_00006
              ·
                have he : b=7 := by omega
                subst b
                change blockCheck caseLookup (64*7) Case1992.rowBlock00007=true
                exact block_00007
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck caseLookup (64*8) Case1992.rowBlock00008=true
              exact block_00008
            ·
              by_cases h10 : b<10
              ·
                have he : b=9 := by omega
                subst b
                change blockCheck caseLookup (64*9) Case1992.rowBlock00009=true
                exact block_00009
              ·
                have he : b=10 := by omega
                subst b
                change blockCheck caseLookup (64*10) Case1992.rowBlock00010=true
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
              change blockCheck caseLookup (64*11) Case1992.rowBlock00011=true
              exact block_00011
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck caseLookup (64*12) Case1992.rowBlock00012=true
              exact block_00012
          ·
            by_cases h14 : b<14
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck caseLookup (64*13) Case1992.rowBlock00013=true
              exact block_00013
            ·
              by_cases h15 : b<15
              ·
                have he : b=14 := by omega
                subst b
                change blockCheck caseLookup (64*14) Case1992.rowBlock00014=true
                exact block_00014
              ·
                have he : b=15 := by omega
                subst b
                change blockCheck caseLookup (64*15) Case1992.rowBlock00015=true
                exact block_00015
        ·
          by_cases h19 : b<19
          ·
            by_cases h17 : b<17
            ·
              have he : b=16 := by omega
              subst b
              change blockCheck caseLookup (64*16) Case1992.rowBlock00016=true
              exact block_00016
            ·
              by_cases h18 : b<18
              ·
                have he : b=17 := by omega
                subst b
                change blockCheck caseLookup (64*17) Case1992.rowBlock00017=true
                exact block_00017
              ·
                have he : b=18 := by omega
                subst b
                change blockCheck caseLookup (64*18) Case1992.rowBlock00018=true
                exact block_00018
          ·
            by_cases h20 : b<20
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck caseLookup (64*19) Case1992.rowBlock00019=true
              exact block_00019
            ·
              by_cases h21 : b<21
              ·
                have he : b=20 := by omega
                subst b
                change blockCheck caseLookup (64*20) Case1992.rowBlock00020=true
                exact block_00020
              ·
                have he : b=21 := by omega
                subst b
                change blockCheck caseLookup (64*21) Case1992.rowBlock00021=true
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
              change blockCheck caseLookup (64*22) Case1992.rowBlock00022=true
              exact block_00022
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck caseLookup (64*23) Case1992.rowBlock00023=true
              exact block_00023
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck caseLookup (64*24) Case1992.rowBlock00024=true
              exact block_00024
            ·
              by_cases h26 : b<26
              ·
                have he : b=25 := by omega
                subst b
                change blockCheck caseLookup (64*25) Case1992.rowBlock00025=true
                exact block_00025
              ·
                have he : b=26 := by omega
                subst b
                change blockCheck caseLookup (64*26) Case1992.rowBlock00026=true
                exact block_00026
        ·
          by_cases h30 : b<30
          ·
            by_cases h28 : b<28
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck caseLookup (64*27) Case1992.rowBlock00027=true
              exact block_00027
            ·
              by_cases h29 : b<29
              ·
                have he : b=28 := by omega
                subst b
                change blockCheck caseLookup (64*28) Case1992.rowBlock00028=true
                exact block_00028
              ·
                have he : b=29 := by omega
                subst b
                change blockCheck caseLookup (64*29) Case1992.rowBlock00029=true
                exact block_00029
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck caseLookup (64*30) Case1992.rowBlock00030=true
              exact block_00030
            ·
              by_cases h32 : b<32
              ·
                have he : b=31 := by omega
                subst b
                change blockCheck caseLookup (64*31) Case1992.rowBlock00031=true
                exact block_00031
              ·
                have he : b=32 := by omega
                subst b
                change blockCheck caseLookup (64*32) Case1992.rowBlock00032=true
                exact block_00032
      ·
        by_cases h38 : b<38
        ·
          by_cases h35 : b<35
          ·
            by_cases h34 : b<34
            ·
              have he : b=33 := by omega
              subst b
              change blockCheck caseLookup (64*33) Case1992.rowBlock00033=true
              exact block_00033
            ·
              have he : b=34 := by omega
              subst b
              change blockCheck caseLookup (64*34) Case1992.rowBlock00034=true
              exact block_00034
          ·
            by_cases h36 : b<36
            ·
              have he : b=35 := by omega
              subst b
              change blockCheck caseLookup (64*35) Case1992.rowBlock00035=true
              exact block_00035
            ·
              by_cases h37 : b<37
              ·
                have he : b=36 := by omega
                subst b
                change blockCheck caseLookup (64*36) Case1992.rowBlock00036=true
                exact block_00036
              ·
                have he : b=37 := by omega
                subst b
                change blockCheck caseLookup (64*37) Case1992.rowBlock00037=true
                exact block_00037
        ·
          by_cases h41 : b<41
          ·
            by_cases h39 : b<39
            ·
              have he : b=38 := by omega
              subst b
              change blockCheck caseLookup (64*38) Case1992.rowBlock00038=true
              exact block_00038
            ·
              by_cases h40 : b<40
              ·
                have he : b=39 := by omega
                subst b
                change blockCheck caseLookup (64*39) Case1992.rowBlock00039=true
                exact block_00039
              ·
                have he : b=40 := by omega
                subst b
                change blockCheck caseLookup (64*40) Case1992.rowBlock00040=true
                exact block_00040
          ·
            by_cases h42 : b<42
            ·
              have he : b=41 := by omega
              subst b
              change blockCheck caseLookup (64*41) Case1992.rowBlock00041=true
              exact block_00041
            ·
              by_cases h43 : b<43
              ·
                have he : b=42 := by omega
                subst b
                change blockCheck caseLookup (64*42) Case1992.rowBlock00042=true
                exact block_00042
              ·
                have he : b=43 := by omega
                subst b
                change blockCheck caseLookup (64*43) Case1992.rowBlock00043=true
                exact block_00043
  ·
    by_cases h66 : b<66
    ·
      by_cases h55 : b<55
      ·
        by_cases h49 : b<49
        ·
          by_cases h46 : b<46
          ·
            by_cases h45 : b<45
            ·
              have he : b=44 := by omega
              subst b
              change blockCheck caseLookup (64*44) Case1992.rowBlock00044=true
              exact block_00044
            ·
              have he : b=45 := by omega
              subst b
              change blockCheck caseLookup (64*45) Case1992.rowBlock00045=true
              exact block_00045
          ·
            by_cases h47 : b<47
            ·
              have he : b=46 := by omega
              subst b
              change blockCheck caseLookup (64*46) Case1992.rowBlock00046=true
              exact block_00046
            ·
              by_cases h48 : b<48
              ·
                have he : b=47 := by omega
                subst b
                change blockCheck caseLookup (64*47) Case1992.rowBlock00047=true
                exact block_00047
              ·
                have he : b=48 := by omega
                subst b
                change blockCheck caseLookup (64*48) Case1992.rowBlock00048=true
                exact block_00048
        ·
          by_cases h52 : b<52
          ·
            by_cases h50 : b<50
            ·
              have he : b=49 := by omega
              subst b
              change blockCheck caseLookup (64*49) Case1992.rowBlock00049=true
              exact block_00049
            ·
              by_cases h51 : b<51
              ·
                have he : b=50 := by omega
                subst b
                change blockCheck caseLookup (64*50) Case1992.rowBlock00050=true
                exact block_00050
              ·
                have he : b=51 := by omega
                subst b
                change blockCheck caseLookup (64*51) Case1992.rowBlock00051=true
                exact block_00051
          ·
            by_cases h53 : b<53
            ·
              have he : b=52 := by omega
              subst b
              change blockCheck caseLookup (64*52) Case1992.rowBlock00052=true
              exact block_00052
            ·
              by_cases h54 : b<54
              ·
                have he : b=53 := by omega
                subst b
                change blockCheck caseLookup (64*53) Case1992.rowBlock00053=true
                exact block_00053
              ·
                have he : b=54 := by omega
                subst b
                change blockCheck caseLookup (64*54) Case1992.rowBlock00054=true
                exact block_00054
      ·
        by_cases h60 : b<60
        ·
          by_cases h57 : b<57
          ·
            by_cases h56 : b<56
            ·
              have he : b=55 := by omega
              subst b
              change blockCheck caseLookup (64*55) Case1992.rowBlock00055=true
              exact block_00055
            ·
              have he : b=56 := by omega
              subst b
              change blockCheck caseLookup (64*56) Case1992.rowBlock00056=true
              exact block_00056
          ·
            by_cases h58 : b<58
            ·
              have he : b=57 := by omega
              subst b
              change blockCheck caseLookup (64*57) Case1992.rowBlock00057=true
              exact block_00057
            ·
              by_cases h59 : b<59
              ·
                have he : b=58 := by omega
                subst b
                change blockCheck caseLookup (64*58) Case1992.rowBlock00058=true
                exact block_00058
              ·
                have he : b=59 := by omega
                subst b
                change blockCheck caseLookup (64*59) Case1992.rowBlock00059=true
                exact block_00059
        ·
          by_cases h63 : b<63
          ·
            by_cases h61 : b<61
            ·
              have he : b=60 := by omega
              subst b
              change blockCheck caseLookup (64*60) Case1992.rowBlock00060=true
              exact block_00060
            ·
              by_cases h62 : b<62
              ·
                have he : b=61 := by omega
                subst b
                change blockCheck caseLookup (64*61) Case1992.rowBlock00061=true
                exact block_00061
              ·
                have he : b=62 := by omega
                subst b
                change blockCheck caseLookup (64*62) Case1992.rowBlock00062=true
                exact block_00062
          ·
            by_cases h64 : b<64
            ·
              have he : b=63 := by omega
              subst b
              change blockCheck caseLookup (64*63) Case1992.rowBlock00063=true
              exact block_00063
            ·
              by_cases h65 : b<65
              ·
                have he : b=64 := by omega
                subst b
                change blockCheck caseLookup (64*64) Case1992.rowBlock00064=true
                exact block_00064
              ·
                have he : b=65 := by omega
                subst b
                change blockCheck caseLookup (64*65) Case1992.rowBlock00065=true
                exact block_00065
    ·
      by_cases h77 : b<77
      ·
        by_cases h71 : b<71
        ·
          by_cases h68 : b<68
          ·
            by_cases h67 : b<67
            ·
              have he : b=66 := by omega
              subst b
              change blockCheck caseLookup (64*66) Case1992.rowBlock00066=true
              exact block_00066
            ·
              have he : b=67 := by omega
              subst b
              change blockCheck caseLookup (64*67) Case1992.rowBlock00067=true
              exact block_00067
          ·
            by_cases h69 : b<69
            ·
              have he : b=68 := by omega
              subst b
              change blockCheck caseLookup (64*68) Case1992.rowBlock00068=true
              exact block_00068
            ·
              by_cases h70 : b<70
              ·
                have he : b=69 := by omega
                subst b
                change blockCheck caseLookup (64*69) Case1992.rowBlock00069=true
                exact block_00069
              ·
                have he : b=70 := by omega
                subst b
                change blockCheck caseLookup (64*70) Case1992.rowBlock00070=true
                exact block_00070
        ·
          by_cases h74 : b<74
          ·
            by_cases h72 : b<72
            ·
              have he : b=71 := by omega
              subst b
              change blockCheck caseLookup (64*71) Case1992.rowBlock00071=true
              exact block_00071
            ·
              by_cases h73 : b<73
              ·
                have he : b=72 := by omega
                subst b
                change blockCheck caseLookup (64*72) Case1992.rowBlock00072=true
                exact block_00072
              ·
                have he : b=73 := by omega
                subst b
                change blockCheck caseLookup (64*73) Case1992.rowBlock00073=true
                exact block_00073
          ·
            by_cases h75 : b<75
            ·
              have he : b=74 := by omega
              subst b
              change blockCheck caseLookup (64*74) Case1992.rowBlock00074=true
              exact block_00074
            ·
              by_cases h76 : b<76
              ·
                have he : b=75 := by omega
                subst b
                change blockCheck caseLookup (64*75) Case1992.rowBlock00075=true
                exact block_00075
              ·
                have he : b=76 := by omega
                subst b
                change blockCheck caseLookup (64*76) Case1992.rowBlock00076=true
                exact block_00076
      ·
        by_cases h82 : b<82
        ·
          by_cases h79 : b<79
          ·
            by_cases h78 : b<78
            ·
              have he : b=77 := by omega
              subst b
              change blockCheck caseLookup (64*77) Case1992.rowBlock00077=true
              exact block_00077
            ·
              have he : b=78 := by omega
              subst b
              change blockCheck caseLookup (64*78) Case1992.rowBlock00078=true
              exact block_00078
          ·
            by_cases h80 : b<80
            ·
              have he : b=79 := by omega
              subst b
              change blockCheck caseLookup (64*79) Case1992.rowBlock00079=true
              exact block_00079
            ·
              by_cases h81 : b<81
              ·
                have he : b=80 := by omega
                subst b
                change blockCheck caseLookup (64*80) Case1992.rowBlock00080=true
                exact block_00080
              ·
                have he : b=81 := by omega
                subst b
                change blockCheck caseLookup (64*81) Case1992.rowBlock00081=true
                exact block_00081
        ·
          by_cases h85 : b<85
          ·
            by_cases h83 : b<83
            ·
              have he : b=82 := by omega
              subst b
              change blockCheck caseLookup (64*82) Case1992.rowBlock00082=true
              exact block_00082
            ·
              by_cases h84 : b<84
              ·
                have he : b=83 := by omega
                subst b
                change blockCheck caseLookup (64*83) Case1992.rowBlock00083=true
                exact block_00083
              ·
                have he : b=84 := by omega
                subst b
                change blockCheck caseLookup (64*84) Case1992.rowBlock00084=true
                exact block_00084
          ·
            by_cases h86 : b<86
            ·
              have he : b=85 := by omega
              subst b
              change blockCheck caseLookup (64*85) Case1992.rowBlock00085=true
              exact block_00085
            ·
              by_cases h87 : b<87
              ·
                have he : b=86 := by omega
                subst b
                change blockCheck caseLookup (64*86) Case1992.rowBlock00086=true
                exact block_00086
              ·
                have he : b=87 := by omega
                subst b
                change blockCheck caseLookup (64*87) Case1992.rowBlock00087=true
                exact block_00087
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1992.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1992.nodeCount Case1992.getRow Case1992.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1992.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1992.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1992.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1992
namespace TanukiP62.OutputGraphBranchCover.SplitCase1993
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1993.nodeCount Case1993.getRow Case1993.getWeight
theorem root_bound : Case1993.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1993.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1993.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1993.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1993.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1993.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1993.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1993.rowBlock b)=true := by
  change b<1 at hb
  have he : b=0 := by omega
  subst b
  change blockCheck caseLookup (64*0) Case1993.rowBlock00000=true
  exact block_00000
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1993.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1993.nodeCount Case1993.getRow Case1993.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1993.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1993.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1993.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1993
namespace TanukiP62.OutputGraphBranchCover.SplitCase1994
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1994.nodeCount Case1994.getRow Case1994.getWeight
theorem root_bound : Case1994.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1994.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1994.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1994.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1994.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1994.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1994.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1994.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1994.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1994.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1994.rowBlock b)=true := by
  change b<4 at hb
  by_cases h2 : b<2
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case1994.rowBlock00000=true
      exact block_00000
    ·
      have he : b=1 := by omega
      subst b
      change blockCheck caseLookup (64*1) Case1994.rowBlock00001=true
      exact block_00001
  ·
    by_cases h3 : b<3
    ·
      have he : b=2 := by omega
      subst b
      change blockCheck caseLookup (64*2) Case1994.rowBlock00002=true
      exact block_00002
    ·
      have he : b=3 := by omega
      subst b
      change blockCheck caseLookup (64*3) Case1994.rowBlock00003=true
      exact block_00003
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1994.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1994.nodeCount Case1994.getRow Case1994.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1994.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1994.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1994.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1994
namespace TanukiP62.OutputGraphBranchCover.SplitCase1995
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1995.nodeCount Case1995.getRow Case1995.getWeight
theorem root_bound : Case1995.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1995.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1995.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1995.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1995.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1995.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1995.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1995.rowBlock b)=true := by
  change b<1 at hb
  have he : b=0 := by omega
  subst b
  change blockCheck caseLookup (64*0) Case1995.rowBlock00000=true
  exact block_00000
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1995.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1995.nodeCount Case1995.getRow Case1995.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1995.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1995.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1995.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1995
namespace TanukiP62.OutputGraphBranchCover.SplitCase1996
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1996.nodeCount Case1996.getRow Case1996.getWeight
theorem root_bound : Case1996.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1996.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1996.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1996.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1996.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1996.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1996.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1996.rowBlock b)=true := by
  change b<1 at hb
  have he : b=0 := by omega
  subst b
  change blockCheck caseLookup (64*0) Case1996.rowBlock00000=true
  exact block_00000
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1996.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1996.nodeCount Case1996.getRow Case1996.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1996.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1996.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1996.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1996
namespace TanukiP62.OutputGraphBranchCover.SplitCase1997
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1997.nodeCount Case1997.getRow Case1997.getWeight
theorem root_bound : Case1997.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1997.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1997.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1997.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1997.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1997.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1997.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1997.rowBlock b)=true := by
  change b<1 at hb
  have he : b=0 := by omega
  subst b
  change blockCheck caseLookup (64*0) Case1997.rowBlock00000=true
  exact block_00000
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1997.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1997.nodeCount Case1997.getRow Case1997.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1997.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1997.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1997.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1997
namespace TanukiP62.OutputGraphBranchCover.SplitCase1998
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1998.nodeCount Case1998.getRow Case1998.getWeight
theorem root_bound : Case1998.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1998.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1998.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1998.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1998.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1998.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1998.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case1998.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case1998.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case1998.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1998.rowBlock b)=true := by
  change b<4 at hb
  by_cases h2 : b<2
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck caseLookup (64*0) Case1998.rowBlock00000=true
      exact block_00000
    ·
      have he : b=1 := by omega
      subst b
      change blockCheck caseLookup (64*1) Case1998.rowBlock00001=true
      exact block_00001
  ·
    by_cases h3 : b<3
    ·
      have he : b=2 := by omega
      subst b
      change blockCheck caseLookup (64*2) Case1998.rowBlock00002=true
      exact block_00002
    ·
      have he : b=3 := by omega
      subst b
      change blockCheck caseLookup (64*3) Case1998.rowBlock00003=true
      exact block_00003
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1998.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1998.nodeCount Case1998.getRow Case1998.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1998.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1998.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1998.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1998
namespace TanukiP62.OutputGraphBranchCover.SplitCase1999
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case1999.nodeCount Case1999.getRow Case1999.getWeight
theorem root_bound : Case1999.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case1999.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case1999.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case1999.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case1999.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case1999.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case1999.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case1999.rowBlock b)=true := by
  change b<1 at hb
  have he : b=0 := by omega
  subst b
  change blockCheck caseLookup (64*0) Case1999.rowBlock00000=true
  exact block_00000
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case1999.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case1999.nodeCount Case1999.getRow Case1999.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case1999.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase1999.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase1999.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase1999
end
