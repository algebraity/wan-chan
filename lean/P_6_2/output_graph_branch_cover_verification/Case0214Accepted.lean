import P_6_2.output_graph_branch_cover_verification.Case0214Rows000
import P_6_2.output_graph_branch_cover_verification.Case0214Rows001
import P_6_2.output_graph_branch_cover_verification.Case0214Rows002
import P_6_2.output_graph_branch_cover_verification.Case0214Rows003
import P_6_2.output_graph_branch_cover_verification.Case0214Rows004
namespace TanukiP62.OutputGraphBranchCover.AcceptedCase0214
open PayloadRows
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case0214.rowBlock b)=true := by
  change b<136 at hb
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
                change blockCheck caseLookup (64*0) Case0214.rowBlock00000=true
                exact block_00000
              ·
                have he : b=1 := by omega
                subst b
                change blockCheck caseLookup (64*1) Case0214.rowBlock00001=true
                exact block_00001
            ·
              by_cases h3 : b<3
              ·
                have he : b=2 := by omega
                subst b
                change blockCheck caseLookup (64*2) Case0214.rowBlock00002=true
                exact block_00002
              ·
                have he : b=3 := by omega
                subst b
                change blockCheck caseLookup (64*3) Case0214.rowBlock00003=true
                exact block_00003
          ·
            by_cases h6 : b<6
            ·
              by_cases h5 : b<5
              ·
                have he : b=4 := by omega
                subst b
                change blockCheck caseLookup (64*4) Case0214.rowBlock00004=true
                exact block_00004
              ·
                have he : b=5 := by omega
                subst b
                change blockCheck caseLookup (64*5) Case0214.rowBlock00005=true
                exact block_00005
            ·
              by_cases h7 : b<7
              ·
                have he : b=6 := by omega
                subst b
                change blockCheck caseLookup (64*6) Case0214.rowBlock00006=true
                exact block_00006
              ·
                have he : b=7 := by omega
                subst b
                change blockCheck caseLookup (64*7) Case0214.rowBlock00007=true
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
                change blockCheck caseLookup (64*8) Case0214.rowBlock00008=true
                exact block_00008
              ·
                have he : b=9 := by omega
                subst b
                change blockCheck caseLookup (64*9) Case0214.rowBlock00009=true
                exact block_00009
            ·
              by_cases h11 : b<11
              ·
                have he : b=10 := by omega
                subst b
                change blockCheck caseLookup (64*10) Case0214.rowBlock00010=true
                exact block_00010
              ·
                have he : b=11 := by omega
                subst b
                change blockCheck caseLookup (64*11) Case0214.rowBlock00011=true
                exact block_00011
          ·
            by_cases h14 : b<14
            ·
              by_cases h13 : b<13
              ·
                have he : b=12 := by omega
                subst b
                change blockCheck caseLookup (64*12) Case0214.rowBlock00012=true
                exact block_00012
              ·
                have he : b=13 := by omega
                subst b
                change blockCheck caseLookup (64*13) Case0214.rowBlock00013=true
                exact block_00013
            ·
              by_cases h15 : b<15
              ·
                have he : b=14 := by omega
                subst b
                change blockCheck caseLookup (64*14) Case0214.rowBlock00014=true
                exact block_00014
              ·
                by_cases h16 : b<16
                ·
                  have he : b=15 := by omega
                  subst b
                  change blockCheck caseLookup (64*15) Case0214.rowBlock00015=true
                  exact block_00015
                ·
                  have he : b=16 := by omega
                  subst b
                  change blockCheck caseLookup (64*16) Case0214.rowBlock00016=true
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
                change blockCheck caseLookup (64*17) Case0214.rowBlock00017=true
                exact block_00017
              ·
                have he : b=18 := by omega
                subst b
                change blockCheck caseLookup (64*18) Case0214.rowBlock00018=true
                exact block_00018
            ·
              by_cases h20 : b<20
              ·
                have he : b=19 := by omega
                subst b
                change blockCheck caseLookup (64*19) Case0214.rowBlock00019=true
                exact block_00019
              ·
                have he : b=20 := by omega
                subst b
                change blockCheck caseLookup (64*20) Case0214.rowBlock00020=true
                exact block_00020
          ·
            by_cases h23 : b<23
            ·
              by_cases h22 : b<22
              ·
                have he : b=21 := by omega
                subst b
                change blockCheck caseLookup (64*21) Case0214.rowBlock00021=true
                exact block_00021
              ·
                have he : b=22 := by omega
                subst b
                change blockCheck caseLookup (64*22) Case0214.rowBlock00022=true
                exact block_00022
            ·
              by_cases h24 : b<24
              ·
                have he : b=23 := by omega
                subst b
                change blockCheck caseLookup (64*23) Case0214.rowBlock00023=true
                exact block_00023
              ·
                have he : b=24 := by omega
                subst b
                change blockCheck caseLookup (64*24) Case0214.rowBlock00024=true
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
                change blockCheck caseLookup (64*25) Case0214.rowBlock00025=true
                exact block_00025
              ·
                have he : b=26 := by omega
                subst b
                change blockCheck caseLookup (64*26) Case0214.rowBlock00026=true
                exact block_00026
            ·
              by_cases h28 : b<28
              ·
                have he : b=27 := by omega
                subst b
                change blockCheck caseLookup (64*27) Case0214.rowBlock00027=true
                exact block_00027
              ·
                have he : b=28 := by omega
                subst b
                change blockCheck caseLookup (64*28) Case0214.rowBlock00028=true
                exact block_00028
          ·
            by_cases h31 : b<31
            ·
              by_cases h30 : b<30
              ·
                have he : b=29 := by omega
                subst b
                change blockCheck caseLookup (64*29) Case0214.rowBlock00029=true
                exact block_00029
              ·
                have he : b=30 := by omega
                subst b
                change blockCheck caseLookup (64*30) Case0214.rowBlock00030=true
                exact block_00030
            ·
              by_cases h32 : b<32
              ·
                have he : b=31 := by omega
                subst b
                change blockCheck caseLookup (64*31) Case0214.rowBlock00031=true
                exact block_00031
              ·
                by_cases h33 : b<33
                ·
                  have he : b=32 := by omega
                  subst b
                  change blockCheck caseLookup (64*32) Case0214.rowBlock00032=true
                  exact block_00032
                ·
                  have he : b=33 := by omega
                  subst b
                  change blockCheck caseLookup (64*33) Case0214.rowBlock00033=true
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
                change blockCheck caseLookup (64*34) Case0214.rowBlock00034=true
                exact block_00034
              ·
                have he : b=35 := by omega
                subst b
                change blockCheck caseLookup (64*35) Case0214.rowBlock00035=true
                exact block_00035
            ·
              by_cases h37 : b<37
              ·
                have he : b=36 := by omega
                subst b
                change blockCheck caseLookup (64*36) Case0214.rowBlock00036=true
                exact block_00036
              ·
                have he : b=37 := by omega
                subst b
                change blockCheck caseLookup (64*37) Case0214.rowBlock00037=true
                exact block_00037
          ·
            by_cases h40 : b<40
            ·
              by_cases h39 : b<39
              ·
                have he : b=38 := by omega
                subst b
                change blockCheck caseLookup (64*38) Case0214.rowBlock00038=true
                exact block_00038
              ·
                have he : b=39 := by omega
                subst b
                change blockCheck caseLookup (64*39) Case0214.rowBlock00039=true
                exact block_00039
            ·
              by_cases h41 : b<41
              ·
                have he : b=40 := by omega
                subst b
                change blockCheck caseLookup (64*40) Case0214.rowBlock00040=true
                exact block_00040
              ·
                have he : b=41 := by omega
                subst b
                change blockCheck caseLookup (64*41) Case0214.rowBlock00041=true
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
                change blockCheck caseLookup (64*42) Case0214.rowBlock00042=true
                exact block_00042
              ·
                have he : b=43 := by omega
                subst b
                change blockCheck caseLookup (64*43) Case0214.rowBlock00043=true
                exact block_00043
            ·
              by_cases h45 : b<45
              ·
                have he : b=44 := by omega
                subst b
                change blockCheck caseLookup (64*44) Case0214.rowBlock00044=true
                exact block_00044
              ·
                have he : b=45 := by omega
                subst b
                change blockCheck caseLookup (64*45) Case0214.rowBlock00045=true
                exact block_00045
          ·
            by_cases h48 : b<48
            ·
              by_cases h47 : b<47
              ·
                have he : b=46 := by omega
                subst b
                change blockCheck caseLookup (64*46) Case0214.rowBlock00046=true
                exact block_00046
              ·
                have he : b=47 := by omega
                subst b
                change blockCheck caseLookup (64*47) Case0214.rowBlock00047=true
                exact block_00047
            ·
              by_cases h49 : b<49
              ·
                have he : b=48 := by omega
                subst b
                change blockCheck caseLookup (64*48) Case0214.rowBlock00048=true
                exact block_00048
              ·
                by_cases h50 : b<50
                ·
                  have he : b=49 := by omega
                  subst b
                  change blockCheck caseLookup (64*49) Case0214.rowBlock00049=true
                  exact block_00049
                ·
                  have he : b=50 := by omega
                  subst b
                  change blockCheck caseLookup (64*50) Case0214.rowBlock00050=true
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
                change blockCheck caseLookup (64*51) Case0214.rowBlock00051=true
                exact block_00051
              ·
                have he : b=52 := by omega
                subst b
                change blockCheck caseLookup (64*52) Case0214.rowBlock00052=true
                exact block_00052
            ·
              by_cases h54 : b<54
              ·
                have he : b=53 := by omega
                subst b
                change blockCheck caseLookup (64*53) Case0214.rowBlock00053=true
                exact block_00053
              ·
                have he : b=54 := by omega
                subst b
                change blockCheck caseLookup (64*54) Case0214.rowBlock00054=true
                exact block_00054
          ·
            by_cases h57 : b<57
            ·
              by_cases h56 : b<56
              ·
                have he : b=55 := by omega
                subst b
                change blockCheck caseLookup (64*55) Case0214.rowBlock00055=true
                exact block_00055
              ·
                have he : b=56 := by omega
                subst b
                change blockCheck caseLookup (64*56) Case0214.rowBlock00056=true
                exact block_00056
            ·
              by_cases h58 : b<58
              ·
                have he : b=57 := by omega
                subst b
                change blockCheck caseLookup (64*57) Case0214.rowBlock00057=true
                exact block_00057
              ·
                have he : b=58 := by omega
                subst b
                change blockCheck caseLookup (64*58) Case0214.rowBlock00058=true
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
                change blockCheck caseLookup (64*59) Case0214.rowBlock00059=true
                exact block_00059
              ·
                have he : b=60 := by omega
                subst b
                change blockCheck caseLookup (64*60) Case0214.rowBlock00060=true
                exact block_00060
            ·
              by_cases h62 : b<62
              ·
                have he : b=61 := by omega
                subst b
                change blockCheck caseLookup (64*61) Case0214.rowBlock00061=true
                exact block_00061
              ·
                have he : b=62 := by omega
                subst b
                change blockCheck caseLookup (64*62) Case0214.rowBlock00062=true
                exact block_00062
          ·
            by_cases h65 : b<65
            ·
              by_cases h64 : b<64
              ·
                have he : b=63 := by omega
                subst b
                change blockCheck caseLookup (64*63) Case0214.rowBlock00063=true
                exact block_00063
              ·
                have he : b=64 := by omega
                subst b
                change blockCheck caseLookup (64*64) Case0214.rowBlock00064=true
                exact block_00064
            ·
              by_cases h66 : b<66
              ·
                have he : b=65 := by omega
                subst b
                change blockCheck caseLookup (64*65) Case0214.rowBlock00065=true
                exact block_00065
              ·
                by_cases h67 : b<67
                ·
                  have he : b=66 := by omega
                  subst b
                  change blockCheck caseLookup (64*66) Case0214.rowBlock00066=true
                  exact block_00066
                ·
                  have he : b=67 := by omega
                  subst b
                  change blockCheck caseLookup (64*67) Case0214.rowBlock00067=true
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
                change blockCheck caseLookup (64*68) Case0214.rowBlock00068=true
                exact block_00068
              ·
                have he : b=69 := by omega
                subst b
                change blockCheck caseLookup (64*69) Case0214.rowBlock00069=true
                exact block_00069
            ·
              by_cases h71 : b<71
              ·
                have he : b=70 := by omega
                subst b
                change blockCheck caseLookup (64*70) Case0214.rowBlock00070=true
                exact block_00070
              ·
                have he : b=71 := by omega
                subst b
                change blockCheck caseLookup (64*71) Case0214.rowBlock00071=true
                exact block_00071
          ·
            by_cases h74 : b<74
            ·
              by_cases h73 : b<73
              ·
                have he : b=72 := by omega
                subst b
                change blockCheck caseLookup (64*72) Case0214.rowBlock00072=true
                exact block_00072
              ·
                have he : b=73 := by omega
                subst b
                change blockCheck caseLookup (64*73) Case0214.rowBlock00073=true
                exact block_00073
            ·
              by_cases h75 : b<75
              ·
                have he : b=74 := by omega
                subst b
                change blockCheck caseLookup (64*74) Case0214.rowBlock00074=true
                exact block_00074
              ·
                have he : b=75 := by omega
                subst b
                change blockCheck caseLookup (64*75) Case0214.rowBlock00075=true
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
                change blockCheck caseLookup (64*76) Case0214.rowBlock00076=true
                exact block_00076
              ·
                have he : b=77 := by omega
                subst b
                change blockCheck caseLookup (64*77) Case0214.rowBlock00077=true
                exact block_00077
            ·
              by_cases h79 : b<79
              ·
                have he : b=78 := by omega
                subst b
                change blockCheck caseLookup (64*78) Case0214.rowBlock00078=true
                exact block_00078
              ·
                have he : b=79 := by omega
                subst b
                change blockCheck caseLookup (64*79) Case0214.rowBlock00079=true
                exact block_00079
          ·
            by_cases h82 : b<82
            ·
              by_cases h81 : b<81
              ·
                have he : b=80 := by omega
                subst b
                change blockCheck caseLookup (64*80) Case0214.rowBlock00080=true
                exact block_00080
              ·
                have he : b=81 := by omega
                subst b
                change blockCheck caseLookup (64*81) Case0214.rowBlock00081=true
                exact block_00081
            ·
              by_cases h83 : b<83
              ·
                have he : b=82 := by omega
                subst b
                change blockCheck caseLookup (64*82) Case0214.rowBlock00082=true
                exact block_00082
              ·
                by_cases h84 : b<84
                ·
                  have he : b=83 := by omega
                  subst b
                  change blockCheck caseLookup (64*83) Case0214.rowBlock00083=true
                  exact block_00083
                ·
                  have he : b=84 := by omega
                  subst b
                  change blockCheck caseLookup (64*84) Case0214.rowBlock00084=true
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
                change blockCheck caseLookup (64*85) Case0214.rowBlock00085=true
                exact block_00085
              ·
                have he : b=86 := by omega
                subst b
                change blockCheck caseLookup (64*86) Case0214.rowBlock00086=true
                exact block_00086
            ·
              by_cases h88 : b<88
              ·
                have he : b=87 := by omega
                subst b
                change blockCheck caseLookup (64*87) Case0214.rowBlock00087=true
                exact block_00087
              ·
                have he : b=88 := by omega
                subst b
                change blockCheck caseLookup (64*88) Case0214.rowBlock00088=true
                exact block_00088
          ·
            by_cases h91 : b<91
            ·
              by_cases h90 : b<90
              ·
                have he : b=89 := by omega
                subst b
                change blockCheck caseLookup (64*89) Case0214.rowBlock00089=true
                exact block_00089
              ·
                have he : b=90 := by omega
                subst b
                change blockCheck caseLookup (64*90) Case0214.rowBlock00090=true
                exact block_00090
            ·
              by_cases h92 : b<92
              ·
                have he : b=91 := by omega
                subst b
                change blockCheck caseLookup (64*91) Case0214.rowBlock00091=true
                exact block_00091
              ·
                have he : b=92 := by omega
                subst b
                change blockCheck caseLookup (64*92) Case0214.rowBlock00092=true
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
                change blockCheck caseLookup (64*93) Case0214.rowBlock00093=true
                exact block_00093
              ·
                have he : b=94 := by omega
                subst b
                change blockCheck caseLookup (64*94) Case0214.rowBlock00094=true
                exact block_00094
            ·
              by_cases h96 : b<96
              ·
                have he : b=95 := by omega
                subst b
                change blockCheck caseLookup (64*95) Case0214.rowBlock00095=true
                exact block_00095
              ·
                have he : b=96 := by omega
                subst b
                change blockCheck caseLookup (64*96) Case0214.rowBlock00096=true
                exact block_00096
          ·
            by_cases h99 : b<99
            ·
              by_cases h98 : b<98
              ·
                have he : b=97 := by omega
                subst b
                change blockCheck caseLookup (64*97) Case0214.rowBlock00097=true
                exact block_00097
              ·
                have he : b=98 := by omega
                subst b
                change blockCheck caseLookup (64*98) Case0214.rowBlock00098=true
                exact block_00098
            ·
              by_cases h100 : b<100
              ·
                have he : b=99 := by omega
                subst b
                change blockCheck caseLookup (64*99) Case0214.rowBlock00099=true
                exact block_00099
              ·
                by_cases h101 : b<101
                ·
                  have he : b=100 := by omega
                  subst b
                  change blockCheck caseLookup (64*100) Case0214.rowBlock00100=true
                  exact block_00100
                ·
                  have he : b=101 := by omega
                  subst b
                  change blockCheck caseLookup (64*101) Case0214.rowBlock00101=true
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
                change blockCheck caseLookup (64*102) Case0214.rowBlock00102=true
                exact block_00102
              ·
                have he : b=103 := by omega
                subst b
                change blockCheck caseLookup (64*103) Case0214.rowBlock00103=true
                exact block_00103
            ·
              by_cases h105 : b<105
              ·
                have he : b=104 := by omega
                subst b
                change blockCheck caseLookup (64*104) Case0214.rowBlock00104=true
                exact block_00104
              ·
                have he : b=105 := by omega
                subst b
                change blockCheck caseLookup (64*105) Case0214.rowBlock00105=true
                exact block_00105
          ·
            by_cases h108 : b<108
            ·
              by_cases h107 : b<107
              ·
                have he : b=106 := by omega
                subst b
                change blockCheck caseLookup (64*106) Case0214.rowBlock00106=true
                exact block_00106
              ·
                have he : b=107 := by omega
                subst b
                change blockCheck caseLookup (64*107) Case0214.rowBlock00107=true
                exact block_00107
            ·
              by_cases h109 : b<109
              ·
                have he : b=108 := by omega
                subst b
                change blockCheck caseLookup (64*108) Case0214.rowBlock00108=true
                exact block_00108
              ·
                have he : b=109 := by omega
                subst b
                change blockCheck caseLookup (64*109) Case0214.rowBlock00109=true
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
                change blockCheck caseLookup (64*110) Case0214.rowBlock00110=true
                exact block_00110
              ·
                have he : b=111 := by omega
                subst b
                change blockCheck caseLookup (64*111) Case0214.rowBlock00111=true
                exact block_00111
            ·
              by_cases h113 : b<113
              ·
                have he : b=112 := by omega
                subst b
                change blockCheck caseLookup (64*112) Case0214.rowBlock00112=true
                exact block_00112
              ·
                have he : b=113 := by omega
                subst b
                change blockCheck caseLookup (64*113) Case0214.rowBlock00113=true
                exact block_00113
          ·
            by_cases h116 : b<116
            ·
              by_cases h115 : b<115
              ·
                have he : b=114 := by omega
                subst b
                change blockCheck caseLookup (64*114) Case0214.rowBlock00114=true
                exact block_00114
              ·
                have he : b=115 := by omega
                subst b
                change blockCheck caseLookup (64*115) Case0214.rowBlock00115=true
                exact block_00115
            ·
              by_cases h117 : b<117
              ·
                have he : b=116 := by omega
                subst b
                change blockCheck caseLookup (64*116) Case0214.rowBlock00116=true
                exact block_00116
              ·
                by_cases h118 : b<118
                ·
                  have he : b=117 := by omega
                  subst b
                  change blockCheck caseLookup (64*117) Case0214.rowBlock00117=true
                  exact block_00117
                ·
                  have he : b=118 := by omega
                  subst b
                  change blockCheck caseLookup (64*118) Case0214.rowBlock00118=true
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
                change blockCheck caseLookup (64*119) Case0214.rowBlock00119=true
                exact block_00119
              ·
                have he : b=120 := by omega
                subst b
                change blockCheck caseLookup (64*120) Case0214.rowBlock00120=true
                exact block_00120
            ·
              by_cases h122 : b<122
              ·
                have he : b=121 := by omega
                subst b
                change blockCheck caseLookup (64*121) Case0214.rowBlock00121=true
                exact block_00121
              ·
                have he : b=122 := by omega
                subst b
                change blockCheck caseLookup (64*122) Case0214.rowBlock00122=true
                exact block_00122
          ·
            by_cases h125 : b<125
            ·
              by_cases h124 : b<124
              ·
                have he : b=123 := by omega
                subst b
                change blockCheck caseLookup (64*123) Case0214.rowBlock00123=true
                exact block_00123
              ·
                have he : b=124 := by omega
                subst b
                change blockCheck caseLookup (64*124) Case0214.rowBlock00124=true
                exact block_00124
            ·
              by_cases h126 : b<126
              ·
                have he : b=125 := by omega
                subst b
                change blockCheck caseLookup (64*125) Case0214.rowBlock00125=true
                exact block_00125
              ·
                have he : b=126 := by omega
                subst b
                change blockCheck caseLookup (64*126) Case0214.rowBlock00126=true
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
                change blockCheck caseLookup (64*127) Case0214.rowBlock00127=true
                exact block_00127
              ·
                have he : b=128 := by omega
                subst b
                change blockCheck caseLookup (64*128) Case0214.rowBlock00128=true
                exact block_00128
            ·
              by_cases h130 : b<130
              ·
                have he : b=129 := by omega
                subst b
                change blockCheck caseLookup (64*129) Case0214.rowBlock00129=true
                exact block_00129
              ·
                have he : b=130 := by omega
                subst b
                change blockCheck caseLookup (64*130) Case0214.rowBlock00130=true
                exact block_00130
          ·
            by_cases h133 : b<133
            ·
              by_cases h132 : b<132
              ·
                have he : b=131 := by omega
                subst b
                change blockCheck caseLookup (64*131) Case0214.rowBlock00131=true
                exact block_00131
              ·
                have he : b=132 := by omega
                subst b
                change blockCheck caseLookup (64*132) Case0214.rowBlock00132=true
                exact block_00132
            ·
              by_cases h134 : b<134
              ·
                have he : b=133 := by omega
                subst b
                change blockCheck caseLookup (64*133) Case0214.rowBlock00133=true
                exact block_00133
              ·
                by_cases h135 : b<135
                ·
                  have he : b=134 := by omega
                  subst b
                  change blockCheck caseLookup (64*134) Case0214.rowBlock00134=true
                  exact block_00134
                ·
                  have he : b=135 := by omega
                  subst b
                  change blockCheck caseLookup (64*135) Case0214.rowBlock00135=true
                  exact block_00135
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case0214.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms blocks_checked
#print axioms rows_checked
end TanukiP62.OutputGraphBranchCover.AcceptedCase0214
