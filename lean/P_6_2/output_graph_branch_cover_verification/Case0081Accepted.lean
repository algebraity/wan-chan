import P_6_2.output_graph_branch_cover_verification.Case0081Rows000
import P_6_2.output_graph_branch_cover_verification.Case0081Rows001
import P_6_2.output_graph_branch_cover_verification.Case0081Rows002
import P_6_2.output_graph_branch_cover_verification.Case0081Rows003
import P_6_2.output_graph_branch_cover_verification.Case0081Rows004
import P_6_2.output_graph_branch_cover_verification.Case0081Rows005
import P_6_2.output_graph_branch_cover_verification.Case0081Rows006
import P_6_2.output_graph_branch_cover_verification.Case0081Rows007
import P_6_2.output_graph_branch_cover_verification.Case0081Rows008
namespace TanukiP62.OutputGraphBranchCover.AcceptedCase0081
open PayloadRows
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case0081.rowBlock b)=true := by
  change b<272 at hb
  by_cases h136 : b<136
  ·
    by_cases h68 : b<68
    ·
      by_cases h34 : b<34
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
                  change blockCheck caseLookup (64*0) Case0081.rowBlock00000=true
                  exact block_00000
                ·
                  have he : b=1 := by omega
                  subst b
                  change blockCheck caseLookup (64*1) Case0081.rowBlock00001=true
                  exact block_00001
              ·
                by_cases h3 : b<3
                ·
                  have he : b=2 := by omega
                  subst b
                  change blockCheck caseLookup (64*2) Case0081.rowBlock00002=true
                  exact block_00002
                ·
                  have he : b=3 := by omega
                  subst b
                  change blockCheck caseLookup (64*3) Case0081.rowBlock00003=true
                  exact block_00003
            ·
              by_cases h6 : b<6
              ·
                by_cases h5 : b<5
                ·
                  have he : b=4 := by omega
                  subst b
                  change blockCheck caseLookup (64*4) Case0081.rowBlock00004=true
                  exact block_00004
                ·
                  have he : b=5 := by omega
                  subst b
                  change blockCheck caseLookup (64*5) Case0081.rowBlock00005=true
                  exact block_00005
              ·
                by_cases h7 : b<7
                ·
                  have he : b=6 := by omega
                  subst b
                  change blockCheck caseLookup (64*6) Case0081.rowBlock00006=true
                  exact block_00006
                ·
                  have he : b=7 := by omega
                  subst b
                  change blockCheck caseLookup (64*7) Case0081.rowBlock00007=true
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
                  change blockCheck caseLookup (64*8) Case0081.rowBlock00008=true
                  exact block_00008
                ·
                  have he : b=9 := by omega
                  subst b
                  change blockCheck caseLookup (64*9) Case0081.rowBlock00009=true
                  exact block_00009
              ·
                by_cases h11 : b<11
                ·
                  have he : b=10 := by omega
                  subst b
                  change blockCheck caseLookup (64*10) Case0081.rowBlock00010=true
                  exact block_00010
                ·
                  have he : b=11 := by omega
                  subst b
                  change blockCheck caseLookup (64*11) Case0081.rowBlock00011=true
                  exact block_00011
            ·
              by_cases h14 : b<14
              ·
                by_cases h13 : b<13
                ·
                  have he : b=12 := by omega
                  subst b
                  change blockCheck caseLookup (64*12) Case0081.rowBlock00012=true
                  exact block_00012
                ·
                  have he : b=13 := by omega
                  subst b
                  change blockCheck caseLookup (64*13) Case0081.rowBlock00013=true
                  exact block_00013
              ·
                by_cases h15 : b<15
                ·
                  have he : b=14 := by omega
                  subst b
                  change blockCheck caseLookup (64*14) Case0081.rowBlock00014=true
                  exact block_00014
                ·
                  by_cases h16 : b<16
                  ·
                    have he : b=15 := by omega
                    subst b
                    change blockCheck caseLookup (64*15) Case0081.rowBlock00015=true
                    exact block_00015
                  ·
                    have he : b=16 := by omega
                    subst b
                    change blockCheck caseLookup (64*16) Case0081.rowBlock00016=true
                    exact block_00016
        ·
          by_cases h25 : b<25
          ·
            by_cases h21 : b<21
            ·
              by_cases h19 : b<19
              ·
                by_cases h18 : b<18
                ·
                  have he : b=17 := by omega
                  subst b
                  change blockCheck caseLookup (64*17) Case0081.rowBlock00017=true
                  exact block_00017
                ·
                  have he : b=18 := by omega
                  subst b
                  change blockCheck caseLookup (64*18) Case0081.rowBlock00018=true
                  exact block_00018
              ·
                by_cases h20 : b<20
                ·
                  have he : b=19 := by omega
                  subst b
                  change blockCheck caseLookup (64*19) Case0081.rowBlock00019=true
                  exact block_00019
                ·
                  have he : b=20 := by omega
                  subst b
                  change blockCheck caseLookup (64*20) Case0081.rowBlock00020=true
                  exact block_00020
            ·
              by_cases h23 : b<23
              ·
                by_cases h22 : b<22
                ·
                  have he : b=21 := by omega
                  subst b
                  change blockCheck caseLookup (64*21) Case0081.rowBlock00021=true
                  exact block_00021
                ·
                  have he : b=22 := by omega
                  subst b
                  change blockCheck caseLookup (64*22) Case0081.rowBlock00022=true
                  exact block_00022
              ·
                by_cases h24 : b<24
                ·
                  have he : b=23 := by omega
                  subst b
                  change blockCheck caseLookup (64*23) Case0081.rowBlock00023=true
                  exact block_00023
                ·
                  have he : b=24 := by omega
                  subst b
                  change blockCheck caseLookup (64*24) Case0081.rowBlock00024=true
                  exact block_00024
          ·
            by_cases h29 : b<29
            ·
              by_cases h27 : b<27
              ·
                by_cases h26 : b<26
                ·
                  have he : b=25 := by omega
                  subst b
                  change blockCheck caseLookup (64*25) Case0081.rowBlock00025=true
                  exact block_00025
                ·
                  have he : b=26 := by omega
                  subst b
                  change blockCheck caseLookup (64*26) Case0081.rowBlock00026=true
                  exact block_00026
              ·
                by_cases h28 : b<28
                ·
                  have he : b=27 := by omega
                  subst b
                  change blockCheck caseLookup (64*27) Case0081.rowBlock00027=true
                  exact block_00027
                ·
                  have he : b=28 := by omega
                  subst b
                  change blockCheck caseLookup (64*28) Case0081.rowBlock00028=true
                  exact block_00028
            ·
              by_cases h31 : b<31
              ·
                by_cases h30 : b<30
                ·
                  have he : b=29 := by omega
                  subst b
                  change blockCheck caseLookup (64*29) Case0081.rowBlock00029=true
                  exact block_00029
                ·
                  have he : b=30 := by omega
                  subst b
                  change blockCheck caseLookup (64*30) Case0081.rowBlock00030=true
                  exact block_00030
              ·
                by_cases h32 : b<32
                ·
                  have he : b=31 := by omega
                  subst b
                  change blockCheck caseLookup (64*31) Case0081.rowBlock00031=true
                  exact block_00031
                ·
                  by_cases h33 : b<33
                  ·
                    have he : b=32 := by omega
                    subst b
                    change blockCheck caseLookup (64*32) Case0081.rowBlock00032=true
                    exact block_00032
                  ·
                    have he : b=33 := by omega
                    subst b
                    change blockCheck caseLookup (64*33) Case0081.rowBlock00033=true
                    exact block_00033
      ·
        by_cases h51 : b<51
        ·
          by_cases h42 : b<42
          ·
            by_cases h38 : b<38
            ·
              by_cases h36 : b<36
              ·
                by_cases h35 : b<35
                ·
                  have he : b=34 := by omega
                  subst b
                  change blockCheck caseLookup (64*34) Case0081.rowBlock00034=true
                  exact block_00034
                ·
                  have he : b=35 := by omega
                  subst b
                  change blockCheck caseLookup (64*35) Case0081.rowBlock00035=true
                  exact block_00035
              ·
                by_cases h37 : b<37
                ·
                  have he : b=36 := by omega
                  subst b
                  change blockCheck caseLookup (64*36) Case0081.rowBlock00036=true
                  exact block_00036
                ·
                  have he : b=37 := by omega
                  subst b
                  change blockCheck caseLookup (64*37) Case0081.rowBlock00037=true
                  exact block_00037
            ·
              by_cases h40 : b<40
              ·
                by_cases h39 : b<39
                ·
                  have he : b=38 := by omega
                  subst b
                  change blockCheck caseLookup (64*38) Case0081.rowBlock00038=true
                  exact block_00038
                ·
                  have he : b=39 := by omega
                  subst b
                  change blockCheck caseLookup (64*39) Case0081.rowBlock00039=true
                  exact block_00039
              ·
                by_cases h41 : b<41
                ·
                  have he : b=40 := by omega
                  subst b
                  change blockCheck caseLookup (64*40) Case0081.rowBlock00040=true
                  exact block_00040
                ·
                  have he : b=41 := by omega
                  subst b
                  change blockCheck caseLookup (64*41) Case0081.rowBlock00041=true
                  exact block_00041
          ·
            by_cases h46 : b<46
            ·
              by_cases h44 : b<44
              ·
                by_cases h43 : b<43
                ·
                  have he : b=42 := by omega
                  subst b
                  change blockCheck caseLookup (64*42) Case0081.rowBlock00042=true
                  exact block_00042
                ·
                  have he : b=43 := by omega
                  subst b
                  change blockCheck caseLookup (64*43) Case0081.rowBlock00043=true
                  exact block_00043
              ·
                by_cases h45 : b<45
                ·
                  have he : b=44 := by omega
                  subst b
                  change blockCheck caseLookup (64*44) Case0081.rowBlock00044=true
                  exact block_00044
                ·
                  have he : b=45 := by omega
                  subst b
                  change blockCheck caseLookup (64*45) Case0081.rowBlock00045=true
                  exact block_00045
            ·
              by_cases h48 : b<48
              ·
                by_cases h47 : b<47
                ·
                  have he : b=46 := by omega
                  subst b
                  change blockCheck caseLookup (64*46) Case0081.rowBlock00046=true
                  exact block_00046
                ·
                  have he : b=47 := by omega
                  subst b
                  change blockCheck caseLookup (64*47) Case0081.rowBlock00047=true
                  exact block_00047
              ·
                by_cases h49 : b<49
                ·
                  have he : b=48 := by omega
                  subst b
                  change blockCheck caseLookup (64*48) Case0081.rowBlock00048=true
                  exact block_00048
                ·
                  by_cases h50 : b<50
                  ·
                    have he : b=49 := by omega
                    subst b
                    change blockCheck caseLookup (64*49) Case0081.rowBlock00049=true
                    exact block_00049
                  ·
                    have he : b=50 := by omega
                    subst b
                    change blockCheck caseLookup (64*50) Case0081.rowBlock00050=true
                    exact block_00050
        ·
          by_cases h59 : b<59
          ·
            by_cases h55 : b<55
            ·
              by_cases h53 : b<53
              ·
                by_cases h52 : b<52
                ·
                  have he : b=51 := by omega
                  subst b
                  change blockCheck caseLookup (64*51) Case0081.rowBlock00051=true
                  exact block_00051
                ·
                  have he : b=52 := by omega
                  subst b
                  change blockCheck caseLookup (64*52) Case0081.rowBlock00052=true
                  exact block_00052
              ·
                by_cases h54 : b<54
                ·
                  have he : b=53 := by omega
                  subst b
                  change blockCheck caseLookup (64*53) Case0081.rowBlock00053=true
                  exact block_00053
                ·
                  have he : b=54 := by omega
                  subst b
                  change blockCheck caseLookup (64*54) Case0081.rowBlock00054=true
                  exact block_00054
            ·
              by_cases h57 : b<57
              ·
                by_cases h56 : b<56
                ·
                  have he : b=55 := by omega
                  subst b
                  change blockCheck caseLookup (64*55) Case0081.rowBlock00055=true
                  exact block_00055
                ·
                  have he : b=56 := by omega
                  subst b
                  change blockCheck caseLookup (64*56) Case0081.rowBlock00056=true
                  exact block_00056
              ·
                by_cases h58 : b<58
                ·
                  have he : b=57 := by omega
                  subst b
                  change blockCheck caseLookup (64*57) Case0081.rowBlock00057=true
                  exact block_00057
                ·
                  have he : b=58 := by omega
                  subst b
                  change blockCheck caseLookup (64*58) Case0081.rowBlock00058=true
                  exact block_00058
          ·
            by_cases h63 : b<63
            ·
              by_cases h61 : b<61
              ·
                by_cases h60 : b<60
                ·
                  have he : b=59 := by omega
                  subst b
                  change blockCheck caseLookup (64*59) Case0081.rowBlock00059=true
                  exact block_00059
                ·
                  have he : b=60 := by omega
                  subst b
                  change blockCheck caseLookup (64*60) Case0081.rowBlock00060=true
                  exact block_00060
              ·
                by_cases h62 : b<62
                ·
                  have he : b=61 := by omega
                  subst b
                  change blockCheck caseLookup (64*61) Case0081.rowBlock00061=true
                  exact block_00061
                ·
                  have he : b=62 := by omega
                  subst b
                  change blockCheck caseLookup (64*62) Case0081.rowBlock00062=true
                  exact block_00062
            ·
              by_cases h65 : b<65
              ·
                by_cases h64 : b<64
                ·
                  have he : b=63 := by omega
                  subst b
                  change blockCheck caseLookup (64*63) Case0081.rowBlock00063=true
                  exact block_00063
                ·
                  have he : b=64 := by omega
                  subst b
                  change blockCheck caseLookup (64*64) Case0081.rowBlock00064=true
                  exact block_00064
              ·
                by_cases h66 : b<66
                ·
                  have he : b=65 := by omega
                  subst b
                  change blockCheck caseLookup (64*65) Case0081.rowBlock00065=true
                  exact block_00065
                ·
                  by_cases h67 : b<67
                  ·
                    have he : b=66 := by omega
                    subst b
                    change blockCheck caseLookup (64*66) Case0081.rowBlock00066=true
                    exact block_00066
                  ·
                    have he : b=67 := by omega
                    subst b
                    change blockCheck caseLookup (64*67) Case0081.rowBlock00067=true
                    exact block_00067
    ·
      by_cases h102 : b<102
      ·
        by_cases h85 : b<85
        ·
          by_cases h76 : b<76
          ·
            by_cases h72 : b<72
            ·
              by_cases h70 : b<70
              ·
                by_cases h69 : b<69
                ·
                  have he : b=68 := by omega
                  subst b
                  change blockCheck caseLookup (64*68) Case0081.rowBlock00068=true
                  exact block_00068
                ·
                  have he : b=69 := by omega
                  subst b
                  change blockCheck caseLookup (64*69) Case0081.rowBlock00069=true
                  exact block_00069
              ·
                by_cases h71 : b<71
                ·
                  have he : b=70 := by omega
                  subst b
                  change blockCheck caseLookup (64*70) Case0081.rowBlock00070=true
                  exact block_00070
                ·
                  have he : b=71 := by omega
                  subst b
                  change blockCheck caseLookup (64*71) Case0081.rowBlock00071=true
                  exact block_00071
            ·
              by_cases h74 : b<74
              ·
                by_cases h73 : b<73
                ·
                  have he : b=72 := by omega
                  subst b
                  change blockCheck caseLookup (64*72) Case0081.rowBlock00072=true
                  exact block_00072
                ·
                  have he : b=73 := by omega
                  subst b
                  change blockCheck caseLookup (64*73) Case0081.rowBlock00073=true
                  exact block_00073
              ·
                by_cases h75 : b<75
                ·
                  have he : b=74 := by omega
                  subst b
                  change blockCheck caseLookup (64*74) Case0081.rowBlock00074=true
                  exact block_00074
                ·
                  have he : b=75 := by omega
                  subst b
                  change blockCheck caseLookup (64*75) Case0081.rowBlock00075=true
                  exact block_00075
          ·
            by_cases h80 : b<80
            ·
              by_cases h78 : b<78
              ·
                by_cases h77 : b<77
                ·
                  have he : b=76 := by omega
                  subst b
                  change blockCheck caseLookup (64*76) Case0081.rowBlock00076=true
                  exact block_00076
                ·
                  have he : b=77 := by omega
                  subst b
                  change blockCheck caseLookup (64*77) Case0081.rowBlock00077=true
                  exact block_00077
              ·
                by_cases h79 : b<79
                ·
                  have he : b=78 := by omega
                  subst b
                  change blockCheck caseLookup (64*78) Case0081.rowBlock00078=true
                  exact block_00078
                ·
                  have he : b=79 := by omega
                  subst b
                  change blockCheck caseLookup (64*79) Case0081.rowBlock00079=true
                  exact block_00079
            ·
              by_cases h82 : b<82
              ·
                by_cases h81 : b<81
                ·
                  have he : b=80 := by omega
                  subst b
                  change blockCheck caseLookup (64*80) Case0081.rowBlock00080=true
                  exact block_00080
                ·
                  have he : b=81 := by omega
                  subst b
                  change blockCheck caseLookup (64*81) Case0081.rowBlock00081=true
                  exact block_00081
              ·
                by_cases h83 : b<83
                ·
                  have he : b=82 := by omega
                  subst b
                  change blockCheck caseLookup (64*82) Case0081.rowBlock00082=true
                  exact block_00082
                ·
                  by_cases h84 : b<84
                  ·
                    have he : b=83 := by omega
                    subst b
                    change blockCheck caseLookup (64*83) Case0081.rowBlock00083=true
                    exact block_00083
                  ·
                    have he : b=84 := by omega
                    subst b
                    change blockCheck caseLookup (64*84) Case0081.rowBlock00084=true
                    exact block_00084
        ·
          by_cases h93 : b<93
          ·
            by_cases h89 : b<89
            ·
              by_cases h87 : b<87
              ·
                by_cases h86 : b<86
                ·
                  have he : b=85 := by omega
                  subst b
                  change blockCheck caseLookup (64*85) Case0081.rowBlock00085=true
                  exact block_00085
                ·
                  have he : b=86 := by omega
                  subst b
                  change blockCheck caseLookup (64*86) Case0081.rowBlock00086=true
                  exact block_00086
              ·
                by_cases h88 : b<88
                ·
                  have he : b=87 := by omega
                  subst b
                  change blockCheck caseLookup (64*87) Case0081.rowBlock00087=true
                  exact block_00087
                ·
                  have he : b=88 := by omega
                  subst b
                  change blockCheck caseLookup (64*88) Case0081.rowBlock00088=true
                  exact block_00088
            ·
              by_cases h91 : b<91
              ·
                by_cases h90 : b<90
                ·
                  have he : b=89 := by omega
                  subst b
                  change blockCheck caseLookup (64*89) Case0081.rowBlock00089=true
                  exact block_00089
                ·
                  have he : b=90 := by omega
                  subst b
                  change blockCheck caseLookup (64*90) Case0081.rowBlock00090=true
                  exact block_00090
              ·
                by_cases h92 : b<92
                ·
                  have he : b=91 := by omega
                  subst b
                  change blockCheck caseLookup (64*91) Case0081.rowBlock00091=true
                  exact block_00091
                ·
                  have he : b=92 := by omega
                  subst b
                  change blockCheck caseLookup (64*92) Case0081.rowBlock00092=true
                  exact block_00092
          ·
            by_cases h97 : b<97
            ·
              by_cases h95 : b<95
              ·
                by_cases h94 : b<94
                ·
                  have he : b=93 := by omega
                  subst b
                  change blockCheck caseLookup (64*93) Case0081.rowBlock00093=true
                  exact block_00093
                ·
                  have he : b=94 := by omega
                  subst b
                  change blockCheck caseLookup (64*94) Case0081.rowBlock00094=true
                  exact block_00094
              ·
                by_cases h96 : b<96
                ·
                  have he : b=95 := by omega
                  subst b
                  change blockCheck caseLookup (64*95) Case0081.rowBlock00095=true
                  exact block_00095
                ·
                  have he : b=96 := by omega
                  subst b
                  change blockCheck caseLookup (64*96) Case0081.rowBlock00096=true
                  exact block_00096
            ·
              by_cases h99 : b<99
              ·
                by_cases h98 : b<98
                ·
                  have he : b=97 := by omega
                  subst b
                  change blockCheck caseLookup (64*97) Case0081.rowBlock00097=true
                  exact block_00097
                ·
                  have he : b=98 := by omega
                  subst b
                  change blockCheck caseLookup (64*98) Case0081.rowBlock00098=true
                  exact block_00098
              ·
                by_cases h100 : b<100
                ·
                  have he : b=99 := by omega
                  subst b
                  change blockCheck caseLookup (64*99) Case0081.rowBlock00099=true
                  exact block_00099
                ·
                  by_cases h101 : b<101
                  ·
                    have he : b=100 := by omega
                    subst b
                    change blockCheck caseLookup (64*100) Case0081.rowBlock00100=true
                    exact block_00100
                  ·
                    have he : b=101 := by omega
                    subst b
                    change blockCheck caseLookup (64*101) Case0081.rowBlock00101=true
                    exact block_00101
      ·
        by_cases h119 : b<119
        ·
          by_cases h110 : b<110
          ·
            by_cases h106 : b<106
            ·
              by_cases h104 : b<104
              ·
                by_cases h103 : b<103
                ·
                  have he : b=102 := by omega
                  subst b
                  change blockCheck caseLookup (64*102) Case0081.rowBlock00102=true
                  exact block_00102
                ·
                  have he : b=103 := by omega
                  subst b
                  change blockCheck caseLookup (64*103) Case0081.rowBlock00103=true
                  exact block_00103
              ·
                by_cases h105 : b<105
                ·
                  have he : b=104 := by omega
                  subst b
                  change blockCheck caseLookup (64*104) Case0081.rowBlock00104=true
                  exact block_00104
                ·
                  have he : b=105 := by omega
                  subst b
                  change blockCheck caseLookup (64*105) Case0081.rowBlock00105=true
                  exact block_00105
            ·
              by_cases h108 : b<108
              ·
                by_cases h107 : b<107
                ·
                  have he : b=106 := by omega
                  subst b
                  change blockCheck caseLookup (64*106) Case0081.rowBlock00106=true
                  exact block_00106
                ·
                  have he : b=107 := by omega
                  subst b
                  change blockCheck caseLookup (64*107) Case0081.rowBlock00107=true
                  exact block_00107
              ·
                by_cases h109 : b<109
                ·
                  have he : b=108 := by omega
                  subst b
                  change blockCheck caseLookup (64*108) Case0081.rowBlock00108=true
                  exact block_00108
                ·
                  have he : b=109 := by omega
                  subst b
                  change blockCheck caseLookup (64*109) Case0081.rowBlock00109=true
                  exact block_00109
          ·
            by_cases h114 : b<114
            ·
              by_cases h112 : b<112
              ·
                by_cases h111 : b<111
                ·
                  have he : b=110 := by omega
                  subst b
                  change blockCheck caseLookup (64*110) Case0081.rowBlock00110=true
                  exact block_00110
                ·
                  have he : b=111 := by omega
                  subst b
                  change blockCheck caseLookup (64*111) Case0081.rowBlock00111=true
                  exact block_00111
              ·
                by_cases h113 : b<113
                ·
                  have he : b=112 := by omega
                  subst b
                  change blockCheck caseLookup (64*112) Case0081.rowBlock00112=true
                  exact block_00112
                ·
                  have he : b=113 := by omega
                  subst b
                  change blockCheck caseLookup (64*113) Case0081.rowBlock00113=true
                  exact block_00113
            ·
              by_cases h116 : b<116
              ·
                by_cases h115 : b<115
                ·
                  have he : b=114 := by omega
                  subst b
                  change blockCheck caseLookup (64*114) Case0081.rowBlock00114=true
                  exact block_00114
                ·
                  have he : b=115 := by omega
                  subst b
                  change blockCheck caseLookup (64*115) Case0081.rowBlock00115=true
                  exact block_00115
              ·
                by_cases h117 : b<117
                ·
                  have he : b=116 := by omega
                  subst b
                  change blockCheck caseLookup (64*116) Case0081.rowBlock00116=true
                  exact block_00116
                ·
                  by_cases h118 : b<118
                  ·
                    have he : b=117 := by omega
                    subst b
                    change blockCheck caseLookup (64*117) Case0081.rowBlock00117=true
                    exact block_00117
                  ·
                    have he : b=118 := by omega
                    subst b
                    change blockCheck caseLookup (64*118) Case0081.rowBlock00118=true
                    exact block_00118
        ·
          by_cases h127 : b<127
          ·
            by_cases h123 : b<123
            ·
              by_cases h121 : b<121
              ·
                by_cases h120 : b<120
                ·
                  have he : b=119 := by omega
                  subst b
                  change blockCheck caseLookup (64*119) Case0081.rowBlock00119=true
                  exact block_00119
                ·
                  have he : b=120 := by omega
                  subst b
                  change blockCheck caseLookup (64*120) Case0081.rowBlock00120=true
                  exact block_00120
              ·
                by_cases h122 : b<122
                ·
                  have he : b=121 := by omega
                  subst b
                  change blockCheck caseLookup (64*121) Case0081.rowBlock00121=true
                  exact block_00121
                ·
                  have he : b=122 := by omega
                  subst b
                  change blockCheck caseLookup (64*122) Case0081.rowBlock00122=true
                  exact block_00122
            ·
              by_cases h125 : b<125
              ·
                by_cases h124 : b<124
                ·
                  have he : b=123 := by omega
                  subst b
                  change blockCheck caseLookup (64*123) Case0081.rowBlock00123=true
                  exact block_00123
                ·
                  have he : b=124 := by omega
                  subst b
                  change blockCheck caseLookup (64*124) Case0081.rowBlock00124=true
                  exact block_00124
              ·
                by_cases h126 : b<126
                ·
                  have he : b=125 := by omega
                  subst b
                  change blockCheck caseLookup (64*125) Case0081.rowBlock00125=true
                  exact block_00125
                ·
                  have he : b=126 := by omega
                  subst b
                  change blockCheck caseLookup (64*126) Case0081.rowBlock00126=true
                  exact block_00126
          ·
            by_cases h131 : b<131
            ·
              by_cases h129 : b<129
              ·
                by_cases h128 : b<128
                ·
                  have he : b=127 := by omega
                  subst b
                  change blockCheck caseLookup (64*127) Case0081.rowBlock00127=true
                  exact block_00127
                ·
                  have he : b=128 := by omega
                  subst b
                  change blockCheck caseLookup (64*128) Case0081.rowBlock00128=true
                  exact block_00128
              ·
                by_cases h130 : b<130
                ·
                  have he : b=129 := by omega
                  subst b
                  change blockCheck caseLookup (64*129) Case0081.rowBlock00129=true
                  exact block_00129
                ·
                  have he : b=130 := by omega
                  subst b
                  change blockCheck caseLookup (64*130) Case0081.rowBlock00130=true
                  exact block_00130
            ·
              by_cases h133 : b<133
              ·
                by_cases h132 : b<132
                ·
                  have he : b=131 := by omega
                  subst b
                  change blockCheck caseLookup (64*131) Case0081.rowBlock00131=true
                  exact block_00131
                ·
                  have he : b=132 := by omega
                  subst b
                  change blockCheck caseLookup (64*132) Case0081.rowBlock00132=true
                  exact block_00132
              ·
                by_cases h134 : b<134
                ·
                  have he : b=133 := by omega
                  subst b
                  change blockCheck caseLookup (64*133) Case0081.rowBlock00133=true
                  exact block_00133
                ·
                  by_cases h135 : b<135
                  ·
                    have he : b=134 := by omega
                    subst b
                    change blockCheck caseLookup (64*134) Case0081.rowBlock00134=true
                    exact block_00134
                  ·
                    have he : b=135 := by omega
                    subst b
                    change blockCheck caseLookup (64*135) Case0081.rowBlock00135=true
                    exact block_00135
  ·
    by_cases h204 : b<204
    ·
      by_cases h170 : b<170
      ·
        by_cases h153 : b<153
        ·
          by_cases h144 : b<144
          ·
            by_cases h140 : b<140
            ·
              by_cases h138 : b<138
              ·
                by_cases h137 : b<137
                ·
                  have he : b=136 := by omega
                  subst b
                  change blockCheck caseLookup (64*136) Case0081.rowBlock00136=true
                  exact block_00136
                ·
                  have he : b=137 := by omega
                  subst b
                  change blockCheck caseLookup (64*137) Case0081.rowBlock00137=true
                  exact block_00137
              ·
                by_cases h139 : b<139
                ·
                  have he : b=138 := by omega
                  subst b
                  change blockCheck caseLookup (64*138) Case0081.rowBlock00138=true
                  exact block_00138
                ·
                  have he : b=139 := by omega
                  subst b
                  change blockCheck caseLookup (64*139) Case0081.rowBlock00139=true
                  exact block_00139
            ·
              by_cases h142 : b<142
              ·
                by_cases h141 : b<141
                ·
                  have he : b=140 := by omega
                  subst b
                  change blockCheck caseLookup (64*140) Case0081.rowBlock00140=true
                  exact block_00140
                ·
                  have he : b=141 := by omega
                  subst b
                  change blockCheck caseLookup (64*141) Case0081.rowBlock00141=true
                  exact block_00141
              ·
                by_cases h143 : b<143
                ·
                  have he : b=142 := by omega
                  subst b
                  change blockCheck caseLookup (64*142) Case0081.rowBlock00142=true
                  exact block_00142
                ·
                  have he : b=143 := by omega
                  subst b
                  change blockCheck caseLookup (64*143) Case0081.rowBlock00143=true
                  exact block_00143
          ·
            by_cases h148 : b<148
            ·
              by_cases h146 : b<146
              ·
                by_cases h145 : b<145
                ·
                  have he : b=144 := by omega
                  subst b
                  change blockCheck caseLookup (64*144) Case0081.rowBlock00144=true
                  exact block_00144
                ·
                  have he : b=145 := by omega
                  subst b
                  change blockCheck caseLookup (64*145) Case0081.rowBlock00145=true
                  exact block_00145
              ·
                by_cases h147 : b<147
                ·
                  have he : b=146 := by omega
                  subst b
                  change blockCheck caseLookup (64*146) Case0081.rowBlock00146=true
                  exact block_00146
                ·
                  have he : b=147 := by omega
                  subst b
                  change blockCheck caseLookup (64*147) Case0081.rowBlock00147=true
                  exact block_00147
            ·
              by_cases h150 : b<150
              ·
                by_cases h149 : b<149
                ·
                  have he : b=148 := by omega
                  subst b
                  change blockCheck caseLookup (64*148) Case0081.rowBlock00148=true
                  exact block_00148
                ·
                  have he : b=149 := by omega
                  subst b
                  change blockCheck caseLookup (64*149) Case0081.rowBlock00149=true
                  exact block_00149
              ·
                by_cases h151 : b<151
                ·
                  have he : b=150 := by omega
                  subst b
                  change blockCheck caseLookup (64*150) Case0081.rowBlock00150=true
                  exact block_00150
                ·
                  by_cases h152 : b<152
                  ·
                    have he : b=151 := by omega
                    subst b
                    change blockCheck caseLookup (64*151) Case0081.rowBlock00151=true
                    exact block_00151
                  ·
                    have he : b=152 := by omega
                    subst b
                    change blockCheck caseLookup (64*152) Case0081.rowBlock00152=true
                    exact block_00152
        ·
          by_cases h161 : b<161
          ·
            by_cases h157 : b<157
            ·
              by_cases h155 : b<155
              ·
                by_cases h154 : b<154
                ·
                  have he : b=153 := by omega
                  subst b
                  change blockCheck caseLookup (64*153) Case0081.rowBlock00153=true
                  exact block_00153
                ·
                  have he : b=154 := by omega
                  subst b
                  change blockCheck caseLookup (64*154) Case0081.rowBlock00154=true
                  exact block_00154
              ·
                by_cases h156 : b<156
                ·
                  have he : b=155 := by omega
                  subst b
                  change blockCheck caseLookup (64*155) Case0081.rowBlock00155=true
                  exact block_00155
                ·
                  have he : b=156 := by omega
                  subst b
                  change blockCheck caseLookup (64*156) Case0081.rowBlock00156=true
                  exact block_00156
            ·
              by_cases h159 : b<159
              ·
                by_cases h158 : b<158
                ·
                  have he : b=157 := by omega
                  subst b
                  change blockCheck caseLookup (64*157) Case0081.rowBlock00157=true
                  exact block_00157
                ·
                  have he : b=158 := by omega
                  subst b
                  change blockCheck caseLookup (64*158) Case0081.rowBlock00158=true
                  exact block_00158
              ·
                by_cases h160 : b<160
                ·
                  have he : b=159 := by omega
                  subst b
                  change blockCheck caseLookup (64*159) Case0081.rowBlock00159=true
                  exact block_00159
                ·
                  have he : b=160 := by omega
                  subst b
                  change blockCheck caseLookup (64*160) Case0081.rowBlock00160=true
                  exact block_00160
          ·
            by_cases h165 : b<165
            ·
              by_cases h163 : b<163
              ·
                by_cases h162 : b<162
                ·
                  have he : b=161 := by omega
                  subst b
                  change blockCheck caseLookup (64*161) Case0081.rowBlock00161=true
                  exact block_00161
                ·
                  have he : b=162 := by omega
                  subst b
                  change blockCheck caseLookup (64*162) Case0081.rowBlock00162=true
                  exact block_00162
              ·
                by_cases h164 : b<164
                ·
                  have he : b=163 := by omega
                  subst b
                  change blockCheck caseLookup (64*163) Case0081.rowBlock00163=true
                  exact block_00163
                ·
                  have he : b=164 := by omega
                  subst b
                  change blockCheck caseLookup (64*164) Case0081.rowBlock00164=true
                  exact block_00164
            ·
              by_cases h167 : b<167
              ·
                by_cases h166 : b<166
                ·
                  have he : b=165 := by omega
                  subst b
                  change blockCheck caseLookup (64*165) Case0081.rowBlock00165=true
                  exact block_00165
                ·
                  have he : b=166 := by omega
                  subst b
                  change blockCheck caseLookup (64*166) Case0081.rowBlock00166=true
                  exact block_00166
              ·
                by_cases h168 : b<168
                ·
                  have he : b=167 := by omega
                  subst b
                  change blockCheck caseLookup (64*167) Case0081.rowBlock00167=true
                  exact block_00167
                ·
                  by_cases h169 : b<169
                  ·
                    have he : b=168 := by omega
                    subst b
                    change blockCheck caseLookup (64*168) Case0081.rowBlock00168=true
                    exact block_00168
                  ·
                    have he : b=169 := by omega
                    subst b
                    change blockCheck caseLookup (64*169) Case0081.rowBlock00169=true
                    exact block_00169
      ·
        by_cases h187 : b<187
        ·
          by_cases h178 : b<178
          ·
            by_cases h174 : b<174
            ·
              by_cases h172 : b<172
              ·
                by_cases h171 : b<171
                ·
                  have he : b=170 := by omega
                  subst b
                  change blockCheck caseLookup (64*170) Case0081.rowBlock00170=true
                  exact block_00170
                ·
                  have he : b=171 := by omega
                  subst b
                  change blockCheck caseLookup (64*171) Case0081.rowBlock00171=true
                  exact block_00171
              ·
                by_cases h173 : b<173
                ·
                  have he : b=172 := by omega
                  subst b
                  change blockCheck caseLookup (64*172) Case0081.rowBlock00172=true
                  exact block_00172
                ·
                  have he : b=173 := by omega
                  subst b
                  change blockCheck caseLookup (64*173) Case0081.rowBlock00173=true
                  exact block_00173
            ·
              by_cases h176 : b<176
              ·
                by_cases h175 : b<175
                ·
                  have he : b=174 := by omega
                  subst b
                  change blockCheck caseLookup (64*174) Case0081.rowBlock00174=true
                  exact block_00174
                ·
                  have he : b=175 := by omega
                  subst b
                  change blockCheck caseLookup (64*175) Case0081.rowBlock00175=true
                  exact block_00175
              ·
                by_cases h177 : b<177
                ·
                  have he : b=176 := by omega
                  subst b
                  change blockCheck caseLookup (64*176) Case0081.rowBlock00176=true
                  exact block_00176
                ·
                  have he : b=177 := by omega
                  subst b
                  change blockCheck caseLookup (64*177) Case0081.rowBlock00177=true
                  exact block_00177
          ·
            by_cases h182 : b<182
            ·
              by_cases h180 : b<180
              ·
                by_cases h179 : b<179
                ·
                  have he : b=178 := by omega
                  subst b
                  change blockCheck caseLookup (64*178) Case0081.rowBlock00178=true
                  exact block_00178
                ·
                  have he : b=179 := by omega
                  subst b
                  change blockCheck caseLookup (64*179) Case0081.rowBlock00179=true
                  exact block_00179
              ·
                by_cases h181 : b<181
                ·
                  have he : b=180 := by omega
                  subst b
                  change blockCheck caseLookup (64*180) Case0081.rowBlock00180=true
                  exact block_00180
                ·
                  have he : b=181 := by omega
                  subst b
                  change blockCheck caseLookup (64*181) Case0081.rowBlock00181=true
                  exact block_00181
            ·
              by_cases h184 : b<184
              ·
                by_cases h183 : b<183
                ·
                  have he : b=182 := by omega
                  subst b
                  change blockCheck caseLookup (64*182) Case0081.rowBlock00182=true
                  exact block_00182
                ·
                  have he : b=183 := by omega
                  subst b
                  change blockCheck caseLookup (64*183) Case0081.rowBlock00183=true
                  exact block_00183
              ·
                by_cases h185 : b<185
                ·
                  have he : b=184 := by omega
                  subst b
                  change blockCheck caseLookup (64*184) Case0081.rowBlock00184=true
                  exact block_00184
                ·
                  by_cases h186 : b<186
                  ·
                    have he : b=185 := by omega
                    subst b
                    change blockCheck caseLookup (64*185) Case0081.rowBlock00185=true
                    exact block_00185
                  ·
                    have he : b=186 := by omega
                    subst b
                    change blockCheck caseLookup (64*186) Case0081.rowBlock00186=true
                    exact block_00186
        ·
          by_cases h195 : b<195
          ·
            by_cases h191 : b<191
            ·
              by_cases h189 : b<189
              ·
                by_cases h188 : b<188
                ·
                  have he : b=187 := by omega
                  subst b
                  change blockCheck caseLookup (64*187) Case0081.rowBlock00187=true
                  exact block_00187
                ·
                  have he : b=188 := by omega
                  subst b
                  change blockCheck caseLookup (64*188) Case0081.rowBlock00188=true
                  exact block_00188
              ·
                by_cases h190 : b<190
                ·
                  have he : b=189 := by omega
                  subst b
                  change blockCheck caseLookup (64*189) Case0081.rowBlock00189=true
                  exact block_00189
                ·
                  have he : b=190 := by omega
                  subst b
                  change blockCheck caseLookup (64*190) Case0081.rowBlock00190=true
                  exact block_00190
            ·
              by_cases h193 : b<193
              ·
                by_cases h192 : b<192
                ·
                  have he : b=191 := by omega
                  subst b
                  change blockCheck caseLookup (64*191) Case0081.rowBlock00191=true
                  exact block_00191
                ·
                  have he : b=192 := by omega
                  subst b
                  change blockCheck caseLookup (64*192) Case0081.rowBlock00192=true
                  exact block_00192
              ·
                by_cases h194 : b<194
                ·
                  have he : b=193 := by omega
                  subst b
                  change blockCheck caseLookup (64*193) Case0081.rowBlock00193=true
                  exact block_00193
                ·
                  have he : b=194 := by omega
                  subst b
                  change blockCheck caseLookup (64*194) Case0081.rowBlock00194=true
                  exact block_00194
          ·
            by_cases h199 : b<199
            ·
              by_cases h197 : b<197
              ·
                by_cases h196 : b<196
                ·
                  have he : b=195 := by omega
                  subst b
                  change blockCheck caseLookup (64*195) Case0081.rowBlock00195=true
                  exact block_00195
                ·
                  have he : b=196 := by omega
                  subst b
                  change blockCheck caseLookup (64*196) Case0081.rowBlock00196=true
                  exact block_00196
              ·
                by_cases h198 : b<198
                ·
                  have he : b=197 := by omega
                  subst b
                  change blockCheck caseLookup (64*197) Case0081.rowBlock00197=true
                  exact block_00197
                ·
                  have he : b=198 := by omega
                  subst b
                  change blockCheck caseLookup (64*198) Case0081.rowBlock00198=true
                  exact block_00198
            ·
              by_cases h201 : b<201
              ·
                by_cases h200 : b<200
                ·
                  have he : b=199 := by omega
                  subst b
                  change blockCheck caseLookup (64*199) Case0081.rowBlock00199=true
                  exact block_00199
                ·
                  have he : b=200 := by omega
                  subst b
                  change blockCheck caseLookup (64*200) Case0081.rowBlock00200=true
                  exact block_00200
              ·
                by_cases h202 : b<202
                ·
                  have he : b=201 := by omega
                  subst b
                  change blockCheck caseLookup (64*201) Case0081.rowBlock00201=true
                  exact block_00201
                ·
                  by_cases h203 : b<203
                  ·
                    have he : b=202 := by omega
                    subst b
                    change blockCheck caseLookup (64*202) Case0081.rowBlock00202=true
                    exact block_00202
                  ·
                    have he : b=203 := by omega
                    subst b
                    change blockCheck caseLookup (64*203) Case0081.rowBlock00203=true
                    exact block_00203
    ·
      by_cases h238 : b<238
      ·
        by_cases h221 : b<221
        ·
          by_cases h212 : b<212
          ·
            by_cases h208 : b<208
            ·
              by_cases h206 : b<206
              ·
                by_cases h205 : b<205
                ·
                  have he : b=204 := by omega
                  subst b
                  change blockCheck caseLookup (64*204) Case0081.rowBlock00204=true
                  exact block_00204
                ·
                  have he : b=205 := by omega
                  subst b
                  change blockCheck caseLookup (64*205) Case0081.rowBlock00205=true
                  exact block_00205
              ·
                by_cases h207 : b<207
                ·
                  have he : b=206 := by omega
                  subst b
                  change blockCheck caseLookup (64*206) Case0081.rowBlock00206=true
                  exact block_00206
                ·
                  have he : b=207 := by omega
                  subst b
                  change blockCheck caseLookup (64*207) Case0081.rowBlock00207=true
                  exact block_00207
            ·
              by_cases h210 : b<210
              ·
                by_cases h209 : b<209
                ·
                  have he : b=208 := by omega
                  subst b
                  change blockCheck caseLookup (64*208) Case0081.rowBlock00208=true
                  exact block_00208
                ·
                  have he : b=209 := by omega
                  subst b
                  change blockCheck caseLookup (64*209) Case0081.rowBlock00209=true
                  exact block_00209
              ·
                by_cases h211 : b<211
                ·
                  have he : b=210 := by omega
                  subst b
                  change blockCheck caseLookup (64*210) Case0081.rowBlock00210=true
                  exact block_00210
                ·
                  have he : b=211 := by omega
                  subst b
                  change blockCheck caseLookup (64*211) Case0081.rowBlock00211=true
                  exact block_00211
          ·
            by_cases h216 : b<216
            ·
              by_cases h214 : b<214
              ·
                by_cases h213 : b<213
                ·
                  have he : b=212 := by omega
                  subst b
                  change blockCheck caseLookup (64*212) Case0081.rowBlock00212=true
                  exact block_00212
                ·
                  have he : b=213 := by omega
                  subst b
                  change blockCheck caseLookup (64*213) Case0081.rowBlock00213=true
                  exact block_00213
              ·
                by_cases h215 : b<215
                ·
                  have he : b=214 := by omega
                  subst b
                  change blockCheck caseLookup (64*214) Case0081.rowBlock00214=true
                  exact block_00214
                ·
                  have he : b=215 := by omega
                  subst b
                  change blockCheck caseLookup (64*215) Case0081.rowBlock00215=true
                  exact block_00215
            ·
              by_cases h218 : b<218
              ·
                by_cases h217 : b<217
                ·
                  have he : b=216 := by omega
                  subst b
                  change blockCheck caseLookup (64*216) Case0081.rowBlock00216=true
                  exact block_00216
                ·
                  have he : b=217 := by omega
                  subst b
                  change blockCheck caseLookup (64*217) Case0081.rowBlock00217=true
                  exact block_00217
              ·
                by_cases h219 : b<219
                ·
                  have he : b=218 := by omega
                  subst b
                  change blockCheck caseLookup (64*218) Case0081.rowBlock00218=true
                  exact block_00218
                ·
                  by_cases h220 : b<220
                  ·
                    have he : b=219 := by omega
                    subst b
                    change blockCheck caseLookup (64*219) Case0081.rowBlock00219=true
                    exact block_00219
                  ·
                    have he : b=220 := by omega
                    subst b
                    change blockCheck caseLookup (64*220) Case0081.rowBlock00220=true
                    exact block_00220
        ·
          by_cases h229 : b<229
          ·
            by_cases h225 : b<225
            ·
              by_cases h223 : b<223
              ·
                by_cases h222 : b<222
                ·
                  have he : b=221 := by omega
                  subst b
                  change blockCheck caseLookup (64*221) Case0081.rowBlock00221=true
                  exact block_00221
                ·
                  have he : b=222 := by omega
                  subst b
                  change blockCheck caseLookup (64*222) Case0081.rowBlock00222=true
                  exact block_00222
              ·
                by_cases h224 : b<224
                ·
                  have he : b=223 := by omega
                  subst b
                  change blockCheck caseLookup (64*223) Case0081.rowBlock00223=true
                  exact block_00223
                ·
                  have he : b=224 := by omega
                  subst b
                  change blockCheck caseLookup (64*224) Case0081.rowBlock00224=true
                  exact block_00224
            ·
              by_cases h227 : b<227
              ·
                by_cases h226 : b<226
                ·
                  have he : b=225 := by omega
                  subst b
                  change blockCheck caseLookup (64*225) Case0081.rowBlock00225=true
                  exact block_00225
                ·
                  have he : b=226 := by omega
                  subst b
                  change blockCheck caseLookup (64*226) Case0081.rowBlock00226=true
                  exact block_00226
              ·
                by_cases h228 : b<228
                ·
                  have he : b=227 := by omega
                  subst b
                  change blockCheck caseLookup (64*227) Case0081.rowBlock00227=true
                  exact block_00227
                ·
                  have he : b=228 := by omega
                  subst b
                  change blockCheck caseLookup (64*228) Case0081.rowBlock00228=true
                  exact block_00228
          ·
            by_cases h233 : b<233
            ·
              by_cases h231 : b<231
              ·
                by_cases h230 : b<230
                ·
                  have he : b=229 := by omega
                  subst b
                  change blockCheck caseLookup (64*229) Case0081.rowBlock00229=true
                  exact block_00229
                ·
                  have he : b=230 := by omega
                  subst b
                  change blockCheck caseLookup (64*230) Case0081.rowBlock00230=true
                  exact block_00230
              ·
                by_cases h232 : b<232
                ·
                  have he : b=231 := by omega
                  subst b
                  change blockCheck caseLookup (64*231) Case0081.rowBlock00231=true
                  exact block_00231
                ·
                  have he : b=232 := by omega
                  subst b
                  change blockCheck caseLookup (64*232) Case0081.rowBlock00232=true
                  exact block_00232
            ·
              by_cases h235 : b<235
              ·
                by_cases h234 : b<234
                ·
                  have he : b=233 := by omega
                  subst b
                  change blockCheck caseLookup (64*233) Case0081.rowBlock00233=true
                  exact block_00233
                ·
                  have he : b=234 := by omega
                  subst b
                  change blockCheck caseLookup (64*234) Case0081.rowBlock00234=true
                  exact block_00234
              ·
                by_cases h236 : b<236
                ·
                  have he : b=235 := by omega
                  subst b
                  change blockCheck caseLookup (64*235) Case0081.rowBlock00235=true
                  exact block_00235
                ·
                  by_cases h237 : b<237
                  ·
                    have he : b=236 := by omega
                    subst b
                    change blockCheck caseLookup (64*236) Case0081.rowBlock00236=true
                    exact block_00236
                  ·
                    have he : b=237 := by omega
                    subst b
                    change blockCheck caseLookup (64*237) Case0081.rowBlock00237=true
                    exact block_00237
      ·
        by_cases h255 : b<255
        ·
          by_cases h246 : b<246
          ·
            by_cases h242 : b<242
            ·
              by_cases h240 : b<240
              ·
                by_cases h239 : b<239
                ·
                  have he : b=238 := by omega
                  subst b
                  change blockCheck caseLookup (64*238) Case0081.rowBlock00238=true
                  exact block_00238
                ·
                  have he : b=239 := by omega
                  subst b
                  change blockCheck caseLookup (64*239) Case0081.rowBlock00239=true
                  exact block_00239
              ·
                by_cases h241 : b<241
                ·
                  have he : b=240 := by omega
                  subst b
                  change blockCheck caseLookup (64*240) Case0081.rowBlock00240=true
                  exact block_00240
                ·
                  have he : b=241 := by omega
                  subst b
                  change blockCheck caseLookup (64*241) Case0081.rowBlock00241=true
                  exact block_00241
            ·
              by_cases h244 : b<244
              ·
                by_cases h243 : b<243
                ·
                  have he : b=242 := by omega
                  subst b
                  change blockCheck caseLookup (64*242) Case0081.rowBlock00242=true
                  exact block_00242
                ·
                  have he : b=243 := by omega
                  subst b
                  change blockCheck caseLookup (64*243) Case0081.rowBlock00243=true
                  exact block_00243
              ·
                by_cases h245 : b<245
                ·
                  have he : b=244 := by omega
                  subst b
                  change blockCheck caseLookup (64*244) Case0081.rowBlock00244=true
                  exact block_00244
                ·
                  have he : b=245 := by omega
                  subst b
                  change blockCheck caseLookup (64*245) Case0081.rowBlock00245=true
                  exact block_00245
          ·
            by_cases h250 : b<250
            ·
              by_cases h248 : b<248
              ·
                by_cases h247 : b<247
                ·
                  have he : b=246 := by omega
                  subst b
                  change blockCheck caseLookup (64*246) Case0081.rowBlock00246=true
                  exact block_00246
                ·
                  have he : b=247 := by omega
                  subst b
                  change blockCheck caseLookup (64*247) Case0081.rowBlock00247=true
                  exact block_00247
              ·
                by_cases h249 : b<249
                ·
                  have he : b=248 := by omega
                  subst b
                  change blockCheck caseLookup (64*248) Case0081.rowBlock00248=true
                  exact block_00248
                ·
                  have he : b=249 := by omega
                  subst b
                  change blockCheck caseLookup (64*249) Case0081.rowBlock00249=true
                  exact block_00249
            ·
              by_cases h252 : b<252
              ·
                by_cases h251 : b<251
                ·
                  have he : b=250 := by omega
                  subst b
                  change blockCheck caseLookup (64*250) Case0081.rowBlock00250=true
                  exact block_00250
                ·
                  have he : b=251 := by omega
                  subst b
                  change blockCheck caseLookup (64*251) Case0081.rowBlock00251=true
                  exact block_00251
              ·
                by_cases h253 : b<253
                ·
                  have he : b=252 := by omega
                  subst b
                  change blockCheck caseLookup (64*252) Case0081.rowBlock00252=true
                  exact block_00252
                ·
                  by_cases h254 : b<254
                  ·
                    have he : b=253 := by omega
                    subst b
                    change blockCheck caseLookup (64*253) Case0081.rowBlock00253=true
                    exact block_00253
                  ·
                    have he : b=254 := by omega
                    subst b
                    change blockCheck caseLookup (64*254) Case0081.rowBlock00254=true
                    exact block_00254
        ·
          by_cases h263 : b<263
          ·
            by_cases h259 : b<259
            ·
              by_cases h257 : b<257
              ·
                by_cases h256 : b<256
                ·
                  have he : b=255 := by omega
                  subst b
                  change blockCheck caseLookup (64*255) Case0081.rowBlock00255=true
                  exact block_00255
                ·
                  have he : b=256 := by omega
                  subst b
                  change blockCheck caseLookup (64*256) Case0081.rowBlock00256=true
                  exact block_00256
              ·
                by_cases h258 : b<258
                ·
                  have he : b=257 := by omega
                  subst b
                  change blockCheck caseLookup (64*257) Case0081.rowBlock00257=true
                  exact block_00257
                ·
                  have he : b=258 := by omega
                  subst b
                  change blockCheck caseLookup (64*258) Case0081.rowBlock00258=true
                  exact block_00258
            ·
              by_cases h261 : b<261
              ·
                by_cases h260 : b<260
                ·
                  have he : b=259 := by omega
                  subst b
                  change blockCheck caseLookup (64*259) Case0081.rowBlock00259=true
                  exact block_00259
                ·
                  have he : b=260 := by omega
                  subst b
                  change blockCheck caseLookup (64*260) Case0081.rowBlock00260=true
                  exact block_00260
              ·
                by_cases h262 : b<262
                ·
                  have he : b=261 := by omega
                  subst b
                  change blockCheck caseLookup (64*261) Case0081.rowBlock00261=true
                  exact block_00261
                ·
                  have he : b=262 := by omega
                  subst b
                  change blockCheck caseLookup (64*262) Case0081.rowBlock00262=true
                  exact block_00262
          ·
            by_cases h267 : b<267
            ·
              by_cases h265 : b<265
              ·
                by_cases h264 : b<264
                ·
                  have he : b=263 := by omega
                  subst b
                  change blockCheck caseLookup (64*263) Case0081.rowBlock00263=true
                  exact block_00263
                ·
                  have he : b=264 := by omega
                  subst b
                  change blockCheck caseLookup (64*264) Case0081.rowBlock00264=true
                  exact block_00264
              ·
                by_cases h266 : b<266
                ·
                  have he : b=265 := by omega
                  subst b
                  change blockCheck caseLookup (64*265) Case0081.rowBlock00265=true
                  exact block_00265
                ·
                  have he : b=266 := by omega
                  subst b
                  change blockCheck caseLookup (64*266) Case0081.rowBlock00266=true
                  exact block_00266
            ·
              by_cases h269 : b<269
              ·
                by_cases h268 : b<268
                ·
                  have he : b=267 := by omega
                  subst b
                  change blockCheck caseLookup (64*267) Case0081.rowBlock00267=true
                  exact block_00267
                ·
                  have he : b=268 := by omega
                  subst b
                  change blockCheck caseLookup (64*268) Case0081.rowBlock00268=true
                  exact block_00268
              ·
                by_cases h270 : b<270
                ·
                  have he : b=269 := by omega
                  subst b
                  change blockCheck caseLookup (64*269) Case0081.rowBlock00269=true
                  exact block_00269
                ·
                  by_cases h271 : b<271
                  ·
                    have he : b=270 := by omega
                    subst b
                    change blockCheck caseLookup (64*270) Case0081.rowBlock00270=true
                    exact block_00270
                  ·
                    have he : b=271 := by omega
                    subst b
                    change blockCheck caseLookup (64*271) Case0081.rowBlock00271=true
                    exact block_00271
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case0081.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms blocks_checked
#print axioms rows_checked
end TanukiP62.OutputGraphBranchCover.AcceptedCase0081
