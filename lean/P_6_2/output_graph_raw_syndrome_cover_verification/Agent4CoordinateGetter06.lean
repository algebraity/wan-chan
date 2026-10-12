import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4CoordinateCheck06_00
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4CoordinateCheck06_01
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4CoordinateCheck06_02
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4CoordinateCheck06_03
namespace TanukiP62.RawSyndromeCover.Agent4CoordinateCertificates
open CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem coordinate_family_06 (i : Nat) (hi : i<(getRawFrame 6).coordinateMaps.size) :
    coordinateMapCheck (getRawFrame 6) (getRawFrame 6).coordinateMaps[i]! = true := by
  change i<120 at hi
  by_cases h0_120 : i<60
  ·
    by_cases h0_60 : i<30
    ·
      by_cases h0_30 : i<15
      ·
        by_cases h0_15 : i<7
        ·
          by_cases h0_7 : i<3
          ·
            by_cases h0_3 : i<1
            ·
              have he : i=0 := by omega
              subst i
              exact coordinate_map_06_000
            ·
              by_cases h1_3 : i<2
              ·
                have he : i=1 := by omega
                subst i
                exact coordinate_map_06_001
              ·
                have he : i=2 := by omega
                subst i
                exact coordinate_map_06_002
          ·
            by_cases h3_7 : i<5
            ·
              by_cases h3_5 : i<4
              ·
                have he : i=3 := by omega
                subst i
                exact coordinate_map_06_003
              ·
                have he : i=4 := by omega
                subst i
                exact coordinate_map_06_004
            ·
              by_cases h5_7 : i<6
              ·
                have he : i=5 := by omega
                subst i
                exact coordinate_map_06_005
              ·
                have he : i=6 := by omega
                subst i
                exact coordinate_map_06_006
        ·
          by_cases h7_15 : i<11
          ·
            by_cases h7_11 : i<9
            ·
              by_cases h7_9 : i<8
              ·
                have he : i=7 := by omega
                subst i
                exact coordinate_map_06_007
              ·
                have he : i=8 := by omega
                subst i
                exact coordinate_map_06_008
            ·
              by_cases h9_11 : i<10
              ·
                have he : i=9 := by omega
                subst i
                exact coordinate_map_06_009
              ·
                have he : i=10 := by omega
                subst i
                exact coordinate_map_06_010
          ·
            by_cases h11_15 : i<13
            ·
              by_cases h11_13 : i<12
              ·
                have he : i=11 := by omega
                subst i
                exact coordinate_map_06_011
              ·
                have he : i=12 := by omega
                subst i
                exact coordinate_map_06_012
            ·
              by_cases h13_15 : i<14
              ·
                have he : i=13 := by omega
                subst i
                exact coordinate_map_06_013
              ·
                have he : i=14 := by omega
                subst i
                exact coordinate_map_06_014
      ·
        by_cases h15_30 : i<22
        ·
          by_cases h15_22 : i<18
          ·
            by_cases h15_18 : i<16
            ·
              have he : i=15 := by omega
              subst i
              exact coordinate_map_06_015
            ·
              by_cases h16_18 : i<17
              ·
                have he : i=16 := by omega
                subst i
                exact coordinate_map_06_016
              ·
                have he : i=17 := by omega
                subst i
                exact coordinate_map_06_017
          ·
            by_cases h18_22 : i<20
            ·
              by_cases h18_20 : i<19
              ·
                have he : i=18 := by omega
                subst i
                exact coordinate_map_06_018
              ·
                have he : i=19 := by omega
                subst i
                exact coordinate_map_06_019
            ·
              by_cases h20_22 : i<21
              ·
                have he : i=20 := by omega
                subst i
                exact coordinate_map_06_020
              ·
                have he : i=21 := by omega
                subst i
                exact coordinate_map_06_021
        ·
          by_cases h22_30 : i<26
          ·
            by_cases h22_26 : i<24
            ·
              by_cases h22_24 : i<23
              ·
                have he : i=22 := by omega
                subst i
                exact coordinate_map_06_022
              ·
                have he : i=23 := by omega
                subst i
                exact coordinate_map_06_023
            ·
              by_cases h24_26 : i<25
              ·
                have he : i=24 := by omega
                subst i
                exact coordinate_map_06_024
              ·
                have he : i=25 := by omega
                subst i
                exact coordinate_map_06_025
          ·
            by_cases h26_30 : i<28
            ·
              by_cases h26_28 : i<27
              ·
                have he : i=26 := by omega
                subst i
                exact coordinate_map_06_026
              ·
                have he : i=27 := by omega
                subst i
                exact coordinate_map_06_027
            ·
              by_cases h28_30 : i<29
              ·
                have he : i=28 := by omega
                subst i
                exact coordinate_map_06_028
              ·
                have he : i=29 := by omega
                subst i
                exact coordinate_map_06_029
    ·
      by_cases h30_60 : i<45
      ·
        by_cases h30_45 : i<37
        ·
          by_cases h30_37 : i<33
          ·
            by_cases h30_33 : i<31
            ·
              have he : i=30 := by omega
              subst i
              exact coordinate_map_06_030
            ·
              by_cases h31_33 : i<32
              ·
                have he : i=31 := by omega
                subst i
                exact coordinate_map_06_031
              ·
                have he : i=32 := by omega
                subst i
                exact coordinate_map_06_032
          ·
            by_cases h33_37 : i<35
            ·
              by_cases h33_35 : i<34
              ·
                have he : i=33 := by omega
                subst i
                exact coordinate_map_06_033
              ·
                have he : i=34 := by omega
                subst i
                exact coordinate_map_06_034
            ·
              by_cases h35_37 : i<36
              ·
                have he : i=35 := by omega
                subst i
                exact coordinate_map_06_035
              ·
                have he : i=36 := by omega
                subst i
                exact coordinate_map_06_036
        ·
          by_cases h37_45 : i<41
          ·
            by_cases h37_41 : i<39
            ·
              by_cases h37_39 : i<38
              ·
                have he : i=37 := by omega
                subst i
                exact coordinate_map_06_037
              ·
                have he : i=38 := by omega
                subst i
                exact coordinate_map_06_038
            ·
              by_cases h39_41 : i<40
              ·
                have he : i=39 := by omega
                subst i
                exact coordinate_map_06_039
              ·
                have he : i=40 := by omega
                subst i
                exact coordinate_map_06_040
          ·
            by_cases h41_45 : i<43
            ·
              by_cases h41_43 : i<42
              ·
                have he : i=41 := by omega
                subst i
                exact coordinate_map_06_041
              ·
                have he : i=42 := by omega
                subst i
                exact coordinate_map_06_042
            ·
              by_cases h43_45 : i<44
              ·
                have he : i=43 := by omega
                subst i
                exact coordinate_map_06_043
              ·
                have he : i=44 := by omega
                subst i
                exact coordinate_map_06_044
      ·
        by_cases h45_60 : i<52
        ·
          by_cases h45_52 : i<48
          ·
            by_cases h45_48 : i<46
            ·
              have he : i=45 := by omega
              subst i
              exact coordinate_map_06_045
            ·
              by_cases h46_48 : i<47
              ·
                have he : i=46 := by omega
                subst i
                exact coordinate_map_06_046
              ·
                have he : i=47 := by omega
                subst i
                exact coordinate_map_06_047
          ·
            by_cases h48_52 : i<50
            ·
              by_cases h48_50 : i<49
              ·
                have he : i=48 := by omega
                subst i
                exact coordinate_map_06_048
              ·
                have he : i=49 := by omega
                subst i
                exact coordinate_map_06_049
            ·
              by_cases h50_52 : i<51
              ·
                have he : i=50 := by omega
                subst i
                exact coordinate_map_06_050
              ·
                have he : i=51 := by omega
                subst i
                exact coordinate_map_06_051
        ·
          by_cases h52_60 : i<56
          ·
            by_cases h52_56 : i<54
            ·
              by_cases h52_54 : i<53
              ·
                have he : i=52 := by omega
                subst i
                exact coordinate_map_06_052
              ·
                have he : i=53 := by omega
                subst i
                exact coordinate_map_06_053
            ·
              by_cases h54_56 : i<55
              ·
                have he : i=54 := by omega
                subst i
                exact coordinate_map_06_054
              ·
                have he : i=55 := by omega
                subst i
                exact coordinate_map_06_055
          ·
            by_cases h56_60 : i<58
            ·
              by_cases h56_58 : i<57
              ·
                have he : i=56 := by omega
                subst i
                exact coordinate_map_06_056
              ·
                have he : i=57 := by omega
                subst i
                exact coordinate_map_06_057
            ·
              by_cases h58_60 : i<59
              ·
                have he : i=58 := by omega
                subst i
                exact coordinate_map_06_058
              ·
                have he : i=59 := by omega
                subst i
                exact coordinate_map_06_059
  ·
    by_cases h60_120 : i<90
    ·
      by_cases h60_90 : i<75
      ·
        by_cases h60_75 : i<67
        ·
          by_cases h60_67 : i<63
          ·
            by_cases h60_63 : i<61
            ·
              have he : i=60 := by omega
              subst i
              exact coordinate_map_06_060
            ·
              by_cases h61_63 : i<62
              ·
                have he : i=61 := by omega
                subst i
                exact coordinate_map_06_061
              ·
                have he : i=62 := by omega
                subst i
                exact coordinate_map_06_062
          ·
            by_cases h63_67 : i<65
            ·
              by_cases h63_65 : i<64
              ·
                have he : i=63 := by omega
                subst i
                exact coordinate_map_06_063
              ·
                have he : i=64 := by omega
                subst i
                exact coordinate_map_06_064
            ·
              by_cases h65_67 : i<66
              ·
                have he : i=65 := by omega
                subst i
                exact coordinate_map_06_065
              ·
                have he : i=66 := by omega
                subst i
                exact coordinate_map_06_066
        ·
          by_cases h67_75 : i<71
          ·
            by_cases h67_71 : i<69
            ·
              by_cases h67_69 : i<68
              ·
                have he : i=67 := by omega
                subst i
                exact coordinate_map_06_067
              ·
                have he : i=68 := by omega
                subst i
                exact coordinate_map_06_068
            ·
              by_cases h69_71 : i<70
              ·
                have he : i=69 := by omega
                subst i
                exact coordinate_map_06_069
              ·
                have he : i=70 := by omega
                subst i
                exact coordinate_map_06_070
          ·
            by_cases h71_75 : i<73
            ·
              by_cases h71_73 : i<72
              ·
                have he : i=71 := by omega
                subst i
                exact coordinate_map_06_071
              ·
                have he : i=72 := by omega
                subst i
                exact coordinate_map_06_072
            ·
              by_cases h73_75 : i<74
              ·
                have he : i=73 := by omega
                subst i
                exact coordinate_map_06_073
              ·
                have he : i=74 := by omega
                subst i
                exact coordinate_map_06_074
      ·
        by_cases h75_90 : i<82
        ·
          by_cases h75_82 : i<78
          ·
            by_cases h75_78 : i<76
            ·
              have he : i=75 := by omega
              subst i
              exact coordinate_map_06_075
            ·
              by_cases h76_78 : i<77
              ·
                have he : i=76 := by omega
                subst i
                exact coordinate_map_06_076
              ·
                have he : i=77 := by omega
                subst i
                exact coordinate_map_06_077
          ·
            by_cases h78_82 : i<80
            ·
              by_cases h78_80 : i<79
              ·
                have he : i=78 := by omega
                subst i
                exact coordinate_map_06_078
              ·
                have he : i=79 := by omega
                subst i
                exact coordinate_map_06_079
            ·
              by_cases h80_82 : i<81
              ·
                have he : i=80 := by omega
                subst i
                exact coordinate_map_06_080
              ·
                have he : i=81 := by omega
                subst i
                exact coordinate_map_06_081
        ·
          by_cases h82_90 : i<86
          ·
            by_cases h82_86 : i<84
            ·
              by_cases h82_84 : i<83
              ·
                have he : i=82 := by omega
                subst i
                exact coordinate_map_06_082
              ·
                have he : i=83 := by omega
                subst i
                exact coordinate_map_06_083
            ·
              by_cases h84_86 : i<85
              ·
                have he : i=84 := by omega
                subst i
                exact coordinate_map_06_084
              ·
                have he : i=85 := by omega
                subst i
                exact coordinate_map_06_085
          ·
            by_cases h86_90 : i<88
            ·
              by_cases h86_88 : i<87
              ·
                have he : i=86 := by omega
                subst i
                exact coordinate_map_06_086
              ·
                have he : i=87 := by omega
                subst i
                exact coordinate_map_06_087
            ·
              by_cases h88_90 : i<89
              ·
                have he : i=88 := by omega
                subst i
                exact coordinate_map_06_088
              ·
                have he : i=89 := by omega
                subst i
                exact coordinate_map_06_089
    ·
      by_cases h90_120 : i<105
      ·
        by_cases h90_105 : i<97
        ·
          by_cases h90_97 : i<93
          ·
            by_cases h90_93 : i<91
            ·
              have he : i=90 := by omega
              subst i
              exact coordinate_map_06_090
            ·
              by_cases h91_93 : i<92
              ·
                have he : i=91 := by omega
                subst i
                exact coordinate_map_06_091
              ·
                have he : i=92 := by omega
                subst i
                exact coordinate_map_06_092
          ·
            by_cases h93_97 : i<95
            ·
              by_cases h93_95 : i<94
              ·
                have he : i=93 := by omega
                subst i
                exact coordinate_map_06_093
              ·
                have he : i=94 := by omega
                subst i
                exact coordinate_map_06_094
            ·
              by_cases h95_97 : i<96
              ·
                have he : i=95 := by omega
                subst i
                exact coordinate_map_06_095
              ·
                have he : i=96 := by omega
                subst i
                exact coordinate_map_06_096
        ·
          by_cases h97_105 : i<101
          ·
            by_cases h97_101 : i<99
            ·
              by_cases h97_99 : i<98
              ·
                have he : i=97 := by omega
                subst i
                exact coordinate_map_06_097
              ·
                have he : i=98 := by omega
                subst i
                exact coordinate_map_06_098
            ·
              by_cases h99_101 : i<100
              ·
                have he : i=99 := by omega
                subst i
                exact coordinate_map_06_099
              ·
                have he : i=100 := by omega
                subst i
                exact coordinate_map_06_100
          ·
            by_cases h101_105 : i<103
            ·
              by_cases h101_103 : i<102
              ·
                have he : i=101 := by omega
                subst i
                exact coordinate_map_06_101
              ·
                have he : i=102 := by omega
                subst i
                exact coordinate_map_06_102
            ·
              by_cases h103_105 : i<104
              ·
                have he : i=103 := by omega
                subst i
                exact coordinate_map_06_103
              ·
                have he : i=104 := by omega
                subst i
                exact coordinate_map_06_104
      ·
        by_cases h105_120 : i<112
        ·
          by_cases h105_112 : i<108
          ·
            by_cases h105_108 : i<106
            ·
              have he : i=105 := by omega
              subst i
              exact coordinate_map_06_105
            ·
              by_cases h106_108 : i<107
              ·
                have he : i=106 := by omega
                subst i
                exact coordinate_map_06_106
              ·
                have he : i=107 := by omega
                subst i
                exact coordinate_map_06_107
          ·
            by_cases h108_112 : i<110
            ·
              by_cases h108_110 : i<109
              ·
                have he : i=108 := by omega
                subst i
                exact coordinate_map_06_108
              ·
                have he : i=109 := by omega
                subst i
                exact coordinate_map_06_109
            ·
              by_cases h110_112 : i<111
              ·
                have he : i=110 := by omega
                subst i
                exact coordinate_map_06_110
              ·
                have he : i=111 := by omega
                subst i
                exact coordinate_map_06_111
        ·
          by_cases h112_120 : i<116
          ·
            by_cases h112_116 : i<114
            ·
              by_cases h112_114 : i<113
              ·
                have he : i=112 := by omega
                subst i
                exact coordinate_map_06_112
              ·
                have he : i=113 := by omega
                subst i
                exact coordinate_map_06_113
            ·
              by_cases h114_116 : i<115
              ·
                have he : i=114 := by omega
                subst i
                exact coordinate_map_06_114
              ·
                have he : i=115 := by omega
                subst i
                exact coordinate_map_06_115
          ·
            by_cases h116_120 : i<118
            ·
              by_cases h116_118 : i<117
              ·
                have he : i=116 := by omega
                subst i
                exact coordinate_map_06_116
              ·
                have he : i=117 := by omega
                subst i
                exact coordinate_map_06_117
            ·
              by_cases h118_120 : i<119
              ·
                have he : i=118 := by omega
                subst i
                exact coordinate_map_06_118
              ·
                have he : i=119 := by omega
                subst i
                exact coordinate_map_06_119
#print axioms coordinate_family_06
end TanukiP62.RawSyndromeCover.Agent4CoordinateCertificates
