import P_6_2.output_graph_branch_cover_verification.Case0216Rows000
import P_6_2.output_graph_branch_cover_verification.Case0216Rows001
import P_6_2.output_graph_branch_cover_verification.Case0216Rows002
import P_6_2.output_graph_branch_cover_verification.Case0216Rows003
import P_6_2.output_graph_branch_cover_verification.Case0216Rows004
import P_6_2.output_graph_branch_cover_verification.Case0216Rows005
namespace TanukiP62.OutputGraphBranchCover.AcceptedCase0216
open PayloadRows
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem blocks_checked (b : Nat) (hb : b<(caseLookup.nodeCount+63)/64) : blockCheck caseLookup (64*b) (Case0216.rowBlock b)=true := by
  change b<188 at hb
  by_cases h94 : b<94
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
                change blockCheck caseLookup (64*0) Case0216.rowBlock00000=true
                exact block_00000
              ·
                have he : b=1 := by omega
                subst b
                change blockCheck caseLookup (64*1) Case0216.rowBlock00001=true
                exact block_00001
            ·
              by_cases h3 : b<3
              ·
                have he : b=2 := by omega
                subst b
                change blockCheck caseLookup (64*2) Case0216.rowBlock00002=true
                exact block_00002
              ·
                by_cases h4 : b<4
                ·
                  have he : b=3 := by omega
                  subst b
                  change blockCheck caseLookup (64*3) Case0216.rowBlock00003=true
                  exact block_00003
                ·
                  have he : b=4 := by omega
                  subst b
                  change blockCheck caseLookup (64*4) Case0216.rowBlock00004=true
                  exact block_00004
          ·
            by_cases h8 : b<8
            ·
              by_cases h6 : b<6
              ·
                have he : b=5 := by omega
                subst b
                change blockCheck caseLookup (64*5) Case0216.rowBlock00005=true
                exact block_00005
              ·
                by_cases h7 : b<7
                ·
                  have he : b=6 := by omega
                  subst b
                  change blockCheck caseLookup (64*6) Case0216.rowBlock00006=true
                  exact block_00006
                ·
                  have he : b=7 := by omega
                  subst b
                  change blockCheck caseLookup (64*7) Case0216.rowBlock00007=true
                  exact block_00007
            ·
              by_cases h9 : b<9
              ·
                have he : b=8 := by omega
                subst b
                change blockCheck caseLookup (64*8) Case0216.rowBlock00008=true
                exact block_00008
              ·
                by_cases h10 : b<10
                ·
                  have he : b=9 := by omega
                  subst b
                  change blockCheck caseLookup (64*9) Case0216.rowBlock00009=true
                  exact block_00009
                ·
                  have he : b=10 := by omega
                  subst b
                  change blockCheck caseLookup (64*10) Case0216.rowBlock00010=true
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
                change blockCheck caseLookup (64*11) Case0216.rowBlock00011=true
                exact block_00011
              ·
                by_cases h13 : b<13
                ·
                  have he : b=12 := by omega
                  subst b
                  change blockCheck caseLookup (64*12) Case0216.rowBlock00012=true
                  exact block_00012
                ·
                  have he : b=13 := by omega
                  subst b
                  change blockCheck caseLookup (64*13) Case0216.rowBlock00013=true
                  exact block_00013
            ·
              by_cases h15 : b<15
              ·
                have he : b=14 := by omega
                subst b
                change blockCheck caseLookup (64*14) Case0216.rowBlock00014=true
                exact block_00014
              ·
                by_cases h16 : b<16
                ·
                  have he : b=15 := by omega
                  subst b
                  change blockCheck caseLookup (64*15) Case0216.rowBlock00015=true
                  exact block_00015
                ·
                  have he : b=16 := by omega
                  subst b
                  change blockCheck caseLookup (64*16) Case0216.rowBlock00016=true
                  exact block_00016
          ·
            by_cases h20 : b<20
            ·
              by_cases h18 : b<18
              ·
                have he : b=17 := by omega
                subst b
                change blockCheck caseLookup (64*17) Case0216.rowBlock00017=true
                exact block_00017
              ·
                by_cases h19 : b<19
                ·
                  have he : b=18 := by omega
                  subst b
                  change blockCheck caseLookup (64*18) Case0216.rowBlock00018=true
                  exact block_00018
                ·
                  have he : b=19 := by omega
                  subst b
                  change blockCheck caseLookup (64*19) Case0216.rowBlock00019=true
                  exact block_00019
            ·
              by_cases h21 : b<21
              ·
                have he : b=20 := by omega
                subst b
                change blockCheck caseLookup (64*20) Case0216.rowBlock00020=true
                exact block_00020
              ·
                by_cases h22 : b<22
                ·
                  have he : b=21 := by omega
                  subst b
                  change blockCheck caseLookup (64*21) Case0216.rowBlock00021=true
                  exact block_00021
                ·
                  have he : b=22 := by omega
                  subst b
                  change blockCheck caseLookup (64*22) Case0216.rowBlock00022=true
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
                change blockCheck caseLookup (64*23) Case0216.rowBlock00023=true
                exact block_00023
              ·
                by_cases h25 : b<25
                ·
                  have he : b=24 := by omega
                  subst b
                  change blockCheck caseLookup (64*24) Case0216.rowBlock00024=true
                  exact block_00024
                ·
                  have he : b=25 := by omega
                  subst b
                  change blockCheck caseLookup (64*25) Case0216.rowBlock00025=true
                  exact block_00025
            ·
              by_cases h27 : b<27
              ·
                have he : b=26 := by omega
                subst b
                change blockCheck caseLookup (64*26) Case0216.rowBlock00026=true
                exact block_00026
              ·
                by_cases h28 : b<28
                ·
                  have he : b=27 := by omega
                  subst b
                  change blockCheck caseLookup (64*27) Case0216.rowBlock00027=true
                  exact block_00027
                ·
                  have he : b=28 := by omega
                  subst b
                  change blockCheck caseLookup (64*28) Case0216.rowBlock00028=true
                  exact block_00028
          ·
            by_cases h32 : b<32
            ·
              by_cases h30 : b<30
              ·
                have he : b=29 := by omega
                subst b
                change blockCheck caseLookup (64*29) Case0216.rowBlock00029=true
                exact block_00029
              ·
                by_cases h31 : b<31
                ·
                  have he : b=30 := by omega
                  subst b
                  change blockCheck caseLookup (64*30) Case0216.rowBlock00030=true
                  exact block_00030
                ·
                  have he : b=31 := by omega
                  subst b
                  change blockCheck caseLookup (64*31) Case0216.rowBlock00031=true
                  exact block_00031
            ·
              by_cases h33 : b<33
              ·
                have he : b=32 := by omega
                subst b
                change blockCheck caseLookup (64*32) Case0216.rowBlock00032=true
                exact block_00032
              ·
                by_cases h34 : b<34
                ·
                  have he : b=33 := by omega
                  subst b
                  change blockCheck caseLookup (64*33) Case0216.rowBlock00033=true
                  exact block_00033
                ·
                  have he : b=34 := by omega
                  subst b
                  change blockCheck caseLookup (64*34) Case0216.rowBlock00034=true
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
                change blockCheck caseLookup (64*35) Case0216.rowBlock00035=true
                exact block_00035
              ·
                by_cases h37 : b<37
                ·
                  have he : b=36 := by omega
                  subst b
                  change blockCheck caseLookup (64*36) Case0216.rowBlock00036=true
                  exact block_00036
                ·
                  have he : b=37 := by omega
                  subst b
                  change blockCheck caseLookup (64*37) Case0216.rowBlock00037=true
                  exact block_00037
            ·
              by_cases h39 : b<39
              ·
                have he : b=38 := by omega
                subst b
                change blockCheck caseLookup (64*38) Case0216.rowBlock00038=true
                exact block_00038
              ·
                by_cases h40 : b<40
                ·
                  have he : b=39 := by omega
                  subst b
                  change blockCheck caseLookup (64*39) Case0216.rowBlock00039=true
                  exact block_00039
                ·
                  have he : b=40 := by omega
                  subst b
                  change blockCheck caseLookup (64*40) Case0216.rowBlock00040=true
                  exact block_00040
          ·
            by_cases h44 : b<44
            ·
              by_cases h42 : b<42
              ·
                have he : b=41 := by omega
                subst b
                change blockCheck caseLookup (64*41) Case0216.rowBlock00041=true
                exact block_00041
              ·
                by_cases h43 : b<43
                ·
                  have he : b=42 := by omega
                  subst b
                  change blockCheck caseLookup (64*42) Case0216.rowBlock00042=true
                  exact block_00042
                ·
                  have he : b=43 := by omega
                  subst b
                  change blockCheck caseLookup (64*43) Case0216.rowBlock00043=true
                  exact block_00043
            ·
              by_cases h45 : b<45
              ·
                have he : b=44 := by omega
                subst b
                change blockCheck caseLookup (64*44) Case0216.rowBlock00044=true
                exact block_00044
              ·
                by_cases h46 : b<46
                ·
                  have he : b=45 := by omega
                  subst b
                  change blockCheck caseLookup (64*45) Case0216.rowBlock00045=true
                  exact block_00045
                ·
                  have he : b=46 := by omega
                  subst b
                  change blockCheck caseLookup (64*46) Case0216.rowBlock00046=true
                  exact block_00046
    ·
      by_cases h70 : b<70
      ·
        by_cases h58 : b<58
        ·
          by_cases h52 : b<52
          ·
            by_cases h49 : b<49
            ·
              by_cases h48 : b<48
              ·
                have he : b=47 := by omega
                subst b
                change blockCheck caseLookup (64*47) Case0216.rowBlock00047=true
                exact block_00047
              ·
                have he : b=48 := by omega
                subst b
                change blockCheck caseLookup (64*48) Case0216.rowBlock00048=true
                exact block_00048
            ·
              by_cases h50 : b<50
              ·
                have he : b=49 := by omega
                subst b
                change blockCheck caseLookup (64*49) Case0216.rowBlock00049=true
                exact block_00049
              ·
                by_cases h51 : b<51
                ·
                  have he : b=50 := by omega
                  subst b
                  change blockCheck caseLookup (64*50) Case0216.rowBlock00050=true
                  exact block_00050
                ·
                  have he : b=51 := by omega
                  subst b
                  change blockCheck caseLookup (64*51) Case0216.rowBlock00051=true
                  exact block_00051
          ·
            by_cases h55 : b<55
            ·
              by_cases h53 : b<53
              ·
                have he : b=52 := by omega
                subst b
                change blockCheck caseLookup (64*52) Case0216.rowBlock00052=true
                exact block_00052
              ·
                by_cases h54 : b<54
                ·
                  have he : b=53 := by omega
                  subst b
                  change blockCheck caseLookup (64*53) Case0216.rowBlock00053=true
                  exact block_00053
                ·
                  have he : b=54 := by omega
                  subst b
                  change blockCheck caseLookup (64*54) Case0216.rowBlock00054=true
                  exact block_00054
            ·
              by_cases h56 : b<56
              ·
                have he : b=55 := by omega
                subst b
                change blockCheck caseLookup (64*55) Case0216.rowBlock00055=true
                exact block_00055
              ·
                by_cases h57 : b<57
                ·
                  have he : b=56 := by omega
                  subst b
                  change blockCheck caseLookup (64*56) Case0216.rowBlock00056=true
                  exact block_00056
                ·
                  have he : b=57 := by omega
                  subst b
                  change blockCheck caseLookup (64*57) Case0216.rowBlock00057=true
                  exact block_00057
        ·
          by_cases h64 : b<64
          ·
            by_cases h61 : b<61
            ·
              by_cases h59 : b<59
              ·
                have he : b=58 := by omega
                subst b
                change blockCheck caseLookup (64*58) Case0216.rowBlock00058=true
                exact block_00058
              ·
                by_cases h60 : b<60
                ·
                  have he : b=59 := by omega
                  subst b
                  change blockCheck caseLookup (64*59) Case0216.rowBlock00059=true
                  exact block_00059
                ·
                  have he : b=60 := by omega
                  subst b
                  change blockCheck caseLookup (64*60) Case0216.rowBlock00060=true
                  exact block_00060
            ·
              by_cases h62 : b<62
              ·
                have he : b=61 := by omega
                subst b
                change blockCheck caseLookup (64*61) Case0216.rowBlock00061=true
                exact block_00061
              ·
                by_cases h63 : b<63
                ·
                  have he : b=62 := by omega
                  subst b
                  change blockCheck caseLookup (64*62) Case0216.rowBlock00062=true
                  exact block_00062
                ·
                  have he : b=63 := by omega
                  subst b
                  change blockCheck caseLookup (64*63) Case0216.rowBlock00063=true
                  exact block_00063
          ·
            by_cases h67 : b<67
            ·
              by_cases h65 : b<65
              ·
                have he : b=64 := by omega
                subst b
                change blockCheck caseLookup (64*64) Case0216.rowBlock00064=true
                exact block_00064
              ·
                by_cases h66 : b<66
                ·
                  have he : b=65 := by omega
                  subst b
                  change blockCheck caseLookup (64*65) Case0216.rowBlock00065=true
                  exact block_00065
                ·
                  have he : b=66 := by omega
                  subst b
                  change blockCheck caseLookup (64*66) Case0216.rowBlock00066=true
                  exact block_00066
            ·
              by_cases h68 : b<68
              ·
                have he : b=67 := by omega
                subst b
                change blockCheck caseLookup (64*67) Case0216.rowBlock00067=true
                exact block_00067
              ·
                by_cases h69 : b<69
                ·
                  have he : b=68 := by omega
                  subst b
                  change blockCheck caseLookup (64*68) Case0216.rowBlock00068=true
                  exact block_00068
                ·
                  have he : b=69 := by omega
                  subst b
                  change blockCheck caseLookup (64*69) Case0216.rowBlock00069=true
                  exact block_00069
      ·
        by_cases h82 : b<82
        ·
          by_cases h76 : b<76
          ·
            by_cases h73 : b<73
            ·
              by_cases h71 : b<71
              ·
                have he : b=70 := by omega
                subst b
                change blockCheck caseLookup (64*70) Case0216.rowBlock00070=true
                exact block_00070
              ·
                by_cases h72 : b<72
                ·
                  have he : b=71 := by omega
                  subst b
                  change blockCheck caseLookup (64*71) Case0216.rowBlock00071=true
                  exact block_00071
                ·
                  have he : b=72 := by omega
                  subst b
                  change blockCheck caseLookup (64*72) Case0216.rowBlock00072=true
                  exact block_00072
            ·
              by_cases h74 : b<74
              ·
                have he : b=73 := by omega
                subst b
                change blockCheck caseLookup (64*73) Case0216.rowBlock00073=true
                exact block_00073
              ·
                by_cases h75 : b<75
                ·
                  have he : b=74 := by omega
                  subst b
                  change blockCheck caseLookup (64*74) Case0216.rowBlock00074=true
                  exact block_00074
                ·
                  have he : b=75 := by omega
                  subst b
                  change blockCheck caseLookup (64*75) Case0216.rowBlock00075=true
                  exact block_00075
          ·
            by_cases h79 : b<79
            ·
              by_cases h77 : b<77
              ·
                have he : b=76 := by omega
                subst b
                change blockCheck caseLookup (64*76) Case0216.rowBlock00076=true
                exact block_00076
              ·
                by_cases h78 : b<78
                ·
                  have he : b=77 := by omega
                  subst b
                  change blockCheck caseLookup (64*77) Case0216.rowBlock00077=true
                  exact block_00077
                ·
                  have he : b=78 := by omega
                  subst b
                  change blockCheck caseLookup (64*78) Case0216.rowBlock00078=true
                  exact block_00078
            ·
              by_cases h80 : b<80
              ·
                have he : b=79 := by omega
                subst b
                change blockCheck caseLookup (64*79) Case0216.rowBlock00079=true
                exact block_00079
              ·
                by_cases h81 : b<81
                ·
                  have he : b=80 := by omega
                  subst b
                  change blockCheck caseLookup (64*80) Case0216.rowBlock00080=true
                  exact block_00080
                ·
                  have he : b=81 := by omega
                  subst b
                  change blockCheck caseLookup (64*81) Case0216.rowBlock00081=true
                  exact block_00081
        ·
          by_cases h88 : b<88
          ·
            by_cases h85 : b<85
            ·
              by_cases h83 : b<83
              ·
                have he : b=82 := by omega
                subst b
                change blockCheck caseLookup (64*82) Case0216.rowBlock00082=true
                exact block_00082
              ·
                by_cases h84 : b<84
                ·
                  have he : b=83 := by omega
                  subst b
                  change blockCheck caseLookup (64*83) Case0216.rowBlock00083=true
                  exact block_00083
                ·
                  have he : b=84 := by omega
                  subst b
                  change blockCheck caseLookup (64*84) Case0216.rowBlock00084=true
                  exact block_00084
            ·
              by_cases h86 : b<86
              ·
                have he : b=85 := by omega
                subst b
                change blockCheck caseLookup (64*85) Case0216.rowBlock00085=true
                exact block_00085
              ·
                by_cases h87 : b<87
                ·
                  have he : b=86 := by omega
                  subst b
                  change blockCheck caseLookup (64*86) Case0216.rowBlock00086=true
                  exact block_00086
                ·
                  have he : b=87 := by omega
                  subst b
                  change blockCheck caseLookup (64*87) Case0216.rowBlock00087=true
                  exact block_00087
          ·
            by_cases h91 : b<91
            ·
              by_cases h89 : b<89
              ·
                have he : b=88 := by omega
                subst b
                change blockCheck caseLookup (64*88) Case0216.rowBlock00088=true
                exact block_00088
              ·
                by_cases h90 : b<90
                ·
                  have he : b=89 := by omega
                  subst b
                  change blockCheck caseLookup (64*89) Case0216.rowBlock00089=true
                  exact block_00089
                ·
                  have he : b=90 := by omega
                  subst b
                  change blockCheck caseLookup (64*90) Case0216.rowBlock00090=true
                  exact block_00090
            ·
              by_cases h92 : b<92
              ·
                have he : b=91 := by omega
                subst b
                change blockCheck caseLookup (64*91) Case0216.rowBlock00091=true
                exact block_00091
              ·
                by_cases h93 : b<93
                ·
                  have he : b=92 := by omega
                  subst b
                  change blockCheck caseLookup (64*92) Case0216.rowBlock00092=true
                  exact block_00092
                ·
                  have he : b=93 := by omega
                  subst b
                  change blockCheck caseLookup (64*93) Case0216.rowBlock00093=true
                  exact block_00093
  ·
    by_cases h141 : b<141
    ·
      by_cases h117 : b<117
      ·
        by_cases h105 : b<105
        ·
          by_cases h99 : b<99
          ·
            by_cases h96 : b<96
            ·
              by_cases h95 : b<95
              ·
                have he : b=94 := by omega
                subst b
                change blockCheck caseLookup (64*94) Case0216.rowBlock00094=true
                exact block_00094
              ·
                have he : b=95 := by omega
                subst b
                change blockCheck caseLookup (64*95) Case0216.rowBlock00095=true
                exact block_00095
            ·
              by_cases h97 : b<97
              ·
                have he : b=96 := by omega
                subst b
                change blockCheck caseLookup (64*96) Case0216.rowBlock00096=true
                exact block_00096
              ·
                by_cases h98 : b<98
                ·
                  have he : b=97 := by omega
                  subst b
                  change blockCheck caseLookup (64*97) Case0216.rowBlock00097=true
                  exact block_00097
                ·
                  have he : b=98 := by omega
                  subst b
                  change blockCheck caseLookup (64*98) Case0216.rowBlock00098=true
                  exact block_00098
          ·
            by_cases h102 : b<102
            ·
              by_cases h100 : b<100
              ·
                have he : b=99 := by omega
                subst b
                change blockCheck caseLookup (64*99) Case0216.rowBlock00099=true
                exact block_00099
              ·
                by_cases h101 : b<101
                ·
                  have he : b=100 := by omega
                  subst b
                  change blockCheck caseLookup (64*100) Case0216.rowBlock00100=true
                  exact block_00100
                ·
                  have he : b=101 := by omega
                  subst b
                  change blockCheck caseLookup (64*101) Case0216.rowBlock00101=true
                  exact block_00101
            ·
              by_cases h103 : b<103
              ·
                have he : b=102 := by omega
                subst b
                change blockCheck caseLookup (64*102) Case0216.rowBlock00102=true
                exact block_00102
              ·
                by_cases h104 : b<104
                ·
                  have he : b=103 := by omega
                  subst b
                  change blockCheck caseLookup (64*103) Case0216.rowBlock00103=true
                  exact block_00103
                ·
                  have he : b=104 := by omega
                  subst b
                  change blockCheck caseLookup (64*104) Case0216.rowBlock00104=true
                  exact block_00104
        ·
          by_cases h111 : b<111
          ·
            by_cases h108 : b<108
            ·
              by_cases h106 : b<106
              ·
                have he : b=105 := by omega
                subst b
                change blockCheck caseLookup (64*105) Case0216.rowBlock00105=true
                exact block_00105
              ·
                by_cases h107 : b<107
                ·
                  have he : b=106 := by omega
                  subst b
                  change blockCheck caseLookup (64*106) Case0216.rowBlock00106=true
                  exact block_00106
                ·
                  have he : b=107 := by omega
                  subst b
                  change blockCheck caseLookup (64*107) Case0216.rowBlock00107=true
                  exact block_00107
            ·
              by_cases h109 : b<109
              ·
                have he : b=108 := by omega
                subst b
                change blockCheck caseLookup (64*108) Case0216.rowBlock00108=true
                exact block_00108
              ·
                by_cases h110 : b<110
                ·
                  have he : b=109 := by omega
                  subst b
                  change blockCheck caseLookup (64*109) Case0216.rowBlock00109=true
                  exact block_00109
                ·
                  have he : b=110 := by omega
                  subst b
                  change blockCheck caseLookup (64*110) Case0216.rowBlock00110=true
                  exact block_00110
          ·
            by_cases h114 : b<114
            ·
              by_cases h112 : b<112
              ·
                have he : b=111 := by omega
                subst b
                change blockCheck caseLookup (64*111) Case0216.rowBlock00111=true
                exact block_00111
              ·
                by_cases h113 : b<113
                ·
                  have he : b=112 := by omega
                  subst b
                  change blockCheck caseLookup (64*112) Case0216.rowBlock00112=true
                  exact block_00112
                ·
                  have he : b=113 := by omega
                  subst b
                  change blockCheck caseLookup (64*113) Case0216.rowBlock00113=true
                  exact block_00113
            ·
              by_cases h115 : b<115
              ·
                have he : b=114 := by omega
                subst b
                change blockCheck caseLookup (64*114) Case0216.rowBlock00114=true
                exact block_00114
              ·
                by_cases h116 : b<116
                ·
                  have he : b=115 := by omega
                  subst b
                  change blockCheck caseLookup (64*115) Case0216.rowBlock00115=true
                  exact block_00115
                ·
                  have he : b=116 := by omega
                  subst b
                  change blockCheck caseLookup (64*116) Case0216.rowBlock00116=true
                  exact block_00116
      ·
        by_cases h129 : b<129
        ·
          by_cases h123 : b<123
          ·
            by_cases h120 : b<120
            ·
              by_cases h118 : b<118
              ·
                have he : b=117 := by omega
                subst b
                change blockCheck caseLookup (64*117) Case0216.rowBlock00117=true
                exact block_00117
              ·
                by_cases h119 : b<119
                ·
                  have he : b=118 := by omega
                  subst b
                  change blockCheck caseLookup (64*118) Case0216.rowBlock00118=true
                  exact block_00118
                ·
                  have he : b=119 := by omega
                  subst b
                  change blockCheck caseLookup (64*119) Case0216.rowBlock00119=true
                  exact block_00119
            ·
              by_cases h121 : b<121
              ·
                have he : b=120 := by omega
                subst b
                change blockCheck caseLookup (64*120) Case0216.rowBlock00120=true
                exact block_00120
              ·
                by_cases h122 : b<122
                ·
                  have he : b=121 := by omega
                  subst b
                  change blockCheck caseLookup (64*121) Case0216.rowBlock00121=true
                  exact block_00121
                ·
                  have he : b=122 := by omega
                  subst b
                  change blockCheck caseLookup (64*122) Case0216.rowBlock00122=true
                  exact block_00122
          ·
            by_cases h126 : b<126
            ·
              by_cases h124 : b<124
              ·
                have he : b=123 := by omega
                subst b
                change blockCheck caseLookup (64*123) Case0216.rowBlock00123=true
                exact block_00123
              ·
                by_cases h125 : b<125
                ·
                  have he : b=124 := by omega
                  subst b
                  change blockCheck caseLookup (64*124) Case0216.rowBlock00124=true
                  exact block_00124
                ·
                  have he : b=125 := by omega
                  subst b
                  change blockCheck caseLookup (64*125) Case0216.rowBlock00125=true
                  exact block_00125
            ·
              by_cases h127 : b<127
              ·
                have he : b=126 := by omega
                subst b
                change blockCheck caseLookup (64*126) Case0216.rowBlock00126=true
                exact block_00126
              ·
                by_cases h128 : b<128
                ·
                  have he : b=127 := by omega
                  subst b
                  change blockCheck caseLookup (64*127) Case0216.rowBlock00127=true
                  exact block_00127
                ·
                  have he : b=128 := by omega
                  subst b
                  change blockCheck caseLookup (64*128) Case0216.rowBlock00128=true
                  exact block_00128
        ·
          by_cases h135 : b<135
          ·
            by_cases h132 : b<132
            ·
              by_cases h130 : b<130
              ·
                have he : b=129 := by omega
                subst b
                change blockCheck caseLookup (64*129) Case0216.rowBlock00129=true
                exact block_00129
              ·
                by_cases h131 : b<131
                ·
                  have he : b=130 := by omega
                  subst b
                  change blockCheck caseLookup (64*130) Case0216.rowBlock00130=true
                  exact block_00130
                ·
                  have he : b=131 := by omega
                  subst b
                  change blockCheck caseLookup (64*131) Case0216.rowBlock00131=true
                  exact block_00131
            ·
              by_cases h133 : b<133
              ·
                have he : b=132 := by omega
                subst b
                change blockCheck caseLookup (64*132) Case0216.rowBlock00132=true
                exact block_00132
              ·
                by_cases h134 : b<134
                ·
                  have he : b=133 := by omega
                  subst b
                  change blockCheck caseLookup (64*133) Case0216.rowBlock00133=true
                  exact block_00133
                ·
                  have he : b=134 := by omega
                  subst b
                  change blockCheck caseLookup (64*134) Case0216.rowBlock00134=true
                  exact block_00134
          ·
            by_cases h138 : b<138
            ·
              by_cases h136 : b<136
              ·
                have he : b=135 := by omega
                subst b
                change blockCheck caseLookup (64*135) Case0216.rowBlock00135=true
                exact block_00135
              ·
                by_cases h137 : b<137
                ·
                  have he : b=136 := by omega
                  subst b
                  change blockCheck caseLookup (64*136) Case0216.rowBlock00136=true
                  exact block_00136
                ·
                  have he : b=137 := by omega
                  subst b
                  change blockCheck caseLookup (64*137) Case0216.rowBlock00137=true
                  exact block_00137
            ·
              by_cases h139 : b<139
              ·
                have he : b=138 := by omega
                subst b
                change blockCheck caseLookup (64*138) Case0216.rowBlock00138=true
                exact block_00138
              ·
                by_cases h140 : b<140
                ·
                  have he : b=139 := by omega
                  subst b
                  change blockCheck caseLookup (64*139) Case0216.rowBlock00139=true
                  exact block_00139
                ·
                  have he : b=140 := by omega
                  subst b
                  change blockCheck caseLookup (64*140) Case0216.rowBlock00140=true
                  exact block_00140
    ·
      by_cases h164 : b<164
      ·
        by_cases h152 : b<152
        ·
          by_cases h146 : b<146
          ·
            by_cases h143 : b<143
            ·
              by_cases h142 : b<142
              ·
                have he : b=141 := by omega
                subst b
                change blockCheck caseLookup (64*141) Case0216.rowBlock00141=true
                exact block_00141
              ·
                have he : b=142 := by omega
                subst b
                change blockCheck caseLookup (64*142) Case0216.rowBlock00142=true
                exact block_00142
            ·
              by_cases h144 : b<144
              ·
                have he : b=143 := by omega
                subst b
                change blockCheck caseLookup (64*143) Case0216.rowBlock00143=true
                exact block_00143
              ·
                by_cases h145 : b<145
                ·
                  have he : b=144 := by omega
                  subst b
                  change blockCheck caseLookup (64*144) Case0216.rowBlock00144=true
                  exact block_00144
                ·
                  have he : b=145 := by omega
                  subst b
                  change blockCheck caseLookup (64*145) Case0216.rowBlock00145=true
                  exact block_00145
          ·
            by_cases h149 : b<149
            ·
              by_cases h147 : b<147
              ·
                have he : b=146 := by omega
                subst b
                change blockCheck caseLookup (64*146) Case0216.rowBlock00146=true
                exact block_00146
              ·
                by_cases h148 : b<148
                ·
                  have he : b=147 := by omega
                  subst b
                  change blockCheck caseLookup (64*147) Case0216.rowBlock00147=true
                  exact block_00147
                ·
                  have he : b=148 := by omega
                  subst b
                  change blockCheck caseLookup (64*148) Case0216.rowBlock00148=true
                  exact block_00148
            ·
              by_cases h150 : b<150
              ·
                have he : b=149 := by omega
                subst b
                change blockCheck caseLookup (64*149) Case0216.rowBlock00149=true
                exact block_00149
              ·
                by_cases h151 : b<151
                ·
                  have he : b=150 := by omega
                  subst b
                  change blockCheck caseLookup (64*150) Case0216.rowBlock00150=true
                  exact block_00150
                ·
                  have he : b=151 := by omega
                  subst b
                  change blockCheck caseLookup (64*151) Case0216.rowBlock00151=true
                  exact block_00151
        ·
          by_cases h158 : b<158
          ·
            by_cases h155 : b<155
            ·
              by_cases h153 : b<153
              ·
                have he : b=152 := by omega
                subst b
                change blockCheck caseLookup (64*152) Case0216.rowBlock00152=true
                exact block_00152
              ·
                by_cases h154 : b<154
                ·
                  have he : b=153 := by omega
                  subst b
                  change blockCheck caseLookup (64*153) Case0216.rowBlock00153=true
                  exact block_00153
                ·
                  have he : b=154 := by omega
                  subst b
                  change blockCheck caseLookup (64*154) Case0216.rowBlock00154=true
                  exact block_00154
            ·
              by_cases h156 : b<156
              ·
                have he : b=155 := by omega
                subst b
                change blockCheck caseLookup (64*155) Case0216.rowBlock00155=true
                exact block_00155
              ·
                by_cases h157 : b<157
                ·
                  have he : b=156 := by omega
                  subst b
                  change blockCheck caseLookup (64*156) Case0216.rowBlock00156=true
                  exact block_00156
                ·
                  have he : b=157 := by omega
                  subst b
                  change blockCheck caseLookup (64*157) Case0216.rowBlock00157=true
                  exact block_00157
          ·
            by_cases h161 : b<161
            ·
              by_cases h159 : b<159
              ·
                have he : b=158 := by omega
                subst b
                change blockCheck caseLookup (64*158) Case0216.rowBlock00158=true
                exact block_00158
              ·
                by_cases h160 : b<160
                ·
                  have he : b=159 := by omega
                  subst b
                  change blockCheck caseLookup (64*159) Case0216.rowBlock00159=true
                  exact block_00159
                ·
                  have he : b=160 := by omega
                  subst b
                  change blockCheck caseLookup (64*160) Case0216.rowBlock00160=true
                  exact block_00160
            ·
              by_cases h162 : b<162
              ·
                have he : b=161 := by omega
                subst b
                change blockCheck caseLookup (64*161) Case0216.rowBlock00161=true
                exact block_00161
              ·
                by_cases h163 : b<163
                ·
                  have he : b=162 := by omega
                  subst b
                  change blockCheck caseLookup (64*162) Case0216.rowBlock00162=true
                  exact block_00162
                ·
                  have he : b=163 := by omega
                  subst b
                  change blockCheck caseLookup (64*163) Case0216.rowBlock00163=true
                  exact block_00163
      ·
        by_cases h176 : b<176
        ·
          by_cases h170 : b<170
          ·
            by_cases h167 : b<167
            ·
              by_cases h165 : b<165
              ·
                have he : b=164 := by omega
                subst b
                change blockCheck caseLookup (64*164) Case0216.rowBlock00164=true
                exact block_00164
              ·
                by_cases h166 : b<166
                ·
                  have he : b=165 := by omega
                  subst b
                  change blockCheck caseLookup (64*165) Case0216.rowBlock00165=true
                  exact block_00165
                ·
                  have he : b=166 := by omega
                  subst b
                  change blockCheck caseLookup (64*166) Case0216.rowBlock00166=true
                  exact block_00166
            ·
              by_cases h168 : b<168
              ·
                have he : b=167 := by omega
                subst b
                change blockCheck caseLookup (64*167) Case0216.rowBlock00167=true
                exact block_00167
              ·
                by_cases h169 : b<169
                ·
                  have he : b=168 := by omega
                  subst b
                  change blockCheck caseLookup (64*168) Case0216.rowBlock00168=true
                  exact block_00168
                ·
                  have he : b=169 := by omega
                  subst b
                  change blockCheck caseLookup (64*169) Case0216.rowBlock00169=true
                  exact block_00169
          ·
            by_cases h173 : b<173
            ·
              by_cases h171 : b<171
              ·
                have he : b=170 := by omega
                subst b
                change blockCheck caseLookup (64*170) Case0216.rowBlock00170=true
                exact block_00170
              ·
                by_cases h172 : b<172
                ·
                  have he : b=171 := by omega
                  subst b
                  change blockCheck caseLookup (64*171) Case0216.rowBlock00171=true
                  exact block_00171
                ·
                  have he : b=172 := by omega
                  subst b
                  change blockCheck caseLookup (64*172) Case0216.rowBlock00172=true
                  exact block_00172
            ·
              by_cases h174 : b<174
              ·
                have he : b=173 := by omega
                subst b
                change blockCheck caseLookup (64*173) Case0216.rowBlock00173=true
                exact block_00173
              ·
                by_cases h175 : b<175
                ·
                  have he : b=174 := by omega
                  subst b
                  change blockCheck caseLookup (64*174) Case0216.rowBlock00174=true
                  exact block_00174
                ·
                  have he : b=175 := by omega
                  subst b
                  change blockCheck caseLookup (64*175) Case0216.rowBlock00175=true
                  exact block_00175
        ·
          by_cases h182 : b<182
          ·
            by_cases h179 : b<179
            ·
              by_cases h177 : b<177
              ·
                have he : b=176 := by omega
                subst b
                change blockCheck caseLookup (64*176) Case0216.rowBlock00176=true
                exact block_00176
              ·
                by_cases h178 : b<178
                ·
                  have he : b=177 := by omega
                  subst b
                  change blockCheck caseLookup (64*177) Case0216.rowBlock00177=true
                  exact block_00177
                ·
                  have he : b=178 := by omega
                  subst b
                  change blockCheck caseLookup (64*178) Case0216.rowBlock00178=true
                  exact block_00178
            ·
              by_cases h180 : b<180
              ·
                have he : b=179 := by omega
                subst b
                change blockCheck caseLookup (64*179) Case0216.rowBlock00179=true
                exact block_00179
              ·
                by_cases h181 : b<181
                ·
                  have he : b=180 := by omega
                  subst b
                  change blockCheck caseLookup (64*180) Case0216.rowBlock00180=true
                  exact block_00180
                ·
                  have he : b=181 := by omega
                  subst b
                  change blockCheck caseLookup (64*181) Case0216.rowBlock00181=true
                  exact block_00181
          ·
            by_cases h185 : b<185
            ·
              by_cases h183 : b<183
              ·
                have he : b=182 := by omega
                subst b
                change blockCheck caseLookup (64*182) Case0216.rowBlock00182=true
                exact block_00182
              ·
                by_cases h184 : b<184
                ·
                  have he : b=183 := by omega
                  subst b
                  change blockCheck caseLookup (64*183) Case0216.rowBlock00183=true
                  exact block_00183
                ·
                  have he : b=184 := by omega
                  subst b
                  change blockCheck caseLookup (64*184) Case0216.rowBlock00184=true
                  exact block_00184
            ·
              by_cases h186 : b<186
              ·
                have he : b=185 := by omega
                subst b
                change blockCheck caseLookup (64*185) Case0216.rowBlock00185=true
                exact block_00185
              ·
                by_cases h187 : b<187
                ·
                  have he : b=186 := by omega
                  subst b
                  change blockCheck caseLookup (64*186) Case0216.rowBlock00186=true
                  exact block_00186
                ·
                  have he : b=187 := by omega
                  subst b
                  change blockCheck caseLookup (64*187) Case0216.rowBlock00187=true
                  exact block_00187
theorem rows_checked (i : Nat) (hi : i<caseLookup.nodeCount) : rowCheck caseLookup i=true := by
  exact all_rows_of_blocks caseLookup Case0216.rowBlock blocks_checked
    (checked_block_sizes _ _ block_sizes_check) parent_binding i hi
#print axioms blocks_checked
#print axioms rows_checked
end TanukiP62.OutputGraphBranchCover.AcceptedCase0216
