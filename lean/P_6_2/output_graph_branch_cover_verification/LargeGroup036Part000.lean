import P_6_2.output_graph_branch_cover_verification.CaseExclusion
import P_6_2.output_graph_branch_cover_verification.Case2304
import P_6_2.output_graph_branch_cover_verification.Case2304WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2305
import P_6_2.output_graph_branch_cover_verification.Case2305WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2306
import P_6_2.output_graph_branch_cover_verification.Case2306WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2307
import P_6_2.output_graph_branch_cover_verification.Case2307WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2308
import P_6_2.output_graph_branch_cover_verification.Case2308WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2309
import P_6_2.output_graph_branch_cover_verification.Case2309WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2310
import P_6_2.output_graph_branch_cover_verification.Case2310WeightBinding
import P_6_2.output_graph_branch_cover_verification.Case2311
import P_6_2.output_graph_branch_cover_verification.Case2311WeightBinding
open TanukiP62.BooleanField TanukiP62.DistinctOutputProfile TanukiP62.OutputGraphSymmetry
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace TanukiP62.OutputGraphBranchCover.SplitCase2304
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2304.nodeCount Case2304.getRow Case2304.getWeight
theorem root_bound : Case2304.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2304.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2304.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2304.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2304.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2304.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2304.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2304.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2304.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2304.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case2304.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case2304.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case2304.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case2304.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case2304.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case2304.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case2304.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case2304.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case2304.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case2304.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case2304.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case2304.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case2304.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case2304.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case2304.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case2304.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case2304.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case2304.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case2304.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case2304.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case2304.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case2304.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case2304.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case2304.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case2304.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case2304.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case2304.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem block_00031 : blockCheck caseLookup 1984 Case2304.rowBlock00031=true := by decide +kernel
#print axioms block_00031
theorem block_00032 : blockCheck caseLookup 2048 Case2304.rowBlock00032=true := by decide +kernel
#print axioms block_00032
theorem block_00033 : blockCheck caseLookup 2112 Case2304.rowBlock00033=true := by decide +kernel
#print axioms block_00033
theorem block_00034 : blockCheck caseLookup 2176 Case2304.rowBlock00034=true := by decide +kernel
#print axioms block_00034
theorem block_00035 : blockCheck caseLookup 2240 Case2304.rowBlock00035=true := by decide +kernel
#print axioms block_00035
theorem block_00036 : blockCheck caseLookup 2304 Case2304.rowBlock00036=true := by decide +kernel
#print axioms block_00036
theorem block_00037 : blockCheck caseLookup 2368 Case2304.rowBlock00037=true := by decide +kernel
#print axioms block_00037
theorem block_00038 : blockCheck caseLookup 2432 Case2304.rowBlock00038=true := by decide +kernel
#print axioms block_00038
theorem block_00039 : blockCheck caseLookup 2496 Case2304.rowBlock00039=true := by decide +kernel
#print axioms block_00039
theorem block_00040 : blockCheck caseLookup 2560 Case2304.rowBlock00040=true := by decide +kernel
#print axioms block_00040
theorem block_00041 : blockCheck caseLookup 2624 Case2304.rowBlock00041=true := by decide +kernel
#print axioms block_00041
theorem block_00042 : blockCheck caseLookup 2688 Case2304.rowBlock00042=true := by decide +kernel
#print axioms block_00042
theorem block_00043 : blockCheck caseLookup 2752 Case2304.rowBlock00043=true := by decide +kernel
#print axioms block_00043
theorem block_00044 : blockCheck caseLookup 2816 Case2304.rowBlock00044=true := by decide +kernel
#print axioms block_00044
theorem block_00045 : blockCheck caseLookup 2880 Case2304.rowBlock00045=true := by decide +kernel
#print axioms block_00045
theorem block_00046 : blockCheck caseLookup 2944 Case2304.rowBlock00046=true := by decide +kernel
#print axioms block_00046
theorem block_00047 : blockCheck caseLookup 3008 Case2304.rowBlock00047=true := by decide +kernel
#print axioms block_00047
theorem block_00048 : blockCheck caseLookup 3072 Case2304.rowBlock00048=true := by decide +kernel
#print axioms block_00048
theorem block_00049 : blockCheck caseLookup 3136 Case2304.rowBlock00049=true := by decide +kernel
#print axioms block_00049
theorem block_00050 : blockCheck caseLookup 3200 Case2304.rowBlock00050=true := by decide +kernel
#print axioms block_00050
theorem block_00051 : blockCheck caseLookup 3264 Case2304.rowBlock00051=true := by decide +kernel
#print axioms block_00051
theorem block_00052 : blockCheck caseLookup 3328 Case2304.rowBlock00052=true := by decide +kernel
#print axioms block_00052
theorem block_00053 : blockCheck caseLookup 3392 Case2304.rowBlock00053=true := by decide +kernel
#print axioms block_00053
theorem block_00054 : blockCheck caseLookup 3456 Case2304.rowBlock00054=true := by decide +kernel
#print axioms block_00054
theorem block_00055 : blockCheck caseLookup 3520 Case2304.rowBlock00055=true := by decide +kernel
#print axioms block_00055
theorem block_00056 : blockCheck caseLookup 3584 Case2304.rowBlock00056=true := by decide +kernel
#print axioms block_00056
theorem block_00057 : blockCheck caseLookup 3648 Case2304.rowBlock00057=true := by decide +kernel
#print axioms block_00057
theorem block_00058 : blockCheck caseLookup 3712 Case2304.rowBlock00058=true := by decide +kernel
#print axioms block_00058
theorem block_00059 : blockCheck caseLookup 3776 Case2304.rowBlock00059=true := by decide +kernel
#print axioms block_00059
theorem block_00060 : blockCheck caseLookup 3840 Case2304.rowBlock00060=true := by decide +kernel
#print axioms block_00060
theorem block_00061 : blockCheck caseLookup 3904 Case2304.rowBlock00061=true := by decide +kernel
#print axioms block_00061
theorem block_00062 : blockCheck caseLookup 3968 Case2304.rowBlock00062=true := by decide +kernel
#print axioms block_00062
theorem block_00063 : blockCheck caseLookup 4032 Case2304.rowBlock00063=true := by decide +kernel
#print axioms block_00063
theorem block_00064 : blockCheck caseLookup 4096 Case2304.rowBlock00064=true := by decide +kernel
#print axioms block_00064
theorem block_00065 : blockCheck caseLookup 4160 Case2304.rowBlock00065=true := by decide +kernel
#print axioms block_00065
theorem block_00066 : blockCheck caseLookup 4224 Case2304.rowBlock00066=true := by decide +kernel
#print axioms block_00066
theorem block_00067 : blockCheck caseLookup 4288 Case2304.rowBlock00067=true := by decide +kernel
#print axioms block_00067
theorem block_00068 : blockCheck caseLookup 4352 Case2304.rowBlock00068=true := by decide +kernel
#print axioms block_00068
theorem block_00069 : blockCheck caseLookup 4416 Case2304.rowBlock00069=true := by decide +kernel
#print axioms block_00069
theorem block_00070 : blockCheck caseLookup 4480 Case2304.rowBlock00070=true := by decide +kernel
#print axioms block_00070
theorem block_00071 : blockCheck caseLookup 4544 Case2304.rowBlock00071=true := by decide +kernel
#print axioms block_00071
theorem block_00072 : blockCheck caseLookup 4608 Case2304.rowBlock00072=true := by decide +kernel
#print axioms block_00072
theorem block_00073 : blockCheck caseLookup 4672 Case2304.rowBlock00073=true := by decide +kernel
#print axioms block_00073
theorem block_00074 : blockCheck caseLookup 4736 Case2304.rowBlock00074=true := by decide +kernel
#print axioms block_00074
theorem block_00075 : blockCheck caseLookup 4800 Case2304.rowBlock00075=true := by decide +kernel
#print axioms block_00075
theorem block_00076 : blockCheck caseLookup 4864 Case2304.rowBlock00076=true := by decide +kernel
#print axioms block_00076
theorem block_00077 : blockCheck caseLookup 4928 Case2304.rowBlock00077=true := by decide +kernel
#print axioms block_00077
theorem block_00078 : blockCheck caseLookup 4992 Case2304.rowBlock00078=true := by decide +kernel
#print axioms block_00078
theorem block_00079 : blockCheck caseLookup 5056 Case2304.rowBlock00079=true := by decide +kernel
#print axioms block_00079
theorem block_00080 : blockCheck caseLookup 5120 Case2304.rowBlock00080=true := by decide +kernel
#print axioms block_00080
theorem block_00081 : blockCheck caseLookup 5184 Case2304.rowBlock00081=true := by decide +kernel
#print axioms block_00081
theorem block_00082 : blockCheck caseLookup 5248 Case2304.rowBlock00082=true := by decide +kernel
#print axioms block_00082
theorem block_00083 : blockCheck caseLookup 5312 Case2304.rowBlock00083=true := by decide +kernel
#print axioms block_00083
theorem block_00084 : blockCheck caseLookup 5376 Case2304.rowBlock00084=true := by decide +kernel
#print axioms block_00084
theorem block_00085 : blockCheck caseLookup 5440 Case2304.rowBlock00085=true := by decide +kernel
#print axioms block_00085
theorem block_00086 : blockCheck caseLookup 5504 Case2304.rowBlock00086=true := by decide +kernel
#print axioms block_00086
theorem block_00087 : blockCheck caseLookup 5568 Case2304.rowBlock00087=true := by decide +kernel
#print axioms block_00087
theorem block_00088 : blockCheck caseLookup 5632 Case2304.rowBlock00088=true := by decide +kernel
#print axioms block_00088
theorem block_00089 : blockCheck caseLookup 5696 Case2304.rowBlock00089=true := by decide +kernel
#print axioms block_00089
theorem block_00090 : blockCheck caseLookup 5760 Case2304.rowBlock00090=true := by decide +kernel
#print axioms block_00090
theorem block_00091 : blockCheck caseLookup 5824 Case2304.rowBlock00091=true := by decide +kernel
#print axioms block_00091
theorem block_00092 : blockCheck caseLookup 5888 Case2304.rowBlock00092=true := by decide +kernel
#print axioms block_00092
theorem block_00093 : blockCheck caseLookup 5952 Case2304.rowBlock00093=true := by decide +kernel
#print axioms block_00093
theorem block_00094 : blockCheck caseLookup 6016 Case2304.rowBlock00094=true := by decide +kernel
#print axioms block_00094
theorem block_00095 : blockCheck caseLookup 6080 Case2304.rowBlock00095=true := by decide +kernel
#print axioms block_00095
theorem block_00096 : blockCheck caseLookup 6144 Case2304.rowBlock00096=true := by decide +kernel
#print axioms block_00096
theorem block_00097 : blockCheck caseLookup 6208 Case2304.rowBlock00097=true := by decide +kernel
#print axioms block_00097
theorem block_00098 : blockCheck caseLookup 6272 Case2304.rowBlock00098=true := by decide +kernel
#print axioms block_00098
theorem block_00099 : blockCheck caseLookup 6336 Case2304.rowBlock00099=true := by decide +kernel
#print axioms block_00099
theorem block_00100 : blockCheck caseLookup 6400 Case2304.rowBlock00100=true := by decide +kernel
#print axioms block_00100
theorem block_00101 : blockCheck caseLookup 6464 Case2304.rowBlock00101=true := by decide +kernel
#print axioms block_00101
theorem block_00102 : blockCheck caseLookup 6528 Case2304.rowBlock00102=true := by decide +kernel
#print axioms block_00102
theorem block_00103 : blockCheck caseLookup 6592 Case2304.rowBlock00103=true := by decide +kernel
#print axioms block_00103
theorem block_00104 : blockCheck caseLookup 6656 Case2304.rowBlock00104=true := by decide +kernel
#print axioms block_00104
theorem block_00105 : blockCheck caseLookup 6720 Case2304.rowBlock00105=true := by decide +kernel
#print axioms block_00105
theorem block_00106 : blockCheck caseLookup 6784 Case2304.rowBlock00106=true := by decide +kernel
#print axioms block_00106
theorem block_00107 : blockCheck caseLookup 6848 Case2304.rowBlock00107=true := by decide +kernel
#print axioms block_00107
theorem block_00108 : blockCheck caseLookup 6912 Case2304.rowBlock00108=true := by decide +kernel
#print axioms block_00108
theorem block_00109 : blockCheck caseLookup 6976 Case2304.rowBlock00109=true := by decide +kernel
#print axioms block_00109
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2304.rowBlock b)=true := by
  change b<110 at hb
  by_cases h55 : b<55
  ·
    by_cases h27 : b<27
    ·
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
              change blockCheck caseLookup (64*0) Case2304.rowBlock00000=true
              exact block_00000
            ·
              by_cases h2 : b<2
              ·
                have he : b=1 := by omega
                subst b
                change blockCheck caseLookup (64*1) Case2304.rowBlock00001=true
                exact block_00001
              ·
                have he : b=2 := by omega
                subst b
                change blockCheck caseLookup (64*2) Case2304.rowBlock00002=true
                exact block_00002
          ·
            by_cases h4 : b<4
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck caseLookup (64*3) Case2304.rowBlock00003=true
              exact block_00003
            ·
              by_cases h5 : b<5
              ·
                have he : b=4 := by omega
                subst b
                change blockCheck caseLookup (64*4) Case2304.rowBlock00004=true
                exact block_00004
              ·
                have he : b=5 := by omega
                subst b
                change blockCheck caseLookup (64*5) Case2304.rowBlock00005=true
                exact block_00005
        ·
          by_cases h9 : b<9
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck caseLookup (64*6) Case2304.rowBlock00006=true
              exact block_00006
            ·
              by_cases h8 : b<8
              ·
                have he : b=7 := by omega
                subst b
                change blockCheck caseLookup (64*7) Case2304.rowBlock00007=true
                exact block_00007
              ·
                have he : b=8 := by omega
                subst b
                change blockCheck caseLookup (64*8) Case2304.rowBlock00008=true
                exact block_00008
          ·
            by_cases h11 : b<11
            ·
              by_cases h10 : b<10
              ·
                have he : b=9 := by omega
                subst b
                change blockCheck caseLookup (64*9) Case2304.rowBlock00009=true
                exact block_00009
              ·
                have he : b=10 := by omega
                subst b
                change blockCheck caseLookup (64*10) Case2304.rowBlock00010=true
                exact block_00010
            ·
              by_cases h12 : b<12
              ·
                have he : b=11 := by omega
                subst b
                change blockCheck caseLookup (64*11) Case2304.rowBlock00011=true
                exact block_00011
              ·
                have he : b=12 := by omega
                subst b
                change blockCheck caseLookup (64*12) Case2304.rowBlock00012=true
                exact block_00012
      ·
        by_cases h20 : b<20
        ·
          by_cases h16 : b<16
          ·
            by_cases h14 : b<14
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck caseLookup (64*13) Case2304.rowBlock00013=true
              exact block_00013
            ·
              by_cases h15 : b<15
              ·
                have he : b=14 := by omega
                subst b
                change blockCheck caseLookup (64*14) Case2304.rowBlock00014=true
                exact block_00014
              ·
                have he : b=15 := by omega
                subst b
                change blockCheck caseLookup (64*15) Case2304.rowBlock00015=true
                exact block_00015
          ·
            by_cases h18 : b<18
            ·
              by_cases h17 : b<17
              ·
                have he : b=16 := by omega
                subst b
                change blockCheck caseLookup (64*16) Case2304.rowBlock00016=true
                exact block_00016
              ·
                have he : b=17 := by omega
                subst b
                change blockCheck caseLookup (64*17) Case2304.rowBlock00017=true
                exact block_00017
            ·
              by_cases h19 : b<19
              ·
                have he : b=18 := by omega
                subst b
                change blockCheck caseLookup (64*18) Case2304.rowBlock00018=true
                exact block_00018
              ·
                have he : b=19 := by omega
                subst b
                change blockCheck caseLookup (64*19) Case2304.rowBlock00019=true
                exact block_00019
        ·
          by_cases h23 : b<23
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck caseLookup (64*20) Case2304.rowBlock00020=true
              exact block_00020
            ·
              by_cases h22 : b<22
              ·
                have he : b=21 := by omega
                subst b
                change blockCheck caseLookup (64*21) Case2304.rowBlock00021=true
                exact block_00021
              ·
                have he : b=22 := by omega
                subst b
                change blockCheck caseLookup (64*22) Case2304.rowBlock00022=true
                exact block_00022
          ·
            by_cases h25 : b<25
            ·
              by_cases h24 : b<24
              ·
                have he : b=23 := by omega
                subst b
                change blockCheck caseLookup (64*23) Case2304.rowBlock00023=true
                exact block_00023
              ·
                have he : b=24 := by omega
                subst b
                change blockCheck caseLookup (64*24) Case2304.rowBlock00024=true
                exact block_00024
            ·
              by_cases h26 : b<26
              ·
                have he : b=25 := by omega
                subst b
                change blockCheck caseLookup (64*25) Case2304.rowBlock00025=true
                exact block_00025
              ·
                have he : b=26 := by omega
                subst b
                change blockCheck caseLookup (64*26) Case2304.rowBlock00026=true
                exact block_00026
    ·
      by_cases h41 : b<41
      ·
        by_cases h34 : b<34
        ·
          by_cases h30 : b<30
          ·
            by_cases h28 : b<28
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck caseLookup (64*27) Case2304.rowBlock00027=true
              exact block_00027
            ·
              by_cases h29 : b<29
              ·
                have he : b=28 := by omega
                subst b
                change blockCheck caseLookup (64*28) Case2304.rowBlock00028=true
                exact block_00028
              ·
                have he : b=29 := by omega
                subst b
                change blockCheck caseLookup (64*29) Case2304.rowBlock00029=true
                exact block_00029
          ·
            by_cases h32 : b<32
            ·
              by_cases h31 : b<31
              ·
                have he : b=30 := by omega
                subst b
                change blockCheck caseLookup (64*30) Case2304.rowBlock00030=true
                exact block_00030
              ·
                have he : b=31 := by omega
                subst b
                change blockCheck caseLookup (64*31) Case2304.rowBlock00031=true
                exact block_00031
            ·
              by_cases h33 : b<33
              ·
                have he : b=32 := by omega
                subst b
                change blockCheck caseLookup (64*32) Case2304.rowBlock00032=true
                exact block_00032
              ·
                have he : b=33 := by omega
                subst b
                change blockCheck caseLookup (64*33) Case2304.rowBlock00033=true
                exact block_00033
        ·
          by_cases h37 : b<37
          ·
            by_cases h35 : b<35
            ·
              have he : b=34 := by omega
              subst b
              change blockCheck caseLookup (64*34) Case2304.rowBlock00034=true
              exact block_00034
            ·
              by_cases h36 : b<36
              ·
                have he : b=35 := by omega
                subst b
                change blockCheck caseLookup (64*35) Case2304.rowBlock00035=true
                exact block_00035
              ·
                have he : b=36 := by omega
                subst b
                change blockCheck caseLookup (64*36) Case2304.rowBlock00036=true
                exact block_00036
          ·
            by_cases h39 : b<39
            ·
              by_cases h38 : b<38
              ·
                have he : b=37 := by omega
                subst b
                change blockCheck caseLookup (64*37) Case2304.rowBlock00037=true
                exact block_00037
              ·
                have he : b=38 := by omega
                subst b
                change blockCheck caseLookup (64*38) Case2304.rowBlock00038=true
                exact block_00038
            ·
              by_cases h40 : b<40
              ·
                have he : b=39 := by omega
                subst b
                change blockCheck caseLookup (64*39) Case2304.rowBlock00039=true
                exact block_00039
              ·
                have he : b=40 := by omega
                subst b
                change blockCheck caseLookup (64*40) Case2304.rowBlock00040=true
                exact block_00040
      ·
        by_cases h48 : b<48
        ·
          by_cases h44 : b<44
          ·
            by_cases h42 : b<42
            ·
              have he : b=41 := by omega
              subst b
              change blockCheck caseLookup (64*41) Case2304.rowBlock00041=true
              exact block_00041
            ·
              by_cases h43 : b<43
              ·
                have he : b=42 := by omega
                subst b
                change blockCheck caseLookup (64*42) Case2304.rowBlock00042=true
                exact block_00042
              ·
                have he : b=43 := by omega
                subst b
                change blockCheck caseLookup (64*43) Case2304.rowBlock00043=true
                exact block_00043
          ·
            by_cases h46 : b<46
            ·
              by_cases h45 : b<45
              ·
                have he : b=44 := by omega
                subst b
                change blockCheck caseLookup (64*44) Case2304.rowBlock00044=true
                exact block_00044
              ·
                have he : b=45 := by omega
                subst b
                change blockCheck caseLookup (64*45) Case2304.rowBlock00045=true
                exact block_00045
            ·
              by_cases h47 : b<47
              ·
                have he : b=46 := by omega
                subst b
                change blockCheck caseLookup (64*46) Case2304.rowBlock00046=true
                exact block_00046
              ·
                have he : b=47 := by omega
                subst b
                change blockCheck caseLookup (64*47) Case2304.rowBlock00047=true
                exact block_00047
        ·
          by_cases h51 : b<51
          ·
            by_cases h49 : b<49
            ·
              have he : b=48 := by omega
              subst b
              change blockCheck caseLookup (64*48) Case2304.rowBlock00048=true
              exact block_00048
            ·
              by_cases h50 : b<50
              ·
                have he : b=49 := by omega
                subst b
                change blockCheck caseLookup (64*49) Case2304.rowBlock00049=true
                exact block_00049
              ·
                have he : b=50 := by omega
                subst b
                change blockCheck caseLookup (64*50) Case2304.rowBlock00050=true
                exact block_00050
          ·
            by_cases h53 : b<53
            ·
              by_cases h52 : b<52
              ·
                have he : b=51 := by omega
                subst b
                change blockCheck caseLookup (64*51) Case2304.rowBlock00051=true
                exact block_00051
              ·
                have he : b=52 := by omega
                subst b
                change blockCheck caseLookup (64*52) Case2304.rowBlock00052=true
                exact block_00052
            ·
              by_cases h54 : b<54
              ·
                have he : b=53 := by omega
                subst b
                change blockCheck caseLookup (64*53) Case2304.rowBlock00053=true
                exact block_00053
              ·
                have he : b=54 := by omega
                subst b
                change blockCheck caseLookup (64*54) Case2304.rowBlock00054=true
                exact block_00054
  ·
    by_cases h82 : b<82
    ·
      by_cases h68 : b<68
      ·
        by_cases h61 : b<61
        ·
          by_cases h58 : b<58
          ·
            by_cases h56 : b<56
            ·
              have he : b=55 := by omega
              subst b
              change blockCheck caseLookup (64*55) Case2304.rowBlock00055=true
              exact block_00055
            ·
              by_cases h57 : b<57
              ·
                have he : b=56 := by omega
                subst b
                change blockCheck caseLookup (64*56) Case2304.rowBlock00056=true
                exact block_00056
              ·
                have he : b=57 := by omega
                subst b
                change blockCheck caseLookup (64*57) Case2304.rowBlock00057=true
                exact block_00057
          ·
            by_cases h59 : b<59
            ·
              have he : b=58 := by omega
              subst b
              change blockCheck caseLookup (64*58) Case2304.rowBlock00058=true
              exact block_00058
            ·
              by_cases h60 : b<60
              ·
                have he : b=59 := by omega
                subst b
                change blockCheck caseLookup (64*59) Case2304.rowBlock00059=true
                exact block_00059
              ·
                have he : b=60 := by omega
                subst b
                change blockCheck caseLookup (64*60) Case2304.rowBlock00060=true
                exact block_00060
        ·
          by_cases h64 : b<64
          ·
            by_cases h62 : b<62
            ·
              have he : b=61 := by omega
              subst b
              change blockCheck caseLookup (64*61) Case2304.rowBlock00061=true
              exact block_00061
            ·
              by_cases h63 : b<63
              ·
                have he : b=62 := by omega
                subst b
                change blockCheck caseLookup (64*62) Case2304.rowBlock00062=true
                exact block_00062
              ·
                have he : b=63 := by omega
                subst b
                change blockCheck caseLookup (64*63) Case2304.rowBlock00063=true
                exact block_00063
          ·
            by_cases h66 : b<66
            ·
              by_cases h65 : b<65
              ·
                have he : b=64 := by omega
                subst b
                change blockCheck caseLookup (64*64) Case2304.rowBlock00064=true
                exact block_00064
              ·
                have he : b=65 := by omega
                subst b
                change blockCheck caseLookup (64*65) Case2304.rowBlock00065=true
                exact block_00065
            ·
              by_cases h67 : b<67
              ·
                have he : b=66 := by omega
                subst b
                change blockCheck caseLookup (64*66) Case2304.rowBlock00066=true
                exact block_00066
              ·
                have he : b=67 := by omega
                subst b
                change blockCheck caseLookup (64*67) Case2304.rowBlock00067=true
                exact block_00067
      ·
        by_cases h75 : b<75
        ·
          by_cases h71 : b<71
          ·
            by_cases h69 : b<69
            ·
              have he : b=68 := by omega
              subst b
              change blockCheck caseLookup (64*68) Case2304.rowBlock00068=true
              exact block_00068
            ·
              by_cases h70 : b<70
              ·
                have he : b=69 := by omega
                subst b
                change blockCheck caseLookup (64*69) Case2304.rowBlock00069=true
                exact block_00069
              ·
                have he : b=70 := by omega
                subst b
                change blockCheck caseLookup (64*70) Case2304.rowBlock00070=true
                exact block_00070
          ·
            by_cases h73 : b<73
            ·
              by_cases h72 : b<72
              ·
                have he : b=71 := by omega
                subst b
                change blockCheck caseLookup (64*71) Case2304.rowBlock00071=true
                exact block_00071
              ·
                have he : b=72 := by omega
                subst b
                change blockCheck caseLookup (64*72) Case2304.rowBlock00072=true
                exact block_00072
            ·
              by_cases h74 : b<74
              ·
                have he : b=73 := by omega
                subst b
                change blockCheck caseLookup (64*73) Case2304.rowBlock00073=true
                exact block_00073
              ·
                have he : b=74 := by omega
                subst b
                change blockCheck caseLookup (64*74) Case2304.rowBlock00074=true
                exact block_00074
        ·
          by_cases h78 : b<78
          ·
            by_cases h76 : b<76
            ·
              have he : b=75 := by omega
              subst b
              change blockCheck caseLookup (64*75) Case2304.rowBlock00075=true
              exact block_00075
            ·
              by_cases h77 : b<77
              ·
                have he : b=76 := by omega
                subst b
                change blockCheck caseLookup (64*76) Case2304.rowBlock00076=true
                exact block_00076
              ·
                have he : b=77 := by omega
                subst b
                change blockCheck caseLookup (64*77) Case2304.rowBlock00077=true
                exact block_00077
          ·
            by_cases h80 : b<80
            ·
              by_cases h79 : b<79
              ·
                have he : b=78 := by omega
                subst b
                change blockCheck caseLookup (64*78) Case2304.rowBlock00078=true
                exact block_00078
              ·
                have he : b=79 := by omega
                subst b
                change blockCheck caseLookup (64*79) Case2304.rowBlock00079=true
                exact block_00079
            ·
              by_cases h81 : b<81
              ·
                have he : b=80 := by omega
                subst b
                change blockCheck caseLookup (64*80) Case2304.rowBlock00080=true
                exact block_00080
              ·
                have he : b=81 := by omega
                subst b
                change blockCheck caseLookup (64*81) Case2304.rowBlock00081=true
                exact block_00081
    ·
      by_cases h96 : b<96
      ·
        by_cases h89 : b<89
        ·
          by_cases h85 : b<85
          ·
            by_cases h83 : b<83
            ·
              have he : b=82 := by omega
              subst b
              change blockCheck caseLookup (64*82) Case2304.rowBlock00082=true
              exact block_00082
            ·
              by_cases h84 : b<84
              ·
                have he : b=83 := by omega
                subst b
                change blockCheck caseLookup (64*83) Case2304.rowBlock00083=true
                exact block_00083
              ·
                have he : b=84 := by omega
                subst b
                change blockCheck caseLookup (64*84) Case2304.rowBlock00084=true
                exact block_00084
          ·
            by_cases h87 : b<87
            ·
              by_cases h86 : b<86
              ·
                have he : b=85 := by omega
                subst b
                change blockCheck caseLookup (64*85) Case2304.rowBlock00085=true
                exact block_00085
              ·
                have he : b=86 := by omega
                subst b
                change blockCheck caseLookup (64*86) Case2304.rowBlock00086=true
                exact block_00086
            ·
              by_cases h88 : b<88
              ·
                have he : b=87 := by omega
                subst b
                change blockCheck caseLookup (64*87) Case2304.rowBlock00087=true
                exact block_00087
              ·
                have he : b=88 := by omega
                subst b
                change blockCheck caseLookup (64*88) Case2304.rowBlock00088=true
                exact block_00088
        ·
          by_cases h92 : b<92
          ·
            by_cases h90 : b<90
            ·
              have he : b=89 := by omega
              subst b
              change blockCheck caseLookup (64*89) Case2304.rowBlock00089=true
              exact block_00089
            ·
              by_cases h91 : b<91
              ·
                have he : b=90 := by omega
                subst b
                change blockCheck caseLookup (64*90) Case2304.rowBlock00090=true
                exact block_00090
              ·
                have he : b=91 := by omega
                subst b
                change blockCheck caseLookup (64*91) Case2304.rowBlock00091=true
                exact block_00091
          ·
            by_cases h94 : b<94
            ·
              by_cases h93 : b<93
              ·
                have he : b=92 := by omega
                subst b
                change blockCheck caseLookup (64*92) Case2304.rowBlock00092=true
                exact block_00092
              ·
                have he : b=93 := by omega
                subst b
                change blockCheck caseLookup (64*93) Case2304.rowBlock00093=true
                exact block_00093
            ·
              by_cases h95 : b<95
              ·
                have he : b=94 := by omega
                subst b
                change blockCheck caseLookup (64*94) Case2304.rowBlock00094=true
                exact block_00094
              ·
                have he : b=95 := by omega
                subst b
                change blockCheck caseLookup (64*95) Case2304.rowBlock00095=true
                exact block_00095
      ·
        by_cases h103 : b<103
        ·
          by_cases h99 : b<99
          ·
            by_cases h97 : b<97
            ·
              have he : b=96 := by omega
              subst b
              change blockCheck caseLookup (64*96) Case2304.rowBlock00096=true
              exact block_00096
            ·
              by_cases h98 : b<98
              ·
                have he : b=97 := by omega
                subst b
                change blockCheck caseLookup (64*97) Case2304.rowBlock00097=true
                exact block_00097
              ·
                have he : b=98 := by omega
                subst b
                change blockCheck caseLookup (64*98) Case2304.rowBlock00098=true
                exact block_00098
          ·
            by_cases h101 : b<101
            ·
              by_cases h100 : b<100
              ·
                have he : b=99 := by omega
                subst b
                change blockCheck caseLookup (64*99) Case2304.rowBlock00099=true
                exact block_00099
              ·
                have he : b=100 := by omega
                subst b
                change blockCheck caseLookup (64*100) Case2304.rowBlock00100=true
                exact block_00100
            ·
              by_cases h102 : b<102
              ·
                have he : b=101 := by omega
                subst b
                change blockCheck caseLookup (64*101) Case2304.rowBlock00101=true
                exact block_00101
              ·
                have he : b=102 := by omega
                subst b
                change blockCheck caseLookup (64*102) Case2304.rowBlock00102=true
                exact block_00102
        ·
          by_cases h106 : b<106
          ·
            by_cases h104 : b<104
            ·
              have he : b=103 := by omega
              subst b
              change blockCheck caseLookup (64*103) Case2304.rowBlock00103=true
              exact block_00103
            ·
              by_cases h105 : b<105
              ·
                have he : b=104 := by omega
                subst b
                change blockCheck caseLookup (64*104) Case2304.rowBlock00104=true
                exact block_00104
              ·
                have he : b=105 := by omega
                subst b
                change blockCheck caseLookup (64*105) Case2304.rowBlock00105=true
                exact block_00105
          ·
            by_cases h108 : b<108
            ·
              by_cases h107 : b<107
              ·
                have he : b=106 := by omega
                subst b
                change blockCheck caseLookup (64*106) Case2304.rowBlock00106=true
                exact block_00106
              ·
                have he : b=107 := by omega
                subst b
                change blockCheck caseLookup (64*107) Case2304.rowBlock00107=true
                exact block_00107
            ·
              by_cases h109 : b<109
              ·
                have he : b=108 := by omega
                subst b
                change blockCheck caseLookup (64*108) Case2304.rowBlock00108=true
                exact block_00108
              ·
                have he : b=109 := by omega
                subst b
                change blockCheck caseLookup (64*109) Case2304.rowBlock00109=true
                exact block_00109
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2304.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2304.nodeCount Case2304.getRow Case2304.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2304.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2304.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2304.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2304
namespace TanukiP62.OutputGraphBranchCover.SplitCase2305
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2305.nodeCount Case2305.getRow Case2305.getWeight
theorem root_bound : Case2305.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2305.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2305.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2305.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2305.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2305.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2305.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2305.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2305.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2305.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case2305.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case2305.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case2305.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case2305.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case2305.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case2305.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case2305.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case2305.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case2305.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case2305.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case2305.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case2305.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case2305.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case2305.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case2305.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case2305.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case2305.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case2305.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case2305.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case2305.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case2305.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case2305.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case2305.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case2305.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case2305.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case2305.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case2305.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem block_00031 : blockCheck caseLookup 1984 Case2305.rowBlock00031=true := by decide +kernel
#print axioms block_00031
theorem block_00032 : blockCheck caseLookup 2048 Case2305.rowBlock00032=true := by decide +kernel
#print axioms block_00032
theorem block_00033 : blockCheck caseLookup 2112 Case2305.rowBlock00033=true := by decide +kernel
#print axioms block_00033
theorem block_00034 : blockCheck caseLookup 2176 Case2305.rowBlock00034=true := by decide +kernel
#print axioms block_00034
theorem block_00035 : blockCheck caseLookup 2240 Case2305.rowBlock00035=true := by decide +kernel
#print axioms block_00035
theorem block_00036 : blockCheck caseLookup 2304 Case2305.rowBlock00036=true := by decide +kernel
#print axioms block_00036
theorem block_00037 : blockCheck caseLookup 2368 Case2305.rowBlock00037=true := by decide +kernel
#print axioms block_00037
theorem block_00038 : blockCheck caseLookup 2432 Case2305.rowBlock00038=true := by decide +kernel
#print axioms block_00038
theorem block_00039 : blockCheck caseLookup 2496 Case2305.rowBlock00039=true := by decide +kernel
#print axioms block_00039
theorem block_00040 : blockCheck caseLookup 2560 Case2305.rowBlock00040=true := by decide +kernel
#print axioms block_00040
theorem block_00041 : blockCheck caseLookup 2624 Case2305.rowBlock00041=true := by decide +kernel
#print axioms block_00041
theorem block_00042 : blockCheck caseLookup 2688 Case2305.rowBlock00042=true := by decide +kernel
#print axioms block_00042
theorem block_00043 : blockCheck caseLookup 2752 Case2305.rowBlock00043=true := by decide +kernel
#print axioms block_00043
theorem block_00044 : blockCheck caseLookup 2816 Case2305.rowBlock00044=true := by decide +kernel
#print axioms block_00044
theorem block_00045 : blockCheck caseLookup 2880 Case2305.rowBlock00045=true := by decide +kernel
#print axioms block_00045
theorem block_00046 : blockCheck caseLookup 2944 Case2305.rowBlock00046=true := by decide +kernel
#print axioms block_00046
theorem block_00047 : blockCheck caseLookup 3008 Case2305.rowBlock00047=true := by decide +kernel
#print axioms block_00047
theorem block_00048 : blockCheck caseLookup 3072 Case2305.rowBlock00048=true := by decide +kernel
#print axioms block_00048
theorem block_00049 : blockCheck caseLookup 3136 Case2305.rowBlock00049=true := by decide +kernel
#print axioms block_00049
theorem block_00050 : blockCheck caseLookup 3200 Case2305.rowBlock00050=true := by decide +kernel
#print axioms block_00050
theorem block_00051 : blockCheck caseLookup 3264 Case2305.rowBlock00051=true := by decide +kernel
#print axioms block_00051
theorem block_00052 : blockCheck caseLookup 3328 Case2305.rowBlock00052=true := by decide +kernel
#print axioms block_00052
theorem block_00053 : blockCheck caseLookup 3392 Case2305.rowBlock00053=true := by decide +kernel
#print axioms block_00053
theorem block_00054 : blockCheck caseLookup 3456 Case2305.rowBlock00054=true := by decide +kernel
#print axioms block_00054
theorem block_00055 : blockCheck caseLookup 3520 Case2305.rowBlock00055=true := by decide +kernel
#print axioms block_00055
theorem block_00056 : blockCheck caseLookup 3584 Case2305.rowBlock00056=true := by decide +kernel
#print axioms block_00056
theorem block_00057 : blockCheck caseLookup 3648 Case2305.rowBlock00057=true := by decide +kernel
#print axioms block_00057
theorem block_00058 : blockCheck caseLookup 3712 Case2305.rowBlock00058=true := by decide +kernel
#print axioms block_00058
theorem block_00059 : blockCheck caseLookup 3776 Case2305.rowBlock00059=true := by decide +kernel
#print axioms block_00059
theorem block_00060 : blockCheck caseLookup 3840 Case2305.rowBlock00060=true := by decide +kernel
#print axioms block_00060
theorem block_00061 : blockCheck caseLookup 3904 Case2305.rowBlock00061=true := by decide +kernel
#print axioms block_00061
theorem block_00062 : blockCheck caseLookup 3968 Case2305.rowBlock00062=true := by decide +kernel
#print axioms block_00062
theorem block_00063 : blockCheck caseLookup 4032 Case2305.rowBlock00063=true := by decide +kernel
#print axioms block_00063
theorem block_00064 : blockCheck caseLookup 4096 Case2305.rowBlock00064=true := by decide +kernel
#print axioms block_00064
theorem block_00065 : blockCheck caseLookup 4160 Case2305.rowBlock00065=true := by decide +kernel
#print axioms block_00065
theorem block_00066 : blockCheck caseLookup 4224 Case2305.rowBlock00066=true := by decide +kernel
#print axioms block_00066
theorem block_00067 : blockCheck caseLookup 4288 Case2305.rowBlock00067=true := by decide +kernel
#print axioms block_00067
theorem block_00068 : blockCheck caseLookup 4352 Case2305.rowBlock00068=true := by decide +kernel
#print axioms block_00068
theorem block_00069 : blockCheck caseLookup 4416 Case2305.rowBlock00069=true := by decide +kernel
#print axioms block_00069
theorem block_00070 : blockCheck caseLookup 4480 Case2305.rowBlock00070=true := by decide +kernel
#print axioms block_00070
theorem block_00071 : blockCheck caseLookup 4544 Case2305.rowBlock00071=true := by decide +kernel
#print axioms block_00071
theorem block_00072 : blockCheck caseLookup 4608 Case2305.rowBlock00072=true := by decide +kernel
#print axioms block_00072
theorem block_00073 : blockCheck caseLookup 4672 Case2305.rowBlock00073=true := by decide +kernel
#print axioms block_00073
theorem block_00074 : blockCheck caseLookup 4736 Case2305.rowBlock00074=true := by decide +kernel
#print axioms block_00074
theorem block_00075 : blockCheck caseLookup 4800 Case2305.rowBlock00075=true := by decide +kernel
#print axioms block_00075
theorem block_00076 : blockCheck caseLookup 4864 Case2305.rowBlock00076=true := by decide +kernel
#print axioms block_00076
theorem block_00077 : blockCheck caseLookup 4928 Case2305.rowBlock00077=true := by decide +kernel
#print axioms block_00077
theorem block_00078 : blockCheck caseLookup 4992 Case2305.rowBlock00078=true := by decide +kernel
#print axioms block_00078
theorem block_00079 : blockCheck caseLookup 5056 Case2305.rowBlock00079=true := by decide +kernel
#print axioms block_00079
theorem block_00080 : blockCheck caseLookup 5120 Case2305.rowBlock00080=true := by decide +kernel
#print axioms block_00080
theorem block_00081 : blockCheck caseLookup 5184 Case2305.rowBlock00081=true := by decide +kernel
#print axioms block_00081
theorem block_00082 : blockCheck caseLookup 5248 Case2305.rowBlock00082=true := by decide +kernel
#print axioms block_00082
theorem block_00083 : blockCheck caseLookup 5312 Case2305.rowBlock00083=true := by decide +kernel
#print axioms block_00083
theorem block_00084 : blockCheck caseLookup 5376 Case2305.rowBlock00084=true := by decide +kernel
#print axioms block_00084
theorem block_00085 : blockCheck caseLookup 5440 Case2305.rowBlock00085=true := by decide +kernel
#print axioms block_00085
theorem block_00086 : blockCheck caseLookup 5504 Case2305.rowBlock00086=true := by decide +kernel
#print axioms block_00086
theorem block_00087 : blockCheck caseLookup 5568 Case2305.rowBlock00087=true := by decide +kernel
#print axioms block_00087
theorem block_00088 : blockCheck caseLookup 5632 Case2305.rowBlock00088=true := by decide +kernel
#print axioms block_00088
theorem block_00089 : blockCheck caseLookup 5696 Case2305.rowBlock00089=true := by decide +kernel
#print axioms block_00089
theorem block_00090 : blockCheck caseLookup 5760 Case2305.rowBlock00090=true := by decide +kernel
#print axioms block_00090
theorem block_00091 : blockCheck caseLookup 5824 Case2305.rowBlock00091=true := by decide +kernel
#print axioms block_00091
theorem block_00092 : blockCheck caseLookup 5888 Case2305.rowBlock00092=true := by decide +kernel
#print axioms block_00092
theorem block_00093 : blockCheck caseLookup 5952 Case2305.rowBlock00093=true := by decide +kernel
#print axioms block_00093
theorem block_00094 : blockCheck caseLookup 6016 Case2305.rowBlock00094=true := by decide +kernel
#print axioms block_00094
theorem block_00095 : blockCheck caseLookup 6080 Case2305.rowBlock00095=true := by decide +kernel
#print axioms block_00095
theorem block_00096 : blockCheck caseLookup 6144 Case2305.rowBlock00096=true := by decide +kernel
#print axioms block_00096
theorem block_00097 : blockCheck caseLookup 6208 Case2305.rowBlock00097=true := by decide +kernel
#print axioms block_00097
theorem block_00098 : blockCheck caseLookup 6272 Case2305.rowBlock00098=true := by decide +kernel
#print axioms block_00098
theorem block_00099 : blockCheck caseLookup 6336 Case2305.rowBlock00099=true := by decide +kernel
#print axioms block_00099
theorem block_00100 : blockCheck caseLookup 6400 Case2305.rowBlock00100=true := by decide +kernel
#print axioms block_00100
theorem block_00101 : blockCheck caseLookup 6464 Case2305.rowBlock00101=true := by decide +kernel
#print axioms block_00101
theorem block_00102 : blockCheck caseLookup 6528 Case2305.rowBlock00102=true := by decide +kernel
#print axioms block_00102
theorem block_00103 : blockCheck caseLookup 6592 Case2305.rowBlock00103=true := by decide +kernel
#print axioms block_00103
theorem block_00104 : blockCheck caseLookup 6656 Case2305.rowBlock00104=true := by decide +kernel
#print axioms block_00104
theorem block_00105 : blockCheck caseLookup 6720 Case2305.rowBlock00105=true := by decide +kernel
#print axioms block_00105
theorem block_00106 : blockCheck caseLookup 6784 Case2305.rowBlock00106=true := by decide +kernel
#print axioms block_00106
theorem block_00107 : blockCheck caseLookup 6848 Case2305.rowBlock00107=true := by decide +kernel
#print axioms block_00107
theorem block_00108 : blockCheck caseLookup 6912 Case2305.rowBlock00108=true := by decide +kernel
#print axioms block_00108
theorem block_00109 : blockCheck caseLookup 6976 Case2305.rowBlock00109=true := by decide +kernel
#print axioms block_00109
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2305.rowBlock b)=true := by
  change b<110 at hb
  by_cases h55 : b<55
  ·
    by_cases h27 : b<27
    ·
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
              change blockCheck caseLookup (64*0) Case2305.rowBlock00000=true
              exact block_00000
            ·
              by_cases h2 : b<2
              ·
                have he : b=1 := by omega
                subst b
                change blockCheck caseLookup (64*1) Case2305.rowBlock00001=true
                exact block_00001
              ·
                have he : b=2 := by omega
                subst b
                change blockCheck caseLookup (64*2) Case2305.rowBlock00002=true
                exact block_00002
          ·
            by_cases h4 : b<4
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck caseLookup (64*3) Case2305.rowBlock00003=true
              exact block_00003
            ·
              by_cases h5 : b<5
              ·
                have he : b=4 := by omega
                subst b
                change blockCheck caseLookup (64*4) Case2305.rowBlock00004=true
                exact block_00004
              ·
                have he : b=5 := by omega
                subst b
                change blockCheck caseLookup (64*5) Case2305.rowBlock00005=true
                exact block_00005
        ·
          by_cases h9 : b<9
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck caseLookup (64*6) Case2305.rowBlock00006=true
              exact block_00006
            ·
              by_cases h8 : b<8
              ·
                have he : b=7 := by omega
                subst b
                change blockCheck caseLookup (64*7) Case2305.rowBlock00007=true
                exact block_00007
              ·
                have he : b=8 := by omega
                subst b
                change blockCheck caseLookup (64*8) Case2305.rowBlock00008=true
                exact block_00008
          ·
            by_cases h11 : b<11
            ·
              by_cases h10 : b<10
              ·
                have he : b=9 := by omega
                subst b
                change blockCheck caseLookup (64*9) Case2305.rowBlock00009=true
                exact block_00009
              ·
                have he : b=10 := by omega
                subst b
                change blockCheck caseLookup (64*10) Case2305.rowBlock00010=true
                exact block_00010
            ·
              by_cases h12 : b<12
              ·
                have he : b=11 := by omega
                subst b
                change blockCheck caseLookup (64*11) Case2305.rowBlock00011=true
                exact block_00011
              ·
                have he : b=12 := by omega
                subst b
                change blockCheck caseLookup (64*12) Case2305.rowBlock00012=true
                exact block_00012
      ·
        by_cases h20 : b<20
        ·
          by_cases h16 : b<16
          ·
            by_cases h14 : b<14
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck caseLookup (64*13) Case2305.rowBlock00013=true
              exact block_00013
            ·
              by_cases h15 : b<15
              ·
                have he : b=14 := by omega
                subst b
                change blockCheck caseLookup (64*14) Case2305.rowBlock00014=true
                exact block_00014
              ·
                have he : b=15 := by omega
                subst b
                change blockCheck caseLookup (64*15) Case2305.rowBlock00015=true
                exact block_00015
          ·
            by_cases h18 : b<18
            ·
              by_cases h17 : b<17
              ·
                have he : b=16 := by omega
                subst b
                change blockCheck caseLookup (64*16) Case2305.rowBlock00016=true
                exact block_00016
              ·
                have he : b=17 := by omega
                subst b
                change blockCheck caseLookup (64*17) Case2305.rowBlock00017=true
                exact block_00017
            ·
              by_cases h19 : b<19
              ·
                have he : b=18 := by omega
                subst b
                change blockCheck caseLookup (64*18) Case2305.rowBlock00018=true
                exact block_00018
              ·
                have he : b=19 := by omega
                subst b
                change blockCheck caseLookup (64*19) Case2305.rowBlock00019=true
                exact block_00019
        ·
          by_cases h23 : b<23
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck caseLookup (64*20) Case2305.rowBlock00020=true
              exact block_00020
            ·
              by_cases h22 : b<22
              ·
                have he : b=21 := by omega
                subst b
                change blockCheck caseLookup (64*21) Case2305.rowBlock00021=true
                exact block_00021
              ·
                have he : b=22 := by omega
                subst b
                change blockCheck caseLookup (64*22) Case2305.rowBlock00022=true
                exact block_00022
          ·
            by_cases h25 : b<25
            ·
              by_cases h24 : b<24
              ·
                have he : b=23 := by omega
                subst b
                change blockCheck caseLookup (64*23) Case2305.rowBlock00023=true
                exact block_00023
              ·
                have he : b=24 := by omega
                subst b
                change blockCheck caseLookup (64*24) Case2305.rowBlock00024=true
                exact block_00024
            ·
              by_cases h26 : b<26
              ·
                have he : b=25 := by omega
                subst b
                change blockCheck caseLookup (64*25) Case2305.rowBlock00025=true
                exact block_00025
              ·
                have he : b=26 := by omega
                subst b
                change blockCheck caseLookup (64*26) Case2305.rowBlock00026=true
                exact block_00026
    ·
      by_cases h41 : b<41
      ·
        by_cases h34 : b<34
        ·
          by_cases h30 : b<30
          ·
            by_cases h28 : b<28
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck caseLookup (64*27) Case2305.rowBlock00027=true
              exact block_00027
            ·
              by_cases h29 : b<29
              ·
                have he : b=28 := by omega
                subst b
                change blockCheck caseLookup (64*28) Case2305.rowBlock00028=true
                exact block_00028
              ·
                have he : b=29 := by omega
                subst b
                change blockCheck caseLookup (64*29) Case2305.rowBlock00029=true
                exact block_00029
          ·
            by_cases h32 : b<32
            ·
              by_cases h31 : b<31
              ·
                have he : b=30 := by omega
                subst b
                change blockCheck caseLookup (64*30) Case2305.rowBlock00030=true
                exact block_00030
              ·
                have he : b=31 := by omega
                subst b
                change blockCheck caseLookup (64*31) Case2305.rowBlock00031=true
                exact block_00031
            ·
              by_cases h33 : b<33
              ·
                have he : b=32 := by omega
                subst b
                change blockCheck caseLookup (64*32) Case2305.rowBlock00032=true
                exact block_00032
              ·
                have he : b=33 := by omega
                subst b
                change blockCheck caseLookup (64*33) Case2305.rowBlock00033=true
                exact block_00033
        ·
          by_cases h37 : b<37
          ·
            by_cases h35 : b<35
            ·
              have he : b=34 := by omega
              subst b
              change blockCheck caseLookup (64*34) Case2305.rowBlock00034=true
              exact block_00034
            ·
              by_cases h36 : b<36
              ·
                have he : b=35 := by omega
                subst b
                change blockCheck caseLookup (64*35) Case2305.rowBlock00035=true
                exact block_00035
              ·
                have he : b=36 := by omega
                subst b
                change blockCheck caseLookup (64*36) Case2305.rowBlock00036=true
                exact block_00036
          ·
            by_cases h39 : b<39
            ·
              by_cases h38 : b<38
              ·
                have he : b=37 := by omega
                subst b
                change blockCheck caseLookup (64*37) Case2305.rowBlock00037=true
                exact block_00037
              ·
                have he : b=38 := by omega
                subst b
                change blockCheck caseLookup (64*38) Case2305.rowBlock00038=true
                exact block_00038
            ·
              by_cases h40 : b<40
              ·
                have he : b=39 := by omega
                subst b
                change blockCheck caseLookup (64*39) Case2305.rowBlock00039=true
                exact block_00039
              ·
                have he : b=40 := by omega
                subst b
                change blockCheck caseLookup (64*40) Case2305.rowBlock00040=true
                exact block_00040
      ·
        by_cases h48 : b<48
        ·
          by_cases h44 : b<44
          ·
            by_cases h42 : b<42
            ·
              have he : b=41 := by omega
              subst b
              change blockCheck caseLookup (64*41) Case2305.rowBlock00041=true
              exact block_00041
            ·
              by_cases h43 : b<43
              ·
                have he : b=42 := by omega
                subst b
                change blockCheck caseLookup (64*42) Case2305.rowBlock00042=true
                exact block_00042
              ·
                have he : b=43 := by omega
                subst b
                change blockCheck caseLookup (64*43) Case2305.rowBlock00043=true
                exact block_00043
          ·
            by_cases h46 : b<46
            ·
              by_cases h45 : b<45
              ·
                have he : b=44 := by omega
                subst b
                change blockCheck caseLookup (64*44) Case2305.rowBlock00044=true
                exact block_00044
              ·
                have he : b=45 := by omega
                subst b
                change blockCheck caseLookup (64*45) Case2305.rowBlock00045=true
                exact block_00045
            ·
              by_cases h47 : b<47
              ·
                have he : b=46 := by omega
                subst b
                change blockCheck caseLookup (64*46) Case2305.rowBlock00046=true
                exact block_00046
              ·
                have he : b=47 := by omega
                subst b
                change blockCheck caseLookup (64*47) Case2305.rowBlock00047=true
                exact block_00047
        ·
          by_cases h51 : b<51
          ·
            by_cases h49 : b<49
            ·
              have he : b=48 := by omega
              subst b
              change blockCheck caseLookup (64*48) Case2305.rowBlock00048=true
              exact block_00048
            ·
              by_cases h50 : b<50
              ·
                have he : b=49 := by omega
                subst b
                change blockCheck caseLookup (64*49) Case2305.rowBlock00049=true
                exact block_00049
              ·
                have he : b=50 := by omega
                subst b
                change blockCheck caseLookup (64*50) Case2305.rowBlock00050=true
                exact block_00050
          ·
            by_cases h53 : b<53
            ·
              by_cases h52 : b<52
              ·
                have he : b=51 := by omega
                subst b
                change blockCheck caseLookup (64*51) Case2305.rowBlock00051=true
                exact block_00051
              ·
                have he : b=52 := by omega
                subst b
                change blockCheck caseLookup (64*52) Case2305.rowBlock00052=true
                exact block_00052
            ·
              by_cases h54 : b<54
              ·
                have he : b=53 := by omega
                subst b
                change blockCheck caseLookup (64*53) Case2305.rowBlock00053=true
                exact block_00053
              ·
                have he : b=54 := by omega
                subst b
                change blockCheck caseLookup (64*54) Case2305.rowBlock00054=true
                exact block_00054
  ·
    by_cases h82 : b<82
    ·
      by_cases h68 : b<68
      ·
        by_cases h61 : b<61
        ·
          by_cases h58 : b<58
          ·
            by_cases h56 : b<56
            ·
              have he : b=55 := by omega
              subst b
              change blockCheck caseLookup (64*55) Case2305.rowBlock00055=true
              exact block_00055
            ·
              by_cases h57 : b<57
              ·
                have he : b=56 := by omega
                subst b
                change blockCheck caseLookup (64*56) Case2305.rowBlock00056=true
                exact block_00056
              ·
                have he : b=57 := by omega
                subst b
                change blockCheck caseLookup (64*57) Case2305.rowBlock00057=true
                exact block_00057
          ·
            by_cases h59 : b<59
            ·
              have he : b=58 := by omega
              subst b
              change blockCheck caseLookup (64*58) Case2305.rowBlock00058=true
              exact block_00058
            ·
              by_cases h60 : b<60
              ·
                have he : b=59 := by omega
                subst b
                change blockCheck caseLookup (64*59) Case2305.rowBlock00059=true
                exact block_00059
              ·
                have he : b=60 := by omega
                subst b
                change blockCheck caseLookup (64*60) Case2305.rowBlock00060=true
                exact block_00060
        ·
          by_cases h64 : b<64
          ·
            by_cases h62 : b<62
            ·
              have he : b=61 := by omega
              subst b
              change blockCheck caseLookup (64*61) Case2305.rowBlock00061=true
              exact block_00061
            ·
              by_cases h63 : b<63
              ·
                have he : b=62 := by omega
                subst b
                change blockCheck caseLookup (64*62) Case2305.rowBlock00062=true
                exact block_00062
              ·
                have he : b=63 := by omega
                subst b
                change blockCheck caseLookup (64*63) Case2305.rowBlock00063=true
                exact block_00063
          ·
            by_cases h66 : b<66
            ·
              by_cases h65 : b<65
              ·
                have he : b=64 := by omega
                subst b
                change blockCheck caseLookup (64*64) Case2305.rowBlock00064=true
                exact block_00064
              ·
                have he : b=65 := by omega
                subst b
                change blockCheck caseLookup (64*65) Case2305.rowBlock00065=true
                exact block_00065
            ·
              by_cases h67 : b<67
              ·
                have he : b=66 := by omega
                subst b
                change blockCheck caseLookup (64*66) Case2305.rowBlock00066=true
                exact block_00066
              ·
                have he : b=67 := by omega
                subst b
                change blockCheck caseLookup (64*67) Case2305.rowBlock00067=true
                exact block_00067
      ·
        by_cases h75 : b<75
        ·
          by_cases h71 : b<71
          ·
            by_cases h69 : b<69
            ·
              have he : b=68 := by omega
              subst b
              change blockCheck caseLookup (64*68) Case2305.rowBlock00068=true
              exact block_00068
            ·
              by_cases h70 : b<70
              ·
                have he : b=69 := by omega
                subst b
                change blockCheck caseLookup (64*69) Case2305.rowBlock00069=true
                exact block_00069
              ·
                have he : b=70 := by omega
                subst b
                change blockCheck caseLookup (64*70) Case2305.rowBlock00070=true
                exact block_00070
          ·
            by_cases h73 : b<73
            ·
              by_cases h72 : b<72
              ·
                have he : b=71 := by omega
                subst b
                change blockCheck caseLookup (64*71) Case2305.rowBlock00071=true
                exact block_00071
              ·
                have he : b=72 := by omega
                subst b
                change blockCheck caseLookup (64*72) Case2305.rowBlock00072=true
                exact block_00072
            ·
              by_cases h74 : b<74
              ·
                have he : b=73 := by omega
                subst b
                change blockCheck caseLookup (64*73) Case2305.rowBlock00073=true
                exact block_00073
              ·
                have he : b=74 := by omega
                subst b
                change blockCheck caseLookup (64*74) Case2305.rowBlock00074=true
                exact block_00074
        ·
          by_cases h78 : b<78
          ·
            by_cases h76 : b<76
            ·
              have he : b=75 := by omega
              subst b
              change blockCheck caseLookup (64*75) Case2305.rowBlock00075=true
              exact block_00075
            ·
              by_cases h77 : b<77
              ·
                have he : b=76 := by omega
                subst b
                change blockCheck caseLookup (64*76) Case2305.rowBlock00076=true
                exact block_00076
              ·
                have he : b=77 := by omega
                subst b
                change blockCheck caseLookup (64*77) Case2305.rowBlock00077=true
                exact block_00077
          ·
            by_cases h80 : b<80
            ·
              by_cases h79 : b<79
              ·
                have he : b=78 := by omega
                subst b
                change blockCheck caseLookup (64*78) Case2305.rowBlock00078=true
                exact block_00078
              ·
                have he : b=79 := by omega
                subst b
                change blockCheck caseLookup (64*79) Case2305.rowBlock00079=true
                exact block_00079
            ·
              by_cases h81 : b<81
              ·
                have he : b=80 := by omega
                subst b
                change blockCheck caseLookup (64*80) Case2305.rowBlock00080=true
                exact block_00080
              ·
                have he : b=81 := by omega
                subst b
                change blockCheck caseLookup (64*81) Case2305.rowBlock00081=true
                exact block_00081
    ·
      by_cases h96 : b<96
      ·
        by_cases h89 : b<89
        ·
          by_cases h85 : b<85
          ·
            by_cases h83 : b<83
            ·
              have he : b=82 := by omega
              subst b
              change blockCheck caseLookup (64*82) Case2305.rowBlock00082=true
              exact block_00082
            ·
              by_cases h84 : b<84
              ·
                have he : b=83 := by omega
                subst b
                change blockCheck caseLookup (64*83) Case2305.rowBlock00083=true
                exact block_00083
              ·
                have he : b=84 := by omega
                subst b
                change blockCheck caseLookup (64*84) Case2305.rowBlock00084=true
                exact block_00084
          ·
            by_cases h87 : b<87
            ·
              by_cases h86 : b<86
              ·
                have he : b=85 := by omega
                subst b
                change blockCheck caseLookup (64*85) Case2305.rowBlock00085=true
                exact block_00085
              ·
                have he : b=86 := by omega
                subst b
                change blockCheck caseLookup (64*86) Case2305.rowBlock00086=true
                exact block_00086
            ·
              by_cases h88 : b<88
              ·
                have he : b=87 := by omega
                subst b
                change blockCheck caseLookup (64*87) Case2305.rowBlock00087=true
                exact block_00087
              ·
                have he : b=88 := by omega
                subst b
                change blockCheck caseLookup (64*88) Case2305.rowBlock00088=true
                exact block_00088
        ·
          by_cases h92 : b<92
          ·
            by_cases h90 : b<90
            ·
              have he : b=89 := by omega
              subst b
              change blockCheck caseLookup (64*89) Case2305.rowBlock00089=true
              exact block_00089
            ·
              by_cases h91 : b<91
              ·
                have he : b=90 := by omega
                subst b
                change blockCheck caseLookup (64*90) Case2305.rowBlock00090=true
                exact block_00090
              ·
                have he : b=91 := by omega
                subst b
                change blockCheck caseLookup (64*91) Case2305.rowBlock00091=true
                exact block_00091
          ·
            by_cases h94 : b<94
            ·
              by_cases h93 : b<93
              ·
                have he : b=92 := by omega
                subst b
                change blockCheck caseLookup (64*92) Case2305.rowBlock00092=true
                exact block_00092
              ·
                have he : b=93 := by omega
                subst b
                change blockCheck caseLookup (64*93) Case2305.rowBlock00093=true
                exact block_00093
            ·
              by_cases h95 : b<95
              ·
                have he : b=94 := by omega
                subst b
                change blockCheck caseLookup (64*94) Case2305.rowBlock00094=true
                exact block_00094
              ·
                have he : b=95 := by omega
                subst b
                change blockCheck caseLookup (64*95) Case2305.rowBlock00095=true
                exact block_00095
      ·
        by_cases h103 : b<103
        ·
          by_cases h99 : b<99
          ·
            by_cases h97 : b<97
            ·
              have he : b=96 := by omega
              subst b
              change blockCheck caseLookup (64*96) Case2305.rowBlock00096=true
              exact block_00096
            ·
              by_cases h98 : b<98
              ·
                have he : b=97 := by omega
                subst b
                change blockCheck caseLookup (64*97) Case2305.rowBlock00097=true
                exact block_00097
              ·
                have he : b=98 := by omega
                subst b
                change blockCheck caseLookup (64*98) Case2305.rowBlock00098=true
                exact block_00098
          ·
            by_cases h101 : b<101
            ·
              by_cases h100 : b<100
              ·
                have he : b=99 := by omega
                subst b
                change blockCheck caseLookup (64*99) Case2305.rowBlock00099=true
                exact block_00099
              ·
                have he : b=100 := by omega
                subst b
                change blockCheck caseLookup (64*100) Case2305.rowBlock00100=true
                exact block_00100
            ·
              by_cases h102 : b<102
              ·
                have he : b=101 := by omega
                subst b
                change blockCheck caseLookup (64*101) Case2305.rowBlock00101=true
                exact block_00101
              ·
                have he : b=102 := by omega
                subst b
                change blockCheck caseLookup (64*102) Case2305.rowBlock00102=true
                exact block_00102
        ·
          by_cases h106 : b<106
          ·
            by_cases h104 : b<104
            ·
              have he : b=103 := by omega
              subst b
              change blockCheck caseLookup (64*103) Case2305.rowBlock00103=true
              exact block_00103
            ·
              by_cases h105 : b<105
              ·
                have he : b=104 := by omega
                subst b
                change blockCheck caseLookup (64*104) Case2305.rowBlock00104=true
                exact block_00104
              ·
                have he : b=105 := by omega
                subst b
                change blockCheck caseLookup (64*105) Case2305.rowBlock00105=true
                exact block_00105
          ·
            by_cases h108 : b<108
            ·
              by_cases h107 : b<107
              ·
                have he : b=106 := by omega
                subst b
                change blockCheck caseLookup (64*106) Case2305.rowBlock00106=true
                exact block_00106
              ·
                have he : b=107 := by omega
                subst b
                change blockCheck caseLookup (64*107) Case2305.rowBlock00107=true
                exact block_00107
            ·
              by_cases h109 : b<109
              ·
                have he : b=108 := by omega
                subst b
                change blockCheck caseLookup (64*108) Case2305.rowBlock00108=true
                exact block_00108
              ·
                have he : b=109 := by omega
                subst b
                change blockCheck caseLookup (64*109) Case2305.rowBlock00109=true
                exact block_00109
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2305.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2305.nodeCount Case2305.getRow Case2305.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2305.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2305.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2305.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2305
namespace TanukiP62.OutputGraphBranchCover.SplitCase2306
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2306.nodeCount Case2306.getRow Case2306.getWeight
theorem root_bound : Case2306.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2306.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2306.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2306.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2306.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2306.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2306.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2306.rowBlock b)=true := by
  change b<1 at hb
  have he : b=0 := by omega
  subst b
  change blockCheck caseLookup (64*0) Case2306.rowBlock00000=true
  exact block_00000
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2306.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2306.nodeCount Case2306.getRow Case2306.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2306.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2306.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2306.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2306
namespace TanukiP62.OutputGraphBranchCover.SplitCase2307
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2307.nodeCount Case2307.getRow Case2307.getWeight
theorem root_bound : Case2307.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2307.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2307.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2307.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2307.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2307.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2307.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2307.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2307.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2307.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case2307.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case2307.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case2307.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case2307.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case2307.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case2307.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case2307.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case2307.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case2307.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case2307.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case2307.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case2307.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case2307.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case2307.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case2307.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case2307.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case2307.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case2307.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case2307.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case2307.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case2307.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case2307.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case2307.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case2307.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case2307.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case2307.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case2307.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem block_00031 : blockCheck caseLookup 1984 Case2307.rowBlock00031=true := by decide +kernel
#print axioms block_00031
theorem block_00032 : blockCheck caseLookup 2048 Case2307.rowBlock00032=true := by decide +kernel
#print axioms block_00032
theorem block_00033 : blockCheck caseLookup 2112 Case2307.rowBlock00033=true := by decide +kernel
#print axioms block_00033
theorem block_00034 : blockCheck caseLookup 2176 Case2307.rowBlock00034=true := by decide +kernel
#print axioms block_00034
theorem block_00035 : blockCheck caseLookup 2240 Case2307.rowBlock00035=true := by decide +kernel
#print axioms block_00035
theorem block_00036 : blockCheck caseLookup 2304 Case2307.rowBlock00036=true := by decide +kernel
#print axioms block_00036
theorem block_00037 : blockCheck caseLookup 2368 Case2307.rowBlock00037=true := by decide +kernel
#print axioms block_00037
theorem block_00038 : blockCheck caseLookup 2432 Case2307.rowBlock00038=true := by decide +kernel
#print axioms block_00038
theorem block_00039 : blockCheck caseLookup 2496 Case2307.rowBlock00039=true := by decide +kernel
#print axioms block_00039
theorem block_00040 : blockCheck caseLookup 2560 Case2307.rowBlock00040=true := by decide +kernel
#print axioms block_00040
theorem block_00041 : blockCheck caseLookup 2624 Case2307.rowBlock00041=true := by decide +kernel
#print axioms block_00041
theorem block_00042 : blockCheck caseLookup 2688 Case2307.rowBlock00042=true := by decide +kernel
#print axioms block_00042
theorem block_00043 : blockCheck caseLookup 2752 Case2307.rowBlock00043=true := by decide +kernel
#print axioms block_00043
theorem block_00044 : blockCheck caseLookup 2816 Case2307.rowBlock00044=true := by decide +kernel
#print axioms block_00044
theorem block_00045 : blockCheck caseLookup 2880 Case2307.rowBlock00045=true := by decide +kernel
#print axioms block_00045
theorem block_00046 : blockCheck caseLookup 2944 Case2307.rowBlock00046=true := by decide +kernel
#print axioms block_00046
theorem block_00047 : blockCheck caseLookup 3008 Case2307.rowBlock00047=true := by decide +kernel
#print axioms block_00047
theorem block_00048 : blockCheck caseLookup 3072 Case2307.rowBlock00048=true := by decide +kernel
#print axioms block_00048
theorem block_00049 : blockCheck caseLookup 3136 Case2307.rowBlock00049=true := by decide +kernel
#print axioms block_00049
theorem block_00050 : blockCheck caseLookup 3200 Case2307.rowBlock00050=true := by decide +kernel
#print axioms block_00050
theorem block_00051 : blockCheck caseLookup 3264 Case2307.rowBlock00051=true := by decide +kernel
#print axioms block_00051
theorem block_00052 : blockCheck caseLookup 3328 Case2307.rowBlock00052=true := by decide +kernel
#print axioms block_00052
theorem block_00053 : blockCheck caseLookup 3392 Case2307.rowBlock00053=true := by decide +kernel
#print axioms block_00053
theorem block_00054 : blockCheck caseLookup 3456 Case2307.rowBlock00054=true := by decide +kernel
#print axioms block_00054
theorem block_00055 : blockCheck caseLookup 3520 Case2307.rowBlock00055=true := by decide +kernel
#print axioms block_00055
theorem block_00056 : blockCheck caseLookup 3584 Case2307.rowBlock00056=true := by decide +kernel
#print axioms block_00056
theorem block_00057 : blockCheck caseLookup 3648 Case2307.rowBlock00057=true := by decide +kernel
#print axioms block_00057
theorem block_00058 : blockCheck caseLookup 3712 Case2307.rowBlock00058=true := by decide +kernel
#print axioms block_00058
theorem block_00059 : blockCheck caseLookup 3776 Case2307.rowBlock00059=true := by decide +kernel
#print axioms block_00059
theorem block_00060 : blockCheck caseLookup 3840 Case2307.rowBlock00060=true := by decide +kernel
#print axioms block_00060
theorem block_00061 : blockCheck caseLookup 3904 Case2307.rowBlock00061=true := by decide +kernel
#print axioms block_00061
theorem block_00062 : blockCheck caseLookup 3968 Case2307.rowBlock00062=true := by decide +kernel
#print axioms block_00062
theorem block_00063 : blockCheck caseLookup 4032 Case2307.rowBlock00063=true := by decide +kernel
#print axioms block_00063
theorem block_00064 : blockCheck caseLookup 4096 Case2307.rowBlock00064=true := by decide +kernel
#print axioms block_00064
theorem block_00065 : blockCheck caseLookup 4160 Case2307.rowBlock00065=true := by decide +kernel
#print axioms block_00065
theorem block_00066 : blockCheck caseLookup 4224 Case2307.rowBlock00066=true := by decide +kernel
#print axioms block_00066
theorem block_00067 : blockCheck caseLookup 4288 Case2307.rowBlock00067=true := by decide +kernel
#print axioms block_00067
theorem block_00068 : blockCheck caseLookup 4352 Case2307.rowBlock00068=true := by decide +kernel
#print axioms block_00068
theorem block_00069 : blockCheck caseLookup 4416 Case2307.rowBlock00069=true := by decide +kernel
#print axioms block_00069
theorem block_00070 : blockCheck caseLookup 4480 Case2307.rowBlock00070=true := by decide +kernel
#print axioms block_00070
theorem block_00071 : blockCheck caseLookup 4544 Case2307.rowBlock00071=true := by decide +kernel
#print axioms block_00071
theorem block_00072 : blockCheck caseLookup 4608 Case2307.rowBlock00072=true := by decide +kernel
#print axioms block_00072
theorem block_00073 : blockCheck caseLookup 4672 Case2307.rowBlock00073=true := by decide +kernel
#print axioms block_00073
theorem block_00074 : blockCheck caseLookup 4736 Case2307.rowBlock00074=true := by decide +kernel
#print axioms block_00074
theorem block_00075 : blockCheck caseLookup 4800 Case2307.rowBlock00075=true := by decide +kernel
#print axioms block_00075
theorem block_00076 : blockCheck caseLookup 4864 Case2307.rowBlock00076=true := by decide +kernel
#print axioms block_00076
theorem block_00077 : blockCheck caseLookup 4928 Case2307.rowBlock00077=true := by decide +kernel
#print axioms block_00077
theorem block_00078 : blockCheck caseLookup 4992 Case2307.rowBlock00078=true := by decide +kernel
#print axioms block_00078
theorem block_00079 : blockCheck caseLookup 5056 Case2307.rowBlock00079=true := by decide +kernel
#print axioms block_00079
theorem block_00080 : blockCheck caseLookup 5120 Case2307.rowBlock00080=true := by decide +kernel
#print axioms block_00080
theorem block_00081 : blockCheck caseLookup 5184 Case2307.rowBlock00081=true := by decide +kernel
#print axioms block_00081
theorem block_00082 : blockCheck caseLookup 5248 Case2307.rowBlock00082=true := by decide +kernel
#print axioms block_00082
theorem block_00083 : blockCheck caseLookup 5312 Case2307.rowBlock00083=true := by decide +kernel
#print axioms block_00083
theorem block_00084 : blockCheck caseLookup 5376 Case2307.rowBlock00084=true := by decide +kernel
#print axioms block_00084
theorem block_00085 : blockCheck caseLookup 5440 Case2307.rowBlock00085=true := by decide +kernel
#print axioms block_00085
theorem block_00086 : blockCheck caseLookup 5504 Case2307.rowBlock00086=true := by decide +kernel
#print axioms block_00086
theorem block_00087 : blockCheck caseLookup 5568 Case2307.rowBlock00087=true := by decide +kernel
#print axioms block_00087
theorem block_00088 : blockCheck caseLookup 5632 Case2307.rowBlock00088=true := by decide +kernel
#print axioms block_00088
theorem block_00089 : blockCheck caseLookup 5696 Case2307.rowBlock00089=true := by decide +kernel
#print axioms block_00089
theorem block_00090 : blockCheck caseLookup 5760 Case2307.rowBlock00090=true := by decide +kernel
#print axioms block_00090
theorem block_00091 : blockCheck caseLookup 5824 Case2307.rowBlock00091=true := by decide +kernel
#print axioms block_00091
theorem block_00092 : blockCheck caseLookup 5888 Case2307.rowBlock00092=true := by decide +kernel
#print axioms block_00092
theorem block_00093 : blockCheck caseLookup 5952 Case2307.rowBlock00093=true := by decide +kernel
#print axioms block_00093
theorem block_00094 : blockCheck caseLookup 6016 Case2307.rowBlock00094=true := by decide +kernel
#print axioms block_00094
theorem block_00095 : blockCheck caseLookup 6080 Case2307.rowBlock00095=true := by decide +kernel
#print axioms block_00095
theorem block_00096 : blockCheck caseLookup 6144 Case2307.rowBlock00096=true := by decide +kernel
#print axioms block_00096
theorem block_00097 : blockCheck caseLookup 6208 Case2307.rowBlock00097=true := by decide +kernel
#print axioms block_00097
theorem block_00098 : blockCheck caseLookup 6272 Case2307.rowBlock00098=true := by decide +kernel
#print axioms block_00098
theorem block_00099 : blockCheck caseLookup 6336 Case2307.rowBlock00099=true := by decide +kernel
#print axioms block_00099
theorem block_00100 : blockCheck caseLookup 6400 Case2307.rowBlock00100=true := by decide +kernel
#print axioms block_00100
theorem block_00101 : blockCheck caseLookup 6464 Case2307.rowBlock00101=true := by decide +kernel
#print axioms block_00101
theorem block_00102 : blockCheck caseLookup 6528 Case2307.rowBlock00102=true := by decide +kernel
#print axioms block_00102
theorem block_00103 : blockCheck caseLookup 6592 Case2307.rowBlock00103=true := by decide +kernel
#print axioms block_00103
theorem block_00104 : blockCheck caseLookup 6656 Case2307.rowBlock00104=true := by decide +kernel
#print axioms block_00104
theorem block_00105 : blockCheck caseLookup 6720 Case2307.rowBlock00105=true := by decide +kernel
#print axioms block_00105
theorem block_00106 : blockCheck caseLookup 6784 Case2307.rowBlock00106=true := by decide +kernel
#print axioms block_00106
theorem block_00107 : blockCheck caseLookup 6848 Case2307.rowBlock00107=true := by decide +kernel
#print axioms block_00107
theorem block_00108 : blockCheck caseLookup 6912 Case2307.rowBlock00108=true := by decide +kernel
#print axioms block_00108
theorem block_00109 : blockCheck caseLookup 6976 Case2307.rowBlock00109=true := by decide +kernel
#print axioms block_00109
theorem block_00110 : blockCheck caseLookup 7040 Case2307.rowBlock00110=true := by decide +kernel
#print axioms block_00110
theorem block_00111 : blockCheck caseLookup 7104 Case2307.rowBlock00111=true := by decide +kernel
#print axioms block_00111
theorem block_00112 : blockCheck caseLookup 7168 Case2307.rowBlock00112=true := by decide +kernel
#print axioms block_00112
theorem block_00113 : blockCheck caseLookup 7232 Case2307.rowBlock00113=true := by decide +kernel
#print axioms block_00113
theorem block_00114 : blockCheck caseLookup 7296 Case2307.rowBlock00114=true := by decide +kernel
#print axioms block_00114
theorem block_00115 : blockCheck caseLookup 7360 Case2307.rowBlock00115=true := by decide +kernel
#print axioms block_00115
theorem block_00116 : blockCheck caseLookup 7424 Case2307.rowBlock00116=true := by decide +kernel
#print axioms block_00116
theorem block_00117 : blockCheck caseLookup 7488 Case2307.rowBlock00117=true := by decide +kernel
#print axioms block_00117
theorem block_00118 : blockCheck caseLookup 7552 Case2307.rowBlock00118=true := by decide +kernel
#print axioms block_00118
theorem block_00119 : blockCheck caseLookup 7616 Case2307.rowBlock00119=true := by decide +kernel
#print axioms block_00119
theorem block_00120 : blockCheck caseLookup 7680 Case2307.rowBlock00120=true := by decide +kernel
#print axioms block_00120
theorem block_00121 : blockCheck caseLookup 7744 Case2307.rowBlock00121=true := by decide +kernel
#print axioms block_00121
theorem block_00122 : blockCheck caseLookup 7808 Case2307.rowBlock00122=true := by decide +kernel
#print axioms block_00122
theorem block_00123 : blockCheck caseLookup 7872 Case2307.rowBlock00123=true := by decide +kernel
#print axioms block_00123
theorem block_00124 : blockCheck caseLookup 7936 Case2307.rowBlock00124=true := by decide +kernel
#print axioms block_00124
theorem block_00125 : blockCheck caseLookup 8000 Case2307.rowBlock00125=true := by decide +kernel
#print axioms block_00125
theorem block_00126 : blockCheck caseLookup 8064 Case2307.rowBlock00126=true := by decide +kernel
#print axioms block_00126
theorem block_00127 : blockCheck caseLookup 8128 Case2307.rowBlock00127=true := by decide +kernel
#print axioms block_00127
theorem block_00128 : blockCheck caseLookup 8192 Case2307.rowBlock00128=true := by decide +kernel
#print axioms block_00128
theorem block_00129 : blockCheck caseLookup 8256 Case2307.rowBlock00129=true := by decide +kernel
#print axioms block_00129
theorem block_00130 : blockCheck caseLookup 8320 Case2307.rowBlock00130=true := by decide +kernel
#print axioms block_00130
theorem block_00131 : blockCheck caseLookup 8384 Case2307.rowBlock00131=true := by decide +kernel
#print axioms block_00131
theorem block_00132 : blockCheck caseLookup 8448 Case2307.rowBlock00132=true := by decide +kernel
#print axioms block_00132
theorem block_00133 : blockCheck caseLookup 8512 Case2307.rowBlock00133=true := by decide +kernel
#print axioms block_00133
theorem block_00134 : blockCheck caseLookup 8576 Case2307.rowBlock00134=true := by decide +kernel
#print axioms block_00134
theorem block_00135 : blockCheck caseLookup 8640 Case2307.rowBlock00135=true := by decide +kernel
#print axioms block_00135
theorem block_00136 : blockCheck caseLookup 8704 Case2307.rowBlock00136=true := by decide +kernel
#print axioms block_00136
theorem block_00137 : blockCheck caseLookup 8768 Case2307.rowBlock00137=true := by decide +kernel
#print axioms block_00137
theorem block_00138 : blockCheck caseLookup 8832 Case2307.rowBlock00138=true := by decide +kernel
#print axioms block_00138
theorem block_00139 : blockCheck caseLookup 8896 Case2307.rowBlock00139=true := by decide +kernel
#print axioms block_00139
theorem block_00140 : blockCheck caseLookup 8960 Case2307.rowBlock00140=true := by decide +kernel
#print axioms block_00140
theorem block_00141 : blockCheck caseLookup 9024 Case2307.rowBlock00141=true := by decide +kernel
#print axioms block_00141
theorem block_00142 : blockCheck caseLookup 9088 Case2307.rowBlock00142=true := by decide +kernel
#print axioms block_00142
theorem block_00143 : blockCheck caseLookup 9152 Case2307.rowBlock00143=true := by decide +kernel
#print axioms block_00143
theorem block_00144 : blockCheck caseLookup 9216 Case2307.rowBlock00144=true := by decide +kernel
#print axioms block_00144
theorem block_00145 : blockCheck caseLookup 9280 Case2307.rowBlock00145=true := by decide +kernel
#print axioms block_00145
theorem block_00146 : blockCheck caseLookup 9344 Case2307.rowBlock00146=true := by decide +kernel
#print axioms block_00146
theorem block_00147 : blockCheck caseLookup 9408 Case2307.rowBlock00147=true := by decide +kernel
#print axioms block_00147
theorem block_00148 : blockCheck caseLookup 9472 Case2307.rowBlock00148=true := by decide +kernel
#print axioms block_00148
theorem block_00149 : blockCheck caseLookup 9536 Case2307.rowBlock00149=true := by decide +kernel
#print axioms block_00149
theorem block_00150 : blockCheck caseLookup 9600 Case2307.rowBlock00150=true := by decide +kernel
#print axioms block_00150
theorem block_00151 : blockCheck caseLookup 9664 Case2307.rowBlock00151=true := by decide +kernel
#print axioms block_00151
theorem block_00152 : blockCheck caseLookup 9728 Case2307.rowBlock00152=true := by decide +kernel
#print axioms block_00152
theorem block_00153 : blockCheck caseLookup 9792 Case2307.rowBlock00153=true := by decide +kernel
#print axioms block_00153
theorem block_00154 : blockCheck caseLookup 9856 Case2307.rowBlock00154=true := by decide +kernel
#print axioms block_00154
theorem block_00155 : blockCheck caseLookup 9920 Case2307.rowBlock00155=true := by decide +kernel
#print axioms block_00155
theorem block_00156 : blockCheck caseLookup 9984 Case2307.rowBlock00156=true := by decide +kernel
#print axioms block_00156
theorem block_00157 : blockCheck caseLookup 10048 Case2307.rowBlock00157=true := by decide +kernel
#print axioms block_00157
theorem block_00158 : blockCheck caseLookup 10112 Case2307.rowBlock00158=true := by decide +kernel
#print axioms block_00158
theorem block_00159 : blockCheck caseLookup 10176 Case2307.rowBlock00159=true := by decide +kernel
#print axioms block_00159
theorem block_00160 : blockCheck caseLookup 10240 Case2307.rowBlock00160=true := by decide +kernel
#print axioms block_00160
theorem block_00161 : blockCheck caseLookup 10304 Case2307.rowBlock00161=true := by decide +kernel
#print axioms block_00161
theorem block_00162 : blockCheck caseLookup 10368 Case2307.rowBlock00162=true := by decide +kernel
#print axioms block_00162
theorem block_00163 : blockCheck caseLookup 10432 Case2307.rowBlock00163=true := by decide +kernel
#print axioms block_00163
theorem block_00164 : blockCheck caseLookup 10496 Case2307.rowBlock00164=true := by decide +kernel
#print axioms block_00164
theorem block_00165 : blockCheck caseLookup 10560 Case2307.rowBlock00165=true := by decide +kernel
#print axioms block_00165
theorem block_00166 : blockCheck caseLookup 10624 Case2307.rowBlock00166=true := by decide +kernel
#print axioms block_00166
theorem block_00167 : blockCheck caseLookup 10688 Case2307.rowBlock00167=true := by decide +kernel
#print axioms block_00167
theorem block_00168 : blockCheck caseLookup 10752 Case2307.rowBlock00168=true := by decide +kernel
#print axioms block_00168
theorem block_00169 : blockCheck caseLookup 10816 Case2307.rowBlock00169=true := by decide +kernel
#print axioms block_00169
theorem block_00170 : blockCheck caseLookup 10880 Case2307.rowBlock00170=true := by decide +kernel
#print axioms block_00170
theorem block_00171 : blockCheck caseLookup 10944 Case2307.rowBlock00171=true := by decide +kernel
#print axioms block_00171
theorem block_00172 : blockCheck caseLookup 11008 Case2307.rowBlock00172=true := by decide +kernel
#print axioms block_00172
theorem block_00173 : blockCheck caseLookup 11072 Case2307.rowBlock00173=true := by decide +kernel
#print axioms block_00173
theorem block_00174 : blockCheck caseLookup 11136 Case2307.rowBlock00174=true := by decide +kernel
#print axioms block_00174
theorem block_00175 : blockCheck caseLookup 11200 Case2307.rowBlock00175=true := by decide +kernel
#print axioms block_00175
theorem block_00176 : blockCheck caseLookup 11264 Case2307.rowBlock00176=true := by decide +kernel
#print axioms block_00176
theorem block_00177 : blockCheck caseLookup 11328 Case2307.rowBlock00177=true := by decide +kernel
#print axioms block_00177
theorem block_00178 : blockCheck caseLookup 11392 Case2307.rowBlock00178=true := by decide +kernel
#print axioms block_00178
theorem block_00179 : blockCheck caseLookup 11456 Case2307.rowBlock00179=true := by decide +kernel
#print axioms block_00179
theorem block_00180 : blockCheck caseLookup 11520 Case2307.rowBlock00180=true := by decide +kernel
#print axioms block_00180
theorem block_00181 : blockCheck caseLookup 11584 Case2307.rowBlock00181=true := by decide +kernel
#print axioms block_00181
theorem block_00182 : blockCheck caseLookup 11648 Case2307.rowBlock00182=true := by decide +kernel
#print axioms block_00182
theorem block_00183 : blockCheck caseLookup 11712 Case2307.rowBlock00183=true := by decide +kernel
#print axioms block_00183
theorem block_00184 : blockCheck caseLookup 11776 Case2307.rowBlock00184=true := by decide +kernel
#print axioms block_00184
theorem block_00185 : blockCheck caseLookup 11840 Case2307.rowBlock00185=true := by decide +kernel
#print axioms block_00185
theorem block_00186 : blockCheck caseLookup 11904 Case2307.rowBlock00186=true := by decide +kernel
#print axioms block_00186
theorem block_00187 : blockCheck caseLookup 11968 Case2307.rowBlock00187=true := by decide +kernel
#print axioms block_00187
theorem block_00188 : blockCheck caseLookup 12032 Case2307.rowBlock00188=true := by decide +kernel
#print axioms block_00188
theorem block_00189 : blockCheck caseLookup 12096 Case2307.rowBlock00189=true := by decide +kernel
#print axioms block_00189
theorem block_00190 : blockCheck caseLookup 12160 Case2307.rowBlock00190=true := by decide +kernel
#print axioms block_00190
theorem block_00191 : blockCheck caseLookup 12224 Case2307.rowBlock00191=true := by decide +kernel
#print axioms block_00191
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2307.rowBlock b)=true := by
  change b<192 at hb
  by_cases h96 : b<96
  ·
    by_cases h48 : b<48
    ·
      by_cases h24 : b<24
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
                change blockCheck caseLookup (64*0) Case2307.rowBlock00000=true
                exact block_00000
              ·
                by_cases h2 : b<2
                ·
                  have he : b=1 := by omega
                  subst b
                  change blockCheck caseLookup (64*1) Case2307.rowBlock00001=true
                  exact block_00001
                ·
                  have he : b=2 := by omega
                  subst b
                  change blockCheck caseLookup (64*2) Case2307.rowBlock00002=true
                  exact block_00002
            ·
              by_cases h4 : b<4
              ·
                have he : b=3 := by omega
                subst b
                change blockCheck caseLookup (64*3) Case2307.rowBlock00003=true
                exact block_00003
              ·
                by_cases h5 : b<5
                ·
                  have he : b=4 := by omega
                  subst b
                  change blockCheck caseLookup (64*4) Case2307.rowBlock00004=true
                  exact block_00004
                ·
                  have he : b=5 := by omega
                  subst b
                  change blockCheck caseLookup (64*5) Case2307.rowBlock00005=true
                  exact block_00005
          ·
            by_cases h9 : b<9
            ·
              by_cases h7 : b<7
              ·
                have he : b=6 := by omega
                subst b
                change blockCheck caseLookup (64*6) Case2307.rowBlock00006=true
                exact block_00006
              ·
                by_cases h8 : b<8
                ·
                  have he : b=7 := by omega
                  subst b
                  change blockCheck caseLookup (64*7) Case2307.rowBlock00007=true
                  exact block_00007
                ·
                  have he : b=8 := by omega
                  subst b
                  change blockCheck caseLookup (64*8) Case2307.rowBlock00008=true
                  exact block_00008
            ·
              by_cases h10 : b<10
              ·
                have he : b=9 := by omega
                subst b
                change blockCheck caseLookup (64*9) Case2307.rowBlock00009=true
                exact block_00009
              ·
                by_cases h11 : b<11
                ·
                  have he : b=10 := by omega
                  subst b
                  change blockCheck caseLookup (64*10) Case2307.rowBlock00010=true
                  exact block_00010
                ·
                  have he : b=11 := by omega
                  subst b
                  change blockCheck caseLookup (64*11) Case2307.rowBlock00011=true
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
                change blockCheck caseLookup (64*12) Case2307.rowBlock00012=true
                exact block_00012
              ·
                by_cases h14 : b<14
                ·
                  have he : b=13 := by omega
                  subst b
                  change blockCheck caseLookup (64*13) Case2307.rowBlock00013=true
                  exact block_00013
                ·
                  have he : b=14 := by omega
                  subst b
                  change blockCheck caseLookup (64*14) Case2307.rowBlock00014=true
                  exact block_00014
            ·
              by_cases h16 : b<16
              ·
                have he : b=15 := by omega
                subst b
                change blockCheck caseLookup (64*15) Case2307.rowBlock00015=true
                exact block_00015
              ·
                by_cases h17 : b<17
                ·
                  have he : b=16 := by omega
                  subst b
                  change blockCheck caseLookup (64*16) Case2307.rowBlock00016=true
                  exact block_00016
                ·
                  have he : b=17 := by omega
                  subst b
                  change blockCheck caseLookup (64*17) Case2307.rowBlock00017=true
                  exact block_00017
          ·
            by_cases h21 : b<21
            ·
              by_cases h19 : b<19
              ·
                have he : b=18 := by omega
                subst b
                change blockCheck caseLookup (64*18) Case2307.rowBlock00018=true
                exact block_00018
              ·
                by_cases h20 : b<20
                ·
                  have he : b=19 := by omega
                  subst b
                  change blockCheck caseLookup (64*19) Case2307.rowBlock00019=true
                  exact block_00019
                ·
                  have he : b=20 := by omega
                  subst b
                  change blockCheck caseLookup (64*20) Case2307.rowBlock00020=true
                  exact block_00020
            ·
              by_cases h22 : b<22
              ·
                have he : b=21 := by omega
                subst b
                change blockCheck caseLookup (64*21) Case2307.rowBlock00021=true
                exact block_00021
              ·
                by_cases h23 : b<23
                ·
                  have he : b=22 := by omega
                  subst b
                  change blockCheck caseLookup (64*22) Case2307.rowBlock00022=true
                  exact block_00022
                ·
                  have he : b=23 := by omega
                  subst b
                  change blockCheck caseLookup (64*23) Case2307.rowBlock00023=true
                  exact block_00023
      ·
        by_cases h36 : b<36
        ·
          by_cases h30 : b<30
          ·
            by_cases h27 : b<27
            ·
              by_cases h25 : b<25
              ·
                have he : b=24 := by omega
                subst b
                change blockCheck caseLookup (64*24) Case2307.rowBlock00024=true
                exact block_00024
              ·
                by_cases h26 : b<26
                ·
                  have he : b=25 := by omega
                  subst b
                  change blockCheck caseLookup (64*25) Case2307.rowBlock00025=true
                  exact block_00025
                ·
                  have he : b=26 := by omega
                  subst b
                  change blockCheck caseLookup (64*26) Case2307.rowBlock00026=true
                  exact block_00026
            ·
              by_cases h28 : b<28
              ·
                have he : b=27 := by omega
                subst b
                change blockCheck caseLookup (64*27) Case2307.rowBlock00027=true
                exact block_00027
              ·
                by_cases h29 : b<29
                ·
                  have he : b=28 := by omega
                  subst b
                  change blockCheck caseLookup (64*28) Case2307.rowBlock00028=true
                  exact block_00028
                ·
                  have he : b=29 := by omega
                  subst b
                  change blockCheck caseLookup (64*29) Case2307.rowBlock00029=true
                  exact block_00029
          ·
            by_cases h33 : b<33
            ·
              by_cases h31 : b<31
              ·
                have he : b=30 := by omega
                subst b
                change blockCheck caseLookup (64*30) Case2307.rowBlock00030=true
                exact block_00030
              ·
                by_cases h32 : b<32
                ·
                  have he : b=31 := by omega
                  subst b
                  change blockCheck caseLookup (64*31) Case2307.rowBlock00031=true
                  exact block_00031
                ·
                  have he : b=32 := by omega
                  subst b
                  change blockCheck caseLookup (64*32) Case2307.rowBlock00032=true
                  exact block_00032
            ·
              by_cases h34 : b<34
              ·
                have he : b=33 := by omega
                subst b
                change blockCheck caseLookup (64*33) Case2307.rowBlock00033=true
                exact block_00033
              ·
                by_cases h35 : b<35
                ·
                  have he : b=34 := by omega
                  subst b
                  change blockCheck caseLookup (64*34) Case2307.rowBlock00034=true
                  exact block_00034
                ·
                  have he : b=35 := by omega
                  subst b
                  change blockCheck caseLookup (64*35) Case2307.rowBlock00035=true
                  exact block_00035
        ·
          by_cases h42 : b<42
          ·
            by_cases h39 : b<39
            ·
              by_cases h37 : b<37
              ·
                have he : b=36 := by omega
                subst b
                change blockCheck caseLookup (64*36) Case2307.rowBlock00036=true
                exact block_00036
              ·
                by_cases h38 : b<38
                ·
                  have he : b=37 := by omega
                  subst b
                  change blockCheck caseLookup (64*37) Case2307.rowBlock00037=true
                  exact block_00037
                ·
                  have he : b=38 := by omega
                  subst b
                  change blockCheck caseLookup (64*38) Case2307.rowBlock00038=true
                  exact block_00038
            ·
              by_cases h40 : b<40
              ·
                have he : b=39 := by omega
                subst b
                change blockCheck caseLookup (64*39) Case2307.rowBlock00039=true
                exact block_00039
              ·
                by_cases h41 : b<41
                ·
                  have he : b=40 := by omega
                  subst b
                  change blockCheck caseLookup (64*40) Case2307.rowBlock00040=true
                  exact block_00040
                ·
                  have he : b=41 := by omega
                  subst b
                  change blockCheck caseLookup (64*41) Case2307.rowBlock00041=true
                  exact block_00041
          ·
            by_cases h45 : b<45
            ·
              by_cases h43 : b<43
              ·
                have he : b=42 := by omega
                subst b
                change blockCheck caseLookup (64*42) Case2307.rowBlock00042=true
                exact block_00042
              ·
                by_cases h44 : b<44
                ·
                  have he : b=43 := by omega
                  subst b
                  change blockCheck caseLookup (64*43) Case2307.rowBlock00043=true
                  exact block_00043
                ·
                  have he : b=44 := by omega
                  subst b
                  change blockCheck caseLookup (64*44) Case2307.rowBlock00044=true
                  exact block_00044
            ·
              by_cases h46 : b<46
              ·
                have he : b=45 := by omega
                subst b
                change blockCheck caseLookup (64*45) Case2307.rowBlock00045=true
                exact block_00045
              ·
                by_cases h47 : b<47
                ·
                  have he : b=46 := by omega
                  subst b
                  change blockCheck caseLookup (64*46) Case2307.rowBlock00046=true
                  exact block_00046
                ·
                  have he : b=47 := by omega
                  subst b
                  change blockCheck caseLookup (64*47) Case2307.rowBlock00047=true
                  exact block_00047
    ·
      by_cases h72 : b<72
      ·
        by_cases h60 : b<60
        ·
          by_cases h54 : b<54
          ·
            by_cases h51 : b<51
            ·
              by_cases h49 : b<49
              ·
                have he : b=48 := by omega
                subst b
                change blockCheck caseLookup (64*48) Case2307.rowBlock00048=true
                exact block_00048
              ·
                by_cases h50 : b<50
                ·
                  have he : b=49 := by omega
                  subst b
                  change blockCheck caseLookup (64*49) Case2307.rowBlock00049=true
                  exact block_00049
                ·
                  have he : b=50 := by omega
                  subst b
                  change blockCheck caseLookup (64*50) Case2307.rowBlock00050=true
                  exact block_00050
            ·
              by_cases h52 : b<52
              ·
                have he : b=51 := by omega
                subst b
                change blockCheck caseLookup (64*51) Case2307.rowBlock00051=true
                exact block_00051
              ·
                by_cases h53 : b<53
                ·
                  have he : b=52 := by omega
                  subst b
                  change blockCheck caseLookup (64*52) Case2307.rowBlock00052=true
                  exact block_00052
                ·
                  have he : b=53 := by omega
                  subst b
                  change blockCheck caseLookup (64*53) Case2307.rowBlock00053=true
                  exact block_00053
          ·
            by_cases h57 : b<57
            ·
              by_cases h55 : b<55
              ·
                have he : b=54 := by omega
                subst b
                change blockCheck caseLookup (64*54) Case2307.rowBlock00054=true
                exact block_00054
              ·
                by_cases h56 : b<56
                ·
                  have he : b=55 := by omega
                  subst b
                  change blockCheck caseLookup (64*55) Case2307.rowBlock00055=true
                  exact block_00055
                ·
                  have he : b=56 := by omega
                  subst b
                  change blockCheck caseLookup (64*56) Case2307.rowBlock00056=true
                  exact block_00056
            ·
              by_cases h58 : b<58
              ·
                have he : b=57 := by omega
                subst b
                change blockCheck caseLookup (64*57) Case2307.rowBlock00057=true
                exact block_00057
              ·
                by_cases h59 : b<59
                ·
                  have he : b=58 := by omega
                  subst b
                  change blockCheck caseLookup (64*58) Case2307.rowBlock00058=true
                  exact block_00058
                ·
                  have he : b=59 := by omega
                  subst b
                  change blockCheck caseLookup (64*59) Case2307.rowBlock00059=true
                  exact block_00059
        ·
          by_cases h66 : b<66
          ·
            by_cases h63 : b<63
            ·
              by_cases h61 : b<61
              ·
                have he : b=60 := by omega
                subst b
                change blockCheck caseLookup (64*60) Case2307.rowBlock00060=true
                exact block_00060
              ·
                by_cases h62 : b<62
                ·
                  have he : b=61 := by omega
                  subst b
                  change blockCheck caseLookup (64*61) Case2307.rowBlock00061=true
                  exact block_00061
                ·
                  have he : b=62 := by omega
                  subst b
                  change blockCheck caseLookup (64*62) Case2307.rowBlock00062=true
                  exact block_00062
            ·
              by_cases h64 : b<64
              ·
                have he : b=63 := by omega
                subst b
                change blockCheck caseLookup (64*63) Case2307.rowBlock00063=true
                exact block_00063
              ·
                by_cases h65 : b<65
                ·
                  have he : b=64 := by omega
                  subst b
                  change blockCheck caseLookup (64*64) Case2307.rowBlock00064=true
                  exact block_00064
                ·
                  have he : b=65 := by omega
                  subst b
                  change blockCheck caseLookup (64*65) Case2307.rowBlock00065=true
                  exact block_00065
          ·
            by_cases h69 : b<69
            ·
              by_cases h67 : b<67
              ·
                have he : b=66 := by omega
                subst b
                change blockCheck caseLookup (64*66) Case2307.rowBlock00066=true
                exact block_00066
              ·
                by_cases h68 : b<68
                ·
                  have he : b=67 := by omega
                  subst b
                  change blockCheck caseLookup (64*67) Case2307.rowBlock00067=true
                  exact block_00067
                ·
                  have he : b=68 := by omega
                  subst b
                  change blockCheck caseLookup (64*68) Case2307.rowBlock00068=true
                  exact block_00068
            ·
              by_cases h70 : b<70
              ·
                have he : b=69 := by omega
                subst b
                change blockCheck caseLookup (64*69) Case2307.rowBlock00069=true
                exact block_00069
              ·
                by_cases h71 : b<71
                ·
                  have he : b=70 := by omega
                  subst b
                  change blockCheck caseLookup (64*70) Case2307.rowBlock00070=true
                  exact block_00070
                ·
                  have he : b=71 := by omega
                  subst b
                  change blockCheck caseLookup (64*71) Case2307.rowBlock00071=true
                  exact block_00071
      ·
        by_cases h84 : b<84
        ·
          by_cases h78 : b<78
          ·
            by_cases h75 : b<75
            ·
              by_cases h73 : b<73
              ·
                have he : b=72 := by omega
                subst b
                change blockCheck caseLookup (64*72) Case2307.rowBlock00072=true
                exact block_00072
              ·
                by_cases h74 : b<74
                ·
                  have he : b=73 := by omega
                  subst b
                  change blockCheck caseLookup (64*73) Case2307.rowBlock00073=true
                  exact block_00073
                ·
                  have he : b=74 := by omega
                  subst b
                  change blockCheck caseLookup (64*74) Case2307.rowBlock00074=true
                  exact block_00074
            ·
              by_cases h76 : b<76
              ·
                have he : b=75 := by omega
                subst b
                change blockCheck caseLookup (64*75) Case2307.rowBlock00075=true
                exact block_00075
              ·
                by_cases h77 : b<77
                ·
                  have he : b=76 := by omega
                  subst b
                  change blockCheck caseLookup (64*76) Case2307.rowBlock00076=true
                  exact block_00076
                ·
                  have he : b=77 := by omega
                  subst b
                  change blockCheck caseLookup (64*77) Case2307.rowBlock00077=true
                  exact block_00077
          ·
            by_cases h81 : b<81
            ·
              by_cases h79 : b<79
              ·
                have he : b=78 := by omega
                subst b
                change blockCheck caseLookup (64*78) Case2307.rowBlock00078=true
                exact block_00078
              ·
                by_cases h80 : b<80
                ·
                  have he : b=79 := by omega
                  subst b
                  change blockCheck caseLookup (64*79) Case2307.rowBlock00079=true
                  exact block_00079
                ·
                  have he : b=80 := by omega
                  subst b
                  change blockCheck caseLookup (64*80) Case2307.rowBlock00080=true
                  exact block_00080
            ·
              by_cases h82 : b<82
              ·
                have he : b=81 := by omega
                subst b
                change blockCheck caseLookup (64*81) Case2307.rowBlock00081=true
                exact block_00081
              ·
                by_cases h83 : b<83
                ·
                  have he : b=82 := by omega
                  subst b
                  change blockCheck caseLookup (64*82) Case2307.rowBlock00082=true
                  exact block_00082
                ·
                  have he : b=83 := by omega
                  subst b
                  change blockCheck caseLookup (64*83) Case2307.rowBlock00083=true
                  exact block_00083
        ·
          by_cases h90 : b<90
          ·
            by_cases h87 : b<87
            ·
              by_cases h85 : b<85
              ·
                have he : b=84 := by omega
                subst b
                change blockCheck caseLookup (64*84) Case2307.rowBlock00084=true
                exact block_00084
              ·
                by_cases h86 : b<86
                ·
                  have he : b=85 := by omega
                  subst b
                  change blockCheck caseLookup (64*85) Case2307.rowBlock00085=true
                  exact block_00085
                ·
                  have he : b=86 := by omega
                  subst b
                  change blockCheck caseLookup (64*86) Case2307.rowBlock00086=true
                  exact block_00086
            ·
              by_cases h88 : b<88
              ·
                have he : b=87 := by omega
                subst b
                change blockCheck caseLookup (64*87) Case2307.rowBlock00087=true
                exact block_00087
              ·
                by_cases h89 : b<89
                ·
                  have he : b=88 := by omega
                  subst b
                  change blockCheck caseLookup (64*88) Case2307.rowBlock00088=true
                  exact block_00088
                ·
                  have he : b=89 := by omega
                  subst b
                  change blockCheck caseLookup (64*89) Case2307.rowBlock00089=true
                  exact block_00089
          ·
            by_cases h93 : b<93
            ·
              by_cases h91 : b<91
              ·
                have he : b=90 := by omega
                subst b
                change blockCheck caseLookup (64*90) Case2307.rowBlock00090=true
                exact block_00090
              ·
                by_cases h92 : b<92
                ·
                  have he : b=91 := by omega
                  subst b
                  change blockCheck caseLookup (64*91) Case2307.rowBlock00091=true
                  exact block_00091
                ·
                  have he : b=92 := by omega
                  subst b
                  change blockCheck caseLookup (64*92) Case2307.rowBlock00092=true
                  exact block_00092
            ·
              by_cases h94 : b<94
              ·
                have he : b=93 := by omega
                subst b
                change blockCheck caseLookup (64*93) Case2307.rowBlock00093=true
                exact block_00093
              ·
                by_cases h95 : b<95
                ·
                  have he : b=94 := by omega
                  subst b
                  change blockCheck caseLookup (64*94) Case2307.rowBlock00094=true
                  exact block_00094
                ·
                  have he : b=95 := by omega
                  subst b
                  change blockCheck caseLookup (64*95) Case2307.rowBlock00095=true
                  exact block_00095
  ·
    by_cases h144 : b<144
    ·
      by_cases h120 : b<120
      ·
        by_cases h108 : b<108
        ·
          by_cases h102 : b<102
          ·
            by_cases h99 : b<99
            ·
              by_cases h97 : b<97
              ·
                have he : b=96 := by omega
                subst b
                change blockCheck caseLookup (64*96) Case2307.rowBlock00096=true
                exact block_00096
              ·
                by_cases h98 : b<98
                ·
                  have he : b=97 := by omega
                  subst b
                  change blockCheck caseLookup (64*97) Case2307.rowBlock00097=true
                  exact block_00097
                ·
                  have he : b=98 := by omega
                  subst b
                  change blockCheck caseLookup (64*98) Case2307.rowBlock00098=true
                  exact block_00098
            ·
              by_cases h100 : b<100
              ·
                have he : b=99 := by omega
                subst b
                change blockCheck caseLookup (64*99) Case2307.rowBlock00099=true
                exact block_00099
              ·
                by_cases h101 : b<101
                ·
                  have he : b=100 := by omega
                  subst b
                  change blockCheck caseLookup (64*100) Case2307.rowBlock00100=true
                  exact block_00100
                ·
                  have he : b=101 := by omega
                  subst b
                  change blockCheck caseLookup (64*101) Case2307.rowBlock00101=true
                  exact block_00101
          ·
            by_cases h105 : b<105
            ·
              by_cases h103 : b<103
              ·
                have he : b=102 := by omega
                subst b
                change blockCheck caseLookup (64*102) Case2307.rowBlock00102=true
                exact block_00102
              ·
                by_cases h104 : b<104
                ·
                  have he : b=103 := by omega
                  subst b
                  change blockCheck caseLookup (64*103) Case2307.rowBlock00103=true
                  exact block_00103
                ·
                  have he : b=104 := by omega
                  subst b
                  change blockCheck caseLookup (64*104) Case2307.rowBlock00104=true
                  exact block_00104
            ·
              by_cases h106 : b<106
              ·
                have he : b=105 := by omega
                subst b
                change blockCheck caseLookup (64*105) Case2307.rowBlock00105=true
                exact block_00105
              ·
                by_cases h107 : b<107
                ·
                  have he : b=106 := by omega
                  subst b
                  change blockCheck caseLookup (64*106) Case2307.rowBlock00106=true
                  exact block_00106
                ·
                  have he : b=107 := by omega
                  subst b
                  change blockCheck caseLookup (64*107) Case2307.rowBlock00107=true
                  exact block_00107
        ·
          by_cases h114 : b<114
          ·
            by_cases h111 : b<111
            ·
              by_cases h109 : b<109
              ·
                have he : b=108 := by omega
                subst b
                change blockCheck caseLookup (64*108) Case2307.rowBlock00108=true
                exact block_00108
              ·
                by_cases h110 : b<110
                ·
                  have he : b=109 := by omega
                  subst b
                  change blockCheck caseLookup (64*109) Case2307.rowBlock00109=true
                  exact block_00109
                ·
                  have he : b=110 := by omega
                  subst b
                  change blockCheck caseLookup (64*110) Case2307.rowBlock00110=true
                  exact block_00110
            ·
              by_cases h112 : b<112
              ·
                have he : b=111 := by omega
                subst b
                change blockCheck caseLookup (64*111) Case2307.rowBlock00111=true
                exact block_00111
              ·
                by_cases h113 : b<113
                ·
                  have he : b=112 := by omega
                  subst b
                  change blockCheck caseLookup (64*112) Case2307.rowBlock00112=true
                  exact block_00112
                ·
                  have he : b=113 := by omega
                  subst b
                  change blockCheck caseLookup (64*113) Case2307.rowBlock00113=true
                  exact block_00113
          ·
            by_cases h117 : b<117
            ·
              by_cases h115 : b<115
              ·
                have he : b=114 := by omega
                subst b
                change blockCheck caseLookup (64*114) Case2307.rowBlock00114=true
                exact block_00114
              ·
                by_cases h116 : b<116
                ·
                  have he : b=115 := by omega
                  subst b
                  change blockCheck caseLookup (64*115) Case2307.rowBlock00115=true
                  exact block_00115
                ·
                  have he : b=116 := by omega
                  subst b
                  change blockCheck caseLookup (64*116) Case2307.rowBlock00116=true
                  exact block_00116
            ·
              by_cases h118 : b<118
              ·
                have he : b=117 := by omega
                subst b
                change blockCheck caseLookup (64*117) Case2307.rowBlock00117=true
                exact block_00117
              ·
                by_cases h119 : b<119
                ·
                  have he : b=118 := by omega
                  subst b
                  change blockCheck caseLookup (64*118) Case2307.rowBlock00118=true
                  exact block_00118
                ·
                  have he : b=119 := by omega
                  subst b
                  change blockCheck caseLookup (64*119) Case2307.rowBlock00119=true
                  exact block_00119
      ·
        by_cases h132 : b<132
        ·
          by_cases h126 : b<126
          ·
            by_cases h123 : b<123
            ·
              by_cases h121 : b<121
              ·
                have he : b=120 := by omega
                subst b
                change blockCheck caseLookup (64*120) Case2307.rowBlock00120=true
                exact block_00120
              ·
                by_cases h122 : b<122
                ·
                  have he : b=121 := by omega
                  subst b
                  change blockCheck caseLookup (64*121) Case2307.rowBlock00121=true
                  exact block_00121
                ·
                  have he : b=122 := by omega
                  subst b
                  change blockCheck caseLookup (64*122) Case2307.rowBlock00122=true
                  exact block_00122
            ·
              by_cases h124 : b<124
              ·
                have he : b=123 := by omega
                subst b
                change blockCheck caseLookup (64*123) Case2307.rowBlock00123=true
                exact block_00123
              ·
                by_cases h125 : b<125
                ·
                  have he : b=124 := by omega
                  subst b
                  change blockCheck caseLookup (64*124) Case2307.rowBlock00124=true
                  exact block_00124
                ·
                  have he : b=125 := by omega
                  subst b
                  change blockCheck caseLookup (64*125) Case2307.rowBlock00125=true
                  exact block_00125
          ·
            by_cases h129 : b<129
            ·
              by_cases h127 : b<127
              ·
                have he : b=126 := by omega
                subst b
                change blockCheck caseLookup (64*126) Case2307.rowBlock00126=true
                exact block_00126
              ·
                by_cases h128 : b<128
                ·
                  have he : b=127 := by omega
                  subst b
                  change blockCheck caseLookup (64*127) Case2307.rowBlock00127=true
                  exact block_00127
                ·
                  have he : b=128 := by omega
                  subst b
                  change blockCheck caseLookup (64*128) Case2307.rowBlock00128=true
                  exact block_00128
            ·
              by_cases h130 : b<130
              ·
                have he : b=129 := by omega
                subst b
                change blockCheck caseLookup (64*129) Case2307.rowBlock00129=true
                exact block_00129
              ·
                by_cases h131 : b<131
                ·
                  have he : b=130 := by omega
                  subst b
                  change blockCheck caseLookup (64*130) Case2307.rowBlock00130=true
                  exact block_00130
                ·
                  have he : b=131 := by omega
                  subst b
                  change blockCheck caseLookup (64*131) Case2307.rowBlock00131=true
                  exact block_00131
        ·
          by_cases h138 : b<138
          ·
            by_cases h135 : b<135
            ·
              by_cases h133 : b<133
              ·
                have he : b=132 := by omega
                subst b
                change blockCheck caseLookup (64*132) Case2307.rowBlock00132=true
                exact block_00132
              ·
                by_cases h134 : b<134
                ·
                  have he : b=133 := by omega
                  subst b
                  change blockCheck caseLookup (64*133) Case2307.rowBlock00133=true
                  exact block_00133
                ·
                  have he : b=134 := by omega
                  subst b
                  change blockCheck caseLookup (64*134) Case2307.rowBlock00134=true
                  exact block_00134
            ·
              by_cases h136 : b<136
              ·
                have he : b=135 := by omega
                subst b
                change blockCheck caseLookup (64*135) Case2307.rowBlock00135=true
                exact block_00135
              ·
                by_cases h137 : b<137
                ·
                  have he : b=136 := by omega
                  subst b
                  change blockCheck caseLookup (64*136) Case2307.rowBlock00136=true
                  exact block_00136
                ·
                  have he : b=137 := by omega
                  subst b
                  change blockCheck caseLookup (64*137) Case2307.rowBlock00137=true
                  exact block_00137
          ·
            by_cases h141 : b<141
            ·
              by_cases h139 : b<139
              ·
                have he : b=138 := by omega
                subst b
                change blockCheck caseLookup (64*138) Case2307.rowBlock00138=true
                exact block_00138
              ·
                by_cases h140 : b<140
                ·
                  have he : b=139 := by omega
                  subst b
                  change blockCheck caseLookup (64*139) Case2307.rowBlock00139=true
                  exact block_00139
                ·
                  have he : b=140 := by omega
                  subst b
                  change blockCheck caseLookup (64*140) Case2307.rowBlock00140=true
                  exact block_00140
            ·
              by_cases h142 : b<142
              ·
                have he : b=141 := by omega
                subst b
                change blockCheck caseLookup (64*141) Case2307.rowBlock00141=true
                exact block_00141
              ·
                by_cases h143 : b<143
                ·
                  have he : b=142 := by omega
                  subst b
                  change blockCheck caseLookup (64*142) Case2307.rowBlock00142=true
                  exact block_00142
                ·
                  have he : b=143 := by omega
                  subst b
                  change blockCheck caseLookup (64*143) Case2307.rowBlock00143=true
                  exact block_00143
    ·
      by_cases h168 : b<168
      ·
        by_cases h156 : b<156
        ·
          by_cases h150 : b<150
          ·
            by_cases h147 : b<147
            ·
              by_cases h145 : b<145
              ·
                have he : b=144 := by omega
                subst b
                change blockCheck caseLookup (64*144) Case2307.rowBlock00144=true
                exact block_00144
              ·
                by_cases h146 : b<146
                ·
                  have he : b=145 := by omega
                  subst b
                  change blockCheck caseLookup (64*145) Case2307.rowBlock00145=true
                  exact block_00145
                ·
                  have he : b=146 := by omega
                  subst b
                  change blockCheck caseLookup (64*146) Case2307.rowBlock00146=true
                  exact block_00146
            ·
              by_cases h148 : b<148
              ·
                have he : b=147 := by omega
                subst b
                change blockCheck caseLookup (64*147) Case2307.rowBlock00147=true
                exact block_00147
              ·
                by_cases h149 : b<149
                ·
                  have he : b=148 := by omega
                  subst b
                  change blockCheck caseLookup (64*148) Case2307.rowBlock00148=true
                  exact block_00148
                ·
                  have he : b=149 := by omega
                  subst b
                  change blockCheck caseLookup (64*149) Case2307.rowBlock00149=true
                  exact block_00149
          ·
            by_cases h153 : b<153
            ·
              by_cases h151 : b<151
              ·
                have he : b=150 := by omega
                subst b
                change blockCheck caseLookup (64*150) Case2307.rowBlock00150=true
                exact block_00150
              ·
                by_cases h152 : b<152
                ·
                  have he : b=151 := by omega
                  subst b
                  change blockCheck caseLookup (64*151) Case2307.rowBlock00151=true
                  exact block_00151
                ·
                  have he : b=152 := by omega
                  subst b
                  change blockCheck caseLookup (64*152) Case2307.rowBlock00152=true
                  exact block_00152
            ·
              by_cases h154 : b<154
              ·
                have he : b=153 := by omega
                subst b
                change blockCheck caseLookup (64*153) Case2307.rowBlock00153=true
                exact block_00153
              ·
                by_cases h155 : b<155
                ·
                  have he : b=154 := by omega
                  subst b
                  change blockCheck caseLookup (64*154) Case2307.rowBlock00154=true
                  exact block_00154
                ·
                  have he : b=155 := by omega
                  subst b
                  change blockCheck caseLookup (64*155) Case2307.rowBlock00155=true
                  exact block_00155
        ·
          by_cases h162 : b<162
          ·
            by_cases h159 : b<159
            ·
              by_cases h157 : b<157
              ·
                have he : b=156 := by omega
                subst b
                change blockCheck caseLookup (64*156) Case2307.rowBlock00156=true
                exact block_00156
              ·
                by_cases h158 : b<158
                ·
                  have he : b=157 := by omega
                  subst b
                  change blockCheck caseLookup (64*157) Case2307.rowBlock00157=true
                  exact block_00157
                ·
                  have he : b=158 := by omega
                  subst b
                  change blockCheck caseLookup (64*158) Case2307.rowBlock00158=true
                  exact block_00158
            ·
              by_cases h160 : b<160
              ·
                have he : b=159 := by omega
                subst b
                change blockCheck caseLookup (64*159) Case2307.rowBlock00159=true
                exact block_00159
              ·
                by_cases h161 : b<161
                ·
                  have he : b=160 := by omega
                  subst b
                  change blockCheck caseLookup (64*160) Case2307.rowBlock00160=true
                  exact block_00160
                ·
                  have he : b=161 := by omega
                  subst b
                  change blockCheck caseLookup (64*161) Case2307.rowBlock00161=true
                  exact block_00161
          ·
            by_cases h165 : b<165
            ·
              by_cases h163 : b<163
              ·
                have he : b=162 := by omega
                subst b
                change blockCheck caseLookup (64*162) Case2307.rowBlock00162=true
                exact block_00162
              ·
                by_cases h164 : b<164
                ·
                  have he : b=163 := by omega
                  subst b
                  change blockCheck caseLookup (64*163) Case2307.rowBlock00163=true
                  exact block_00163
                ·
                  have he : b=164 := by omega
                  subst b
                  change blockCheck caseLookup (64*164) Case2307.rowBlock00164=true
                  exact block_00164
            ·
              by_cases h166 : b<166
              ·
                have he : b=165 := by omega
                subst b
                change blockCheck caseLookup (64*165) Case2307.rowBlock00165=true
                exact block_00165
              ·
                by_cases h167 : b<167
                ·
                  have he : b=166 := by omega
                  subst b
                  change blockCheck caseLookup (64*166) Case2307.rowBlock00166=true
                  exact block_00166
                ·
                  have he : b=167 := by omega
                  subst b
                  change blockCheck caseLookup (64*167) Case2307.rowBlock00167=true
                  exact block_00167
      ·
        by_cases h180 : b<180
        ·
          by_cases h174 : b<174
          ·
            by_cases h171 : b<171
            ·
              by_cases h169 : b<169
              ·
                have he : b=168 := by omega
                subst b
                change blockCheck caseLookup (64*168) Case2307.rowBlock00168=true
                exact block_00168
              ·
                by_cases h170 : b<170
                ·
                  have he : b=169 := by omega
                  subst b
                  change blockCheck caseLookup (64*169) Case2307.rowBlock00169=true
                  exact block_00169
                ·
                  have he : b=170 := by omega
                  subst b
                  change blockCheck caseLookup (64*170) Case2307.rowBlock00170=true
                  exact block_00170
            ·
              by_cases h172 : b<172
              ·
                have he : b=171 := by omega
                subst b
                change blockCheck caseLookup (64*171) Case2307.rowBlock00171=true
                exact block_00171
              ·
                by_cases h173 : b<173
                ·
                  have he : b=172 := by omega
                  subst b
                  change blockCheck caseLookup (64*172) Case2307.rowBlock00172=true
                  exact block_00172
                ·
                  have he : b=173 := by omega
                  subst b
                  change blockCheck caseLookup (64*173) Case2307.rowBlock00173=true
                  exact block_00173
          ·
            by_cases h177 : b<177
            ·
              by_cases h175 : b<175
              ·
                have he : b=174 := by omega
                subst b
                change blockCheck caseLookup (64*174) Case2307.rowBlock00174=true
                exact block_00174
              ·
                by_cases h176 : b<176
                ·
                  have he : b=175 := by omega
                  subst b
                  change blockCheck caseLookup (64*175) Case2307.rowBlock00175=true
                  exact block_00175
                ·
                  have he : b=176 := by omega
                  subst b
                  change blockCheck caseLookup (64*176) Case2307.rowBlock00176=true
                  exact block_00176
            ·
              by_cases h178 : b<178
              ·
                have he : b=177 := by omega
                subst b
                change blockCheck caseLookup (64*177) Case2307.rowBlock00177=true
                exact block_00177
              ·
                by_cases h179 : b<179
                ·
                  have he : b=178 := by omega
                  subst b
                  change blockCheck caseLookup (64*178) Case2307.rowBlock00178=true
                  exact block_00178
                ·
                  have he : b=179 := by omega
                  subst b
                  change blockCheck caseLookup (64*179) Case2307.rowBlock00179=true
                  exact block_00179
        ·
          by_cases h186 : b<186
          ·
            by_cases h183 : b<183
            ·
              by_cases h181 : b<181
              ·
                have he : b=180 := by omega
                subst b
                change blockCheck caseLookup (64*180) Case2307.rowBlock00180=true
                exact block_00180
              ·
                by_cases h182 : b<182
                ·
                  have he : b=181 := by omega
                  subst b
                  change blockCheck caseLookup (64*181) Case2307.rowBlock00181=true
                  exact block_00181
                ·
                  have he : b=182 := by omega
                  subst b
                  change blockCheck caseLookup (64*182) Case2307.rowBlock00182=true
                  exact block_00182
            ·
              by_cases h184 : b<184
              ·
                have he : b=183 := by omega
                subst b
                change blockCheck caseLookup (64*183) Case2307.rowBlock00183=true
                exact block_00183
              ·
                by_cases h185 : b<185
                ·
                  have he : b=184 := by omega
                  subst b
                  change blockCheck caseLookup (64*184) Case2307.rowBlock00184=true
                  exact block_00184
                ·
                  have he : b=185 := by omega
                  subst b
                  change blockCheck caseLookup (64*185) Case2307.rowBlock00185=true
                  exact block_00185
          ·
            by_cases h189 : b<189
            ·
              by_cases h187 : b<187
              ·
                have he : b=186 := by omega
                subst b
                change blockCheck caseLookup (64*186) Case2307.rowBlock00186=true
                exact block_00186
              ·
                by_cases h188 : b<188
                ·
                  have he : b=187 := by omega
                  subst b
                  change blockCheck caseLookup (64*187) Case2307.rowBlock00187=true
                  exact block_00187
                ·
                  have he : b=188 := by omega
                  subst b
                  change blockCheck caseLookup (64*188) Case2307.rowBlock00188=true
                  exact block_00188
            ·
              by_cases h190 : b<190
              ·
                have he : b=189 := by omega
                subst b
                change blockCheck caseLookup (64*189) Case2307.rowBlock00189=true
                exact block_00189
              ·
                by_cases h191 : b<191
                ·
                  have he : b=190 := by omega
                  subst b
                  change blockCheck caseLookup (64*190) Case2307.rowBlock00190=true
                  exact block_00190
                ·
                  have he : b=191 := by omega
                  subst b
                  change blockCheck caseLookup (64*191) Case2307.rowBlock00191=true
                  exact block_00191
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2307.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2307.nodeCount Case2307.getRow Case2307.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2307.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2307.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2307.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2307
namespace TanukiP62.OutputGraphBranchCover.SplitCase2308
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2308.nodeCount Case2308.getRow Case2308.getWeight
theorem root_bound : Case2308.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2308.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2308.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2308.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2308.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2308.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2308.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2308.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2308.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2308.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case2308.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case2308.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case2308.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case2308.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case2308.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case2308.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case2308.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case2308.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case2308.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case2308.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case2308.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case2308.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case2308.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case2308.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case2308.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case2308.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case2308.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case2308.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case2308.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case2308.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case2308.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case2308.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case2308.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case2308.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case2308.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case2308.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case2308.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem block_00031 : blockCheck caseLookup 1984 Case2308.rowBlock00031=true := by decide +kernel
#print axioms block_00031
theorem block_00032 : blockCheck caseLookup 2048 Case2308.rowBlock00032=true := by decide +kernel
#print axioms block_00032
theorem block_00033 : blockCheck caseLookup 2112 Case2308.rowBlock00033=true := by decide +kernel
#print axioms block_00033
theorem block_00034 : blockCheck caseLookup 2176 Case2308.rowBlock00034=true := by decide +kernel
#print axioms block_00034
theorem block_00035 : blockCheck caseLookup 2240 Case2308.rowBlock00035=true := by decide +kernel
#print axioms block_00035
theorem block_00036 : blockCheck caseLookup 2304 Case2308.rowBlock00036=true := by decide +kernel
#print axioms block_00036
theorem block_00037 : blockCheck caseLookup 2368 Case2308.rowBlock00037=true := by decide +kernel
#print axioms block_00037
theorem block_00038 : blockCheck caseLookup 2432 Case2308.rowBlock00038=true := by decide +kernel
#print axioms block_00038
theorem block_00039 : blockCheck caseLookup 2496 Case2308.rowBlock00039=true := by decide +kernel
#print axioms block_00039
theorem block_00040 : blockCheck caseLookup 2560 Case2308.rowBlock00040=true := by decide +kernel
#print axioms block_00040
theorem block_00041 : blockCheck caseLookup 2624 Case2308.rowBlock00041=true := by decide +kernel
#print axioms block_00041
theorem block_00042 : blockCheck caseLookup 2688 Case2308.rowBlock00042=true := by decide +kernel
#print axioms block_00042
theorem block_00043 : blockCheck caseLookup 2752 Case2308.rowBlock00043=true := by decide +kernel
#print axioms block_00043
theorem block_00044 : blockCheck caseLookup 2816 Case2308.rowBlock00044=true := by decide +kernel
#print axioms block_00044
theorem block_00045 : blockCheck caseLookup 2880 Case2308.rowBlock00045=true := by decide +kernel
#print axioms block_00045
theorem block_00046 : blockCheck caseLookup 2944 Case2308.rowBlock00046=true := by decide +kernel
#print axioms block_00046
theorem block_00047 : blockCheck caseLookup 3008 Case2308.rowBlock00047=true := by decide +kernel
#print axioms block_00047
theorem block_00048 : blockCheck caseLookup 3072 Case2308.rowBlock00048=true := by decide +kernel
#print axioms block_00048
theorem block_00049 : blockCheck caseLookup 3136 Case2308.rowBlock00049=true := by decide +kernel
#print axioms block_00049
theorem block_00050 : blockCheck caseLookup 3200 Case2308.rowBlock00050=true := by decide +kernel
#print axioms block_00050
theorem block_00051 : blockCheck caseLookup 3264 Case2308.rowBlock00051=true := by decide +kernel
#print axioms block_00051
theorem block_00052 : blockCheck caseLookup 3328 Case2308.rowBlock00052=true := by decide +kernel
#print axioms block_00052
theorem block_00053 : blockCheck caseLookup 3392 Case2308.rowBlock00053=true := by decide +kernel
#print axioms block_00053
theorem block_00054 : blockCheck caseLookup 3456 Case2308.rowBlock00054=true := by decide +kernel
#print axioms block_00054
theorem block_00055 : blockCheck caseLookup 3520 Case2308.rowBlock00055=true := by decide +kernel
#print axioms block_00055
theorem block_00056 : blockCheck caseLookup 3584 Case2308.rowBlock00056=true := by decide +kernel
#print axioms block_00056
theorem block_00057 : blockCheck caseLookup 3648 Case2308.rowBlock00057=true := by decide +kernel
#print axioms block_00057
theorem block_00058 : blockCheck caseLookup 3712 Case2308.rowBlock00058=true := by decide +kernel
#print axioms block_00058
theorem block_00059 : blockCheck caseLookup 3776 Case2308.rowBlock00059=true := by decide +kernel
#print axioms block_00059
theorem block_00060 : blockCheck caseLookup 3840 Case2308.rowBlock00060=true := by decide +kernel
#print axioms block_00060
theorem block_00061 : blockCheck caseLookup 3904 Case2308.rowBlock00061=true := by decide +kernel
#print axioms block_00061
theorem block_00062 : blockCheck caseLookup 3968 Case2308.rowBlock00062=true := by decide +kernel
#print axioms block_00062
theorem block_00063 : blockCheck caseLookup 4032 Case2308.rowBlock00063=true := by decide +kernel
#print axioms block_00063
theorem block_00064 : blockCheck caseLookup 4096 Case2308.rowBlock00064=true := by decide +kernel
#print axioms block_00064
theorem block_00065 : blockCheck caseLookup 4160 Case2308.rowBlock00065=true := by decide +kernel
#print axioms block_00065
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2308.rowBlock b)=true := by
  change b<66 at hb
  by_cases h33 : b<33
  ·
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
              change blockCheck caseLookup (64*0) Case2308.rowBlock00000=true
              exact block_00000
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck caseLookup (64*1) Case2308.rowBlock00001=true
              exact block_00001
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck caseLookup (64*2) Case2308.rowBlock00002=true
              exact block_00002
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck caseLookup (64*3) Case2308.rowBlock00003=true
              exact block_00003
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck caseLookup (64*4) Case2308.rowBlock00004=true
              exact block_00004
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck caseLookup (64*5) Case2308.rowBlock00005=true
              exact block_00005
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck caseLookup (64*6) Case2308.rowBlock00006=true
              exact block_00006
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck caseLookup (64*7) Case2308.rowBlock00007=true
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
              change blockCheck caseLookup (64*8) Case2308.rowBlock00008=true
              exact block_00008
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck caseLookup (64*9) Case2308.rowBlock00009=true
              exact block_00009
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck caseLookup (64*10) Case2308.rowBlock00010=true
              exact block_00010
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck caseLookup (64*11) Case2308.rowBlock00011=true
              exact block_00011
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck caseLookup (64*12) Case2308.rowBlock00012=true
              exact block_00012
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck caseLookup (64*13) Case2308.rowBlock00013=true
              exact block_00013
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck caseLookup (64*14) Case2308.rowBlock00014=true
              exact block_00014
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck caseLookup (64*15) Case2308.rowBlock00015=true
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
              change blockCheck caseLookup (64*16) Case2308.rowBlock00016=true
              exact block_00016
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck caseLookup (64*17) Case2308.rowBlock00017=true
              exact block_00017
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck caseLookup (64*18) Case2308.rowBlock00018=true
              exact block_00018
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck caseLookup (64*19) Case2308.rowBlock00019=true
              exact block_00019
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck caseLookup (64*20) Case2308.rowBlock00020=true
              exact block_00020
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck caseLookup (64*21) Case2308.rowBlock00021=true
              exact block_00021
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck caseLookup (64*22) Case2308.rowBlock00022=true
              exact block_00022
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck caseLookup (64*23) Case2308.rowBlock00023=true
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
              change blockCheck caseLookup (64*24) Case2308.rowBlock00024=true
              exact block_00024
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck caseLookup (64*25) Case2308.rowBlock00025=true
              exact block_00025
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck caseLookup (64*26) Case2308.rowBlock00026=true
              exact block_00026
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck caseLookup (64*27) Case2308.rowBlock00027=true
              exact block_00027
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck caseLookup (64*28) Case2308.rowBlock00028=true
              exact block_00028
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck caseLookup (64*29) Case2308.rowBlock00029=true
              exact block_00029
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck caseLookup (64*30) Case2308.rowBlock00030=true
              exact block_00030
            ·
              by_cases h32 : b<32
              ·
                have he : b=31 := by omega
                subst b
                change blockCheck caseLookup (64*31) Case2308.rowBlock00031=true
                exact block_00031
              ·
                have he : b=32 := by omega
                subst b
                change blockCheck caseLookup (64*32) Case2308.rowBlock00032=true
                exact block_00032
  ·
    by_cases h49 : b<49
    ·
      by_cases h41 : b<41
      ·
        by_cases h37 : b<37
        ·
          by_cases h35 : b<35
          ·
            by_cases h34 : b<34
            ·
              have he : b=33 := by omega
              subst b
              change blockCheck caseLookup (64*33) Case2308.rowBlock00033=true
              exact block_00033
            ·
              have he : b=34 := by omega
              subst b
              change blockCheck caseLookup (64*34) Case2308.rowBlock00034=true
              exact block_00034
          ·
            by_cases h36 : b<36
            ·
              have he : b=35 := by omega
              subst b
              change blockCheck caseLookup (64*35) Case2308.rowBlock00035=true
              exact block_00035
            ·
              have he : b=36 := by omega
              subst b
              change blockCheck caseLookup (64*36) Case2308.rowBlock00036=true
              exact block_00036
        ·
          by_cases h39 : b<39
          ·
            by_cases h38 : b<38
            ·
              have he : b=37 := by omega
              subst b
              change blockCheck caseLookup (64*37) Case2308.rowBlock00037=true
              exact block_00037
            ·
              have he : b=38 := by omega
              subst b
              change blockCheck caseLookup (64*38) Case2308.rowBlock00038=true
              exact block_00038
          ·
            by_cases h40 : b<40
            ·
              have he : b=39 := by omega
              subst b
              change blockCheck caseLookup (64*39) Case2308.rowBlock00039=true
              exact block_00039
            ·
              have he : b=40 := by omega
              subst b
              change blockCheck caseLookup (64*40) Case2308.rowBlock00040=true
              exact block_00040
      ·
        by_cases h45 : b<45
        ·
          by_cases h43 : b<43
          ·
            by_cases h42 : b<42
            ·
              have he : b=41 := by omega
              subst b
              change blockCheck caseLookup (64*41) Case2308.rowBlock00041=true
              exact block_00041
            ·
              have he : b=42 := by omega
              subst b
              change blockCheck caseLookup (64*42) Case2308.rowBlock00042=true
              exact block_00042
          ·
            by_cases h44 : b<44
            ·
              have he : b=43 := by omega
              subst b
              change blockCheck caseLookup (64*43) Case2308.rowBlock00043=true
              exact block_00043
            ·
              have he : b=44 := by omega
              subst b
              change blockCheck caseLookup (64*44) Case2308.rowBlock00044=true
              exact block_00044
        ·
          by_cases h47 : b<47
          ·
            by_cases h46 : b<46
            ·
              have he : b=45 := by omega
              subst b
              change blockCheck caseLookup (64*45) Case2308.rowBlock00045=true
              exact block_00045
            ·
              have he : b=46 := by omega
              subst b
              change blockCheck caseLookup (64*46) Case2308.rowBlock00046=true
              exact block_00046
          ·
            by_cases h48 : b<48
            ·
              have he : b=47 := by omega
              subst b
              change blockCheck caseLookup (64*47) Case2308.rowBlock00047=true
              exact block_00047
            ·
              have he : b=48 := by omega
              subst b
              change blockCheck caseLookup (64*48) Case2308.rowBlock00048=true
              exact block_00048
    ·
      by_cases h57 : b<57
      ·
        by_cases h53 : b<53
        ·
          by_cases h51 : b<51
          ·
            by_cases h50 : b<50
            ·
              have he : b=49 := by omega
              subst b
              change blockCheck caseLookup (64*49) Case2308.rowBlock00049=true
              exact block_00049
            ·
              have he : b=50 := by omega
              subst b
              change blockCheck caseLookup (64*50) Case2308.rowBlock00050=true
              exact block_00050
          ·
            by_cases h52 : b<52
            ·
              have he : b=51 := by omega
              subst b
              change blockCheck caseLookup (64*51) Case2308.rowBlock00051=true
              exact block_00051
            ·
              have he : b=52 := by omega
              subst b
              change blockCheck caseLookup (64*52) Case2308.rowBlock00052=true
              exact block_00052
        ·
          by_cases h55 : b<55
          ·
            by_cases h54 : b<54
            ·
              have he : b=53 := by omega
              subst b
              change blockCheck caseLookup (64*53) Case2308.rowBlock00053=true
              exact block_00053
            ·
              have he : b=54 := by omega
              subst b
              change blockCheck caseLookup (64*54) Case2308.rowBlock00054=true
              exact block_00054
          ·
            by_cases h56 : b<56
            ·
              have he : b=55 := by omega
              subst b
              change blockCheck caseLookup (64*55) Case2308.rowBlock00055=true
              exact block_00055
            ·
              have he : b=56 := by omega
              subst b
              change blockCheck caseLookup (64*56) Case2308.rowBlock00056=true
              exact block_00056
      ·
        by_cases h61 : b<61
        ·
          by_cases h59 : b<59
          ·
            by_cases h58 : b<58
            ·
              have he : b=57 := by omega
              subst b
              change blockCheck caseLookup (64*57) Case2308.rowBlock00057=true
              exact block_00057
            ·
              have he : b=58 := by omega
              subst b
              change blockCheck caseLookup (64*58) Case2308.rowBlock00058=true
              exact block_00058
          ·
            by_cases h60 : b<60
            ·
              have he : b=59 := by omega
              subst b
              change blockCheck caseLookup (64*59) Case2308.rowBlock00059=true
              exact block_00059
            ·
              have he : b=60 := by omega
              subst b
              change blockCheck caseLookup (64*60) Case2308.rowBlock00060=true
              exact block_00060
        ·
          by_cases h63 : b<63
          ·
            by_cases h62 : b<62
            ·
              have he : b=61 := by omega
              subst b
              change blockCheck caseLookup (64*61) Case2308.rowBlock00061=true
              exact block_00061
            ·
              have he : b=62 := by omega
              subst b
              change blockCheck caseLookup (64*62) Case2308.rowBlock00062=true
              exact block_00062
          ·
            by_cases h64 : b<64
            ·
              have he : b=63 := by omega
              subst b
              change blockCheck caseLookup (64*63) Case2308.rowBlock00063=true
              exact block_00063
            ·
              by_cases h65 : b<65
              ·
                have he : b=64 := by omega
                subst b
                change blockCheck caseLookup (64*64) Case2308.rowBlock00064=true
                exact block_00064
              ·
                have he : b=65 := by omega
                subst b
                change blockCheck caseLookup (64*65) Case2308.rowBlock00065=true
                exact block_00065
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2308.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2308.nodeCount Case2308.getRow Case2308.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2308.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2308.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2308.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2308
namespace TanukiP62.OutputGraphBranchCover.SplitCase2309
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2309.nodeCount Case2309.getRow Case2309.getWeight
theorem root_bound : Case2309.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2309.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2309.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2309.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2309.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2309.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2309.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2309.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2309.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2309.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case2309.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case2309.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case2309.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case2309.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case2309.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case2309.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case2309.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case2309.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case2309.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case2309.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case2309.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case2309.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case2309.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case2309.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case2309.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case2309.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case2309.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case2309.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case2309.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case2309.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case2309.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case2309.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case2309.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case2309.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case2309.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case2309.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case2309.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem block_00031 : blockCheck caseLookup 1984 Case2309.rowBlock00031=true := by decide +kernel
#print axioms block_00031
theorem block_00032 : blockCheck caseLookup 2048 Case2309.rowBlock00032=true := by decide +kernel
#print axioms block_00032
theorem block_00033 : blockCheck caseLookup 2112 Case2309.rowBlock00033=true := by decide +kernel
#print axioms block_00033
theorem block_00034 : blockCheck caseLookup 2176 Case2309.rowBlock00034=true := by decide +kernel
#print axioms block_00034
theorem block_00035 : blockCheck caseLookup 2240 Case2309.rowBlock00035=true := by decide +kernel
#print axioms block_00035
theorem block_00036 : blockCheck caseLookup 2304 Case2309.rowBlock00036=true := by decide +kernel
#print axioms block_00036
theorem block_00037 : blockCheck caseLookup 2368 Case2309.rowBlock00037=true := by decide +kernel
#print axioms block_00037
theorem block_00038 : blockCheck caseLookup 2432 Case2309.rowBlock00038=true := by decide +kernel
#print axioms block_00038
theorem block_00039 : blockCheck caseLookup 2496 Case2309.rowBlock00039=true := by decide +kernel
#print axioms block_00039
theorem block_00040 : blockCheck caseLookup 2560 Case2309.rowBlock00040=true := by decide +kernel
#print axioms block_00040
theorem block_00041 : blockCheck caseLookup 2624 Case2309.rowBlock00041=true := by decide +kernel
#print axioms block_00041
theorem block_00042 : blockCheck caseLookup 2688 Case2309.rowBlock00042=true := by decide +kernel
#print axioms block_00042
theorem block_00043 : blockCheck caseLookup 2752 Case2309.rowBlock00043=true := by decide +kernel
#print axioms block_00043
theorem block_00044 : blockCheck caseLookup 2816 Case2309.rowBlock00044=true := by decide +kernel
#print axioms block_00044
theorem block_00045 : blockCheck caseLookup 2880 Case2309.rowBlock00045=true := by decide +kernel
#print axioms block_00045
theorem block_00046 : blockCheck caseLookup 2944 Case2309.rowBlock00046=true := by decide +kernel
#print axioms block_00046
theorem block_00047 : blockCheck caseLookup 3008 Case2309.rowBlock00047=true := by decide +kernel
#print axioms block_00047
theorem block_00048 : blockCheck caseLookup 3072 Case2309.rowBlock00048=true := by decide +kernel
#print axioms block_00048
theorem block_00049 : blockCheck caseLookup 3136 Case2309.rowBlock00049=true := by decide +kernel
#print axioms block_00049
theorem block_00050 : blockCheck caseLookup 3200 Case2309.rowBlock00050=true := by decide +kernel
#print axioms block_00050
theorem block_00051 : blockCheck caseLookup 3264 Case2309.rowBlock00051=true := by decide +kernel
#print axioms block_00051
theorem block_00052 : blockCheck caseLookup 3328 Case2309.rowBlock00052=true := by decide +kernel
#print axioms block_00052
theorem block_00053 : blockCheck caseLookup 3392 Case2309.rowBlock00053=true := by decide +kernel
#print axioms block_00053
theorem block_00054 : blockCheck caseLookup 3456 Case2309.rowBlock00054=true := by decide +kernel
#print axioms block_00054
theorem block_00055 : blockCheck caseLookup 3520 Case2309.rowBlock00055=true := by decide +kernel
#print axioms block_00055
theorem block_00056 : blockCheck caseLookup 3584 Case2309.rowBlock00056=true := by decide +kernel
#print axioms block_00056
theorem block_00057 : blockCheck caseLookup 3648 Case2309.rowBlock00057=true := by decide +kernel
#print axioms block_00057
theorem block_00058 : blockCheck caseLookup 3712 Case2309.rowBlock00058=true := by decide +kernel
#print axioms block_00058
theorem block_00059 : blockCheck caseLookup 3776 Case2309.rowBlock00059=true := by decide +kernel
#print axioms block_00059
theorem block_00060 : blockCheck caseLookup 3840 Case2309.rowBlock00060=true := by decide +kernel
#print axioms block_00060
theorem block_00061 : blockCheck caseLookup 3904 Case2309.rowBlock00061=true := by decide +kernel
#print axioms block_00061
theorem block_00062 : blockCheck caseLookup 3968 Case2309.rowBlock00062=true := by decide +kernel
#print axioms block_00062
theorem block_00063 : blockCheck caseLookup 4032 Case2309.rowBlock00063=true := by decide +kernel
#print axioms block_00063
theorem block_00064 : blockCheck caseLookup 4096 Case2309.rowBlock00064=true := by decide +kernel
#print axioms block_00064
theorem block_00065 : blockCheck caseLookup 4160 Case2309.rowBlock00065=true := by decide +kernel
#print axioms block_00065
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2309.rowBlock b)=true := by
  change b<66 at hb
  by_cases h33 : b<33
  ·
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
              change blockCheck caseLookup (64*0) Case2309.rowBlock00000=true
              exact block_00000
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck caseLookup (64*1) Case2309.rowBlock00001=true
              exact block_00001
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck caseLookup (64*2) Case2309.rowBlock00002=true
              exact block_00002
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck caseLookup (64*3) Case2309.rowBlock00003=true
              exact block_00003
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck caseLookup (64*4) Case2309.rowBlock00004=true
              exact block_00004
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck caseLookup (64*5) Case2309.rowBlock00005=true
              exact block_00005
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck caseLookup (64*6) Case2309.rowBlock00006=true
              exact block_00006
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck caseLookup (64*7) Case2309.rowBlock00007=true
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
              change blockCheck caseLookup (64*8) Case2309.rowBlock00008=true
              exact block_00008
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck caseLookup (64*9) Case2309.rowBlock00009=true
              exact block_00009
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck caseLookup (64*10) Case2309.rowBlock00010=true
              exact block_00010
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck caseLookup (64*11) Case2309.rowBlock00011=true
              exact block_00011
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck caseLookup (64*12) Case2309.rowBlock00012=true
              exact block_00012
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck caseLookup (64*13) Case2309.rowBlock00013=true
              exact block_00013
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck caseLookup (64*14) Case2309.rowBlock00014=true
              exact block_00014
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck caseLookup (64*15) Case2309.rowBlock00015=true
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
              change blockCheck caseLookup (64*16) Case2309.rowBlock00016=true
              exact block_00016
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck caseLookup (64*17) Case2309.rowBlock00017=true
              exact block_00017
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck caseLookup (64*18) Case2309.rowBlock00018=true
              exact block_00018
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck caseLookup (64*19) Case2309.rowBlock00019=true
              exact block_00019
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck caseLookup (64*20) Case2309.rowBlock00020=true
              exact block_00020
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck caseLookup (64*21) Case2309.rowBlock00021=true
              exact block_00021
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck caseLookup (64*22) Case2309.rowBlock00022=true
              exact block_00022
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck caseLookup (64*23) Case2309.rowBlock00023=true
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
              change blockCheck caseLookup (64*24) Case2309.rowBlock00024=true
              exact block_00024
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck caseLookup (64*25) Case2309.rowBlock00025=true
              exact block_00025
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck caseLookup (64*26) Case2309.rowBlock00026=true
              exact block_00026
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck caseLookup (64*27) Case2309.rowBlock00027=true
              exact block_00027
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck caseLookup (64*28) Case2309.rowBlock00028=true
              exact block_00028
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck caseLookup (64*29) Case2309.rowBlock00029=true
              exact block_00029
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck caseLookup (64*30) Case2309.rowBlock00030=true
              exact block_00030
            ·
              by_cases h32 : b<32
              ·
                have he : b=31 := by omega
                subst b
                change blockCheck caseLookup (64*31) Case2309.rowBlock00031=true
                exact block_00031
              ·
                have he : b=32 := by omega
                subst b
                change blockCheck caseLookup (64*32) Case2309.rowBlock00032=true
                exact block_00032
  ·
    by_cases h49 : b<49
    ·
      by_cases h41 : b<41
      ·
        by_cases h37 : b<37
        ·
          by_cases h35 : b<35
          ·
            by_cases h34 : b<34
            ·
              have he : b=33 := by omega
              subst b
              change blockCheck caseLookup (64*33) Case2309.rowBlock00033=true
              exact block_00033
            ·
              have he : b=34 := by omega
              subst b
              change blockCheck caseLookup (64*34) Case2309.rowBlock00034=true
              exact block_00034
          ·
            by_cases h36 : b<36
            ·
              have he : b=35 := by omega
              subst b
              change blockCheck caseLookup (64*35) Case2309.rowBlock00035=true
              exact block_00035
            ·
              have he : b=36 := by omega
              subst b
              change blockCheck caseLookup (64*36) Case2309.rowBlock00036=true
              exact block_00036
        ·
          by_cases h39 : b<39
          ·
            by_cases h38 : b<38
            ·
              have he : b=37 := by omega
              subst b
              change blockCheck caseLookup (64*37) Case2309.rowBlock00037=true
              exact block_00037
            ·
              have he : b=38 := by omega
              subst b
              change blockCheck caseLookup (64*38) Case2309.rowBlock00038=true
              exact block_00038
          ·
            by_cases h40 : b<40
            ·
              have he : b=39 := by omega
              subst b
              change blockCheck caseLookup (64*39) Case2309.rowBlock00039=true
              exact block_00039
            ·
              have he : b=40 := by omega
              subst b
              change blockCheck caseLookup (64*40) Case2309.rowBlock00040=true
              exact block_00040
      ·
        by_cases h45 : b<45
        ·
          by_cases h43 : b<43
          ·
            by_cases h42 : b<42
            ·
              have he : b=41 := by omega
              subst b
              change blockCheck caseLookup (64*41) Case2309.rowBlock00041=true
              exact block_00041
            ·
              have he : b=42 := by omega
              subst b
              change blockCheck caseLookup (64*42) Case2309.rowBlock00042=true
              exact block_00042
          ·
            by_cases h44 : b<44
            ·
              have he : b=43 := by omega
              subst b
              change blockCheck caseLookup (64*43) Case2309.rowBlock00043=true
              exact block_00043
            ·
              have he : b=44 := by omega
              subst b
              change blockCheck caseLookup (64*44) Case2309.rowBlock00044=true
              exact block_00044
        ·
          by_cases h47 : b<47
          ·
            by_cases h46 : b<46
            ·
              have he : b=45 := by omega
              subst b
              change blockCheck caseLookup (64*45) Case2309.rowBlock00045=true
              exact block_00045
            ·
              have he : b=46 := by omega
              subst b
              change blockCheck caseLookup (64*46) Case2309.rowBlock00046=true
              exact block_00046
          ·
            by_cases h48 : b<48
            ·
              have he : b=47 := by omega
              subst b
              change blockCheck caseLookup (64*47) Case2309.rowBlock00047=true
              exact block_00047
            ·
              have he : b=48 := by omega
              subst b
              change blockCheck caseLookup (64*48) Case2309.rowBlock00048=true
              exact block_00048
    ·
      by_cases h57 : b<57
      ·
        by_cases h53 : b<53
        ·
          by_cases h51 : b<51
          ·
            by_cases h50 : b<50
            ·
              have he : b=49 := by omega
              subst b
              change blockCheck caseLookup (64*49) Case2309.rowBlock00049=true
              exact block_00049
            ·
              have he : b=50 := by omega
              subst b
              change blockCheck caseLookup (64*50) Case2309.rowBlock00050=true
              exact block_00050
          ·
            by_cases h52 : b<52
            ·
              have he : b=51 := by omega
              subst b
              change blockCheck caseLookup (64*51) Case2309.rowBlock00051=true
              exact block_00051
            ·
              have he : b=52 := by omega
              subst b
              change blockCheck caseLookup (64*52) Case2309.rowBlock00052=true
              exact block_00052
        ·
          by_cases h55 : b<55
          ·
            by_cases h54 : b<54
            ·
              have he : b=53 := by omega
              subst b
              change blockCheck caseLookup (64*53) Case2309.rowBlock00053=true
              exact block_00053
            ·
              have he : b=54 := by omega
              subst b
              change blockCheck caseLookup (64*54) Case2309.rowBlock00054=true
              exact block_00054
          ·
            by_cases h56 : b<56
            ·
              have he : b=55 := by omega
              subst b
              change blockCheck caseLookup (64*55) Case2309.rowBlock00055=true
              exact block_00055
            ·
              have he : b=56 := by omega
              subst b
              change blockCheck caseLookup (64*56) Case2309.rowBlock00056=true
              exact block_00056
      ·
        by_cases h61 : b<61
        ·
          by_cases h59 : b<59
          ·
            by_cases h58 : b<58
            ·
              have he : b=57 := by omega
              subst b
              change blockCheck caseLookup (64*57) Case2309.rowBlock00057=true
              exact block_00057
            ·
              have he : b=58 := by omega
              subst b
              change blockCheck caseLookup (64*58) Case2309.rowBlock00058=true
              exact block_00058
          ·
            by_cases h60 : b<60
            ·
              have he : b=59 := by omega
              subst b
              change blockCheck caseLookup (64*59) Case2309.rowBlock00059=true
              exact block_00059
            ·
              have he : b=60 := by omega
              subst b
              change blockCheck caseLookup (64*60) Case2309.rowBlock00060=true
              exact block_00060
        ·
          by_cases h63 : b<63
          ·
            by_cases h62 : b<62
            ·
              have he : b=61 := by omega
              subst b
              change blockCheck caseLookup (64*61) Case2309.rowBlock00061=true
              exact block_00061
            ·
              have he : b=62 := by omega
              subst b
              change blockCheck caseLookup (64*62) Case2309.rowBlock00062=true
              exact block_00062
          ·
            by_cases h64 : b<64
            ·
              have he : b=63 := by omega
              subst b
              change blockCheck caseLookup (64*63) Case2309.rowBlock00063=true
              exact block_00063
            ·
              by_cases h65 : b<65
              ·
                have he : b=64 := by omega
                subst b
                change blockCheck caseLookup (64*64) Case2309.rowBlock00064=true
                exact block_00064
              ·
                have he : b=65 := by omega
                subst b
                change blockCheck caseLookup (64*65) Case2309.rowBlock00065=true
                exact block_00065
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2309.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2309.nodeCount Case2309.getRow Case2309.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2309.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2309.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2309.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2309
namespace TanukiP62.OutputGraphBranchCover.SplitCase2310
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2310.nodeCount Case2310.getRow Case2310.getWeight
theorem root_bound : Case2310.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2310.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2310.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2310.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2310.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2310.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2310.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2310.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2310.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case2310.rowBlock00003=true := by decide +kernel
#print axioms block_00003
theorem block_00004 : blockCheck caseLookup 256 Case2310.rowBlock00004=true := by decide +kernel
#print axioms block_00004
theorem block_00005 : blockCheck caseLookup 320 Case2310.rowBlock00005=true := by decide +kernel
#print axioms block_00005
theorem block_00006 : blockCheck caseLookup 384 Case2310.rowBlock00006=true := by decide +kernel
#print axioms block_00006
theorem block_00007 : blockCheck caseLookup 448 Case2310.rowBlock00007=true := by decide +kernel
#print axioms block_00007
theorem block_00008 : blockCheck caseLookup 512 Case2310.rowBlock00008=true := by decide +kernel
#print axioms block_00008
theorem block_00009 : blockCheck caseLookup 576 Case2310.rowBlock00009=true := by decide +kernel
#print axioms block_00009
theorem block_00010 : blockCheck caseLookup 640 Case2310.rowBlock00010=true := by decide +kernel
#print axioms block_00010
theorem block_00011 : blockCheck caseLookup 704 Case2310.rowBlock00011=true := by decide +kernel
#print axioms block_00011
theorem block_00012 : blockCheck caseLookup 768 Case2310.rowBlock00012=true := by decide +kernel
#print axioms block_00012
theorem block_00013 : blockCheck caseLookup 832 Case2310.rowBlock00013=true := by decide +kernel
#print axioms block_00013
theorem block_00014 : blockCheck caseLookup 896 Case2310.rowBlock00014=true := by decide +kernel
#print axioms block_00014
theorem block_00015 : blockCheck caseLookup 960 Case2310.rowBlock00015=true := by decide +kernel
#print axioms block_00015
theorem block_00016 : blockCheck caseLookup 1024 Case2310.rowBlock00016=true := by decide +kernel
#print axioms block_00016
theorem block_00017 : blockCheck caseLookup 1088 Case2310.rowBlock00017=true := by decide +kernel
#print axioms block_00017
theorem block_00018 : blockCheck caseLookup 1152 Case2310.rowBlock00018=true := by decide +kernel
#print axioms block_00018
theorem block_00019 : blockCheck caseLookup 1216 Case2310.rowBlock00019=true := by decide +kernel
#print axioms block_00019
theorem block_00020 : blockCheck caseLookup 1280 Case2310.rowBlock00020=true := by decide +kernel
#print axioms block_00020
theorem block_00021 : blockCheck caseLookup 1344 Case2310.rowBlock00021=true := by decide +kernel
#print axioms block_00021
theorem block_00022 : blockCheck caseLookup 1408 Case2310.rowBlock00022=true := by decide +kernel
#print axioms block_00022
theorem block_00023 : blockCheck caseLookup 1472 Case2310.rowBlock00023=true := by decide +kernel
#print axioms block_00023
theorem block_00024 : blockCheck caseLookup 1536 Case2310.rowBlock00024=true := by decide +kernel
#print axioms block_00024
theorem block_00025 : blockCheck caseLookup 1600 Case2310.rowBlock00025=true := by decide +kernel
#print axioms block_00025
theorem block_00026 : blockCheck caseLookup 1664 Case2310.rowBlock00026=true := by decide +kernel
#print axioms block_00026
theorem block_00027 : blockCheck caseLookup 1728 Case2310.rowBlock00027=true := by decide +kernel
#print axioms block_00027
theorem block_00028 : blockCheck caseLookup 1792 Case2310.rowBlock00028=true := by decide +kernel
#print axioms block_00028
theorem block_00029 : blockCheck caseLookup 1856 Case2310.rowBlock00029=true := by decide +kernel
#print axioms block_00029
theorem block_00030 : blockCheck caseLookup 1920 Case2310.rowBlock00030=true := by decide +kernel
#print axioms block_00030
theorem block_00031 : blockCheck caseLookup 1984 Case2310.rowBlock00031=true := by decide +kernel
#print axioms block_00031
theorem block_00032 : blockCheck caseLookup 2048 Case2310.rowBlock00032=true := by decide +kernel
#print axioms block_00032
theorem block_00033 : blockCheck caseLookup 2112 Case2310.rowBlock00033=true := by decide +kernel
#print axioms block_00033
theorem block_00034 : blockCheck caseLookup 2176 Case2310.rowBlock00034=true := by decide +kernel
#print axioms block_00034
theorem block_00035 : blockCheck caseLookup 2240 Case2310.rowBlock00035=true := by decide +kernel
#print axioms block_00035
theorem block_00036 : blockCheck caseLookup 2304 Case2310.rowBlock00036=true := by decide +kernel
#print axioms block_00036
theorem block_00037 : blockCheck caseLookup 2368 Case2310.rowBlock00037=true := by decide +kernel
#print axioms block_00037
theorem block_00038 : blockCheck caseLookup 2432 Case2310.rowBlock00038=true := by decide +kernel
#print axioms block_00038
theorem block_00039 : blockCheck caseLookup 2496 Case2310.rowBlock00039=true := by decide +kernel
#print axioms block_00039
theorem block_00040 : blockCheck caseLookup 2560 Case2310.rowBlock00040=true := by decide +kernel
#print axioms block_00040
theorem block_00041 : blockCheck caseLookup 2624 Case2310.rowBlock00041=true := by decide +kernel
#print axioms block_00041
theorem block_00042 : blockCheck caseLookup 2688 Case2310.rowBlock00042=true := by decide +kernel
#print axioms block_00042
theorem block_00043 : blockCheck caseLookup 2752 Case2310.rowBlock00043=true := by decide +kernel
#print axioms block_00043
theorem block_00044 : blockCheck caseLookup 2816 Case2310.rowBlock00044=true := by decide +kernel
#print axioms block_00044
theorem block_00045 : blockCheck caseLookup 2880 Case2310.rowBlock00045=true := by decide +kernel
#print axioms block_00045
theorem block_00046 : blockCheck caseLookup 2944 Case2310.rowBlock00046=true := by decide +kernel
#print axioms block_00046
theorem block_00047 : blockCheck caseLookup 3008 Case2310.rowBlock00047=true := by decide +kernel
#print axioms block_00047
theorem block_00048 : blockCheck caseLookup 3072 Case2310.rowBlock00048=true := by decide +kernel
#print axioms block_00048
theorem block_00049 : blockCheck caseLookup 3136 Case2310.rowBlock00049=true := by decide +kernel
#print axioms block_00049
theorem block_00050 : blockCheck caseLookup 3200 Case2310.rowBlock00050=true := by decide +kernel
#print axioms block_00050
theorem block_00051 : blockCheck caseLookup 3264 Case2310.rowBlock00051=true := by decide +kernel
#print axioms block_00051
theorem block_00052 : blockCheck caseLookup 3328 Case2310.rowBlock00052=true := by decide +kernel
#print axioms block_00052
theorem block_00053 : blockCheck caseLookup 3392 Case2310.rowBlock00053=true := by decide +kernel
#print axioms block_00053
theorem block_00054 : blockCheck caseLookup 3456 Case2310.rowBlock00054=true := by decide +kernel
#print axioms block_00054
theorem block_00055 : blockCheck caseLookup 3520 Case2310.rowBlock00055=true := by decide +kernel
#print axioms block_00055
theorem block_00056 : blockCheck caseLookup 3584 Case2310.rowBlock00056=true := by decide +kernel
#print axioms block_00056
theorem block_00057 : blockCheck caseLookup 3648 Case2310.rowBlock00057=true := by decide +kernel
#print axioms block_00057
theorem block_00058 : blockCheck caseLookup 3712 Case2310.rowBlock00058=true := by decide +kernel
#print axioms block_00058
theorem block_00059 : blockCheck caseLookup 3776 Case2310.rowBlock00059=true := by decide +kernel
#print axioms block_00059
theorem block_00060 : blockCheck caseLookup 3840 Case2310.rowBlock00060=true := by decide +kernel
#print axioms block_00060
theorem block_00061 : blockCheck caseLookup 3904 Case2310.rowBlock00061=true := by decide +kernel
#print axioms block_00061
theorem block_00062 : blockCheck caseLookup 3968 Case2310.rowBlock00062=true := by decide +kernel
#print axioms block_00062
theorem block_00063 : blockCheck caseLookup 4032 Case2310.rowBlock00063=true := by decide +kernel
#print axioms block_00063
theorem block_00064 : blockCheck caseLookup 4096 Case2310.rowBlock00064=true := by decide +kernel
#print axioms block_00064
theorem block_00065 : blockCheck caseLookup 4160 Case2310.rowBlock00065=true := by decide +kernel
#print axioms block_00065
theorem block_00066 : blockCheck caseLookup 4224 Case2310.rowBlock00066=true := by decide +kernel
#print axioms block_00066
theorem block_00067 : blockCheck caseLookup 4288 Case2310.rowBlock00067=true := by decide +kernel
#print axioms block_00067
theorem block_00068 : blockCheck caseLookup 4352 Case2310.rowBlock00068=true := by decide +kernel
#print axioms block_00068
theorem block_00069 : blockCheck caseLookup 4416 Case2310.rowBlock00069=true := by decide +kernel
#print axioms block_00069
theorem block_00070 : blockCheck caseLookup 4480 Case2310.rowBlock00070=true := by decide +kernel
#print axioms block_00070
theorem block_00071 : blockCheck caseLookup 4544 Case2310.rowBlock00071=true := by decide +kernel
#print axioms block_00071
theorem block_00072 : blockCheck caseLookup 4608 Case2310.rowBlock00072=true := by decide +kernel
#print axioms block_00072
theorem block_00073 : blockCheck caseLookup 4672 Case2310.rowBlock00073=true := by decide +kernel
#print axioms block_00073
theorem block_00074 : blockCheck caseLookup 4736 Case2310.rowBlock00074=true := by decide +kernel
#print axioms block_00074
theorem block_00075 : blockCheck caseLookup 4800 Case2310.rowBlock00075=true := by decide +kernel
#print axioms block_00075
theorem block_00076 : blockCheck caseLookup 4864 Case2310.rowBlock00076=true := by decide +kernel
#print axioms block_00076
theorem block_00077 : blockCheck caseLookup 4928 Case2310.rowBlock00077=true := by decide +kernel
#print axioms block_00077
theorem block_00078 : blockCheck caseLookup 4992 Case2310.rowBlock00078=true := by decide +kernel
#print axioms block_00078
theorem block_00079 : blockCheck caseLookup 5056 Case2310.rowBlock00079=true := by decide +kernel
#print axioms block_00079
theorem block_00080 : blockCheck caseLookup 5120 Case2310.rowBlock00080=true := by decide +kernel
#print axioms block_00080
theorem block_00081 : blockCheck caseLookup 5184 Case2310.rowBlock00081=true := by decide +kernel
#print axioms block_00081
theorem block_00082 : blockCheck caseLookup 5248 Case2310.rowBlock00082=true := by decide +kernel
#print axioms block_00082
theorem block_00083 : blockCheck caseLookup 5312 Case2310.rowBlock00083=true := by decide +kernel
#print axioms block_00083
theorem block_00084 : blockCheck caseLookup 5376 Case2310.rowBlock00084=true := by decide +kernel
#print axioms block_00084
theorem block_00085 : blockCheck caseLookup 5440 Case2310.rowBlock00085=true := by decide +kernel
#print axioms block_00085
theorem block_00086 : blockCheck caseLookup 5504 Case2310.rowBlock00086=true := by decide +kernel
#print axioms block_00086
theorem block_00087 : blockCheck caseLookup 5568 Case2310.rowBlock00087=true := by decide +kernel
#print axioms block_00087
theorem block_00088 : blockCheck caseLookup 5632 Case2310.rowBlock00088=true := by decide +kernel
#print axioms block_00088
theorem block_00089 : blockCheck caseLookup 5696 Case2310.rowBlock00089=true := by decide +kernel
#print axioms block_00089
theorem block_00090 : blockCheck caseLookup 5760 Case2310.rowBlock00090=true := by decide +kernel
#print axioms block_00090
theorem block_00091 : blockCheck caseLookup 5824 Case2310.rowBlock00091=true := by decide +kernel
#print axioms block_00091
theorem block_00092 : blockCheck caseLookup 5888 Case2310.rowBlock00092=true := by decide +kernel
#print axioms block_00092
theorem block_00093 : blockCheck caseLookup 5952 Case2310.rowBlock00093=true := by decide +kernel
#print axioms block_00093
theorem block_00094 : blockCheck caseLookup 6016 Case2310.rowBlock00094=true := by decide +kernel
#print axioms block_00094
theorem block_00095 : blockCheck caseLookup 6080 Case2310.rowBlock00095=true := by decide +kernel
#print axioms block_00095
theorem block_00096 : blockCheck caseLookup 6144 Case2310.rowBlock00096=true := by decide +kernel
#print axioms block_00096
theorem block_00097 : blockCheck caseLookup 6208 Case2310.rowBlock00097=true := by decide +kernel
#print axioms block_00097
theorem block_00098 : blockCheck caseLookup 6272 Case2310.rowBlock00098=true := by decide +kernel
#print axioms block_00098
theorem block_00099 : blockCheck caseLookup 6336 Case2310.rowBlock00099=true := by decide +kernel
#print axioms block_00099
theorem block_00100 : blockCheck caseLookup 6400 Case2310.rowBlock00100=true := by decide +kernel
#print axioms block_00100
theorem block_00101 : blockCheck caseLookup 6464 Case2310.rowBlock00101=true := by decide +kernel
#print axioms block_00101
theorem block_00102 : blockCheck caseLookup 6528 Case2310.rowBlock00102=true := by decide +kernel
#print axioms block_00102
theorem block_00103 : blockCheck caseLookup 6592 Case2310.rowBlock00103=true := by decide +kernel
#print axioms block_00103
theorem block_00104 : blockCheck caseLookup 6656 Case2310.rowBlock00104=true := by decide +kernel
#print axioms block_00104
theorem block_00105 : blockCheck caseLookup 6720 Case2310.rowBlock00105=true := by decide +kernel
#print axioms block_00105
theorem block_00106 : blockCheck caseLookup 6784 Case2310.rowBlock00106=true := by decide +kernel
#print axioms block_00106
theorem block_00107 : blockCheck caseLookup 6848 Case2310.rowBlock00107=true := by decide +kernel
#print axioms block_00107
theorem block_00108 : blockCheck caseLookup 6912 Case2310.rowBlock00108=true := by decide +kernel
#print axioms block_00108
theorem block_00109 : blockCheck caseLookup 6976 Case2310.rowBlock00109=true := by decide +kernel
#print axioms block_00109
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2310.rowBlock b)=true := by
  change b<110 at hb
  by_cases h55 : b<55
  ·
    by_cases h27 : b<27
    ·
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
              change blockCheck caseLookup (64*0) Case2310.rowBlock00000=true
              exact block_00000
            ·
              by_cases h2 : b<2
              ·
                have he : b=1 := by omega
                subst b
                change blockCheck caseLookup (64*1) Case2310.rowBlock00001=true
                exact block_00001
              ·
                have he : b=2 := by omega
                subst b
                change blockCheck caseLookup (64*2) Case2310.rowBlock00002=true
                exact block_00002
          ·
            by_cases h4 : b<4
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck caseLookup (64*3) Case2310.rowBlock00003=true
              exact block_00003
            ·
              by_cases h5 : b<5
              ·
                have he : b=4 := by omega
                subst b
                change blockCheck caseLookup (64*4) Case2310.rowBlock00004=true
                exact block_00004
              ·
                have he : b=5 := by omega
                subst b
                change blockCheck caseLookup (64*5) Case2310.rowBlock00005=true
                exact block_00005
        ·
          by_cases h9 : b<9
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck caseLookup (64*6) Case2310.rowBlock00006=true
              exact block_00006
            ·
              by_cases h8 : b<8
              ·
                have he : b=7 := by omega
                subst b
                change blockCheck caseLookup (64*7) Case2310.rowBlock00007=true
                exact block_00007
              ·
                have he : b=8 := by omega
                subst b
                change blockCheck caseLookup (64*8) Case2310.rowBlock00008=true
                exact block_00008
          ·
            by_cases h11 : b<11
            ·
              by_cases h10 : b<10
              ·
                have he : b=9 := by omega
                subst b
                change blockCheck caseLookup (64*9) Case2310.rowBlock00009=true
                exact block_00009
              ·
                have he : b=10 := by omega
                subst b
                change blockCheck caseLookup (64*10) Case2310.rowBlock00010=true
                exact block_00010
            ·
              by_cases h12 : b<12
              ·
                have he : b=11 := by omega
                subst b
                change blockCheck caseLookup (64*11) Case2310.rowBlock00011=true
                exact block_00011
              ·
                have he : b=12 := by omega
                subst b
                change blockCheck caseLookup (64*12) Case2310.rowBlock00012=true
                exact block_00012
      ·
        by_cases h20 : b<20
        ·
          by_cases h16 : b<16
          ·
            by_cases h14 : b<14
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck caseLookup (64*13) Case2310.rowBlock00013=true
              exact block_00013
            ·
              by_cases h15 : b<15
              ·
                have he : b=14 := by omega
                subst b
                change blockCheck caseLookup (64*14) Case2310.rowBlock00014=true
                exact block_00014
              ·
                have he : b=15 := by omega
                subst b
                change blockCheck caseLookup (64*15) Case2310.rowBlock00015=true
                exact block_00015
          ·
            by_cases h18 : b<18
            ·
              by_cases h17 : b<17
              ·
                have he : b=16 := by omega
                subst b
                change blockCheck caseLookup (64*16) Case2310.rowBlock00016=true
                exact block_00016
              ·
                have he : b=17 := by omega
                subst b
                change blockCheck caseLookup (64*17) Case2310.rowBlock00017=true
                exact block_00017
            ·
              by_cases h19 : b<19
              ·
                have he : b=18 := by omega
                subst b
                change blockCheck caseLookup (64*18) Case2310.rowBlock00018=true
                exact block_00018
              ·
                have he : b=19 := by omega
                subst b
                change blockCheck caseLookup (64*19) Case2310.rowBlock00019=true
                exact block_00019
        ·
          by_cases h23 : b<23
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck caseLookup (64*20) Case2310.rowBlock00020=true
              exact block_00020
            ·
              by_cases h22 : b<22
              ·
                have he : b=21 := by omega
                subst b
                change blockCheck caseLookup (64*21) Case2310.rowBlock00021=true
                exact block_00021
              ·
                have he : b=22 := by omega
                subst b
                change blockCheck caseLookup (64*22) Case2310.rowBlock00022=true
                exact block_00022
          ·
            by_cases h25 : b<25
            ·
              by_cases h24 : b<24
              ·
                have he : b=23 := by omega
                subst b
                change blockCheck caseLookup (64*23) Case2310.rowBlock00023=true
                exact block_00023
              ·
                have he : b=24 := by omega
                subst b
                change blockCheck caseLookup (64*24) Case2310.rowBlock00024=true
                exact block_00024
            ·
              by_cases h26 : b<26
              ·
                have he : b=25 := by omega
                subst b
                change blockCheck caseLookup (64*25) Case2310.rowBlock00025=true
                exact block_00025
              ·
                have he : b=26 := by omega
                subst b
                change blockCheck caseLookup (64*26) Case2310.rowBlock00026=true
                exact block_00026
    ·
      by_cases h41 : b<41
      ·
        by_cases h34 : b<34
        ·
          by_cases h30 : b<30
          ·
            by_cases h28 : b<28
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck caseLookup (64*27) Case2310.rowBlock00027=true
              exact block_00027
            ·
              by_cases h29 : b<29
              ·
                have he : b=28 := by omega
                subst b
                change blockCheck caseLookup (64*28) Case2310.rowBlock00028=true
                exact block_00028
              ·
                have he : b=29 := by omega
                subst b
                change blockCheck caseLookup (64*29) Case2310.rowBlock00029=true
                exact block_00029
          ·
            by_cases h32 : b<32
            ·
              by_cases h31 : b<31
              ·
                have he : b=30 := by omega
                subst b
                change blockCheck caseLookup (64*30) Case2310.rowBlock00030=true
                exact block_00030
              ·
                have he : b=31 := by omega
                subst b
                change blockCheck caseLookup (64*31) Case2310.rowBlock00031=true
                exact block_00031
            ·
              by_cases h33 : b<33
              ·
                have he : b=32 := by omega
                subst b
                change blockCheck caseLookup (64*32) Case2310.rowBlock00032=true
                exact block_00032
              ·
                have he : b=33 := by omega
                subst b
                change blockCheck caseLookup (64*33) Case2310.rowBlock00033=true
                exact block_00033
        ·
          by_cases h37 : b<37
          ·
            by_cases h35 : b<35
            ·
              have he : b=34 := by omega
              subst b
              change blockCheck caseLookup (64*34) Case2310.rowBlock00034=true
              exact block_00034
            ·
              by_cases h36 : b<36
              ·
                have he : b=35 := by omega
                subst b
                change blockCheck caseLookup (64*35) Case2310.rowBlock00035=true
                exact block_00035
              ·
                have he : b=36 := by omega
                subst b
                change blockCheck caseLookup (64*36) Case2310.rowBlock00036=true
                exact block_00036
          ·
            by_cases h39 : b<39
            ·
              by_cases h38 : b<38
              ·
                have he : b=37 := by omega
                subst b
                change blockCheck caseLookup (64*37) Case2310.rowBlock00037=true
                exact block_00037
              ·
                have he : b=38 := by omega
                subst b
                change blockCheck caseLookup (64*38) Case2310.rowBlock00038=true
                exact block_00038
            ·
              by_cases h40 : b<40
              ·
                have he : b=39 := by omega
                subst b
                change blockCheck caseLookup (64*39) Case2310.rowBlock00039=true
                exact block_00039
              ·
                have he : b=40 := by omega
                subst b
                change blockCheck caseLookup (64*40) Case2310.rowBlock00040=true
                exact block_00040
      ·
        by_cases h48 : b<48
        ·
          by_cases h44 : b<44
          ·
            by_cases h42 : b<42
            ·
              have he : b=41 := by omega
              subst b
              change blockCheck caseLookup (64*41) Case2310.rowBlock00041=true
              exact block_00041
            ·
              by_cases h43 : b<43
              ·
                have he : b=42 := by omega
                subst b
                change blockCheck caseLookup (64*42) Case2310.rowBlock00042=true
                exact block_00042
              ·
                have he : b=43 := by omega
                subst b
                change blockCheck caseLookup (64*43) Case2310.rowBlock00043=true
                exact block_00043
          ·
            by_cases h46 : b<46
            ·
              by_cases h45 : b<45
              ·
                have he : b=44 := by omega
                subst b
                change blockCheck caseLookup (64*44) Case2310.rowBlock00044=true
                exact block_00044
              ·
                have he : b=45 := by omega
                subst b
                change blockCheck caseLookup (64*45) Case2310.rowBlock00045=true
                exact block_00045
            ·
              by_cases h47 : b<47
              ·
                have he : b=46 := by omega
                subst b
                change blockCheck caseLookup (64*46) Case2310.rowBlock00046=true
                exact block_00046
              ·
                have he : b=47 := by omega
                subst b
                change blockCheck caseLookup (64*47) Case2310.rowBlock00047=true
                exact block_00047
        ·
          by_cases h51 : b<51
          ·
            by_cases h49 : b<49
            ·
              have he : b=48 := by omega
              subst b
              change blockCheck caseLookup (64*48) Case2310.rowBlock00048=true
              exact block_00048
            ·
              by_cases h50 : b<50
              ·
                have he : b=49 := by omega
                subst b
                change blockCheck caseLookup (64*49) Case2310.rowBlock00049=true
                exact block_00049
              ·
                have he : b=50 := by omega
                subst b
                change blockCheck caseLookup (64*50) Case2310.rowBlock00050=true
                exact block_00050
          ·
            by_cases h53 : b<53
            ·
              by_cases h52 : b<52
              ·
                have he : b=51 := by omega
                subst b
                change blockCheck caseLookup (64*51) Case2310.rowBlock00051=true
                exact block_00051
              ·
                have he : b=52 := by omega
                subst b
                change blockCheck caseLookup (64*52) Case2310.rowBlock00052=true
                exact block_00052
            ·
              by_cases h54 : b<54
              ·
                have he : b=53 := by omega
                subst b
                change blockCheck caseLookup (64*53) Case2310.rowBlock00053=true
                exact block_00053
              ·
                have he : b=54 := by omega
                subst b
                change blockCheck caseLookup (64*54) Case2310.rowBlock00054=true
                exact block_00054
  ·
    by_cases h82 : b<82
    ·
      by_cases h68 : b<68
      ·
        by_cases h61 : b<61
        ·
          by_cases h58 : b<58
          ·
            by_cases h56 : b<56
            ·
              have he : b=55 := by omega
              subst b
              change blockCheck caseLookup (64*55) Case2310.rowBlock00055=true
              exact block_00055
            ·
              by_cases h57 : b<57
              ·
                have he : b=56 := by omega
                subst b
                change blockCheck caseLookup (64*56) Case2310.rowBlock00056=true
                exact block_00056
              ·
                have he : b=57 := by omega
                subst b
                change blockCheck caseLookup (64*57) Case2310.rowBlock00057=true
                exact block_00057
          ·
            by_cases h59 : b<59
            ·
              have he : b=58 := by omega
              subst b
              change blockCheck caseLookup (64*58) Case2310.rowBlock00058=true
              exact block_00058
            ·
              by_cases h60 : b<60
              ·
                have he : b=59 := by omega
                subst b
                change blockCheck caseLookup (64*59) Case2310.rowBlock00059=true
                exact block_00059
              ·
                have he : b=60 := by omega
                subst b
                change blockCheck caseLookup (64*60) Case2310.rowBlock00060=true
                exact block_00060
        ·
          by_cases h64 : b<64
          ·
            by_cases h62 : b<62
            ·
              have he : b=61 := by omega
              subst b
              change blockCheck caseLookup (64*61) Case2310.rowBlock00061=true
              exact block_00061
            ·
              by_cases h63 : b<63
              ·
                have he : b=62 := by omega
                subst b
                change blockCheck caseLookup (64*62) Case2310.rowBlock00062=true
                exact block_00062
              ·
                have he : b=63 := by omega
                subst b
                change blockCheck caseLookup (64*63) Case2310.rowBlock00063=true
                exact block_00063
          ·
            by_cases h66 : b<66
            ·
              by_cases h65 : b<65
              ·
                have he : b=64 := by omega
                subst b
                change blockCheck caseLookup (64*64) Case2310.rowBlock00064=true
                exact block_00064
              ·
                have he : b=65 := by omega
                subst b
                change blockCheck caseLookup (64*65) Case2310.rowBlock00065=true
                exact block_00065
            ·
              by_cases h67 : b<67
              ·
                have he : b=66 := by omega
                subst b
                change blockCheck caseLookup (64*66) Case2310.rowBlock00066=true
                exact block_00066
              ·
                have he : b=67 := by omega
                subst b
                change blockCheck caseLookup (64*67) Case2310.rowBlock00067=true
                exact block_00067
      ·
        by_cases h75 : b<75
        ·
          by_cases h71 : b<71
          ·
            by_cases h69 : b<69
            ·
              have he : b=68 := by omega
              subst b
              change blockCheck caseLookup (64*68) Case2310.rowBlock00068=true
              exact block_00068
            ·
              by_cases h70 : b<70
              ·
                have he : b=69 := by omega
                subst b
                change blockCheck caseLookup (64*69) Case2310.rowBlock00069=true
                exact block_00069
              ·
                have he : b=70 := by omega
                subst b
                change blockCheck caseLookup (64*70) Case2310.rowBlock00070=true
                exact block_00070
          ·
            by_cases h73 : b<73
            ·
              by_cases h72 : b<72
              ·
                have he : b=71 := by omega
                subst b
                change blockCheck caseLookup (64*71) Case2310.rowBlock00071=true
                exact block_00071
              ·
                have he : b=72 := by omega
                subst b
                change blockCheck caseLookup (64*72) Case2310.rowBlock00072=true
                exact block_00072
            ·
              by_cases h74 : b<74
              ·
                have he : b=73 := by omega
                subst b
                change blockCheck caseLookup (64*73) Case2310.rowBlock00073=true
                exact block_00073
              ·
                have he : b=74 := by omega
                subst b
                change blockCheck caseLookup (64*74) Case2310.rowBlock00074=true
                exact block_00074
        ·
          by_cases h78 : b<78
          ·
            by_cases h76 : b<76
            ·
              have he : b=75 := by omega
              subst b
              change blockCheck caseLookup (64*75) Case2310.rowBlock00075=true
              exact block_00075
            ·
              by_cases h77 : b<77
              ·
                have he : b=76 := by omega
                subst b
                change blockCheck caseLookup (64*76) Case2310.rowBlock00076=true
                exact block_00076
              ·
                have he : b=77 := by omega
                subst b
                change blockCheck caseLookup (64*77) Case2310.rowBlock00077=true
                exact block_00077
          ·
            by_cases h80 : b<80
            ·
              by_cases h79 : b<79
              ·
                have he : b=78 := by omega
                subst b
                change blockCheck caseLookup (64*78) Case2310.rowBlock00078=true
                exact block_00078
              ·
                have he : b=79 := by omega
                subst b
                change blockCheck caseLookup (64*79) Case2310.rowBlock00079=true
                exact block_00079
            ·
              by_cases h81 : b<81
              ·
                have he : b=80 := by omega
                subst b
                change blockCheck caseLookup (64*80) Case2310.rowBlock00080=true
                exact block_00080
              ·
                have he : b=81 := by omega
                subst b
                change blockCheck caseLookup (64*81) Case2310.rowBlock00081=true
                exact block_00081
    ·
      by_cases h96 : b<96
      ·
        by_cases h89 : b<89
        ·
          by_cases h85 : b<85
          ·
            by_cases h83 : b<83
            ·
              have he : b=82 := by omega
              subst b
              change blockCheck caseLookup (64*82) Case2310.rowBlock00082=true
              exact block_00082
            ·
              by_cases h84 : b<84
              ·
                have he : b=83 := by omega
                subst b
                change blockCheck caseLookup (64*83) Case2310.rowBlock00083=true
                exact block_00083
              ·
                have he : b=84 := by omega
                subst b
                change blockCheck caseLookup (64*84) Case2310.rowBlock00084=true
                exact block_00084
          ·
            by_cases h87 : b<87
            ·
              by_cases h86 : b<86
              ·
                have he : b=85 := by omega
                subst b
                change blockCheck caseLookup (64*85) Case2310.rowBlock00085=true
                exact block_00085
              ·
                have he : b=86 := by omega
                subst b
                change blockCheck caseLookup (64*86) Case2310.rowBlock00086=true
                exact block_00086
            ·
              by_cases h88 : b<88
              ·
                have he : b=87 := by omega
                subst b
                change blockCheck caseLookup (64*87) Case2310.rowBlock00087=true
                exact block_00087
              ·
                have he : b=88 := by omega
                subst b
                change blockCheck caseLookup (64*88) Case2310.rowBlock00088=true
                exact block_00088
        ·
          by_cases h92 : b<92
          ·
            by_cases h90 : b<90
            ·
              have he : b=89 := by omega
              subst b
              change blockCheck caseLookup (64*89) Case2310.rowBlock00089=true
              exact block_00089
            ·
              by_cases h91 : b<91
              ·
                have he : b=90 := by omega
                subst b
                change blockCheck caseLookup (64*90) Case2310.rowBlock00090=true
                exact block_00090
              ·
                have he : b=91 := by omega
                subst b
                change blockCheck caseLookup (64*91) Case2310.rowBlock00091=true
                exact block_00091
          ·
            by_cases h94 : b<94
            ·
              by_cases h93 : b<93
              ·
                have he : b=92 := by omega
                subst b
                change blockCheck caseLookup (64*92) Case2310.rowBlock00092=true
                exact block_00092
              ·
                have he : b=93 := by omega
                subst b
                change blockCheck caseLookup (64*93) Case2310.rowBlock00093=true
                exact block_00093
            ·
              by_cases h95 : b<95
              ·
                have he : b=94 := by omega
                subst b
                change blockCheck caseLookup (64*94) Case2310.rowBlock00094=true
                exact block_00094
              ·
                have he : b=95 := by omega
                subst b
                change blockCheck caseLookup (64*95) Case2310.rowBlock00095=true
                exact block_00095
      ·
        by_cases h103 : b<103
        ·
          by_cases h99 : b<99
          ·
            by_cases h97 : b<97
            ·
              have he : b=96 := by omega
              subst b
              change blockCheck caseLookup (64*96) Case2310.rowBlock00096=true
              exact block_00096
            ·
              by_cases h98 : b<98
              ·
                have he : b=97 := by omega
                subst b
                change blockCheck caseLookup (64*97) Case2310.rowBlock00097=true
                exact block_00097
              ·
                have he : b=98 := by omega
                subst b
                change blockCheck caseLookup (64*98) Case2310.rowBlock00098=true
                exact block_00098
          ·
            by_cases h101 : b<101
            ·
              by_cases h100 : b<100
              ·
                have he : b=99 := by omega
                subst b
                change blockCheck caseLookup (64*99) Case2310.rowBlock00099=true
                exact block_00099
              ·
                have he : b=100 := by omega
                subst b
                change blockCheck caseLookup (64*100) Case2310.rowBlock00100=true
                exact block_00100
            ·
              by_cases h102 : b<102
              ·
                have he : b=101 := by omega
                subst b
                change blockCheck caseLookup (64*101) Case2310.rowBlock00101=true
                exact block_00101
              ·
                have he : b=102 := by omega
                subst b
                change blockCheck caseLookup (64*102) Case2310.rowBlock00102=true
                exact block_00102
        ·
          by_cases h106 : b<106
          ·
            by_cases h104 : b<104
            ·
              have he : b=103 := by omega
              subst b
              change blockCheck caseLookup (64*103) Case2310.rowBlock00103=true
              exact block_00103
            ·
              by_cases h105 : b<105
              ·
                have he : b=104 := by omega
                subst b
                change blockCheck caseLookup (64*104) Case2310.rowBlock00104=true
                exact block_00104
              ·
                have he : b=105 := by omega
                subst b
                change blockCheck caseLookup (64*105) Case2310.rowBlock00105=true
                exact block_00105
          ·
            by_cases h108 : b<108
            ·
              by_cases h107 : b<107
              ·
                have he : b=106 := by omega
                subst b
                change blockCheck caseLookup (64*106) Case2310.rowBlock00106=true
                exact block_00106
              ·
                have he : b=107 := by omega
                subst b
                change blockCheck caseLookup (64*107) Case2310.rowBlock00107=true
                exact block_00107
            ·
              by_cases h109 : b<109
              ·
                have he : b=108 := by omega
                subst b
                change blockCheck caseLookup (64*108) Case2310.rowBlock00108=true
                exact block_00108
              ·
                have he : b=109 := by omega
                subst b
                change blockCheck caseLookup (64*109) Case2310.rowBlock00109=true
                exact block_00109
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2310.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2310.nodeCount Case2310.getRow Case2310.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2310.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2310.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2310.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2310
namespace TanukiP62.OutputGraphBranchCover.SplitCase2311
open ConcreteNumeric PayloadRows
def caseLookup : BranchLookup := makeCaseLookup Case2311.nodeCount Case2311.getRow Case2311.getWeight
theorem root_bound : Case2311.rootIndex<caseLookup.nodeCount := by decide +kernel
#print axioms root_bound
theorem root_depth : (caseLookup.node Case2311.rootIndex).depth=0 := by decide +kernel
#print axioms root_depth
theorem root_span : caseLookup.spanIndex Case2311.rootIndex=0 := by decide +kernel
#print axioms root_span
theorem root_stabilizer : caseLookup.stabilizerMask Case2311.rootIndex=63 := by decide +kernel
#print axioms root_stabilizer
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case2311.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case2311.rowBlock=true := by decide +kernel
#print axioms block_sizes_check
theorem block_00000 : blockCheck caseLookup 0 Case2311.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case2311.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case2311.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case2311.rowBlock b)=true := by
  change b<3 at hb
  by_cases h1 : b<1
  ·
    have he : b=0 := by omega
    subst b
    change blockCheck caseLookup (64*0) Case2311.rowBlock00000=true
    exact block_00000
  ·
    by_cases h2 : b<2
    ·
      have he : b=1 := by omega
      subst b
      change blockCheck caseLookup (64*1) Case2311.rowBlock00001=true
      exact block_00001
    ·
      have he : b=2 := by omega
      subst b
      change blockCheck caseLookup (64*2) Case2311.rowBlock00002=true
      exact block_00002
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case2311.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms rows_checked
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case2311.nodeCount Case2311.getRow Case2311.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case2311.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
abbrev representative := TanukiP62.OutputGraphBranchCover.AcceptedCase2311.representative
theorem no_ordered_weight_graph : ¬∃ F : Coeff →ₗ[F2] Packed,
    Necessary (fun q => representative.orderedWeights[q.val]!) F := by
  have he : (fun q : Fin 256 => representative.orderedWeights[q.val]!)=caseWeights caseLookup := by
    funext q
    exact (TanukiP62.OutputGraphBranchCover.AcceptedCase2311.weight_binding q).symm
  rw [he]
  exact no_embedding
#print axioms no_ordered_weight_graph
end TanukiP62.OutputGraphBranchCover.SplitCase2311
end
