import P_6_2.heavy_syndrome_shape_cover.StreamChecks
import P_6_2.heavy_syndrome_shape_cover.Frame05
import P_6_2.heavy_syndrome_shape_cover.Frame05Part000Acceptance
import P_6_2.heavy_syndrome_shape_cover.Frame05Part001Acceptance
import P_6_2.heavy_syndrome_shape_cover.Frame05Part002Acceptance
import P_6_2.heavy_syndrome_shape_cover.Frame05Part003Acceptance
import P_6_2.heavy_syndrome_shape_cover.Frame05Part004Acceptance
import P_6_2.heavy_syndrome_shape_cover.Frame05Part005Acceptance
import P_6_2.heavy_syndrome_shape_cover.Frame05Part006Acceptance
import P_6_2.heavy_syndrome_shape_cover.Frame05Part007Acceptance
import P_6_2.heavy_syndrome_shape_cover.Frame05Part008Acceptance
import P_6_2.heavy_syndrome_shape_cover.Frame05Part009Acceptance
import P_6_2.heavy_syndrome_shape_cover.Frame05Part010Acceptance
import P_6_2.heavy_syndrome_shape_cover.Frame05Part011Acceptance
import P_6_2.heavy_syndrome_shape_cover.Frame05Part012Acceptance
import P_6_2.heavy_syndrome_shape_cover.Frame05Part013Acceptance
import P_6_2.heavy_syndrome_shape_cover.Frame05Part014Acceptance
import P_6_2.heavy_syndrome_shape_cover.Frame05Part015Acceptance
import P_6_2.heavy_syndrome_shape_cover.Frame05Part016Acceptance
import P_6_2.heavy_syndrome_shape_cover.Frame05Part017Acceptance
import P_6_2.heavy_syndrome_shape_cover.Frame05Part018Acceptance
import P_6_2.heavy_syndrome_shape_cover.Frame05Part019Acceptance
import P_6_2.heavy_syndrome_shape_cover.Frame05Part020Acceptance

namespace TanukiP62.HeavyShapeCover.CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem frame05_blocks_checked (b : Nat) : blockCheck false 5 (heavyFrame05Block b)=true := by
  by_cases hb : b<664
  ·
    by_cases h0_664 : b<332
    ·
      by_cases h0_332 : b<166
      ·
        by_cases h0_166 : b<83
        ·
          by_cases h0_83 : b<41
          ·
            by_cases h0_41 : b<20
            ·
              by_cases h0_20 : b<10
              ·
                by_cases h0_10 : b<5
                ·
                  by_cases h0_5 : b<2
                  ·
                    by_cases h0_2 : b<1
                    ·
                      have he : b=0 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0000=true
                      exact heavyFrame05Block0000_checked
                    ·
                      have he : b=1 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0001=true
                      exact heavyFrame05Block0001_checked
                  ·
                    by_cases h2_5 : b<3
                    ·
                      have he : b=2 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0002=true
                      exact heavyFrame05Block0002_checked
                    ·
                      by_cases h3_5 : b<4
                      ·
                        have he : b=3 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0003=true
                        exact heavyFrame05Block0003_checked
                      ·
                        have he : b=4 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0004=true
                        exact heavyFrame05Block0004_checked
                ·
                  by_cases h5_10 : b<7
                  ·
                    by_cases h5_7 : b<6
                    ·
                      have he : b=5 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0005=true
                      exact heavyFrame05Block0005_checked
                    ·
                      have he : b=6 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0006=true
                      exact heavyFrame05Block0006_checked
                  ·
                    by_cases h7_10 : b<8
                    ·
                      have he : b=7 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0007=true
                      exact heavyFrame05Block0007_checked
                    ·
                      by_cases h8_10 : b<9
                      ·
                        have he : b=8 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0008=true
                        exact heavyFrame05Block0008_checked
                      ·
                        have he : b=9 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0009=true
                        exact heavyFrame05Block0009_checked
              ·
                by_cases h10_20 : b<15
                ·
                  by_cases h10_15 : b<12
                  ·
                    by_cases h10_12 : b<11
                    ·
                      have he : b=10 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0010=true
                      exact heavyFrame05Block0010_checked
                    ·
                      have he : b=11 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0011=true
                      exact heavyFrame05Block0011_checked
                  ·
                    by_cases h12_15 : b<13
                    ·
                      have he : b=12 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0012=true
                      exact heavyFrame05Block0012_checked
                    ·
                      by_cases h13_15 : b<14
                      ·
                        have he : b=13 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0013=true
                        exact heavyFrame05Block0013_checked
                      ·
                        have he : b=14 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0014=true
                        exact heavyFrame05Block0014_checked
                ·
                  by_cases h15_20 : b<17
                  ·
                    by_cases h15_17 : b<16
                    ·
                      have he : b=15 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0015=true
                      exact heavyFrame05Block0015_checked
                    ·
                      have he : b=16 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0016=true
                      exact heavyFrame05Block0016_checked
                  ·
                    by_cases h17_20 : b<18
                    ·
                      have he : b=17 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0017=true
                      exact heavyFrame05Block0017_checked
                    ·
                      by_cases h18_20 : b<19
                      ·
                        have he : b=18 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0018=true
                        exact heavyFrame05Block0018_checked
                      ·
                        have he : b=19 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0019=true
                        exact heavyFrame05Block0019_checked
            ·
              by_cases h20_41 : b<30
              ·
                by_cases h20_30 : b<25
                ·
                  by_cases h20_25 : b<22
                  ·
                    by_cases h20_22 : b<21
                    ·
                      have he : b=20 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0020=true
                      exact heavyFrame05Block0020_checked
                    ·
                      have he : b=21 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0021=true
                      exact heavyFrame05Block0021_checked
                  ·
                    by_cases h22_25 : b<23
                    ·
                      have he : b=22 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0022=true
                      exact heavyFrame05Block0022_checked
                    ·
                      by_cases h23_25 : b<24
                      ·
                        have he : b=23 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0023=true
                        exact heavyFrame05Block0023_checked
                      ·
                        have he : b=24 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0024=true
                        exact heavyFrame05Block0024_checked
                ·
                  by_cases h25_30 : b<27
                  ·
                    by_cases h25_27 : b<26
                    ·
                      have he : b=25 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0025=true
                      exact heavyFrame05Block0025_checked
                    ·
                      have he : b=26 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0026=true
                      exact heavyFrame05Block0026_checked
                  ·
                    by_cases h27_30 : b<28
                    ·
                      have he : b=27 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0027=true
                      exact heavyFrame05Block0027_checked
                    ·
                      by_cases h28_30 : b<29
                      ·
                        have he : b=28 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0028=true
                        exact heavyFrame05Block0028_checked
                      ·
                        have he : b=29 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0029=true
                        exact heavyFrame05Block0029_checked
              ·
                by_cases h30_41 : b<35
                ·
                  by_cases h30_35 : b<32
                  ·
                    by_cases h30_32 : b<31
                    ·
                      have he : b=30 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0030=true
                      exact heavyFrame05Block0030_checked
                    ·
                      have he : b=31 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0031=true
                      exact heavyFrame05Block0031_checked
                  ·
                    by_cases h32_35 : b<33
                    ·
                      have he : b=32 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0032=true
                      exact heavyFrame05Block0032_checked
                    ·
                      by_cases h33_35 : b<34
                      ·
                        have he : b=33 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0033=true
                        exact heavyFrame05Block0033_checked
                      ·
                        have he : b=34 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0034=true
                        exact heavyFrame05Block0034_checked
                ·
                  by_cases h35_41 : b<38
                  ·
                    by_cases h35_38 : b<36
                    ·
                      have he : b=35 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0035=true
                      exact heavyFrame05Block0035_checked
                    ·
                      by_cases h36_38 : b<37
                      ·
                        have he : b=36 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0036=true
                        exact heavyFrame05Block0036_checked
                      ·
                        have he : b=37 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0037=true
                        exact heavyFrame05Block0037_checked
                  ·
                    by_cases h38_41 : b<39
                    ·
                      have he : b=38 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0038=true
                      exact heavyFrame05Block0038_checked
                    ·
                      by_cases h39_41 : b<40
                      ·
                        have he : b=39 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0039=true
                        exact heavyFrame05Block0039_checked
                      ·
                        have he : b=40 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0040=true
                        exact heavyFrame05Block0040_checked
          ·
            by_cases h41_83 : b<62
            ·
              by_cases h41_62 : b<51
              ·
                by_cases h41_51 : b<46
                ·
                  by_cases h41_46 : b<43
                  ·
                    by_cases h41_43 : b<42
                    ·
                      have he : b=41 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0041=true
                      exact heavyFrame05Block0041_checked
                    ·
                      have he : b=42 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0042=true
                      exact heavyFrame05Block0042_checked
                  ·
                    by_cases h43_46 : b<44
                    ·
                      have he : b=43 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0043=true
                      exact heavyFrame05Block0043_checked
                    ·
                      by_cases h44_46 : b<45
                      ·
                        have he : b=44 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0044=true
                        exact heavyFrame05Block0044_checked
                      ·
                        have he : b=45 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0045=true
                        exact heavyFrame05Block0045_checked
                ·
                  by_cases h46_51 : b<48
                  ·
                    by_cases h46_48 : b<47
                    ·
                      have he : b=46 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0046=true
                      exact heavyFrame05Block0046_checked
                    ·
                      have he : b=47 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0047=true
                      exact heavyFrame05Block0047_checked
                  ·
                    by_cases h48_51 : b<49
                    ·
                      have he : b=48 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0048=true
                      exact heavyFrame05Block0048_checked
                    ·
                      by_cases h49_51 : b<50
                      ·
                        have he : b=49 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0049=true
                        exact heavyFrame05Block0049_checked
                      ·
                        have he : b=50 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0050=true
                        exact heavyFrame05Block0050_checked
              ·
                by_cases h51_62 : b<56
                ·
                  by_cases h51_56 : b<53
                  ·
                    by_cases h51_53 : b<52
                    ·
                      have he : b=51 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0051=true
                      exact heavyFrame05Block0051_checked
                    ·
                      have he : b=52 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0052=true
                      exact heavyFrame05Block0052_checked
                  ·
                    by_cases h53_56 : b<54
                    ·
                      have he : b=53 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0053=true
                      exact heavyFrame05Block0053_checked
                    ·
                      by_cases h54_56 : b<55
                      ·
                        have he : b=54 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0054=true
                        exact heavyFrame05Block0054_checked
                      ·
                        have he : b=55 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0055=true
                        exact heavyFrame05Block0055_checked
                ·
                  by_cases h56_62 : b<59
                  ·
                    by_cases h56_59 : b<57
                    ·
                      have he : b=56 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0056=true
                      exact heavyFrame05Block0056_checked
                    ·
                      by_cases h57_59 : b<58
                      ·
                        have he : b=57 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0057=true
                        exact heavyFrame05Block0057_checked
                      ·
                        have he : b=58 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0058=true
                        exact heavyFrame05Block0058_checked
                  ·
                    by_cases h59_62 : b<60
                    ·
                      have he : b=59 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0059=true
                      exact heavyFrame05Block0059_checked
                    ·
                      by_cases h60_62 : b<61
                      ·
                        have he : b=60 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0060=true
                        exact heavyFrame05Block0060_checked
                      ·
                        have he : b=61 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0061=true
                        exact heavyFrame05Block0061_checked
            ·
              by_cases h62_83 : b<72
              ·
                by_cases h62_72 : b<67
                ·
                  by_cases h62_67 : b<64
                  ·
                    by_cases h62_64 : b<63
                    ·
                      have he : b=62 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0062=true
                      exact heavyFrame05Block0062_checked
                    ·
                      have he : b=63 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0063=true
                      exact heavyFrame05Block0063_checked
                  ·
                    by_cases h64_67 : b<65
                    ·
                      have he : b=64 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0064=true
                      exact heavyFrame05Block0064_checked
                    ·
                      by_cases h65_67 : b<66
                      ·
                        have he : b=65 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0065=true
                        exact heavyFrame05Block0065_checked
                      ·
                        have he : b=66 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0066=true
                        exact heavyFrame05Block0066_checked
                ·
                  by_cases h67_72 : b<69
                  ·
                    by_cases h67_69 : b<68
                    ·
                      have he : b=67 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0067=true
                      exact heavyFrame05Block0067_checked
                    ·
                      have he : b=68 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0068=true
                      exact heavyFrame05Block0068_checked
                  ·
                    by_cases h69_72 : b<70
                    ·
                      have he : b=69 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0069=true
                      exact heavyFrame05Block0069_checked
                    ·
                      by_cases h70_72 : b<71
                      ·
                        have he : b=70 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0070=true
                        exact heavyFrame05Block0070_checked
                      ·
                        have he : b=71 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0071=true
                        exact heavyFrame05Block0071_checked
              ·
                by_cases h72_83 : b<77
                ·
                  by_cases h72_77 : b<74
                  ·
                    by_cases h72_74 : b<73
                    ·
                      have he : b=72 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0072=true
                      exact heavyFrame05Block0072_checked
                    ·
                      have he : b=73 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0073=true
                      exact heavyFrame05Block0073_checked
                  ·
                    by_cases h74_77 : b<75
                    ·
                      have he : b=74 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0074=true
                      exact heavyFrame05Block0074_checked
                    ·
                      by_cases h75_77 : b<76
                      ·
                        have he : b=75 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0075=true
                        exact heavyFrame05Block0075_checked
                      ·
                        have he : b=76 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0076=true
                        exact heavyFrame05Block0076_checked
                ·
                  by_cases h77_83 : b<80
                  ·
                    by_cases h77_80 : b<78
                    ·
                      have he : b=77 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0077=true
                      exact heavyFrame05Block0077_checked
                    ·
                      by_cases h78_80 : b<79
                      ·
                        have he : b=78 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0078=true
                        exact heavyFrame05Block0078_checked
                      ·
                        have he : b=79 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0079=true
                        exact heavyFrame05Block0079_checked
                  ·
                    by_cases h80_83 : b<81
                    ·
                      have he : b=80 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0080=true
                      exact heavyFrame05Block0080_checked
                    ·
                      by_cases h81_83 : b<82
                      ·
                        have he : b=81 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0081=true
                        exact heavyFrame05Block0081_checked
                      ·
                        have he : b=82 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0082=true
                        exact heavyFrame05Block0082_checked
        ·
          by_cases h83_166 : b<124
          ·
            by_cases h83_124 : b<103
            ·
              by_cases h83_103 : b<93
              ·
                by_cases h83_93 : b<88
                ·
                  by_cases h83_88 : b<85
                  ·
                    by_cases h83_85 : b<84
                    ·
                      have he : b=83 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0083=true
                      exact heavyFrame05Block0083_checked
                    ·
                      have he : b=84 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0084=true
                      exact heavyFrame05Block0084_checked
                  ·
                    by_cases h85_88 : b<86
                    ·
                      have he : b=85 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0085=true
                      exact heavyFrame05Block0085_checked
                    ·
                      by_cases h86_88 : b<87
                      ·
                        have he : b=86 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0086=true
                        exact heavyFrame05Block0086_checked
                      ·
                        have he : b=87 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0087=true
                        exact heavyFrame05Block0087_checked
                ·
                  by_cases h88_93 : b<90
                  ·
                    by_cases h88_90 : b<89
                    ·
                      have he : b=88 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0088=true
                      exact heavyFrame05Block0088_checked
                    ·
                      have he : b=89 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0089=true
                      exact heavyFrame05Block0089_checked
                  ·
                    by_cases h90_93 : b<91
                    ·
                      have he : b=90 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0090=true
                      exact heavyFrame05Block0090_checked
                    ·
                      by_cases h91_93 : b<92
                      ·
                        have he : b=91 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0091=true
                        exact heavyFrame05Block0091_checked
                      ·
                        have he : b=92 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0092=true
                        exact heavyFrame05Block0092_checked
              ·
                by_cases h93_103 : b<98
                ·
                  by_cases h93_98 : b<95
                  ·
                    by_cases h93_95 : b<94
                    ·
                      have he : b=93 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0093=true
                      exact heavyFrame05Block0093_checked
                    ·
                      have he : b=94 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0094=true
                      exact heavyFrame05Block0094_checked
                  ·
                    by_cases h95_98 : b<96
                    ·
                      have he : b=95 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0095=true
                      exact heavyFrame05Block0095_checked
                    ·
                      by_cases h96_98 : b<97
                      ·
                        have he : b=96 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0096=true
                        exact heavyFrame05Block0096_checked
                      ·
                        have he : b=97 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0097=true
                        exact heavyFrame05Block0097_checked
                ·
                  by_cases h98_103 : b<100
                  ·
                    by_cases h98_100 : b<99
                    ·
                      have he : b=98 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0098=true
                      exact heavyFrame05Block0098_checked
                    ·
                      have he : b=99 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0099=true
                      exact heavyFrame05Block0099_checked
                  ·
                    by_cases h100_103 : b<101
                    ·
                      have he : b=100 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0100=true
                      exact heavyFrame05Block0100_checked
                    ·
                      by_cases h101_103 : b<102
                      ·
                        have he : b=101 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0101=true
                        exact heavyFrame05Block0101_checked
                      ·
                        have he : b=102 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0102=true
                        exact heavyFrame05Block0102_checked
            ·
              by_cases h103_124 : b<113
              ·
                by_cases h103_113 : b<108
                ·
                  by_cases h103_108 : b<105
                  ·
                    by_cases h103_105 : b<104
                    ·
                      have he : b=103 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0103=true
                      exact heavyFrame05Block0103_checked
                    ·
                      have he : b=104 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0104=true
                      exact heavyFrame05Block0104_checked
                  ·
                    by_cases h105_108 : b<106
                    ·
                      have he : b=105 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0105=true
                      exact heavyFrame05Block0105_checked
                    ·
                      by_cases h106_108 : b<107
                      ·
                        have he : b=106 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0106=true
                        exact heavyFrame05Block0106_checked
                      ·
                        have he : b=107 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0107=true
                        exact heavyFrame05Block0107_checked
                ·
                  by_cases h108_113 : b<110
                  ·
                    by_cases h108_110 : b<109
                    ·
                      have he : b=108 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0108=true
                      exact heavyFrame05Block0108_checked
                    ·
                      have he : b=109 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0109=true
                      exact heavyFrame05Block0109_checked
                  ·
                    by_cases h110_113 : b<111
                    ·
                      have he : b=110 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0110=true
                      exact heavyFrame05Block0110_checked
                    ·
                      by_cases h111_113 : b<112
                      ·
                        have he : b=111 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0111=true
                        exact heavyFrame05Block0111_checked
                      ·
                        have he : b=112 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0112=true
                        exact heavyFrame05Block0112_checked
              ·
                by_cases h113_124 : b<118
                ·
                  by_cases h113_118 : b<115
                  ·
                    by_cases h113_115 : b<114
                    ·
                      have he : b=113 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0113=true
                      exact heavyFrame05Block0113_checked
                    ·
                      have he : b=114 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0114=true
                      exact heavyFrame05Block0114_checked
                  ·
                    by_cases h115_118 : b<116
                    ·
                      have he : b=115 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0115=true
                      exact heavyFrame05Block0115_checked
                    ·
                      by_cases h116_118 : b<117
                      ·
                        have he : b=116 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0116=true
                        exact heavyFrame05Block0116_checked
                      ·
                        have he : b=117 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0117=true
                        exact heavyFrame05Block0117_checked
                ·
                  by_cases h118_124 : b<121
                  ·
                    by_cases h118_121 : b<119
                    ·
                      have he : b=118 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0118=true
                      exact heavyFrame05Block0118_checked
                    ·
                      by_cases h119_121 : b<120
                      ·
                        have he : b=119 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0119=true
                        exact heavyFrame05Block0119_checked
                      ·
                        have he : b=120 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0120=true
                        exact heavyFrame05Block0120_checked
                  ·
                    by_cases h121_124 : b<122
                    ·
                      have he : b=121 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0121=true
                      exact heavyFrame05Block0121_checked
                    ·
                      by_cases h122_124 : b<123
                      ·
                        have he : b=122 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0122=true
                        exact heavyFrame05Block0122_checked
                      ·
                        have he : b=123 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0123=true
                        exact heavyFrame05Block0123_checked
          ·
            by_cases h124_166 : b<145
            ·
              by_cases h124_145 : b<134
              ·
                by_cases h124_134 : b<129
                ·
                  by_cases h124_129 : b<126
                  ·
                    by_cases h124_126 : b<125
                    ·
                      have he : b=124 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0124=true
                      exact heavyFrame05Block0124_checked
                    ·
                      have he : b=125 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0125=true
                      exact heavyFrame05Block0125_checked
                  ·
                    by_cases h126_129 : b<127
                    ·
                      have he : b=126 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0126=true
                      exact heavyFrame05Block0126_checked
                    ·
                      by_cases h127_129 : b<128
                      ·
                        have he : b=127 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0127=true
                        exact heavyFrame05Block0127_checked
                      ·
                        have he : b=128 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0128=true
                        exact heavyFrame05Block0128_checked
                ·
                  by_cases h129_134 : b<131
                  ·
                    by_cases h129_131 : b<130
                    ·
                      have he : b=129 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0129=true
                      exact heavyFrame05Block0129_checked
                    ·
                      have he : b=130 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0130=true
                      exact heavyFrame05Block0130_checked
                  ·
                    by_cases h131_134 : b<132
                    ·
                      have he : b=131 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0131=true
                      exact heavyFrame05Block0131_checked
                    ·
                      by_cases h132_134 : b<133
                      ·
                        have he : b=132 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0132=true
                        exact heavyFrame05Block0132_checked
                      ·
                        have he : b=133 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0133=true
                        exact heavyFrame05Block0133_checked
              ·
                by_cases h134_145 : b<139
                ·
                  by_cases h134_139 : b<136
                  ·
                    by_cases h134_136 : b<135
                    ·
                      have he : b=134 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0134=true
                      exact heavyFrame05Block0134_checked
                    ·
                      have he : b=135 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0135=true
                      exact heavyFrame05Block0135_checked
                  ·
                    by_cases h136_139 : b<137
                    ·
                      have he : b=136 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0136=true
                      exact heavyFrame05Block0136_checked
                    ·
                      by_cases h137_139 : b<138
                      ·
                        have he : b=137 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0137=true
                        exact heavyFrame05Block0137_checked
                      ·
                        have he : b=138 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0138=true
                        exact heavyFrame05Block0138_checked
                ·
                  by_cases h139_145 : b<142
                  ·
                    by_cases h139_142 : b<140
                    ·
                      have he : b=139 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0139=true
                      exact heavyFrame05Block0139_checked
                    ·
                      by_cases h140_142 : b<141
                      ·
                        have he : b=140 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0140=true
                        exact heavyFrame05Block0140_checked
                      ·
                        have he : b=141 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0141=true
                        exact heavyFrame05Block0141_checked
                  ·
                    by_cases h142_145 : b<143
                    ·
                      have he : b=142 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0142=true
                      exact heavyFrame05Block0142_checked
                    ·
                      by_cases h143_145 : b<144
                      ·
                        have he : b=143 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0143=true
                        exact heavyFrame05Block0143_checked
                      ·
                        have he : b=144 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0144=true
                        exact heavyFrame05Block0144_checked
            ·
              by_cases h145_166 : b<155
              ·
                by_cases h145_155 : b<150
                ·
                  by_cases h145_150 : b<147
                  ·
                    by_cases h145_147 : b<146
                    ·
                      have he : b=145 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0145=true
                      exact heavyFrame05Block0145_checked
                    ·
                      have he : b=146 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0146=true
                      exact heavyFrame05Block0146_checked
                  ·
                    by_cases h147_150 : b<148
                    ·
                      have he : b=147 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0147=true
                      exact heavyFrame05Block0147_checked
                    ·
                      by_cases h148_150 : b<149
                      ·
                        have he : b=148 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0148=true
                        exact heavyFrame05Block0148_checked
                      ·
                        have he : b=149 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0149=true
                        exact heavyFrame05Block0149_checked
                ·
                  by_cases h150_155 : b<152
                  ·
                    by_cases h150_152 : b<151
                    ·
                      have he : b=150 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0150=true
                      exact heavyFrame05Block0150_checked
                    ·
                      have he : b=151 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0151=true
                      exact heavyFrame05Block0151_checked
                  ·
                    by_cases h152_155 : b<153
                    ·
                      have he : b=152 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0152=true
                      exact heavyFrame05Block0152_checked
                    ·
                      by_cases h153_155 : b<154
                      ·
                        have he : b=153 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0153=true
                        exact heavyFrame05Block0153_checked
                      ·
                        have he : b=154 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0154=true
                        exact heavyFrame05Block0154_checked
              ·
                by_cases h155_166 : b<160
                ·
                  by_cases h155_160 : b<157
                  ·
                    by_cases h155_157 : b<156
                    ·
                      have he : b=155 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0155=true
                      exact heavyFrame05Block0155_checked
                    ·
                      have he : b=156 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0156=true
                      exact heavyFrame05Block0156_checked
                  ·
                    by_cases h157_160 : b<158
                    ·
                      have he : b=157 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0157=true
                      exact heavyFrame05Block0157_checked
                    ·
                      by_cases h158_160 : b<159
                      ·
                        have he : b=158 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0158=true
                        exact heavyFrame05Block0158_checked
                      ·
                        have he : b=159 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0159=true
                        exact heavyFrame05Block0159_checked
                ·
                  by_cases h160_166 : b<163
                  ·
                    by_cases h160_163 : b<161
                    ·
                      have he : b=160 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0160=true
                      exact heavyFrame05Block0160_checked
                    ·
                      by_cases h161_163 : b<162
                      ·
                        have he : b=161 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0161=true
                        exact heavyFrame05Block0161_checked
                      ·
                        have he : b=162 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0162=true
                        exact heavyFrame05Block0162_checked
                  ·
                    by_cases h163_166 : b<164
                    ·
                      have he : b=163 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0163=true
                      exact heavyFrame05Block0163_checked
                    ·
                      by_cases h164_166 : b<165
                      ·
                        have he : b=164 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0164=true
                        exact heavyFrame05Block0164_checked
                      ·
                        have he : b=165 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0165=true
                        exact heavyFrame05Block0165_checked
      ·
        by_cases h166_332 : b<249
        ·
          by_cases h166_249 : b<207
          ·
            by_cases h166_207 : b<186
            ·
              by_cases h166_186 : b<176
              ·
                by_cases h166_176 : b<171
                ·
                  by_cases h166_171 : b<168
                  ·
                    by_cases h166_168 : b<167
                    ·
                      have he : b=166 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0166=true
                      exact heavyFrame05Block0166_checked
                    ·
                      have he : b=167 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0167=true
                      exact heavyFrame05Block0167_checked
                  ·
                    by_cases h168_171 : b<169
                    ·
                      have he : b=168 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0168=true
                      exact heavyFrame05Block0168_checked
                    ·
                      by_cases h169_171 : b<170
                      ·
                        have he : b=169 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0169=true
                        exact heavyFrame05Block0169_checked
                      ·
                        have he : b=170 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0170=true
                        exact heavyFrame05Block0170_checked
                ·
                  by_cases h171_176 : b<173
                  ·
                    by_cases h171_173 : b<172
                    ·
                      have he : b=171 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0171=true
                      exact heavyFrame05Block0171_checked
                    ·
                      have he : b=172 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0172=true
                      exact heavyFrame05Block0172_checked
                  ·
                    by_cases h173_176 : b<174
                    ·
                      have he : b=173 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0173=true
                      exact heavyFrame05Block0173_checked
                    ·
                      by_cases h174_176 : b<175
                      ·
                        have he : b=174 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0174=true
                        exact heavyFrame05Block0174_checked
                      ·
                        have he : b=175 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0175=true
                        exact heavyFrame05Block0175_checked
              ·
                by_cases h176_186 : b<181
                ·
                  by_cases h176_181 : b<178
                  ·
                    by_cases h176_178 : b<177
                    ·
                      have he : b=176 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0176=true
                      exact heavyFrame05Block0176_checked
                    ·
                      have he : b=177 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0177=true
                      exact heavyFrame05Block0177_checked
                  ·
                    by_cases h178_181 : b<179
                    ·
                      have he : b=178 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0178=true
                      exact heavyFrame05Block0178_checked
                    ·
                      by_cases h179_181 : b<180
                      ·
                        have he : b=179 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0179=true
                        exact heavyFrame05Block0179_checked
                      ·
                        have he : b=180 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0180=true
                        exact heavyFrame05Block0180_checked
                ·
                  by_cases h181_186 : b<183
                  ·
                    by_cases h181_183 : b<182
                    ·
                      have he : b=181 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0181=true
                      exact heavyFrame05Block0181_checked
                    ·
                      have he : b=182 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0182=true
                      exact heavyFrame05Block0182_checked
                  ·
                    by_cases h183_186 : b<184
                    ·
                      have he : b=183 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0183=true
                      exact heavyFrame05Block0183_checked
                    ·
                      by_cases h184_186 : b<185
                      ·
                        have he : b=184 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0184=true
                        exact heavyFrame05Block0184_checked
                      ·
                        have he : b=185 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0185=true
                        exact heavyFrame05Block0185_checked
            ·
              by_cases h186_207 : b<196
              ·
                by_cases h186_196 : b<191
                ·
                  by_cases h186_191 : b<188
                  ·
                    by_cases h186_188 : b<187
                    ·
                      have he : b=186 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0186=true
                      exact heavyFrame05Block0186_checked
                    ·
                      have he : b=187 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0187=true
                      exact heavyFrame05Block0187_checked
                  ·
                    by_cases h188_191 : b<189
                    ·
                      have he : b=188 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0188=true
                      exact heavyFrame05Block0188_checked
                    ·
                      by_cases h189_191 : b<190
                      ·
                        have he : b=189 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0189=true
                        exact heavyFrame05Block0189_checked
                      ·
                        have he : b=190 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0190=true
                        exact heavyFrame05Block0190_checked
                ·
                  by_cases h191_196 : b<193
                  ·
                    by_cases h191_193 : b<192
                    ·
                      have he : b=191 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0191=true
                      exact heavyFrame05Block0191_checked
                    ·
                      have he : b=192 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0192=true
                      exact heavyFrame05Block0192_checked
                  ·
                    by_cases h193_196 : b<194
                    ·
                      have he : b=193 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0193=true
                      exact heavyFrame05Block0193_checked
                    ·
                      by_cases h194_196 : b<195
                      ·
                        have he : b=194 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0194=true
                        exact heavyFrame05Block0194_checked
                      ·
                        have he : b=195 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0195=true
                        exact heavyFrame05Block0195_checked
              ·
                by_cases h196_207 : b<201
                ·
                  by_cases h196_201 : b<198
                  ·
                    by_cases h196_198 : b<197
                    ·
                      have he : b=196 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0196=true
                      exact heavyFrame05Block0196_checked
                    ·
                      have he : b=197 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0197=true
                      exact heavyFrame05Block0197_checked
                  ·
                    by_cases h198_201 : b<199
                    ·
                      have he : b=198 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0198=true
                      exact heavyFrame05Block0198_checked
                    ·
                      by_cases h199_201 : b<200
                      ·
                        have he : b=199 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0199=true
                        exact heavyFrame05Block0199_checked
                      ·
                        have he : b=200 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0200=true
                        exact heavyFrame05Block0200_checked
                ·
                  by_cases h201_207 : b<204
                  ·
                    by_cases h201_204 : b<202
                    ·
                      have he : b=201 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0201=true
                      exact heavyFrame05Block0201_checked
                    ·
                      by_cases h202_204 : b<203
                      ·
                        have he : b=202 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0202=true
                        exact heavyFrame05Block0202_checked
                      ·
                        have he : b=203 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0203=true
                        exact heavyFrame05Block0203_checked
                  ·
                    by_cases h204_207 : b<205
                    ·
                      have he : b=204 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0204=true
                      exact heavyFrame05Block0204_checked
                    ·
                      by_cases h205_207 : b<206
                      ·
                        have he : b=205 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0205=true
                        exact heavyFrame05Block0205_checked
                      ·
                        have he : b=206 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0206=true
                        exact heavyFrame05Block0206_checked
          ·
            by_cases h207_249 : b<228
            ·
              by_cases h207_228 : b<217
              ·
                by_cases h207_217 : b<212
                ·
                  by_cases h207_212 : b<209
                  ·
                    by_cases h207_209 : b<208
                    ·
                      have he : b=207 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0207=true
                      exact heavyFrame05Block0207_checked
                    ·
                      have he : b=208 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0208=true
                      exact heavyFrame05Block0208_checked
                  ·
                    by_cases h209_212 : b<210
                    ·
                      have he : b=209 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0209=true
                      exact heavyFrame05Block0209_checked
                    ·
                      by_cases h210_212 : b<211
                      ·
                        have he : b=210 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0210=true
                        exact heavyFrame05Block0210_checked
                      ·
                        have he : b=211 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0211=true
                        exact heavyFrame05Block0211_checked
                ·
                  by_cases h212_217 : b<214
                  ·
                    by_cases h212_214 : b<213
                    ·
                      have he : b=212 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0212=true
                      exact heavyFrame05Block0212_checked
                    ·
                      have he : b=213 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0213=true
                      exact heavyFrame05Block0213_checked
                  ·
                    by_cases h214_217 : b<215
                    ·
                      have he : b=214 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0214=true
                      exact heavyFrame05Block0214_checked
                    ·
                      by_cases h215_217 : b<216
                      ·
                        have he : b=215 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0215=true
                        exact heavyFrame05Block0215_checked
                      ·
                        have he : b=216 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0216=true
                        exact heavyFrame05Block0216_checked
              ·
                by_cases h217_228 : b<222
                ·
                  by_cases h217_222 : b<219
                  ·
                    by_cases h217_219 : b<218
                    ·
                      have he : b=217 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0217=true
                      exact heavyFrame05Block0217_checked
                    ·
                      have he : b=218 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0218=true
                      exact heavyFrame05Block0218_checked
                  ·
                    by_cases h219_222 : b<220
                    ·
                      have he : b=219 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0219=true
                      exact heavyFrame05Block0219_checked
                    ·
                      by_cases h220_222 : b<221
                      ·
                        have he : b=220 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0220=true
                        exact heavyFrame05Block0220_checked
                      ·
                        have he : b=221 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0221=true
                        exact heavyFrame05Block0221_checked
                ·
                  by_cases h222_228 : b<225
                  ·
                    by_cases h222_225 : b<223
                    ·
                      have he : b=222 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0222=true
                      exact heavyFrame05Block0222_checked
                    ·
                      by_cases h223_225 : b<224
                      ·
                        have he : b=223 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0223=true
                        exact heavyFrame05Block0223_checked
                      ·
                        have he : b=224 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0224=true
                        exact heavyFrame05Block0224_checked
                  ·
                    by_cases h225_228 : b<226
                    ·
                      have he : b=225 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0225=true
                      exact heavyFrame05Block0225_checked
                    ·
                      by_cases h226_228 : b<227
                      ·
                        have he : b=226 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0226=true
                        exact heavyFrame05Block0226_checked
                      ·
                        have he : b=227 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0227=true
                        exact heavyFrame05Block0227_checked
            ·
              by_cases h228_249 : b<238
              ·
                by_cases h228_238 : b<233
                ·
                  by_cases h228_233 : b<230
                  ·
                    by_cases h228_230 : b<229
                    ·
                      have he : b=228 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0228=true
                      exact heavyFrame05Block0228_checked
                    ·
                      have he : b=229 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0229=true
                      exact heavyFrame05Block0229_checked
                  ·
                    by_cases h230_233 : b<231
                    ·
                      have he : b=230 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0230=true
                      exact heavyFrame05Block0230_checked
                    ·
                      by_cases h231_233 : b<232
                      ·
                        have he : b=231 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0231=true
                        exact heavyFrame05Block0231_checked
                      ·
                        have he : b=232 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0232=true
                        exact heavyFrame05Block0232_checked
                ·
                  by_cases h233_238 : b<235
                  ·
                    by_cases h233_235 : b<234
                    ·
                      have he : b=233 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0233=true
                      exact heavyFrame05Block0233_checked
                    ·
                      have he : b=234 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0234=true
                      exact heavyFrame05Block0234_checked
                  ·
                    by_cases h235_238 : b<236
                    ·
                      have he : b=235 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0235=true
                      exact heavyFrame05Block0235_checked
                    ·
                      by_cases h236_238 : b<237
                      ·
                        have he : b=236 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0236=true
                        exact heavyFrame05Block0236_checked
                      ·
                        have he : b=237 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0237=true
                        exact heavyFrame05Block0237_checked
              ·
                by_cases h238_249 : b<243
                ·
                  by_cases h238_243 : b<240
                  ·
                    by_cases h238_240 : b<239
                    ·
                      have he : b=238 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0238=true
                      exact heavyFrame05Block0238_checked
                    ·
                      have he : b=239 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0239=true
                      exact heavyFrame05Block0239_checked
                  ·
                    by_cases h240_243 : b<241
                    ·
                      have he : b=240 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0240=true
                      exact heavyFrame05Block0240_checked
                    ·
                      by_cases h241_243 : b<242
                      ·
                        have he : b=241 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0241=true
                        exact heavyFrame05Block0241_checked
                      ·
                        have he : b=242 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0242=true
                        exact heavyFrame05Block0242_checked
                ·
                  by_cases h243_249 : b<246
                  ·
                    by_cases h243_246 : b<244
                    ·
                      have he : b=243 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0243=true
                      exact heavyFrame05Block0243_checked
                    ·
                      by_cases h244_246 : b<245
                      ·
                        have he : b=244 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0244=true
                        exact heavyFrame05Block0244_checked
                      ·
                        have he : b=245 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0245=true
                        exact heavyFrame05Block0245_checked
                  ·
                    by_cases h246_249 : b<247
                    ·
                      have he : b=246 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0246=true
                      exact heavyFrame05Block0246_checked
                    ·
                      by_cases h247_249 : b<248
                      ·
                        have he : b=247 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0247=true
                        exact heavyFrame05Block0247_checked
                      ·
                        have he : b=248 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0248=true
                        exact heavyFrame05Block0248_checked
        ·
          by_cases h249_332 : b<290
          ·
            by_cases h249_290 : b<269
            ·
              by_cases h249_269 : b<259
              ·
                by_cases h249_259 : b<254
                ·
                  by_cases h249_254 : b<251
                  ·
                    by_cases h249_251 : b<250
                    ·
                      have he : b=249 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0249=true
                      exact heavyFrame05Block0249_checked
                    ·
                      have he : b=250 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0250=true
                      exact heavyFrame05Block0250_checked
                  ·
                    by_cases h251_254 : b<252
                    ·
                      have he : b=251 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0251=true
                      exact heavyFrame05Block0251_checked
                    ·
                      by_cases h252_254 : b<253
                      ·
                        have he : b=252 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0252=true
                        exact heavyFrame05Block0252_checked
                      ·
                        have he : b=253 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0253=true
                        exact heavyFrame05Block0253_checked
                ·
                  by_cases h254_259 : b<256
                  ·
                    by_cases h254_256 : b<255
                    ·
                      have he : b=254 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0254=true
                      exact heavyFrame05Block0254_checked
                    ·
                      have he : b=255 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0255=true
                      exact heavyFrame05Block0255_checked
                  ·
                    by_cases h256_259 : b<257
                    ·
                      have he : b=256 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0256=true
                      exact heavyFrame05Block0256_checked
                    ·
                      by_cases h257_259 : b<258
                      ·
                        have he : b=257 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0257=true
                        exact heavyFrame05Block0257_checked
                      ·
                        have he : b=258 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0258=true
                        exact heavyFrame05Block0258_checked
              ·
                by_cases h259_269 : b<264
                ·
                  by_cases h259_264 : b<261
                  ·
                    by_cases h259_261 : b<260
                    ·
                      have he : b=259 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0259=true
                      exact heavyFrame05Block0259_checked
                    ·
                      have he : b=260 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0260=true
                      exact heavyFrame05Block0260_checked
                  ·
                    by_cases h261_264 : b<262
                    ·
                      have he : b=261 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0261=true
                      exact heavyFrame05Block0261_checked
                    ·
                      by_cases h262_264 : b<263
                      ·
                        have he : b=262 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0262=true
                        exact heavyFrame05Block0262_checked
                      ·
                        have he : b=263 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0263=true
                        exact heavyFrame05Block0263_checked
                ·
                  by_cases h264_269 : b<266
                  ·
                    by_cases h264_266 : b<265
                    ·
                      have he : b=264 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0264=true
                      exact heavyFrame05Block0264_checked
                    ·
                      have he : b=265 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0265=true
                      exact heavyFrame05Block0265_checked
                  ·
                    by_cases h266_269 : b<267
                    ·
                      have he : b=266 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0266=true
                      exact heavyFrame05Block0266_checked
                    ·
                      by_cases h267_269 : b<268
                      ·
                        have he : b=267 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0267=true
                        exact heavyFrame05Block0267_checked
                      ·
                        have he : b=268 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0268=true
                        exact heavyFrame05Block0268_checked
            ·
              by_cases h269_290 : b<279
              ·
                by_cases h269_279 : b<274
                ·
                  by_cases h269_274 : b<271
                  ·
                    by_cases h269_271 : b<270
                    ·
                      have he : b=269 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0269=true
                      exact heavyFrame05Block0269_checked
                    ·
                      have he : b=270 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0270=true
                      exact heavyFrame05Block0270_checked
                  ·
                    by_cases h271_274 : b<272
                    ·
                      have he : b=271 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0271=true
                      exact heavyFrame05Block0271_checked
                    ·
                      by_cases h272_274 : b<273
                      ·
                        have he : b=272 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0272=true
                        exact heavyFrame05Block0272_checked
                      ·
                        have he : b=273 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0273=true
                        exact heavyFrame05Block0273_checked
                ·
                  by_cases h274_279 : b<276
                  ·
                    by_cases h274_276 : b<275
                    ·
                      have he : b=274 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0274=true
                      exact heavyFrame05Block0274_checked
                    ·
                      have he : b=275 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0275=true
                      exact heavyFrame05Block0275_checked
                  ·
                    by_cases h276_279 : b<277
                    ·
                      have he : b=276 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0276=true
                      exact heavyFrame05Block0276_checked
                    ·
                      by_cases h277_279 : b<278
                      ·
                        have he : b=277 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0277=true
                        exact heavyFrame05Block0277_checked
                      ·
                        have he : b=278 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0278=true
                        exact heavyFrame05Block0278_checked
              ·
                by_cases h279_290 : b<284
                ·
                  by_cases h279_284 : b<281
                  ·
                    by_cases h279_281 : b<280
                    ·
                      have he : b=279 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0279=true
                      exact heavyFrame05Block0279_checked
                    ·
                      have he : b=280 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0280=true
                      exact heavyFrame05Block0280_checked
                  ·
                    by_cases h281_284 : b<282
                    ·
                      have he : b=281 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0281=true
                      exact heavyFrame05Block0281_checked
                    ·
                      by_cases h282_284 : b<283
                      ·
                        have he : b=282 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0282=true
                        exact heavyFrame05Block0282_checked
                      ·
                        have he : b=283 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0283=true
                        exact heavyFrame05Block0283_checked
                ·
                  by_cases h284_290 : b<287
                  ·
                    by_cases h284_287 : b<285
                    ·
                      have he : b=284 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0284=true
                      exact heavyFrame05Block0284_checked
                    ·
                      by_cases h285_287 : b<286
                      ·
                        have he : b=285 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0285=true
                        exact heavyFrame05Block0285_checked
                      ·
                        have he : b=286 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0286=true
                        exact heavyFrame05Block0286_checked
                  ·
                    by_cases h287_290 : b<288
                    ·
                      have he : b=287 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0287=true
                      exact heavyFrame05Block0287_checked
                    ·
                      by_cases h288_290 : b<289
                      ·
                        have he : b=288 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0288=true
                        exact heavyFrame05Block0288_checked
                      ·
                        have he : b=289 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0289=true
                        exact heavyFrame05Block0289_checked
          ·
            by_cases h290_332 : b<311
            ·
              by_cases h290_311 : b<300
              ·
                by_cases h290_300 : b<295
                ·
                  by_cases h290_295 : b<292
                  ·
                    by_cases h290_292 : b<291
                    ·
                      have he : b=290 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0290=true
                      exact heavyFrame05Block0290_checked
                    ·
                      have he : b=291 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0291=true
                      exact heavyFrame05Block0291_checked
                  ·
                    by_cases h292_295 : b<293
                    ·
                      have he : b=292 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0292=true
                      exact heavyFrame05Block0292_checked
                    ·
                      by_cases h293_295 : b<294
                      ·
                        have he : b=293 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0293=true
                        exact heavyFrame05Block0293_checked
                      ·
                        have he : b=294 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0294=true
                        exact heavyFrame05Block0294_checked
                ·
                  by_cases h295_300 : b<297
                  ·
                    by_cases h295_297 : b<296
                    ·
                      have he : b=295 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0295=true
                      exact heavyFrame05Block0295_checked
                    ·
                      have he : b=296 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0296=true
                      exact heavyFrame05Block0296_checked
                  ·
                    by_cases h297_300 : b<298
                    ·
                      have he : b=297 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0297=true
                      exact heavyFrame05Block0297_checked
                    ·
                      by_cases h298_300 : b<299
                      ·
                        have he : b=298 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0298=true
                        exact heavyFrame05Block0298_checked
                      ·
                        have he : b=299 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0299=true
                        exact heavyFrame05Block0299_checked
              ·
                by_cases h300_311 : b<305
                ·
                  by_cases h300_305 : b<302
                  ·
                    by_cases h300_302 : b<301
                    ·
                      have he : b=300 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0300=true
                      exact heavyFrame05Block0300_checked
                    ·
                      have he : b=301 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0301=true
                      exact heavyFrame05Block0301_checked
                  ·
                    by_cases h302_305 : b<303
                    ·
                      have he : b=302 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0302=true
                      exact heavyFrame05Block0302_checked
                    ·
                      by_cases h303_305 : b<304
                      ·
                        have he : b=303 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0303=true
                        exact heavyFrame05Block0303_checked
                      ·
                        have he : b=304 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0304=true
                        exact heavyFrame05Block0304_checked
                ·
                  by_cases h305_311 : b<308
                  ·
                    by_cases h305_308 : b<306
                    ·
                      have he : b=305 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0305=true
                      exact heavyFrame05Block0305_checked
                    ·
                      by_cases h306_308 : b<307
                      ·
                        have he : b=306 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0306=true
                        exact heavyFrame05Block0306_checked
                      ·
                        have he : b=307 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0307=true
                        exact heavyFrame05Block0307_checked
                  ·
                    by_cases h308_311 : b<309
                    ·
                      have he : b=308 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0308=true
                      exact heavyFrame05Block0308_checked
                    ·
                      by_cases h309_311 : b<310
                      ·
                        have he : b=309 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0309=true
                        exact heavyFrame05Block0309_checked
                      ·
                        have he : b=310 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0310=true
                        exact heavyFrame05Block0310_checked
            ·
              by_cases h311_332 : b<321
              ·
                by_cases h311_321 : b<316
                ·
                  by_cases h311_316 : b<313
                  ·
                    by_cases h311_313 : b<312
                    ·
                      have he : b=311 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0311=true
                      exact heavyFrame05Block0311_checked
                    ·
                      have he : b=312 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0312=true
                      exact heavyFrame05Block0312_checked
                  ·
                    by_cases h313_316 : b<314
                    ·
                      have he : b=313 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0313=true
                      exact heavyFrame05Block0313_checked
                    ·
                      by_cases h314_316 : b<315
                      ·
                        have he : b=314 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0314=true
                        exact heavyFrame05Block0314_checked
                      ·
                        have he : b=315 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0315=true
                        exact heavyFrame05Block0315_checked
                ·
                  by_cases h316_321 : b<318
                  ·
                    by_cases h316_318 : b<317
                    ·
                      have he : b=316 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0316=true
                      exact heavyFrame05Block0316_checked
                    ·
                      have he : b=317 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0317=true
                      exact heavyFrame05Block0317_checked
                  ·
                    by_cases h318_321 : b<319
                    ·
                      have he : b=318 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0318=true
                      exact heavyFrame05Block0318_checked
                    ·
                      by_cases h319_321 : b<320
                      ·
                        have he : b=319 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0319=true
                        exact heavyFrame05Block0319_checked
                      ·
                        have he : b=320 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0320=true
                        exact heavyFrame05Block0320_checked
              ·
                by_cases h321_332 : b<326
                ·
                  by_cases h321_326 : b<323
                  ·
                    by_cases h321_323 : b<322
                    ·
                      have he : b=321 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0321=true
                      exact heavyFrame05Block0321_checked
                    ·
                      have he : b=322 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0322=true
                      exact heavyFrame05Block0322_checked
                  ·
                    by_cases h323_326 : b<324
                    ·
                      have he : b=323 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0323=true
                      exact heavyFrame05Block0323_checked
                    ·
                      by_cases h324_326 : b<325
                      ·
                        have he : b=324 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0324=true
                        exact heavyFrame05Block0324_checked
                      ·
                        have he : b=325 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0325=true
                        exact heavyFrame05Block0325_checked
                ·
                  by_cases h326_332 : b<329
                  ·
                    by_cases h326_329 : b<327
                    ·
                      have he : b=326 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0326=true
                      exact heavyFrame05Block0326_checked
                    ·
                      by_cases h327_329 : b<328
                      ·
                        have he : b=327 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0327=true
                        exact heavyFrame05Block0327_checked
                      ·
                        have he : b=328 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0328=true
                        exact heavyFrame05Block0328_checked
                  ·
                    by_cases h329_332 : b<330
                    ·
                      have he : b=329 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0329=true
                      exact heavyFrame05Block0329_checked
                    ·
                      by_cases h330_332 : b<331
                      ·
                        have he : b=330 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0330=true
                        exact heavyFrame05Block0330_checked
                      ·
                        have he : b=331 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0331=true
                        exact heavyFrame05Block0331_checked
    ·
      by_cases h332_664 : b<498
      ·
        by_cases h332_498 : b<415
        ·
          by_cases h332_415 : b<373
          ·
            by_cases h332_373 : b<352
            ·
              by_cases h332_352 : b<342
              ·
                by_cases h332_342 : b<337
                ·
                  by_cases h332_337 : b<334
                  ·
                    by_cases h332_334 : b<333
                    ·
                      have he : b=332 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0332=true
                      exact heavyFrame05Block0332_checked
                    ·
                      have he : b=333 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0333=true
                      exact heavyFrame05Block0333_checked
                  ·
                    by_cases h334_337 : b<335
                    ·
                      have he : b=334 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0334=true
                      exact heavyFrame05Block0334_checked
                    ·
                      by_cases h335_337 : b<336
                      ·
                        have he : b=335 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0335=true
                        exact heavyFrame05Block0335_checked
                      ·
                        have he : b=336 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0336=true
                        exact heavyFrame05Block0336_checked
                ·
                  by_cases h337_342 : b<339
                  ·
                    by_cases h337_339 : b<338
                    ·
                      have he : b=337 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0337=true
                      exact heavyFrame05Block0337_checked
                    ·
                      have he : b=338 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0338=true
                      exact heavyFrame05Block0338_checked
                  ·
                    by_cases h339_342 : b<340
                    ·
                      have he : b=339 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0339=true
                      exact heavyFrame05Block0339_checked
                    ·
                      by_cases h340_342 : b<341
                      ·
                        have he : b=340 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0340=true
                        exact heavyFrame05Block0340_checked
                      ·
                        have he : b=341 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0341=true
                        exact heavyFrame05Block0341_checked
              ·
                by_cases h342_352 : b<347
                ·
                  by_cases h342_347 : b<344
                  ·
                    by_cases h342_344 : b<343
                    ·
                      have he : b=342 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0342=true
                      exact heavyFrame05Block0342_checked
                    ·
                      have he : b=343 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0343=true
                      exact heavyFrame05Block0343_checked
                  ·
                    by_cases h344_347 : b<345
                    ·
                      have he : b=344 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0344=true
                      exact heavyFrame05Block0344_checked
                    ·
                      by_cases h345_347 : b<346
                      ·
                        have he : b=345 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0345=true
                        exact heavyFrame05Block0345_checked
                      ·
                        have he : b=346 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0346=true
                        exact heavyFrame05Block0346_checked
                ·
                  by_cases h347_352 : b<349
                  ·
                    by_cases h347_349 : b<348
                    ·
                      have he : b=347 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0347=true
                      exact heavyFrame05Block0347_checked
                    ·
                      have he : b=348 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0348=true
                      exact heavyFrame05Block0348_checked
                  ·
                    by_cases h349_352 : b<350
                    ·
                      have he : b=349 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0349=true
                      exact heavyFrame05Block0349_checked
                    ·
                      by_cases h350_352 : b<351
                      ·
                        have he : b=350 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0350=true
                        exact heavyFrame05Block0350_checked
                      ·
                        have he : b=351 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0351=true
                        exact heavyFrame05Block0351_checked
            ·
              by_cases h352_373 : b<362
              ·
                by_cases h352_362 : b<357
                ·
                  by_cases h352_357 : b<354
                  ·
                    by_cases h352_354 : b<353
                    ·
                      have he : b=352 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0352=true
                      exact heavyFrame05Block0352_checked
                    ·
                      have he : b=353 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0353=true
                      exact heavyFrame05Block0353_checked
                  ·
                    by_cases h354_357 : b<355
                    ·
                      have he : b=354 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0354=true
                      exact heavyFrame05Block0354_checked
                    ·
                      by_cases h355_357 : b<356
                      ·
                        have he : b=355 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0355=true
                        exact heavyFrame05Block0355_checked
                      ·
                        have he : b=356 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0356=true
                        exact heavyFrame05Block0356_checked
                ·
                  by_cases h357_362 : b<359
                  ·
                    by_cases h357_359 : b<358
                    ·
                      have he : b=357 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0357=true
                      exact heavyFrame05Block0357_checked
                    ·
                      have he : b=358 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0358=true
                      exact heavyFrame05Block0358_checked
                  ·
                    by_cases h359_362 : b<360
                    ·
                      have he : b=359 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0359=true
                      exact heavyFrame05Block0359_checked
                    ·
                      by_cases h360_362 : b<361
                      ·
                        have he : b=360 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0360=true
                        exact heavyFrame05Block0360_checked
                      ·
                        have he : b=361 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0361=true
                        exact heavyFrame05Block0361_checked
              ·
                by_cases h362_373 : b<367
                ·
                  by_cases h362_367 : b<364
                  ·
                    by_cases h362_364 : b<363
                    ·
                      have he : b=362 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0362=true
                      exact heavyFrame05Block0362_checked
                    ·
                      have he : b=363 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0363=true
                      exact heavyFrame05Block0363_checked
                  ·
                    by_cases h364_367 : b<365
                    ·
                      have he : b=364 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0364=true
                      exact heavyFrame05Block0364_checked
                    ·
                      by_cases h365_367 : b<366
                      ·
                        have he : b=365 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0365=true
                        exact heavyFrame05Block0365_checked
                      ·
                        have he : b=366 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0366=true
                        exact heavyFrame05Block0366_checked
                ·
                  by_cases h367_373 : b<370
                  ·
                    by_cases h367_370 : b<368
                    ·
                      have he : b=367 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0367=true
                      exact heavyFrame05Block0367_checked
                    ·
                      by_cases h368_370 : b<369
                      ·
                        have he : b=368 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0368=true
                        exact heavyFrame05Block0368_checked
                      ·
                        have he : b=369 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0369=true
                        exact heavyFrame05Block0369_checked
                  ·
                    by_cases h370_373 : b<371
                    ·
                      have he : b=370 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0370=true
                      exact heavyFrame05Block0370_checked
                    ·
                      by_cases h371_373 : b<372
                      ·
                        have he : b=371 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0371=true
                        exact heavyFrame05Block0371_checked
                      ·
                        have he : b=372 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0372=true
                        exact heavyFrame05Block0372_checked
          ·
            by_cases h373_415 : b<394
            ·
              by_cases h373_394 : b<383
              ·
                by_cases h373_383 : b<378
                ·
                  by_cases h373_378 : b<375
                  ·
                    by_cases h373_375 : b<374
                    ·
                      have he : b=373 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0373=true
                      exact heavyFrame05Block0373_checked
                    ·
                      have he : b=374 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0374=true
                      exact heavyFrame05Block0374_checked
                  ·
                    by_cases h375_378 : b<376
                    ·
                      have he : b=375 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0375=true
                      exact heavyFrame05Block0375_checked
                    ·
                      by_cases h376_378 : b<377
                      ·
                        have he : b=376 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0376=true
                        exact heavyFrame05Block0376_checked
                      ·
                        have he : b=377 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0377=true
                        exact heavyFrame05Block0377_checked
                ·
                  by_cases h378_383 : b<380
                  ·
                    by_cases h378_380 : b<379
                    ·
                      have he : b=378 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0378=true
                      exact heavyFrame05Block0378_checked
                    ·
                      have he : b=379 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0379=true
                      exact heavyFrame05Block0379_checked
                  ·
                    by_cases h380_383 : b<381
                    ·
                      have he : b=380 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0380=true
                      exact heavyFrame05Block0380_checked
                    ·
                      by_cases h381_383 : b<382
                      ·
                        have he : b=381 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0381=true
                        exact heavyFrame05Block0381_checked
                      ·
                        have he : b=382 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0382=true
                        exact heavyFrame05Block0382_checked
              ·
                by_cases h383_394 : b<388
                ·
                  by_cases h383_388 : b<385
                  ·
                    by_cases h383_385 : b<384
                    ·
                      have he : b=383 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0383=true
                      exact heavyFrame05Block0383_checked
                    ·
                      have he : b=384 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0384=true
                      exact heavyFrame05Block0384_checked
                  ·
                    by_cases h385_388 : b<386
                    ·
                      have he : b=385 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0385=true
                      exact heavyFrame05Block0385_checked
                    ·
                      by_cases h386_388 : b<387
                      ·
                        have he : b=386 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0386=true
                        exact heavyFrame05Block0386_checked
                      ·
                        have he : b=387 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0387=true
                        exact heavyFrame05Block0387_checked
                ·
                  by_cases h388_394 : b<391
                  ·
                    by_cases h388_391 : b<389
                    ·
                      have he : b=388 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0388=true
                      exact heavyFrame05Block0388_checked
                    ·
                      by_cases h389_391 : b<390
                      ·
                        have he : b=389 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0389=true
                        exact heavyFrame05Block0389_checked
                      ·
                        have he : b=390 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0390=true
                        exact heavyFrame05Block0390_checked
                  ·
                    by_cases h391_394 : b<392
                    ·
                      have he : b=391 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0391=true
                      exact heavyFrame05Block0391_checked
                    ·
                      by_cases h392_394 : b<393
                      ·
                        have he : b=392 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0392=true
                        exact heavyFrame05Block0392_checked
                      ·
                        have he : b=393 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0393=true
                        exact heavyFrame05Block0393_checked
            ·
              by_cases h394_415 : b<404
              ·
                by_cases h394_404 : b<399
                ·
                  by_cases h394_399 : b<396
                  ·
                    by_cases h394_396 : b<395
                    ·
                      have he : b=394 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0394=true
                      exact heavyFrame05Block0394_checked
                    ·
                      have he : b=395 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0395=true
                      exact heavyFrame05Block0395_checked
                  ·
                    by_cases h396_399 : b<397
                    ·
                      have he : b=396 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0396=true
                      exact heavyFrame05Block0396_checked
                    ·
                      by_cases h397_399 : b<398
                      ·
                        have he : b=397 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0397=true
                        exact heavyFrame05Block0397_checked
                      ·
                        have he : b=398 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0398=true
                        exact heavyFrame05Block0398_checked
                ·
                  by_cases h399_404 : b<401
                  ·
                    by_cases h399_401 : b<400
                    ·
                      have he : b=399 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0399=true
                      exact heavyFrame05Block0399_checked
                    ·
                      have he : b=400 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0400=true
                      exact heavyFrame05Block0400_checked
                  ·
                    by_cases h401_404 : b<402
                    ·
                      have he : b=401 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0401=true
                      exact heavyFrame05Block0401_checked
                    ·
                      by_cases h402_404 : b<403
                      ·
                        have he : b=402 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0402=true
                        exact heavyFrame05Block0402_checked
                      ·
                        have he : b=403 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0403=true
                        exact heavyFrame05Block0403_checked
              ·
                by_cases h404_415 : b<409
                ·
                  by_cases h404_409 : b<406
                  ·
                    by_cases h404_406 : b<405
                    ·
                      have he : b=404 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0404=true
                      exact heavyFrame05Block0404_checked
                    ·
                      have he : b=405 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0405=true
                      exact heavyFrame05Block0405_checked
                  ·
                    by_cases h406_409 : b<407
                    ·
                      have he : b=406 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0406=true
                      exact heavyFrame05Block0406_checked
                    ·
                      by_cases h407_409 : b<408
                      ·
                        have he : b=407 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0407=true
                        exact heavyFrame05Block0407_checked
                      ·
                        have he : b=408 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0408=true
                        exact heavyFrame05Block0408_checked
                ·
                  by_cases h409_415 : b<412
                  ·
                    by_cases h409_412 : b<410
                    ·
                      have he : b=409 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0409=true
                      exact heavyFrame05Block0409_checked
                    ·
                      by_cases h410_412 : b<411
                      ·
                        have he : b=410 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0410=true
                        exact heavyFrame05Block0410_checked
                      ·
                        have he : b=411 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0411=true
                        exact heavyFrame05Block0411_checked
                  ·
                    by_cases h412_415 : b<413
                    ·
                      have he : b=412 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0412=true
                      exact heavyFrame05Block0412_checked
                    ·
                      by_cases h413_415 : b<414
                      ·
                        have he : b=413 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0413=true
                        exact heavyFrame05Block0413_checked
                      ·
                        have he : b=414 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0414=true
                        exact heavyFrame05Block0414_checked
        ·
          by_cases h415_498 : b<456
          ·
            by_cases h415_456 : b<435
            ·
              by_cases h415_435 : b<425
              ·
                by_cases h415_425 : b<420
                ·
                  by_cases h415_420 : b<417
                  ·
                    by_cases h415_417 : b<416
                    ·
                      have he : b=415 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0415=true
                      exact heavyFrame05Block0415_checked
                    ·
                      have he : b=416 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0416=true
                      exact heavyFrame05Block0416_checked
                  ·
                    by_cases h417_420 : b<418
                    ·
                      have he : b=417 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0417=true
                      exact heavyFrame05Block0417_checked
                    ·
                      by_cases h418_420 : b<419
                      ·
                        have he : b=418 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0418=true
                        exact heavyFrame05Block0418_checked
                      ·
                        have he : b=419 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0419=true
                        exact heavyFrame05Block0419_checked
                ·
                  by_cases h420_425 : b<422
                  ·
                    by_cases h420_422 : b<421
                    ·
                      have he : b=420 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0420=true
                      exact heavyFrame05Block0420_checked
                    ·
                      have he : b=421 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0421=true
                      exact heavyFrame05Block0421_checked
                  ·
                    by_cases h422_425 : b<423
                    ·
                      have he : b=422 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0422=true
                      exact heavyFrame05Block0422_checked
                    ·
                      by_cases h423_425 : b<424
                      ·
                        have he : b=423 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0423=true
                        exact heavyFrame05Block0423_checked
                      ·
                        have he : b=424 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0424=true
                        exact heavyFrame05Block0424_checked
              ·
                by_cases h425_435 : b<430
                ·
                  by_cases h425_430 : b<427
                  ·
                    by_cases h425_427 : b<426
                    ·
                      have he : b=425 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0425=true
                      exact heavyFrame05Block0425_checked
                    ·
                      have he : b=426 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0426=true
                      exact heavyFrame05Block0426_checked
                  ·
                    by_cases h427_430 : b<428
                    ·
                      have he : b=427 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0427=true
                      exact heavyFrame05Block0427_checked
                    ·
                      by_cases h428_430 : b<429
                      ·
                        have he : b=428 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0428=true
                        exact heavyFrame05Block0428_checked
                      ·
                        have he : b=429 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0429=true
                        exact heavyFrame05Block0429_checked
                ·
                  by_cases h430_435 : b<432
                  ·
                    by_cases h430_432 : b<431
                    ·
                      have he : b=430 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0430=true
                      exact heavyFrame05Block0430_checked
                    ·
                      have he : b=431 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0431=true
                      exact heavyFrame05Block0431_checked
                  ·
                    by_cases h432_435 : b<433
                    ·
                      have he : b=432 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0432=true
                      exact heavyFrame05Block0432_checked
                    ·
                      by_cases h433_435 : b<434
                      ·
                        have he : b=433 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0433=true
                        exact heavyFrame05Block0433_checked
                      ·
                        have he : b=434 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0434=true
                        exact heavyFrame05Block0434_checked
            ·
              by_cases h435_456 : b<445
              ·
                by_cases h435_445 : b<440
                ·
                  by_cases h435_440 : b<437
                  ·
                    by_cases h435_437 : b<436
                    ·
                      have he : b=435 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0435=true
                      exact heavyFrame05Block0435_checked
                    ·
                      have he : b=436 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0436=true
                      exact heavyFrame05Block0436_checked
                  ·
                    by_cases h437_440 : b<438
                    ·
                      have he : b=437 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0437=true
                      exact heavyFrame05Block0437_checked
                    ·
                      by_cases h438_440 : b<439
                      ·
                        have he : b=438 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0438=true
                        exact heavyFrame05Block0438_checked
                      ·
                        have he : b=439 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0439=true
                        exact heavyFrame05Block0439_checked
                ·
                  by_cases h440_445 : b<442
                  ·
                    by_cases h440_442 : b<441
                    ·
                      have he : b=440 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0440=true
                      exact heavyFrame05Block0440_checked
                    ·
                      have he : b=441 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0441=true
                      exact heavyFrame05Block0441_checked
                  ·
                    by_cases h442_445 : b<443
                    ·
                      have he : b=442 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0442=true
                      exact heavyFrame05Block0442_checked
                    ·
                      by_cases h443_445 : b<444
                      ·
                        have he : b=443 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0443=true
                        exact heavyFrame05Block0443_checked
                      ·
                        have he : b=444 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0444=true
                        exact heavyFrame05Block0444_checked
              ·
                by_cases h445_456 : b<450
                ·
                  by_cases h445_450 : b<447
                  ·
                    by_cases h445_447 : b<446
                    ·
                      have he : b=445 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0445=true
                      exact heavyFrame05Block0445_checked
                    ·
                      have he : b=446 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0446=true
                      exact heavyFrame05Block0446_checked
                  ·
                    by_cases h447_450 : b<448
                    ·
                      have he : b=447 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0447=true
                      exact heavyFrame05Block0447_checked
                    ·
                      by_cases h448_450 : b<449
                      ·
                        have he : b=448 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0448=true
                        exact heavyFrame05Block0448_checked
                      ·
                        have he : b=449 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0449=true
                        exact heavyFrame05Block0449_checked
                ·
                  by_cases h450_456 : b<453
                  ·
                    by_cases h450_453 : b<451
                    ·
                      have he : b=450 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0450=true
                      exact heavyFrame05Block0450_checked
                    ·
                      by_cases h451_453 : b<452
                      ·
                        have he : b=451 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0451=true
                        exact heavyFrame05Block0451_checked
                      ·
                        have he : b=452 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0452=true
                        exact heavyFrame05Block0452_checked
                  ·
                    by_cases h453_456 : b<454
                    ·
                      have he : b=453 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0453=true
                      exact heavyFrame05Block0453_checked
                    ·
                      by_cases h454_456 : b<455
                      ·
                        have he : b=454 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0454=true
                        exact heavyFrame05Block0454_checked
                      ·
                        have he : b=455 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0455=true
                        exact heavyFrame05Block0455_checked
          ·
            by_cases h456_498 : b<477
            ·
              by_cases h456_477 : b<466
              ·
                by_cases h456_466 : b<461
                ·
                  by_cases h456_461 : b<458
                  ·
                    by_cases h456_458 : b<457
                    ·
                      have he : b=456 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0456=true
                      exact heavyFrame05Block0456_checked
                    ·
                      have he : b=457 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0457=true
                      exact heavyFrame05Block0457_checked
                  ·
                    by_cases h458_461 : b<459
                    ·
                      have he : b=458 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0458=true
                      exact heavyFrame05Block0458_checked
                    ·
                      by_cases h459_461 : b<460
                      ·
                        have he : b=459 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0459=true
                        exact heavyFrame05Block0459_checked
                      ·
                        have he : b=460 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0460=true
                        exact heavyFrame05Block0460_checked
                ·
                  by_cases h461_466 : b<463
                  ·
                    by_cases h461_463 : b<462
                    ·
                      have he : b=461 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0461=true
                      exact heavyFrame05Block0461_checked
                    ·
                      have he : b=462 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0462=true
                      exact heavyFrame05Block0462_checked
                  ·
                    by_cases h463_466 : b<464
                    ·
                      have he : b=463 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0463=true
                      exact heavyFrame05Block0463_checked
                    ·
                      by_cases h464_466 : b<465
                      ·
                        have he : b=464 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0464=true
                        exact heavyFrame05Block0464_checked
                      ·
                        have he : b=465 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0465=true
                        exact heavyFrame05Block0465_checked
              ·
                by_cases h466_477 : b<471
                ·
                  by_cases h466_471 : b<468
                  ·
                    by_cases h466_468 : b<467
                    ·
                      have he : b=466 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0466=true
                      exact heavyFrame05Block0466_checked
                    ·
                      have he : b=467 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0467=true
                      exact heavyFrame05Block0467_checked
                  ·
                    by_cases h468_471 : b<469
                    ·
                      have he : b=468 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0468=true
                      exact heavyFrame05Block0468_checked
                    ·
                      by_cases h469_471 : b<470
                      ·
                        have he : b=469 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0469=true
                        exact heavyFrame05Block0469_checked
                      ·
                        have he : b=470 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0470=true
                        exact heavyFrame05Block0470_checked
                ·
                  by_cases h471_477 : b<474
                  ·
                    by_cases h471_474 : b<472
                    ·
                      have he : b=471 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0471=true
                      exact heavyFrame05Block0471_checked
                    ·
                      by_cases h472_474 : b<473
                      ·
                        have he : b=472 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0472=true
                        exact heavyFrame05Block0472_checked
                      ·
                        have he : b=473 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0473=true
                        exact heavyFrame05Block0473_checked
                  ·
                    by_cases h474_477 : b<475
                    ·
                      have he : b=474 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0474=true
                      exact heavyFrame05Block0474_checked
                    ·
                      by_cases h475_477 : b<476
                      ·
                        have he : b=475 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0475=true
                        exact heavyFrame05Block0475_checked
                      ·
                        have he : b=476 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0476=true
                        exact heavyFrame05Block0476_checked
            ·
              by_cases h477_498 : b<487
              ·
                by_cases h477_487 : b<482
                ·
                  by_cases h477_482 : b<479
                  ·
                    by_cases h477_479 : b<478
                    ·
                      have he : b=477 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0477=true
                      exact heavyFrame05Block0477_checked
                    ·
                      have he : b=478 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0478=true
                      exact heavyFrame05Block0478_checked
                  ·
                    by_cases h479_482 : b<480
                    ·
                      have he : b=479 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0479=true
                      exact heavyFrame05Block0479_checked
                    ·
                      by_cases h480_482 : b<481
                      ·
                        have he : b=480 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0480=true
                        exact heavyFrame05Block0480_checked
                      ·
                        have he : b=481 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0481=true
                        exact heavyFrame05Block0481_checked
                ·
                  by_cases h482_487 : b<484
                  ·
                    by_cases h482_484 : b<483
                    ·
                      have he : b=482 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0482=true
                      exact heavyFrame05Block0482_checked
                    ·
                      have he : b=483 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0483=true
                      exact heavyFrame05Block0483_checked
                  ·
                    by_cases h484_487 : b<485
                    ·
                      have he : b=484 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0484=true
                      exact heavyFrame05Block0484_checked
                    ·
                      by_cases h485_487 : b<486
                      ·
                        have he : b=485 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0485=true
                        exact heavyFrame05Block0485_checked
                      ·
                        have he : b=486 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0486=true
                        exact heavyFrame05Block0486_checked
              ·
                by_cases h487_498 : b<492
                ·
                  by_cases h487_492 : b<489
                  ·
                    by_cases h487_489 : b<488
                    ·
                      have he : b=487 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0487=true
                      exact heavyFrame05Block0487_checked
                    ·
                      have he : b=488 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0488=true
                      exact heavyFrame05Block0488_checked
                  ·
                    by_cases h489_492 : b<490
                    ·
                      have he : b=489 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0489=true
                      exact heavyFrame05Block0489_checked
                    ·
                      by_cases h490_492 : b<491
                      ·
                        have he : b=490 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0490=true
                        exact heavyFrame05Block0490_checked
                      ·
                        have he : b=491 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0491=true
                        exact heavyFrame05Block0491_checked
                ·
                  by_cases h492_498 : b<495
                  ·
                    by_cases h492_495 : b<493
                    ·
                      have he : b=492 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0492=true
                      exact heavyFrame05Block0492_checked
                    ·
                      by_cases h493_495 : b<494
                      ·
                        have he : b=493 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0493=true
                        exact heavyFrame05Block0493_checked
                      ·
                        have he : b=494 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0494=true
                        exact heavyFrame05Block0494_checked
                  ·
                    by_cases h495_498 : b<496
                    ·
                      have he : b=495 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0495=true
                      exact heavyFrame05Block0495_checked
                    ·
                      by_cases h496_498 : b<497
                      ·
                        have he : b=496 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0496=true
                        exact heavyFrame05Block0496_checked
                      ·
                        have he : b=497 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0497=true
                        exact heavyFrame05Block0497_checked
      ·
        by_cases h498_664 : b<581
        ·
          by_cases h498_581 : b<539
          ·
            by_cases h498_539 : b<518
            ·
              by_cases h498_518 : b<508
              ·
                by_cases h498_508 : b<503
                ·
                  by_cases h498_503 : b<500
                  ·
                    by_cases h498_500 : b<499
                    ·
                      have he : b=498 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0498=true
                      exact heavyFrame05Block0498_checked
                    ·
                      have he : b=499 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0499=true
                      exact heavyFrame05Block0499_checked
                  ·
                    by_cases h500_503 : b<501
                    ·
                      have he : b=500 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0500=true
                      exact heavyFrame05Block0500_checked
                    ·
                      by_cases h501_503 : b<502
                      ·
                        have he : b=501 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0501=true
                        exact heavyFrame05Block0501_checked
                      ·
                        have he : b=502 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0502=true
                        exact heavyFrame05Block0502_checked
                ·
                  by_cases h503_508 : b<505
                  ·
                    by_cases h503_505 : b<504
                    ·
                      have he : b=503 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0503=true
                      exact heavyFrame05Block0503_checked
                    ·
                      have he : b=504 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0504=true
                      exact heavyFrame05Block0504_checked
                  ·
                    by_cases h505_508 : b<506
                    ·
                      have he : b=505 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0505=true
                      exact heavyFrame05Block0505_checked
                    ·
                      by_cases h506_508 : b<507
                      ·
                        have he : b=506 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0506=true
                        exact heavyFrame05Block0506_checked
                      ·
                        have he : b=507 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0507=true
                        exact heavyFrame05Block0507_checked
              ·
                by_cases h508_518 : b<513
                ·
                  by_cases h508_513 : b<510
                  ·
                    by_cases h508_510 : b<509
                    ·
                      have he : b=508 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0508=true
                      exact heavyFrame05Block0508_checked
                    ·
                      have he : b=509 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0509=true
                      exact heavyFrame05Block0509_checked
                  ·
                    by_cases h510_513 : b<511
                    ·
                      have he : b=510 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0510=true
                      exact heavyFrame05Block0510_checked
                    ·
                      by_cases h511_513 : b<512
                      ·
                        have he : b=511 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0511=true
                        exact heavyFrame05Block0511_checked
                      ·
                        have he : b=512 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0512=true
                        exact heavyFrame05Block0512_checked
                ·
                  by_cases h513_518 : b<515
                  ·
                    by_cases h513_515 : b<514
                    ·
                      have he : b=513 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0513=true
                      exact heavyFrame05Block0513_checked
                    ·
                      have he : b=514 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0514=true
                      exact heavyFrame05Block0514_checked
                  ·
                    by_cases h515_518 : b<516
                    ·
                      have he : b=515 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0515=true
                      exact heavyFrame05Block0515_checked
                    ·
                      by_cases h516_518 : b<517
                      ·
                        have he : b=516 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0516=true
                        exact heavyFrame05Block0516_checked
                      ·
                        have he : b=517 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0517=true
                        exact heavyFrame05Block0517_checked
            ·
              by_cases h518_539 : b<528
              ·
                by_cases h518_528 : b<523
                ·
                  by_cases h518_523 : b<520
                  ·
                    by_cases h518_520 : b<519
                    ·
                      have he : b=518 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0518=true
                      exact heavyFrame05Block0518_checked
                    ·
                      have he : b=519 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0519=true
                      exact heavyFrame05Block0519_checked
                  ·
                    by_cases h520_523 : b<521
                    ·
                      have he : b=520 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0520=true
                      exact heavyFrame05Block0520_checked
                    ·
                      by_cases h521_523 : b<522
                      ·
                        have he : b=521 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0521=true
                        exact heavyFrame05Block0521_checked
                      ·
                        have he : b=522 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0522=true
                        exact heavyFrame05Block0522_checked
                ·
                  by_cases h523_528 : b<525
                  ·
                    by_cases h523_525 : b<524
                    ·
                      have he : b=523 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0523=true
                      exact heavyFrame05Block0523_checked
                    ·
                      have he : b=524 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0524=true
                      exact heavyFrame05Block0524_checked
                  ·
                    by_cases h525_528 : b<526
                    ·
                      have he : b=525 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0525=true
                      exact heavyFrame05Block0525_checked
                    ·
                      by_cases h526_528 : b<527
                      ·
                        have he : b=526 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0526=true
                        exact heavyFrame05Block0526_checked
                      ·
                        have he : b=527 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0527=true
                        exact heavyFrame05Block0527_checked
              ·
                by_cases h528_539 : b<533
                ·
                  by_cases h528_533 : b<530
                  ·
                    by_cases h528_530 : b<529
                    ·
                      have he : b=528 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0528=true
                      exact heavyFrame05Block0528_checked
                    ·
                      have he : b=529 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0529=true
                      exact heavyFrame05Block0529_checked
                  ·
                    by_cases h530_533 : b<531
                    ·
                      have he : b=530 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0530=true
                      exact heavyFrame05Block0530_checked
                    ·
                      by_cases h531_533 : b<532
                      ·
                        have he : b=531 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0531=true
                        exact heavyFrame05Block0531_checked
                      ·
                        have he : b=532 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0532=true
                        exact heavyFrame05Block0532_checked
                ·
                  by_cases h533_539 : b<536
                  ·
                    by_cases h533_536 : b<534
                    ·
                      have he : b=533 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0533=true
                      exact heavyFrame05Block0533_checked
                    ·
                      by_cases h534_536 : b<535
                      ·
                        have he : b=534 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0534=true
                        exact heavyFrame05Block0534_checked
                      ·
                        have he : b=535 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0535=true
                        exact heavyFrame05Block0535_checked
                  ·
                    by_cases h536_539 : b<537
                    ·
                      have he : b=536 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0536=true
                      exact heavyFrame05Block0536_checked
                    ·
                      by_cases h537_539 : b<538
                      ·
                        have he : b=537 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0537=true
                        exact heavyFrame05Block0537_checked
                      ·
                        have he : b=538 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0538=true
                        exact heavyFrame05Block0538_checked
          ·
            by_cases h539_581 : b<560
            ·
              by_cases h539_560 : b<549
              ·
                by_cases h539_549 : b<544
                ·
                  by_cases h539_544 : b<541
                  ·
                    by_cases h539_541 : b<540
                    ·
                      have he : b=539 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0539=true
                      exact heavyFrame05Block0539_checked
                    ·
                      have he : b=540 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0540=true
                      exact heavyFrame05Block0540_checked
                  ·
                    by_cases h541_544 : b<542
                    ·
                      have he : b=541 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0541=true
                      exact heavyFrame05Block0541_checked
                    ·
                      by_cases h542_544 : b<543
                      ·
                        have he : b=542 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0542=true
                        exact heavyFrame05Block0542_checked
                      ·
                        have he : b=543 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0543=true
                        exact heavyFrame05Block0543_checked
                ·
                  by_cases h544_549 : b<546
                  ·
                    by_cases h544_546 : b<545
                    ·
                      have he : b=544 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0544=true
                      exact heavyFrame05Block0544_checked
                    ·
                      have he : b=545 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0545=true
                      exact heavyFrame05Block0545_checked
                  ·
                    by_cases h546_549 : b<547
                    ·
                      have he : b=546 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0546=true
                      exact heavyFrame05Block0546_checked
                    ·
                      by_cases h547_549 : b<548
                      ·
                        have he : b=547 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0547=true
                        exact heavyFrame05Block0547_checked
                      ·
                        have he : b=548 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0548=true
                        exact heavyFrame05Block0548_checked
              ·
                by_cases h549_560 : b<554
                ·
                  by_cases h549_554 : b<551
                  ·
                    by_cases h549_551 : b<550
                    ·
                      have he : b=549 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0549=true
                      exact heavyFrame05Block0549_checked
                    ·
                      have he : b=550 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0550=true
                      exact heavyFrame05Block0550_checked
                  ·
                    by_cases h551_554 : b<552
                    ·
                      have he : b=551 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0551=true
                      exact heavyFrame05Block0551_checked
                    ·
                      by_cases h552_554 : b<553
                      ·
                        have he : b=552 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0552=true
                        exact heavyFrame05Block0552_checked
                      ·
                        have he : b=553 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0553=true
                        exact heavyFrame05Block0553_checked
                ·
                  by_cases h554_560 : b<557
                  ·
                    by_cases h554_557 : b<555
                    ·
                      have he : b=554 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0554=true
                      exact heavyFrame05Block0554_checked
                    ·
                      by_cases h555_557 : b<556
                      ·
                        have he : b=555 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0555=true
                        exact heavyFrame05Block0555_checked
                      ·
                        have he : b=556 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0556=true
                        exact heavyFrame05Block0556_checked
                  ·
                    by_cases h557_560 : b<558
                    ·
                      have he : b=557 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0557=true
                      exact heavyFrame05Block0557_checked
                    ·
                      by_cases h558_560 : b<559
                      ·
                        have he : b=558 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0558=true
                        exact heavyFrame05Block0558_checked
                      ·
                        have he : b=559 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0559=true
                        exact heavyFrame05Block0559_checked
            ·
              by_cases h560_581 : b<570
              ·
                by_cases h560_570 : b<565
                ·
                  by_cases h560_565 : b<562
                  ·
                    by_cases h560_562 : b<561
                    ·
                      have he : b=560 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0560=true
                      exact heavyFrame05Block0560_checked
                    ·
                      have he : b=561 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0561=true
                      exact heavyFrame05Block0561_checked
                  ·
                    by_cases h562_565 : b<563
                    ·
                      have he : b=562 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0562=true
                      exact heavyFrame05Block0562_checked
                    ·
                      by_cases h563_565 : b<564
                      ·
                        have he : b=563 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0563=true
                        exact heavyFrame05Block0563_checked
                      ·
                        have he : b=564 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0564=true
                        exact heavyFrame05Block0564_checked
                ·
                  by_cases h565_570 : b<567
                  ·
                    by_cases h565_567 : b<566
                    ·
                      have he : b=565 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0565=true
                      exact heavyFrame05Block0565_checked
                    ·
                      have he : b=566 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0566=true
                      exact heavyFrame05Block0566_checked
                  ·
                    by_cases h567_570 : b<568
                    ·
                      have he : b=567 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0567=true
                      exact heavyFrame05Block0567_checked
                    ·
                      by_cases h568_570 : b<569
                      ·
                        have he : b=568 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0568=true
                        exact heavyFrame05Block0568_checked
                      ·
                        have he : b=569 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0569=true
                        exact heavyFrame05Block0569_checked
              ·
                by_cases h570_581 : b<575
                ·
                  by_cases h570_575 : b<572
                  ·
                    by_cases h570_572 : b<571
                    ·
                      have he : b=570 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0570=true
                      exact heavyFrame05Block0570_checked
                    ·
                      have he : b=571 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0571=true
                      exact heavyFrame05Block0571_checked
                  ·
                    by_cases h572_575 : b<573
                    ·
                      have he : b=572 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0572=true
                      exact heavyFrame05Block0572_checked
                    ·
                      by_cases h573_575 : b<574
                      ·
                        have he : b=573 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0573=true
                        exact heavyFrame05Block0573_checked
                      ·
                        have he : b=574 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0574=true
                        exact heavyFrame05Block0574_checked
                ·
                  by_cases h575_581 : b<578
                  ·
                    by_cases h575_578 : b<576
                    ·
                      have he : b=575 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0575=true
                      exact heavyFrame05Block0575_checked
                    ·
                      by_cases h576_578 : b<577
                      ·
                        have he : b=576 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0576=true
                        exact heavyFrame05Block0576_checked
                      ·
                        have he : b=577 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0577=true
                        exact heavyFrame05Block0577_checked
                  ·
                    by_cases h578_581 : b<579
                    ·
                      have he : b=578 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0578=true
                      exact heavyFrame05Block0578_checked
                    ·
                      by_cases h579_581 : b<580
                      ·
                        have he : b=579 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0579=true
                        exact heavyFrame05Block0579_checked
                      ·
                        have he : b=580 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0580=true
                        exact heavyFrame05Block0580_checked
        ·
          by_cases h581_664 : b<622
          ·
            by_cases h581_622 : b<601
            ·
              by_cases h581_601 : b<591
              ·
                by_cases h581_591 : b<586
                ·
                  by_cases h581_586 : b<583
                  ·
                    by_cases h581_583 : b<582
                    ·
                      have he : b=581 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0581=true
                      exact heavyFrame05Block0581_checked
                    ·
                      have he : b=582 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0582=true
                      exact heavyFrame05Block0582_checked
                  ·
                    by_cases h583_586 : b<584
                    ·
                      have he : b=583 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0583=true
                      exact heavyFrame05Block0583_checked
                    ·
                      by_cases h584_586 : b<585
                      ·
                        have he : b=584 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0584=true
                        exact heavyFrame05Block0584_checked
                      ·
                        have he : b=585 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0585=true
                        exact heavyFrame05Block0585_checked
                ·
                  by_cases h586_591 : b<588
                  ·
                    by_cases h586_588 : b<587
                    ·
                      have he : b=586 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0586=true
                      exact heavyFrame05Block0586_checked
                    ·
                      have he : b=587 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0587=true
                      exact heavyFrame05Block0587_checked
                  ·
                    by_cases h588_591 : b<589
                    ·
                      have he : b=588 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0588=true
                      exact heavyFrame05Block0588_checked
                    ·
                      by_cases h589_591 : b<590
                      ·
                        have he : b=589 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0589=true
                        exact heavyFrame05Block0589_checked
                      ·
                        have he : b=590 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0590=true
                        exact heavyFrame05Block0590_checked
              ·
                by_cases h591_601 : b<596
                ·
                  by_cases h591_596 : b<593
                  ·
                    by_cases h591_593 : b<592
                    ·
                      have he : b=591 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0591=true
                      exact heavyFrame05Block0591_checked
                    ·
                      have he : b=592 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0592=true
                      exact heavyFrame05Block0592_checked
                  ·
                    by_cases h593_596 : b<594
                    ·
                      have he : b=593 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0593=true
                      exact heavyFrame05Block0593_checked
                    ·
                      by_cases h594_596 : b<595
                      ·
                        have he : b=594 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0594=true
                        exact heavyFrame05Block0594_checked
                      ·
                        have he : b=595 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0595=true
                        exact heavyFrame05Block0595_checked
                ·
                  by_cases h596_601 : b<598
                  ·
                    by_cases h596_598 : b<597
                    ·
                      have he : b=596 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0596=true
                      exact heavyFrame05Block0596_checked
                    ·
                      have he : b=597 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0597=true
                      exact heavyFrame05Block0597_checked
                  ·
                    by_cases h598_601 : b<599
                    ·
                      have he : b=598 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0598=true
                      exact heavyFrame05Block0598_checked
                    ·
                      by_cases h599_601 : b<600
                      ·
                        have he : b=599 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0599=true
                        exact heavyFrame05Block0599_checked
                      ·
                        have he : b=600 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0600=true
                        exact heavyFrame05Block0600_checked
            ·
              by_cases h601_622 : b<611
              ·
                by_cases h601_611 : b<606
                ·
                  by_cases h601_606 : b<603
                  ·
                    by_cases h601_603 : b<602
                    ·
                      have he : b=601 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0601=true
                      exact heavyFrame05Block0601_checked
                    ·
                      have he : b=602 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0602=true
                      exact heavyFrame05Block0602_checked
                  ·
                    by_cases h603_606 : b<604
                    ·
                      have he : b=603 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0603=true
                      exact heavyFrame05Block0603_checked
                    ·
                      by_cases h604_606 : b<605
                      ·
                        have he : b=604 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0604=true
                        exact heavyFrame05Block0604_checked
                      ·
                        have he : b=605 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0605=true
                        exact heavyFrame05Block0605_checked
                ·
                  by_cases h606_611 : b<608
                  ·
                    by_cases h606_608 : b<607
                    ·
                      have he : b=606 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0606=true
                      exact heavyFrame05Block0606_checked
                    ·
                      have he : b=607 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0607=true
                      exact heavyFrame05Block0607_checked
                  ·
                    by_cases h608_611 : b<609
                    ·
                      have he : b=608 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0608=true
                      exact heavyFrame05Block0608_checked
                    ·
                      by_cases h609_611 : b<610
                      ·
                        have he : b=609 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0609=true
                        exact heavyFrame05Block0609_checked
                      ·
                        have he : b=610 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0610=true
                        exact heavyFrame05Block0610_checked
              ·
                by_cases h611_622 : b<616
                ·
                  by_cases h611_616 : b<613
                  ·
                    by_cases h611_613 : b<612
                    ·
                      have he : b=611 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0611=true
                      exact heavyFrame05Block0611_checked
                    ·
                      have he : b=612 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0612=true
                      exact heavyFrame05Block0612_checked
                  ·
                    by_cases h613_616 : b<614
                    ·
                      have he : b=613 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0613=true
                      exact heavyFrame05Block0613_checked
                    ·
                      by_cases h614_616 : b<615
                      ·
                        have he : b=614 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0614=true
                        exact heavyFrame05Block0614_checked
                      ·
                        have he : b=615 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0615=true
                        exact heavyFrame05Block0615_checked
                ·
                  by_cases h616_622 : b<619
                  ·
                    by_cases h616_619 : b<617
                    ·
                      have he : b=616 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0616=true
                      exact heavyFrame05Block0616_checked
                    ·
                      by_cases h617_619 : b<618
                      ·
                        have he : b=617 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0617=true
                        exact heavyFrame05Block0617_checked
                      ·
                        have he : b=618 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0618=true
                        exact heavyFrame05Block0618_checked
                  ·
                    by_cases h619_622 : b<620
                    ·
                      have he : b=619 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0619=true
                      exact heavyFrame05Block0619_checked
                    ·
                      by_cases h620_622 : b<621
                      ·
                        have he : b=620 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0620=true
                        exact heavyFrame05Block0620_checked
                      ·
                        have he : b=621 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0621=true
                        exact heavyFrame05Block0621_checked
          ·
            by_cases h622_664 : b<643
            ·
              by_cases h622_643 : b<632
              ·
                by_cases h622_632 : b<627
                ·
                  by_cases h622_627 : b<624
                  ·
                    by_cases h622_624 : b<623
                    ·
                      have he : b=622 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0622=true
                      exact heavyFrame05Block0622_checked
                    ·
                      have he : b=623 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0623=true
                      exact heavyFrame05Block0623_checked
                  ·
                    by_cases h624_627 : b<625
                    ·
                      have he : b=624 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0624=true
                      exact heavyFrame05Block0624_checked
                    ·
                      by_cases h625_627 : b<626
                      ·
                        have he : b=625 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0625=true
                        exact heavyFrame05Block0625_checked
                      ·
                        have he : b=626 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0626=true
                        exact heavyFrame05Block0626_checked
                ·
                  by_cases h627_632 : b<629
                  ·
                    by_cases h627_629 : b<628
                    ·
                      have he : b=627 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0627=true
                      exact heavyFrame05Block0627_checked
                    ·
                      have he : b=628 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0628=true
                      exact heavyFrame05Block0628_checked
                  ·
                    by_cases h629_632 : b<630
                    ·
                      have he : b=629 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0629=true
                      exact heavyFrame05Block0629_checked
                    ·
                      by_cases h630_632 : b<631
                      ·
                        have he : b=630 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0630=true
                        exact heavyFrame05Block0630_checked
                      ·
                        have he : b=631 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0631=true
                        exact heavyFrame05Block0631_checked
              ·
                by_cases h632_643 : b<637
                ·
                  by_cases h632_637 : b<634
                  ·
                    by_cases h632_634 : b<633
                    ·
                      have he : b=632 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0632=true
                      exact heavyFrame05Block0632_checked
                    ·
                      have he : b=633 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0633=true
                      exact heavyFrame05Block0633_checked
                  ·
                    by_cases h634_637 : b<635
                    ·
                      have he : b=634 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0634=true
                      exact heavyFrame05Block0634_checked
                    ·
                      by_cases h635_637 : b<636
                      ·
                        have he : b=635 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0635=true
                        exact heavyFrame05Block0635_checked
                      ·
                        have he : b=636 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0636=true
                        exact heavyFrame05Block0636_checked
                ·
                  by_cases h637_643 : b<640
                  ·
                    by_cases h637_640 : b<638
                    ·
                      have he : b=637 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0637=true
                      exact heavyFrame05Block0637_checked
                    ·
                      by_cases h638_640 : b<639
                      ·
                        have he : b=638 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0638=true
                        exact heavyFrame05Block0638_checked
                      ·
                        have he : b=639 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0639=true
                        exact heavyFrame05Block0639_checked
                  ·
                    by_cases h640_643 : b<641
                    ·
                      have he : b=640 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0640=true
                      exact heavyFrame05Block0640_checked
                    ·
                      by_cases h641_643 : b<642
                      ·
                        have he : b=641 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0641=true
                        exact heavyFrame05Block0641_checked
                      ·
                        have he : b=642 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0642=true
                        exact heavyFrame05Block0642_checked
            ·
              by_cases h643_664 : b<653
              ·
                by_cases h643_653 : b<648
                ·
                  by_cases h643_648 : b<645
                  ·
                    by_cases h643_645 : b<644
                    ·
                      have he : b=643 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0643=true
                      exact heavyFrame05Block0643_checked
                    ·
                      have he : b=644 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0644=true
                      exact heavyFrame05Block0644_checked
                  ·
                    by_cases h645_648 : b<646
                    ·
                      have he : b=645 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0645=true
                      exact heavyFrame05Block0645_checked
                    ·
                      by_cases h646_648 : b<647
                      ·
                        have he : b=646 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0646=true
                        exact heavyFrame05Block0646_checked
                      ·
                        have he : b=647 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0647=true
                        exact heavyFrame05Block0647_checked
                ·
                  by_cases h648_653 : b<650
                  ·
                    by_cases h648_650 : b<649
                    ·
                      have he : b=648 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0648=true
                      exact heavyFrame05Block0648_checked
                    ·
                      have he : b=649 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0649=true
                      exact heavyFrame05Block0649_checked
                  ·
                    by_cases h650_653 : b<651
                    ·
                      have he : b=650 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0650=true
                      exact heavyFrame05Block0650_checked
                    ·
                      by_cases h651_653 : b<652
                      ·
                        have he : b=651 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0651=true
                        exact heavyFrame05Block0651_checked
                      ·
                        have he : b=652 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0652=true
                        exact heavyFrame05Block0652_checked
              ·
                by_cases h653_664 : b<658
                ·
                  by_cases h653_658 : b<655
                  ·
                    by_cases h653_655 : b<654
                    ·
                      have he : b=653 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0653=true
                      exact heavyFrame05Block0653_checked
                    ·
                      have he : b=654 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0654=true
                      exact heavyFrame05Block0654_checked
                  ·
                    by_cases h655_658 : b<656
                    ·
                      have he : b=655 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0655=true
                      exact heavyFrame05Block0655_checked
                    ·
                      by_cases h656_658 : b<657
                      ·
                        have he : b=656 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0656=true
                        exact heavyFrame05Block0656_checked
                      ·
                        have he : b=657 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0657=true
                        exact heavyFrame05Block0657_checked
                ·
                  by_cases h658_664 : b<661
                  ·
                    by_cases h658_661 : b<659
                    ·
                      have he : b=658 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0658=true
                      exact heavyFrame05Block0658_checked
                    ·
                      by_cases h659_661 : b<660
                      ·
                        have he : b=659 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0659=true
                        exact heavyFrame05Block0659_checked
                      ·
                        have he : b=660 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0660=true
                        exact heavyFrame05Block0660_checked
                  ·
                    by_cases h661_664 : b<662
                    ·
                      have he : b=661 := by omega
                      subst b
                      change blockCheck false 5 heavyFrame05Block0661=true
                      exact heavyFrame05Block0661_checked
                    ·
                      by_cases h662_664 : b<663
                      ·
                        have he : b=662 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0662=true
                        exact heavyFrame05Block0662_checked
                      ·
                        have he : b=663 := by omega
                        subst b
                        change blockCheck false 5 heavyFrame05Block0663=true
                        exact heavyFrame05Block0663_checked
  ·
    rw [heavyFrame05Block,if_neg hb]
    rfl

theorem frame05_blocks_size (b : Nat) (hb : 256*b<169911) : (heavyFrame05Block b).size=min 256 (169911-256*b) := by
  have bound : b<664 := by omega
  by_cases h0_664 : b<332
  ·
    by_cases h0_332 : b<166
    ·
      by_cases h0_166 : b<83
      ·
        by_cases h0_83 : b<41
        ·
          by_cases h0_41 : b<20
          ·
            by_cases h0_20 : b<10
            ·
              by_cases h0_10 : b<5
              ·
                by_cases h0_5 : b<2
                ·
                  by_cases h0_2 : b<1
                  ·
                    have he : b=0 := by omega
                    subst b
                    change heavyFrame05Block0000.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0000_size_checked)
                  ·
                    have he : b=1 := by omega
                    subst b
                    change heavyFrame05Block0001.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0001_size_checked)
                ·
                  by_cases h2_5 : b<3
                  ·
                    have he : b=2 := by omega
                    subst b
                    change heavyFrame05Block0002.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0002_size_checked)
                  ·
                    by_cases h3_5 : b<4
                    ·
                      have he : b=3 := by omega
                      subst b
                      change heavyFrame05Block0003.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0003_size_checked)
                    ·
                      have he : b=4 := by omega
                      subst b
                      change heavyFrame05Block0004.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0004_size_checked)
              ·
                by_cases h5_10 : b<7
                ·
                  by_cases h5_7 : b<6
                  ·
                    have he : b=5 := by omega
                    subst b
                    change heavyFrame05Block0005.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0005_size_checked)
                  ·
                    have he : b=6 := by omega
                    subst b
                    change heavyFrame05Block0006.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0006_size_checked)
                ·
                  by_cases h7_10 : b<8
                  ·
                    have he : b=7 := by omega
                    subst b
                    change heavyFrame05Block0007.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0007_size_checked)
                  ·
                    by_cases h8_10 : b<9
                    ·
                      have he : b=8 := by omega
                      subst b
                      change heavyFrame05Block0008.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0008_size_checked)
                    ·
                      have he : b=9 := by omega
                      subst b
                      change heavyFrame05Block0009.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0009_size_checked)
            ·
              by_cases h10_20 : b<15
              ·
                by_cases h10_15 : b<12
                ·
                  by_cases h10_12 : b<11
                  ·
                    have he : b=10 := by omega
                    subst b
                    change heavyFrame05Block0010.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0010_size_checked)
                  ·
                    have he : b=11 := by omega
                    subst b
                    change heavyFrame05Block0011.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0011_size_checked)
                ·
                  by_cases h12_15 : b<13
                  ·
                    have he : b=12 := by omega
                    subst b
                    change heavyFrame05Block0012.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0012_size_checked)
                  ·
                    by_cases h13_15 : b<14
                    ·
                      have he : b=13 := by omega
                      subst b
                      change heavyFrame05Block0013.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0013_size_checked)
                    ·
                      have he : b=14 := by omega
                      subst b
                      change heavyFrame05Block0014.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0014_size_checked)
              ·
                by_cases h15_20 : b<17
                ·
                  by_cases h15_17 : b<16
                  ·
                    have he : b=15 := by omega
                    subst b
                    change heavyFrame05Block0015.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0015_size_checked)
                  ·
                    have he : b=16 := by omega
                    subst b
                    change heavyFrame05Block0016.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0016_size_checked)
                ·
                  by_cases h17_20 : b<18
                  ·
                    have he : b=17 := by omega
                    subst b
                    change heavyFrame05Block0017.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0017_size_checked)
                  ·
                    by_cases h18_20 : b<19
                    ·
                      have he : b=18 := by omega
                      subst b
                      change heavyFrame05Block0018.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0018_size_checked)
                    ·
                      have he : b=19 := by omega
                      subst b
                      change heavyFrame05Block0019.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0019_size_checked)
          ·
            by_cases h20_41 : b<30
            ·
              by_cases h20_30 : b<25
              ·
                by_cases h20_25 : b<22
                ·
                  by_cases h20_22 : b<21
                  ·
                    have he : b=20 := by omega
                    subst b
                    change heavyFrame05Block0020.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0020_size_checked)
                  ·
                    have he : b=21 := by omega
                    subst b
                    change heavyFrame05Block0021.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0021_size_checked)
                ·
                  by_cases h22_25 : b<23
                  ·
                    have he : b=22 := by omega
                    subst b
                    change heavyFrame05Block0022.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0022_size_checked)
                  ·
                    by_cases h23_25 : b<24
                    ·
                      have he : b=23 := by omega
                      subst b
                      change heavyFrame05Block0023.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0023_size_checked)
                    ·
                      have he : b=24 := by omega
                      subst b
                      change heavyFrame05Block0024.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0024_size_checked)
              ·
                by_cases h25_30 : b<27
                ·
                  by_cases h25_27 : b<26
                  ·
                    have he : b=25 := by omega
                    subst b
                    change heavyFrame05Block0025.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0025_size_checked)
                  ·
                    have he : b=26 := by omega
                    subst b
                    change heavyFrame05Block0026.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0026_size_checked)
                ·
                  by_cases h27_30 : b<28
                  ·
                    have he : b=27 := by omega
                    subst b
                    change heavyFrame05Block0027.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0027_size_checked)
                  ·
                    by_cases h28_30 : b<29
                    ·
                      have he : b=28 := by omega
                      subst b
                      change heavyFrame05Block0028.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0028_size_checked)
                    ·
                      have he : b=29 := by omega
                      subst b
                      change heavyFrame05Block0029.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0029_size_checked)
            ·
              by_cases h30_41 : b<35
              ·
                by_cases h30_35 : b<32
                ·
                  by_cases h30_32 : b<31
                  ·
                    have he : b=30 := by omega
                    subst b
                    change heavyFrame05Block0030.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0030_size_checked)
                  ·
                    have he : b=31 := by omega
                    subst b
                    change heavyFrame05Block0031.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0031_size_checked)
                ·
                  by_cases h32_35 : b<33
                  ·
                    have he : b=32 := by omega
                    subst b
                    change heavyFrame05Block0032.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0032_size_checked)
                  ·
                    by_cases h33_35 : b<34
                    ·
                      have he : b=33 := by omega
                      subst b
                      change heavyFrame05Block0033.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0033_size_checked)
                    ·
                      have he : b=34 := by omega
                      subst b
                      change heavyFrame05Block0034.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0034_size_checked)
              ·
                by_cases h35_41 : b<38
                ·
                  by_cases h35_38 : b<36
                  ·
                    have he : b=35 := by omega
                    subst b
                    change heavyFrame05Block0035.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0035_size_checked)
                  ·
                    by_cases h36_38 : b<37
                    ·
                      have he : b=36 := by omega
                      subst b
                      change heavyFrame05Block0036.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0036_size_checked)
                    ·
                      have he : b=37 := by omega
                      subst b
                      change heavyFrame05Block0037.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0037_size_checked)
                ·
                  by_cases h38_41 : b<39
                  ·
                    have he : b=38 := by omega
                    subst b
                    change heavyFrame05Block0038.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0038_size_checked)
                  ·
                    by_cases h39_41 : b<40
                    ·
                      have he : b=39 := by omega
                      subst b
                      change heavyFrame05Block0039.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0039_size_checked)
                    ·
                      have he : b=40 := by omega
                      subst b
                      change heavyFrame05Block0040.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0040_size_checked)
        ·
          by_cases h41_83 : b<62
          ·
            by_cases h41_62 : b<51
            ·
              by_cases h41_51 : b<46
              ·
                by_cases h41_46 : b<43
                ·
                  by_cases h41_43 : b<42
                  ·
                    have he : b=41 := by omega
                    subst b
                    change heavyFrame05Block0041.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0041_size_checked)
                  ·
                    have he : b=42 := by omega
                    subst b
                    change heavyFrame05Block0042.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0042_size_checked)
                ·
                  by_cases h43_46 : b<44
                  ·
                    have he : b=43 := by omega
                    subst b
                    change heavyFrame05Block0043.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0043_size_checked)
                  ·
                    by_cases h44_46 : b<45
                    ·
                      have he : b=44 := by omega
                      subst b
                      change heavyFrame05Block0044.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0044_size_checked)
                    ·
                      have he : b=45 := by omega
                      subst b
                      change heavyFrame05Block0045.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0045_size_checked)
              ·
                by_cases h46_51 : b<48
                ·
                  by_cases h46_48 : b<47
                  ·
                    have he : b=46 := by omega
                    subst b
                    change heavyFrame05Block0046.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0046_size_checked)
                  ·
                    have he : b=47 := by omega
                    subst b
                    change heavyFrame05Block0047.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0047_size_checked)
                ·
                  by_cases h48_51 : b<49
                  ·
                    have he : b=48 := by omega
                    subst b
                    change heavyFrame05Block0048.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0048_size_checked)
                  ·
                    by_cases h49_51 : b<50
                    ·
                      have he : b=49 := by omega
                      subst b
                      change heavyFrame05Block0049.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0049_size_checked)
                    ·
                      have he : b=50 := by omega
                      subst b
                      change heavyFrame05Block0050.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0050_size_checked)
            ·
              by_cases h51_62 : b<56
              ·
                by_cases h51_56 : b<53
                ·
                  by_cases h51_53 : b<52
                  ·
                    have he : b=51 := by omega
                    subst b
                    change heavyFrame05Block0051.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0051_size_checked)
                  ·
                    have he : b=52 := by omega
                    subst b
                    change heavyFrame05Block0052.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0052_size_checked)
                ·
                  by_cases h53_56 : b<54
                  ·
                    have he : b=53 := by omega
                    subst b
                    change heavyFrame05Block0053.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0053_size_checked)
                  ·
                    by_cases h54_56 : b<55
                    ·
                      have he : b=54 := by omega
                      subst b
                      change heavyFrame05Block0054.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0054_size_checked)
                    ·
                      have he : b=55 := by omega
                      subst b
                      change heavyFrame05Block0055.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0055_size_checked)
              ·
                by_cases h56_62 : b<59
                ·
                  by_cases h56_59 : b<57
                  ·
                    have he : b=56 := by omega
                    subst b
                    change heavyFrame05Block0056.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0056_size_checked)
                  ·
                    by_cases h57_59 : b<58
                    ·
                      have he : b=57 := by omega
                      subst b
                      change heavyFrame05Block0057.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0057_size_checked)
                    ·
                      have he : b=58 := by omega
                      subst b
                      change heavyFrame05Block0058.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0058_size_checked)
                ·
                  by_cases h59_62 : b<60
                  ·
                    have he : b=59 := by omega
                    subst b
                    change heavyFrame05Block0059.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0059_size_checked)
                  ·
                    by_cases h60_62 : b<61
                    ·
                      have he : b=60 := by omega
                      subst b
                      change heavyFrame05Block0060.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0060_size_checked)
                    ·
                      have he : b=61 := by omega
                      subst b
                      change heavyFrame05Block0061.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0061_size_checked)
          ·
            by_cases h62_83 : b<72
            ·
              by_cases h62_72 : b<67
              ·
                by_cases h62_67 : b<64
                ·
                  by_cases h62_64 : b<63
                  ·
                    have he : b=62 := by omega
                    subst b
                    change heavyFrame05Block0062.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0062_size_checked)
                  ·
                    have he : b=63 := by omega
                    subst b
                    change heavyFrame05Block0063.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0063_size_checked)
                ·
                  by_cases h64_67 : b<65
                  ·
                    have he : b=64 := by omega
                    subst b
                    change heavyFrame05Block0064.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0064_size_checked)
                  ·
                    by_cases h65_67 : b<66
                    ·
                      have he : b=65 := by omega
                      subst b
                      change heavyFrame05Block0065.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0065_size_checked)
                    ·
                      have he : b=66 := by omega
                      subst b
                      change heavyFrame05Block0066.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0066_size_checked)
              ·
                by_cases h67_72 : b<69
                ·
                  by_cases h67_69 : b<68
                  ·
                    have he : b=67 := by omega
                    subst b
                    change heavyFrame05Block0067.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0067_size_checked)
                  ·
                    have he : b=68 := by omega
                    subst b
                    change heavyFrame05Block0068.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0068_size_checked)
                ·
                  by_cases h69_72 : b<70
                  ·
                    have he : b=69 := by omega
                    subst b
                    change heavyFrame05Block0069.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0069_size_checked)
                  ·
                    by_cases h70_72 : b<71
                    ·
                      have he : b=70 := by omega
                      subst b
                      change heavyFrame05Block0070.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0070_size_checked)
                    ·
                      have he : b=71 := by omega
                      subst b
                      change heavyFrame05Block0071.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0071_size_checked)
            ·
              by_cases h72_83 : b<77
              ·
                by_cases h72_77 : b<74
                ·
                  by_cases h72_74 : b<73
                  ·
                    have he : b=72 := by omega
                    subst b
                    change heavyFrame05Block0072.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0072_size_checked)
                  ·
                    have he : b=73 := by omega
                    subst b
                    change heavyFrame05Block0073.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0073_size_checked)
                ·
                  by_cases h74_77 : b<75
                  ·
                    have he : b=74 := by omega
                    subst b
                    change heavyFrame05Block0074.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0074_size_checked)
                  ·
                    by_cases h75_77 : b<76
                    ·
                      have he : b=75 := by omega
                      subst b
                      change heavyFrame05Block0075.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0075_size_checked)
                    ·
                      have he : b=76 := by omega
                      subst b
                      change heavyFrame05Block0076.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0076_size_checked)
              ·
                by_cases h77_83 : b<80
                ·
                  by_cases h77_80 : b<78
                  ·
                    have he : b=77 := by omega
                    subst b
                    change heavyFrame05Block0077.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0077_size_checked)
                  ·
                    by_cases h78_80 : b<79
                    ·
                      have he : b=78 := by omega
                      subst b
                      change heavyFrame05Block0078.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0078_size_checked)
                    ·
                      have he : b=79 := by omega
                      subst b
                      change heavyFrame05Block0079.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0079_size_checked)
                ·
                  by_cases h80_83 : b<81
                  ·
                    have he : b=80 := by omega
                    subst b
                    change heavyFrame05Block0080.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0080_size_checked)
                  ·
                    by_cases h81_83 : b<82
                    ·
                      have he : b=81 := by omega
                      subst b
                      change heavyFrame05Block0081.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0081_size_checked)
                    ·
                      have he : b=82 := by omega
                      subst b
                      change heavyFrame05Block0082.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0082_size_checked)
      ·
        by_cases h83_166 : b<124
        ·
          by_cases h83_124 : b<103
          ·
            by_cases h83_103 : b<93
            ·
              by_cases h83_93 : b<88
              ·
                by_cases h83_88 : b<85
                ·
                  by_cases h83_85 : b<84
                  ·
                    have he : b=83 := by omega
                    subst b
                    change heavyFrame05Block0083.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0083_size_checked)
                  ·
                    have he : b=84 := by omega
                    subst b
                    change heavyFrame05Block0084.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0084_size_checked)
                ·
                  by_cases h85_88 : b<86
                  ·
                    have he : b=85 := by omega
                    subst b
                    change heavyFrame05Block0085.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0085_size_checked)
                  ·
                    by_cases h86_88 : b<87
                    ·
                      have he : b=86 := by omega
                      subst b
                      change heavyFrame05Block0086.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0086_size_checked)
                    ·
                      have he : b=87 := by omega
                      subst b
                      change heavyFrame05Block0087.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0087_size_checked)
              ·
                by_cases h88_93 : b<90
                ·
                  by_cases h88_90 : b<89
                  ·
                    have he : b=88 := by omega
                    subst b
                    change heavyFrame05Block0088.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0088_size_checked)
                  ·
                    have he : b=89 := by omega
                    subst b
                    change heavyFrame05Block0089.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0089_size_checked)
                ·
                  by_cases h90_93 : b<91
                  ·
                    have he : b=90 := by omega
                    subst b
                    change heavyFrame05Block0090.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0090_size_checked)
                  ·
                    by_cases h91_93 : b<92
                    ·
                      have he : b=91 := by omega
                      subst b
                      change heavyFrame05Block0091.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0091_size_checked)
                    ·
                      have he : b=92 := by omega
                      subst b
                      change heavyFrame05Block0092.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0092_size_checked)
            ·
              by_cases h93_103 : b<98
              ·
                by_cases h93_98 : b<95
                ·
                  by_cases h93_95 : b<94
                  ·
                    have he : b=93 := by omega
                    subst b
                    change heavyFrame05Block0093.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0093_size_checked)
                  ·
                    have he : b=94 := by omega
                    subst b
                    change heavyFrame05Block0094.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0094_size_checked)
                ·
                  by_cases h95_98 : b<96
                  ·
                    have he : b=95 := by omega
                    subst b
                    change heavyFrame05Block0095.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0095_size_checked)
                  ·
                    by_cases h96_98 : b<97
                    ·
                      have he : b=96 := by omega
                      subst b
                      change heavyFrame05Block0096.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0096_size_checked)
                    ·
                      have he : b=97 := by omega
                      subst b
                      change heavyFrame05Block0097.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0097_size_checked)
              ·
                by_cases h98_103 : b<100
                ·
                  by_cases h98_100 : b<99
                  ·
                    have he : b=98 := by omega
                    subst b
                    change heavyFrame05Block0098.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0098_size_checked)
                  ·
                    have he : b=99 := by omega
                    subst b
                    change heavyFrame05Block0099.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0099_size_checked)
                ·
                  by_cases h100_103 : b<101
                  ·
                    have he : b=100 := by omega
                    subst b
                    change heavyFrame05Block0100.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0100_size_checked)
                  ·
                    by_cases h101_103 : b<102
                    ·
                      have he : b=101 := by omega
                      subst b
                      change heavyFrame05Block0101.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0101_size_checked)
                    ·
                      have he : b=102 := by omega
                      subst b
                      change heavyFrame05Block0102.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0102_size_checked)
          ·
            by_cases h103_124 : b<113
            ·
              by_cases h103_113 : b<108
              ·
                by_cases h103_108 : b<105
                ·
                  by_cases h103_105 : b<104
                  ·
                    have he : b=103 := by omega
                    subst b
                    change heavyFrame05Block0103.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0103_size_checked)
                  ·
                    have he : b=104 := by omega
                    subst b
                    change heavyFrame05Block0104.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0104_size_checked)
                ·
                  by_cases h105_108 : b<106
                  ·
                    have he : b=105 := by omega
                    subst b
                    change heavyFrame05Block0105.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0105_size_checked)
                  ·
                    by_cases h106_108 : b<107
                    ·
                      have he : b=106 := by omega
                      subst b
                      change heavyFrame05Block0106.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0106_size_checked)
                    ·
                      have he : b=107 := by omega
                      subst b
                      change heavyFrame05Block0107.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0107_size_checked)
              ·
                by_cases h108_113 : b<110
                ·
                  by_cases h108_110 : b<109
                  ·
                    have he : b=108 := by omega
                    subst b
                    change heavyFrame05Block0108.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0108_size_checked)
                  ·
                    have he : b=109 := by omega
                    subst b
                    change heavyFrame05Block0109.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0109_size_checked)
                ·
                  by_cases h110_113 : b<111
                  ·
                    have he : b=110 := by omega
                    subst b
                    change heavyFrame05Block0110.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0110_size_checked)
                  ·
                    by_cases h111_113 : b<112
                    ·
                      have he : b=111 := by omega
                      subst b
                      change heavyFrame05Block0111.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0111_size_checked)
                    ·
                      have he : b=112 := by omega
                      subst b
                      change heavyFrame05Block0112.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0112_size_checked)
            ·
              by_cases h113_124 : b<118
              ·
                by_cases h113_118 : b<115
                ·
                  by_cases h113_115 : b<114
                  ·
                    have he : b=113 := by omega
                    subst b
                    change heavyFrame05Block0113.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0113_size_checked)
                  ·
                    have he : b=114 := by omega
                    subst b
                    change heavyFrame05Block0114.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0114_size_checked)
                ·
                  by_cases h115_118 : b<116
                  ·
                    have he : b=115 := by omega
                    subst b
                    change heavyFrame05Block0115.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0115_size_checked)
                  ·
                    by_cases h116_118 : b<117
                    ·
                      have he : b=116 := by omega
                      subst b
                      change heavyFrame05Block0116.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0116_size_checked)
                    ·
                      have he : b=117 := by omega
                      subst b
                      change heavyFrame05Block0117.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0117_size_checked)
              ·
                by_cases h118_124 : b<121
                ·
                  by_cases h118_121 : b<119
                  ·
                    have he : b=118 := by omega
                    subst b
                    change heavyFrame05Block0118.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0118_size_checked)
                  ·
                    by_cases h119_121 : b<120
                    ·
                      have he : b=119 := by omega
                      subst b
                      change heavyFrame05Block0119.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0119_size_checked)
                    ·
                      have he : b=120 := by omega
                      subst b
                      change heavyFrame05Block0120.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0120_size_checked)
                ·
                  by_cases h121_124 : b<122
                  ·
                    have he : b=121 := by omega
                    subst b
                    change heavyFrame05Block0121.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0121_size_checked)
                  ·
                    by_cases h122_124 : b<123
                    ·
                      have he : b=122 := by omega
                      subst b
                      change heavyFrame05Block0122.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0122_size_checked)
                    ·
                      have he : b=123 := by omega
                      subst b
                      change heavyFrame05Block0123.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0123_size_checked)
        ·
          by_cases h124_166 : b<145
          ·
            by_cases h124_145 : b<134
            ·
              by_cases h124_134 : b<129
              ·
                by_cases h124_129 : b<126
                ·
                  by_cases h124_126 : b<125
                  ·
                    have he : b=124 := by omega
                    subst b
                    change heavyFrame05Block0124.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0124_size_checked)
                  ·
                    have he : b=125 := by omega
                    subst b
                    change heavyFrame05Block0125.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0125_size_checked)
                ·
                  by_cases h126_129 : b<127
                  ·
                    have he : b=126 := by omega
                    subst b
                    change heavyFrame05Block0126.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0126_size_checked)
                  ·
                    by_cases h127_129 : b<128
                    ·
                      have he : b=127 := by omega
                      subst b
                      change heavyFrame05Block0127.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0127_size_checked)
                    ·
                      have he : b=128 := by omega
                      subst b
                      change heavyFrame05Block0128.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0128_size_checked)
              ·
                by_cases h129_134 : b<131
                ·
                  by_cases h129_131 : b<130
                  ·
                    have he : b=129 := by omega
                    subst b
                    change heavyFrame05Block0129.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0129_size_checked)
                  ·
                    have he : b=130 := by omega
                    subst b
                    change heavyFrame05Block0130.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0130_size_checked)
                ·
                  by_cases h131_134 : b<132
                  ·
                    have he : b=131 := by omega
                    subst b
                    change heavyFrame05Block0131.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0131_size_checked)
                  ·
                    by_cases h132_134 : b<133
                    ·
                      have he : b=132 := by omega
                      subst b
                      change heavyFrame05Block0132.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0132_size_checked)
                    ·
                      have he : b=133 := by omega
                      subst b
                      change heavyFrame05Block0133.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0133_size_checked)
            ·
              by_cases h134_145 : b<139
              ·
                by_cases h134_139 : b<136
                ·
                  by_cases h134_136 : b<135
                  ·
                    have he : b=134 := by omega
                    subst b
                    change heavyFrame05Block0134.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0134_size_checked)
                  ·
                    have he : b=135 := by omega
                    subst b
                    change heavyFrame05Block0135.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0135_size_checked)
                ·
                  by_cases h136_139 : b<137
                  ·
                    have he : b=136 := by omega
                    subst b
                    change heavyFrame05Block0136.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0136_size_checked)
                  ·
                    by_cases h137_139 : b<138
                    ·
                      have he : b=137 := by omega
                      subst b
                      change heavyFrame05Block0137.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0137_size_checked)
                    ·
                      have he : b=138 := by omega
                      subst b
                      change heavyFrame05Block0138.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0138_size_checked)
              ·
                by_cases h139_145 : b<142
                ·
                  by_cases h139_142 : b<140
                  ·
                    have he : b=139 := by omega
                    subst b
                    change heavyFrame05Block0139.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0139_size_checked)
                  ·
                    by_cases h140_142 : b<141
                    ·
                      have he : b=140 := by omega
                      subst b
                      change heavyFrame05Block0140.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0140_size_checked)
                    ·
                      have he : b=141 := by omega
                      subst b
                      change heavyFrame05Block0141.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0141_size_checked)
                ·
                  by_cases h142_145 : b<143
                  ·
                    have he : b=142 := by omega
                    subst b
                    change heavyFrame05Block0142.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0142_size_checked)
                  ·
                    by_cases h143_145 : b<144
                    ·
                      have he : b=143 := by omega
                      subst b
                      change heavyFrame05Block0143.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0143_size_checked)
                    ·
                      have he : b=144 := by omega
                      subst b
                      change heavyFrame05Block0144.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0144_size_checked)
          ·
            by_cases h145_166 : b<155
            ·
              by_cases h145_155 : b<150
              ·
                by_cases h145_150 : b<147
                ·
                  by_cases h145_147 : b<146
                  ·
                    have he : b=145 := by omega
                    subst b
                    change heavyFrame05Block0145.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0145_size_checked)
                  ·
                    have he : b=146 := by omega
                    subst b
                    change heavyFrame05Block0146.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0146_size_checked)
                ·
                  by_cases h147_150 : b<148
                  ·
                    have he : b=147 := by omega
                    subst b
                    change heavyFrame05Block0147.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0147_size_checked)
                  ·
                    by_cases h148_150 : b<149
                    ·
                      have he : b=148 := by omega
                      subst b
                      change heavyFrame05Block0148.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0148_size_checked)
                    ·
                      have he : b=149 := by omega
                      subst b
                      change heavyFrame05Block0149.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0149_size_checked)
              ·
                by_cases h150_155 : b<152
                ·
                  by_cases h150_152 : b<151
                  ·
                    have he : b=150 := by omega
                    subst b
                    change heavyFrame05Block0150.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0150_size_checked)
                  ·
                    have he : b=151 := by omega
                    subst b
                    change heavyFrame05Block0151.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0151_size_checked)
                ·
                  by_cases h152_155 : b<153
                  ·
                    have he : b=152 := by omega
                    subst b
                    change heavyFrame05Block0152.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0152_size_checked)
                  ·
                    by_cases h153_155 : b<154
                    ·
                      have he : b=153 := by omega
                      subst b
                      change heavyFrame05Block0153.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0153_size_checked)
                    ·
                      have he : b=154 := by omega
                      subst b
                      change heavyFrame05Block0154.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0154_size_checked)
            ·
              by_cases h155_166 : b<160
              ·
                by_cases h155_160 : b<157
                ·
                  by_cases h155_157 : b<156
                  ·
                    have he : b=155 := by omega
                    subst b
                    change heavyFrame05Block0155.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0155_size_checked)
                  ·
                    have he : b=156 := by omega
                    subst b
                    change heavyFrame05Block0156.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0156_size_checked)
                ·
                  by_cases h157_160 : b<158
                  ·
                    have he : b=157 := by omega
                    subst b
                    change heavyFrame05Block0157.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0157_size_checked)
                  ·
                    by_cases h158_160 : b<159
                    ·
                      have he : b=158 := by omega
                      subst b
                      change heavyFrame05Block0158.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0158_size_checked)
                    ·
                      have he : b=159 := by omega
                      subst b
                      change heavyFrame05Block0159.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0159_size_checked)
              ·
                by_cases h160_166 : b<163
                ·
                  by_cases h160_163 : b<161
                  ·
                    have he : b=160 := by omega
                    subst b
                    change heavyFrame05Block0160.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0160_size_checked)
                  ·
                    by_cases h161_163 : b<162
                    ·
                      have he : b=161 := by omega
                      subst b
                      change heavyFrame05Block0161.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0161_size_checked)
                    ·
                      have he : b=162 := by omega
                      subst b
                      change heavyFrame05Block0162.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0162_size_checked)
                ·
                  by_cases h163_166 : b<164
                  ·
                    have he : b=163 := by omega
                    subst b
                    change heavyFrame05Block0163.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0163_size_checked)
                  ·
                    by_cases h164_166 : b<165
                    ·
                      have he : b=164 := by omega
                      subst b
                      change heavyFrame05Block0164.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0164_size_checked)
                    ·
                      have he : b=165 := by omega
                      subst b
                      change heavyFrame05Block0165.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0165_size_checked)
    ·
      by_cases h166_332 : b<249
      ·
        by_cases h166_249 : b<207
        ·
          by_cases h166_207 : b<186
          ·
            by_cases h166_186 : b<176
            ·
              by_cases h166_176 : b<171
              ·
                by_cases h166_171 : b<168
                ·
                  by_cases h166_168 : b<167
                  ·
                    have he : b=166 := by omega
                    subst b
                    change heavyFrame05Block0166.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0166_size_checked)
                  ·
                    have he : b=167 := by omega
                    subst b
                    change heavyFrame05Block0167.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0167_size_checked)
                ·
                  by_cases h168_171 : b<169
                  ·
                    have he : b=168 := by omega
                    subst b
                    change heavyFrame05Block0168.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0168_size_checked)
                  ·
                    by_cases h169_171 : b<170
                    ·
                      have he : b=169 := by omega
                      subst b
                      change heavyFrame05Block0169.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0169_size_checked)
                    ·
                      have he : b=170 := by omega
                      subst b
                      change heavyFrame05Block0170.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0170_size_checked)
              ·
                by_cases h171_176 : b<173
                ·
                  by_cases h171_173 : b<172
                  ·
                    have he : b=171 := by omega
                    subst b
                    change heavyFrame05Block0171.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0171_size_checked)
                  ·
                    have he : b=172 := by omega
                    subst b
                    change heavyFrame05Block0172.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0172_size_checked)
                ·
                  by_cases h173_176 : b<174
                  ·
                    have he : b=173 := by omega
                    subst b
                    change heavyFrame05Block0173.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0173_size_checked)
                  ·
                    by_cases h174_176 : b<175
                    ·
                      have he : b=174 := by omega
                      subst b
                      change heavyFrame05Block0174.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0174_size_checked)
                    ·
                      have he : b=175 := by omega
                      subst b
                      change heavyFrame05Block0175.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0175_size_checked)
            ·
              by_cases h176_186 : b<181
              ·
                by_cases h176_181 : b<178
                ·
                  by_cases h176_178 : b<177
                  ·
                    have he : b=176 := by omega
                    subst b
                    change heavyFrame05Block0176.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0176_size_checked)
                  ·
                    have he : b=177 := by omega
                    subst b
                    change heavyFrame05Block0177.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0177_size_checked)
                ·
                  by_cases h178_181 : b<179
                  ·
                    have he : b=178 := by omega
                    subst b
                    change heavyFrame05Block0178.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0178_size_checked)
                  ·
                    by_cases h179_181 : b<180
                    ·
                      have he : b=179 := by omega
                      subst b
                      change heavyFrame05Block0179.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0179_size_checked)
                    ·
                      have he : b=180 := by omega
                      subst b
                      change heavyFrame05Block0180.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0180_size_checked)
              ·
                by_cases h181_186 : b<183
                ·
                  by_cases h181_183 : b<182
                  ·
                    have he : b=181 := by omega
                    subst b
                    change heavyFrame05Block0181.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0181_size_checked)
                  ·
                    have he : b=182 := by omega
                    subst b
                    change heavyFrame05Block0182.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0182_size_checked)
                ·
                  by_cases h183_186 : b<184
                  ·
                    have he : b=183 := by omega
                    subst b
                    change heavyFrame05Block0183.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0183_size_checked)
                  ·
                    by_cases h184_186 : b<185
                    ·
                      have he : b=184 := by omega
                      subst b
                      change heavyFrame05Block0184.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0184_size_checked)
                    ·
                      have he : b=185 := by omega
                      subst b
                      change heavyFrame05Block0185.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0185_size_checked)
          ·
            by_cases h186_207 : b<196
            ·
              by_cases h186_196 : b<191
              ·
                by_cases h186_191 : b<188
                ·
                  by_cases h186_188 : b<187
                  ·
                    have he : b=186 := by omega
                    subst b
                    change heavyFrame05Block0186.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0186_size_checked)
                  ·
                    have he : b=187 := by omega
                    subst b
                    change heavyFrame05Block0187.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0187_size_checked)
                ·
                  by_cases h188_191 : b<189
                  ·
                    have he : b=188 := by omega
                    subst b
                    change heavyFrame05Block0188.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0188_size_checked)
                  ·
                    by_cases h189_191 : b<190
                    ·
                      have he : b=189 := by omega
                      subst b
                      change heavyFrame05Block0189.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0189_size_checked)
                    ·
                      have he : b=190 := by omega
                      subst b
                      change heavyFrame05Block0190.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0190_size_checked)
              ·
                by_cases h191_196 : b<193
                ·
                  by_cases h191_193 : b<192
                  ·
                    have he : b=191 := by omega
                    subst b
                    change heavyFrame05Block0191.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0191_size_checked)
                  ·
                    have he : b=192 := by omega
                    subst b
                    change heavyFrame05Block0192.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0192_size_checked)
                ·
                  by_cases h193_196 : b<194
                  ·
                    have he : b=193 := by omega
                    subst b
                    change heavyFrame05Block0193.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0193_size_checked)
                  ·
                    by_cases h194_196 : b<195
                    ·
                      have he : b=194 := by omega
                      subst b
                      change heavyFrame05Block0194.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0194_size_checked)
                    ·
                      have he : b=195 := by omega
                      subst b
                      change heavyFrame05Block0195.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0195_size_checked)
            ·
              by_cases h196_207 : b<201
              ·
                by_cases h196_201 : b<198
                ·
                  by_cases h196_198 : b<197
                  ·
                    have he : b=196 := by omega
                    subst b
                    change heavyFrame05Block0196.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0196_size_checked)
                  ·
                    have he : b=197 := by omega
                    subst b
                    change heavyFrame05Block0197.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0197_size_checked)
                ·
                  by_cases h198_201 : b<199
                  ·
                    have he : b=198 := by omega
                    subst b
                    change heavyFrame05Block0198.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0198_size_checked)
                  ·
                    by_cases h199_201 : b<200
                    ·
                      have he : b=199 := by omega
                      subst b
                      change heavyFrame05Block0199.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0199_size_checked)
                    ·
                      have he : b=200 := by omega
                      subst b
                      change heavyFrame05Block0200.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0200_size_checked)
              ·
                by_cases h201_207 : b<204
                ·
                  by_cases h201_204 : b<202
                  ·
                    have he : b=201 := by omega
                    subst b
                    change heavyFrame05Block0201.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0201_size_checked)
                  ·
                    by_cases h202_204 : b<203
                    ·
                      have he : b=202 := by omega
                      subst b
                      change heavyFrame05Block0202.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0202_size_checked)
                    ·
                      have he : b=203 := by omega
                      subst b
                      change heavyFrame05Block0203.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0203_size_checked)
                ·
                  by_cases h204_207 : b<205
                  ·
                    have he : b=204 := by omega
                    subst b
                    change heavyFrame05Block0204.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0204_size_checked)
                  ·
                    by_cases h205_207 : b<206
                    ·
                      have he : b=205 := by omega
                      subst b
                      change heavyFrame05Block0205.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0205_size_checked)
                    ·
                      have he : b=206 := by omega
                      subst b
                      change heavyFrame05Block0206.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0206_size_checked)
        ·
          by_cases h207_249 : b<228
          ·
            by_cases h207_228 : b<217
            ·
              by_cases h207_217 : b<212
              ·
                by_cases h207_212 : b<209
                ·
                  by_cases h207_209 : b<208
                  ·
                    have he : b=207 := by omega
                    subst b
                    change heavyFrame05Block0207.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0207_size_checked)
                  ·
                    have he : b=208 := by omega
                    subst b
                    change heavyFrame05Block0208.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0208_size_checked)
                ·
                  by_cases h209_212 : b<210
                  ·
                    have he : b=209 := by omega
                    subst b
                    change heavyFrame05Block0209.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0209_size_checked)
                  ·
                    by_cases h210_212 : b<211
                    ·
                      have he : b=210 := by omega
                      subst b
                      change heavyFrame05Block0210.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0210_size_checked)
                    ·
                      have he : b=211 := by omega
                      subst b
                      change heavyFrame05Block0211.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0211_size_checked)
              ·
                by_cases h212_217 : b<214
                ·
                  by_cases h212_214 : b<213
                  ·
                    have he : b=212 := by omega
                    subst b
                    change heavyFrame05Block0212.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0212_size_checked)
                  ·
                    have he : b=213 := by omega
                    subst b
                    change heavyFrame05Block0213.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0213_size_checked)
                ·
                  by_cases h214_217 : b<215
                  ·
                    have he : b=214 := by omega
                    subst b
                    change heavyFrame05Block0214.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0214_size_checked)
                  ·
                    by_cases h215_217 : b<216
                    ·
                      have he : b=215 := by omega
                      subst b
                      change heavyFrame05Block0215.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0215_size_checked)
                    ·
                      have he : b=216 := by omega
                      subst b
                      change heavyFrame05Block0216.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0216_size_checked)
            ·
              by_cases h217_228 : b<222
              ·
                by_cases h217_222 : b<219
                ·
                  by_cases h217_219 : b<218
                  ·
                    have he : b=217 := by omega
                    subst b
                    change heavyFrame05Block0217.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0217_size_checked)
                  ·
                    have he : b=218 := by omega
                    subst b
                    change heavyFrame05Block0218.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0218_size_checked)
                ·
                  by_cases h219_222 : b<220
                  ·
                    have he : b=219 := by omega
                    subst b
                    change heavyFrame05Block0219.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0219_size_checked)
                  ·
                    by_cases h220_222 : b<221
                    ·
                      have he : b=220 := by omega
                      subst b
                      change heavyFrame05Block0220.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0220_size_checked)
                    ·
                      have he : b=221 := by omega
                      subst b
                      change heavyFrame05Block0221.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0221_size_checked)
              ·
                by_cases h222_228 : b<225
                ·
                  by_cases h222_225 : b<223
                  ·
                    have he : b=222 := by omega
                    subst b
                    change heavyFrame05Block0222.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0222_size_checked)
                  ·
                    by_cases h223_225 : b<224
                    ·
                      have he : b=223 := by omega
                      subst b
                      change heavyFrame05Block0223.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0223_size_checked)
                    ·
                      have he : b=224 := by omega
                      subst b
                      change heavyFrame05Block0224.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0224_size_checked)
                ·
                  by_cases h225_228 : b<226
                  ·
                    have he : b=225 := by omega
                    subst b
                    change heavyFrame05Block0225.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0225_size_checked)
                  ·
                    by_cases h226_228 : b<227
                    ·
                      have he : b=226 := by omega
                      subst b
                      change heavyFrame05Block0226.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0226_size_checked)
                    ·
                      have he : b=227 := by omega
                      subst b
                      change heavyFrame05Block0227.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0227_size_checked)
          ·
            by_cases h228_249 : b<238
            ·
              by_cases h228_238 : b<233
              ·
                by_cases h228_233 : b<230
                ·
                  by_cases h228_230 : b<229
                  ·
                    have he : b=228 := by omega
                    subst b
                    change heavyFrame05Block0228.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0228_size_checked)
                  ·
                    have he : b=229 := by omega
                    subst b
                    change heavyFrame05Block0229.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0229_size_checked)
                ·
                  by_cases h230_233 : b<231
                  ·
                    have he : b=230 := by omega
                    subst b
                    change heavyFrame05Block0230.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0230_size_checked)
                  ·
                    by_cases h231_233 : b<232
                    ·
                      have he : b=231 := by omega
                      subst b
                      change heavyFrame05Block0231.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0231_size_checked)
                    ·
                      have he : b=232 := by omega
                      subst b
                      change heavyFrame05Block0232.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0232_size_checked)
              ·
                by_cases h233_238 : b<235
                ·
                  by_cases h233_235 : b<234
                  ·
                    have he : b=233 := by omega
                    subst b
                    change heavyFrame05Block0233.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0233_size_checked)
                  ·
                    have he : b=234 := by omega
                    subst b
                    change heavyFrame05Block0234.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0234_size_checked)
                ·
                  by_cases h235_238 : b<236
                  ·
                    have he : b=235 := by omega
                    subst b
                    change heavyFrame05Block0235.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0235_size_checked)
                  ·
                    by_cases h236_238 : b<237
                    ·
                      have he : b=236 := by omega
                      subst b
                      change heavyFrame05Block0236.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0236_size_checked)
                    ·
                      have he : b=237 := by omega
                      subst b
                      change heavyFrame05Block0237.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0237_size_checked)
            ·
              by_cases h238_249 : b<243
              ·
                by_cases h238_243 : b<240
                ·
                  by_cases h238_240 : b<239
                  ·
                    have he : b=238 := by omega
                    subst b
                    change heavyFrame05Block0238.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0238_size_checked)
                  ·
                    have he : b=239 := by omega
                    subst b
                    change heavyFrame05Block0239.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0239_size_checked)
                ·
                  by_cases h240_243 : b<241
                  ·
                    have he : b=240 := by omega
                    subst b
                    change heavyFrame05Block0240.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0240_size_checked)
                  ·
                    by_cases h241_243 : b<242
                    ·
                      have he : b=241 := by omega
                      subst b
                      change heavyFrame05Block0241.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0241_size_checked)
                    ·
                      have he : b=242 := by omega
                      subst b
                      change heavyFrame05Block0242.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0242_size_checked)
              ·
                by_cases h243_249 : b<246
                ·
                  by_cases h243_246 : b<244
                  ·
                    have he : b=243 := by omega
                    subst b
                    change heavyFrame05Block0243.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0243_size_checked)
                  ·
                    by_cases h244_246 : b<245
                    ·
                      have he : b=244 := by omega
                      subst b
                      change heavyFrame05Block0244.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0244_size_checked)
                    ·
                      have he : b=245 := by omega
                      subst b
                      change heavyFrame05Block0245.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0245_size_checked)
                ·
                  by_cases h246_249 : b<247
                  ·
                    have he : b=246 := by omega
                    subst b
                    change heavyFrame05Block0246.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0246_size_checked)
                  ·
                    by_cases h247_249 : b<248
                    ·
                      have he : b=247 := by omega
                      subst b
                      change heavyFrame05Block0247.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0247_size_checked)
                    ·
                      have he : b=248 := by omega
                      subst b
                      change heavyFrame05Block0248.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0248_size_checked)
      ·
        by_cases h249_332 : b<290
        ·
          by_cases h249_290 : b<269
          ·
            by_cases h249_269 : b<259
            ·
              by_cases h249_259 : b<254
              ·
                by_cases h249_254 : b<251
                ·
                  by_cases h249_251 : b<250
                  ·
                    have he : b=249 := by omega
                    subst b
                    change heavyFrame05Block0249.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0249_size_checked)
                  ·
                    have he : b=250 := by omega
                    subst b
                    change heavyFrame05Block0250.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0250_size_checked)
                ·
                  by_cases h251_254 : b<252
                  ·
                    have he : b=251 := by omega
                    subst b
                    change heavyFrame05Block0251.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0251_size_checked)
                  ·
                    by_cases h252_254 : b<253
                    ·
                      have he : b=252 := by omega
                      subst b
                      change heavyFrame05Block0252.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0252_size_checked)
                    ·
                      have he : b=253 := by omega
                      subst b
                      change heavyFrame05Block0253.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0253_size_checked)
              ·
                by_cases h254_259 : b<256
                ·
                  by_cases h254_256 : b<255
                  ·
                    have he : b=254 := by omega
                    subst b
                    change heavyFrame05Block0254.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0254_size_checked)
                  ·
                    have he : b=255 := by omega
                    subst b
                    change heavyFrame05Block0255.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0255_size_checked)
                ·
                  by_cases h256_259 : b<257
                  ·
                    have he : b=256 := by omega
                    subst b
                    change heavyFrame05Block0256.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0256_size_checked)
                  ·
                    by_cases h257_259 : b<258
                    ·
                      have he : b=257 := by omega
                      subst b
                      change heavyFrame05Block0257.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0257_size_checked)
                    ·
                      have he : b=258 := by omega
                      subst b
                      change heavyFrame05Block0258.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0258_size_checked)
            ·
              by_cases h259_269 : b<264
              ·
                by_cases h259_264 : b<261
                ·
                  by_cases h259_261 : b<260
                  ·
                    have he : b=259 := by omega
                    subst b
                    change heavyFrame05Block0259.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0259_size_checked)
                  ·
                    have he : b=260 := by omega
                    subst b
                    change heavyFrame05Block0260.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0260_size_checked)
                ·
                  by_cases h261_264 : b<262
                  ·
                    have he : b=261 := by omega
                    subst b
                    change heavyFrame05Block0261.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0261_size_checked)
                  ·
                    by_cases h262_264 : b<263
                    ·
                      have he : b=262 := by omega
                      subst b
                      change heavyFrame05Block0262.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0262_size_checked)
                    ·
                      have he : b=263 := by omega
                      subst b
                      change heavyFrame05Block0263.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0263_size_checked)
              ·
                by_cases h264_269 : b<266
                ·
                  by_cases h264_266 : b<265
                  ·
                    have he : b=264 := by omega
                    subst b
                    change heavyFrame05Block0264.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0264_size_checked)
                  ·
                    have he : b=265 := by omega
                    subst b
                    change heavyFrame05Block0265.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0265_size_checked)
                ·
                  by_cases h266_269 : b<267
                  ·
                    have he : b=266 := by omega
                    subst b
                    change heavyFrame05Block0266.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0266_size_checked)
                  ·
                    by_cases h267_269 : b<268
                    ·
                      have he : b=267 := by omega
                      subst b
                      change heavyFrame05Block0267.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0267_size_checked)
                    ·
                      have he : b=268 := by omega
                      subst b
                      change heavyFrame05Block0268.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0268_size_checked)
          ·
            by_cases h269_290 : b<279
            ·
              by_cases h269_279 : b<274
              ·
                by_cases h269_274 : b<271
                ·
                  by_cases h269_271 : b<270
                  ·
                    have he : b=269 := by omega
                    subst b
                    change heavyFrame05Block0269.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0269_size_checked)
                  ·
                    have he : b=270 := by omega
                    subst b
                    change heavyFrame05Block0270.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0270_size_checked)
                ·
                  by_cases h271_274 : b<272
                  ·
                    have he : b=271 := by omega
                    subst b
                    change heavyFrame05Block0271.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0271_size_checked)
                  ·
                    by_cases h272_274 : b<273
                    ·
                      have he : b=272 := by omega
                      subst b
                      change heavyFrame05Block0272.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0272_size_checked)
                    ·
                      have he : b=273 := by omega
                      subst b
                      change heavyFrame05Block0273.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0273_size_checked)
              ·
                by_cases h274_279 : b<276
                ·
                  by_cases h274_276 : b<275
                  ·
                    have he : b=274 := by omega
                    subst b
                    change heavyFrame05Block0274.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0274_size_checked)
                  ·
                    have he : b=275 := by omega
                    subst b
                    change heavyFrame05Block0275.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0275_size_checked)
                ·
                  by_cases h276_279 : b<277
                  ·
                    have he : b=276 := by omega
                    subst b
                    change heavyFrame05Block0276.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0276_size_checked)
                  ·
                    by_cases h277_279 : b<278
                    ·
                      have he : b=277 := by omega
                      subst b
                      change heavyFrame05Block0277.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0277_size_checked)
                    ·
                      have he : b=278 := by omega
                      subst b
                      change heavyFrame05Block0278.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0278_size_checked)
            ·
              by_cases h279_290 : b<284
              ·
                by_cases h279_284 : b<281
                ·
                  by_cases h279_281 : b<280
                  ·
                    have he : b=279 := by omega
                    subst b
                    change heavyFrame05Block0279.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0279_size_checked)
                  ·
                    have he : b=280 := by omega
                    subst b
                    change heavyFrame05Block0280.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0280_size_checked)
                ·
                  by_cases h281_284 : b<282
                  ·
                    have he : b=281 := by omega
                    subst b
                    change heavyFrame05Block0281.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0281_size_checked)
                  ·
                    by_cases h282_284 : b<283
                    ·
                      have he : b=282 := by omega
                      subst b
                      change heavyFrame05Block0282.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0282_size_checked)
                    ·
                      have he : b=283 := by omega
                      subst b
                      change heavyFrame05Block0283.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0283_size_checked)
              ·
                by_cases h284_290 : b<287
                ·
                  by_cases h284_287 : b<285
                  ·
                    have he : b=284 := by omega
                    subst b
                    change heavyFrame05Block0284.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0284_size_checked)
                  ·
                    by_cases h285_287 : b<286
                    ·
                      have he : b=285 := by omega
                      subst b
                      change heavyFrame05Block0285.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0285_size_checked)
                    ·
                      have he : b=286 := by omega
                      subst b
                      change heavyFrame05Block0286.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0286_size_checked)
                ·
                  by_cases h287_290 : b<288
                  ·
                    have he : b=287 := by omega
                    subst b
                    change heavyFrame05Block0287.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0287_size_checked)
                  ·
                    by_cases h288_290 : b<289
                    ·
                      have he : b=288 := by omega
                      subst b
                      change heavyFrame05Block0288.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0288_size_checked)
                    ·
                      have he : b=289 := by omega
                      subst b
                      change heavyFrame05Block0289.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0289_size_checked)
        ·
          by_cases h290_332 : b<311
          ·
            by_cases h290_311 : b<300
            ·
              by_cases h290_300 : b<295
              ·
                by_cases h290_295 : b<292
                ·
                  by_cases h290_292 : b<291
                  ·
                    have he : b=290 := by omega
                    subst b
                    change heavyFrame05Block0290.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0290_size_checked)
                  ·
                    have he : b=291 := by omega
                    subst b
                    change heavyFrame05Block0291.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0291_size_checked)
                ·
                  by_cases h292_295 : b<293
                  ·
                    have he : b=292 := by omega
                    subst b
                    change heavyFrame05Block0292.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0292_size_checked)
                  ·
                    by_cases h293_295 : b<294
                    ·
                      have he : b=293 := by omega
                      subst b
                      change heavyFrame05Block0293.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0293_size_checked)
                    ·
                      have he : b=294 := by omega
                      subst b
                      change heavyFrame05Block0294.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0294_size_checked)
              ·
                by_cases h295_300 : b<297
                ·
                  by_cases h295_297 : b<296
                  ·
                    have he : b=295 := by omega
                    subst b
                    change heavyFrame05Block0295.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0295_size_checked)
                  ·
                    have he : b=296 := by omega
                    subst b
                    change heavyFrame05Block0296.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0296_size_checked)
                ·
                  by_cases h297_300 : b<298
                  ·
                    have he : b=297 := by omega
                    subst b
                    change heavyFrame05Block0297.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0297_size_checked)
                  ·
                    by_cases h298_300 : b<299
                    ·
                      have he : b=298 := by omega
                      subst b
                      change heavyFrame05Block0298.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0298_size_checked)
                    ·
                      have he : b=299 := by omega
                      subst b
                      change heavyFrame05Block0299.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0299_size_checked)
            ·
              by_cases h300_311 : b<305
              ·
                by_cases h300_305 : b<302
                ·
                  by_cases h300_302 : b<301
                  ·
                    have he : b=300 := by omega
                    subst b
                    change heavyFrame05Block0300.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0300_size_checked)
                  ·
                    have he : b=301 := by omega
                    subst b
                    change heavyFrame05Block0301.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0301_size_checked)
                ·
                  by_cases h302_305 : b<303
                  ·
                    have he : b=302 := by omega
                    subst b
                    change heavyFrame05Block0302.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0302_size_checked)
                  ·
                    by_cases h303_305 : b<304
                    ·
                      have he : b=303 := by omega
                      subst b
                      change heavyFrame05Block0303.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0303_size_checked)
                    ·
                      have he : b=304 := by omega
                      subst b
                      change heavyFrame05Block0304.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0304_size_checked)
              ·
                by_cases h305_311 : b<308
                ·
                  by_cases h305_308 : b<306
                  ·
                    have he : b=305 := by omega
                    subst b
                    change heavyFrame05Block0305.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0305_size_checked)
                  ·
                    by_cases h306_308 : b<307
                    ·
                      have he : b=306 := by omega
                      subst b
                      change heavyFrame05Block0306.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0306_size_checked)
                    ·
                      have he : b=307 := by omega
                      subst b
                      change heavyFrame05Block0307.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0307_size_checked)
                ·
                  by_cases h308_311 : b<309
                  ·
                    have he : b=308 := by omega
                    subst b
                    change heavyFrame05Block0308.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0308_size_checked)
                  ·
                    by_cases h309_311 : b<310
                    ·
                      have he : b=309 := by omega
                      subst b
                      change heavyFrame05Block0309.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0309_size_checked)
                    ·
                      have he : b=310 := by omega
                      subst b
                      change heavyFrame05Block0310.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0310_size_checked)
          ·
            by_cases h311_332 : b<321
            ·
              by_cases h311_321 : b<316
              ·
                by_cases h311_316 : b<313
                ·
                  by_cases h311_313 : b<312
                  ·
                    have he : b=311 := by omega
                    subst b
                    change heavyFrame05Block0311.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0311_size_checked)
                  ·
                    have he : b=312 := by omega
                    subst b
                    change heavyFrame05Block0312.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0312_size_checked)
                ·
                  by_cases h313_316 : b<314
                  ·
                    have he : b=313 := by omega
                    subst b
                    change heavyFrame05Block0313.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0313_size_checked)
                  ·
                    by_cases h314_316 : b<315
                    ·
                      have he : b=314 := by omega
                      subst b
                      change heavyFrame05Block0314.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0314_size_checked)
                    ·
                      have he : b=315 := by omega
                      subst b
                      change heavyFrame05Block0315.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0315_size_checked)
              ·
                by_cases h316_321 : b<318
                ·
                  by_cases h316_318 : b<317
                  ·
                    have he : b=316 := by omega
                    subst b
                    change heavyFrame05Block0316.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0316_size_checked)
                  ·
                    have he : b=317 := by omega
                    subst b
                    change heavyFrame05Block0317.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0317_size_checked)
                ·
                  by_cases h318_321 : b<319
                  ·
                    have he : b=318 := by omega
                    subst b
                    change heavyFrame05Block0318.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0318_size_checked)
                  ·
                    by_cases h319_321 : b<320
                    ·
                      have he : b=319 := by omega
                      subst b
                      change heavyFrame05Block0319.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0319_size_checked)
                    ·
                      have he : b=320 := by omega
                      subst b
                      change heavyFrame05Block0320.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0320_size_checked)
            ·
              by_cases h321_332 : b<326
              ·
                by_cases h321_326 : b<323
                ·
                  by_cases h321_323 : b<322
                  ·
                    have he : b=321 := by omega
                    subst b
                    change heavyFrame05Block0321.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0321_size_checked)
                  ·
                    have he : b=322 := by omega
                    subst b
                    change heavyFrame05Block0322.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0322_size_checked)
                ·
                  by_cases h323_326 : b<324
                  ·
                    have he : b=323 := by omega
                    subst b
                    change heavyFrame05Block0323.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0323_size_checked)
                  ·
                    by_cases h324_326 : b<325
                    ·
                      have he : b=324 := by omega
                      subst b
                      change heavyFrame05Block0324.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0324_size_checked)
                    ·
                      have he : b=325 := by omega
                      subst b
                      change heavyFrame05Block0325.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0325_size_checked)
              ·
                by_cases h326_332 : b<329
                ·
                  by_cases h326_329 : b<327
                  ·
                    have he : b=326 := by omega
                    subst b
                    change heavyFrame05Block0326.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0326_size_checked)
                  ·
                    by_cases h327_329 : b<328
                    ·
                      have he : b=327 := by omega
                      subst b
                      change heavyFrame05Block0327.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0327_size_checked)
                    ·
                      have he : b=328 := by omega
                      subst b
                      change heavyFrame05Block0328.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0328_size_checked)
                ·
                  by_cases h329_332 : b<330
                  ·
                    have he : b=329 := by omega
                    subst b
                    change heavyFrame05Block0329.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0329_size_checked)
                  ·
                    by_cases h330_332 : b<331
                    ·
                      have he : b=330 := by omega
                      subst b
                      change heavyFrame05Block0330.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0330_size_checked)
                    ·
                      have he : b=331 := by omega
                      subst b
                      change heavyFrame05Block0331.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0331_size_checked)
  ·
    by_cases h332_664 : b<498
    ·
      by_cases h332_498 : b<415
      ·
        by_cases h332_415 : b<373
        ·
          by_cases h332_373 : b<352
          ·
            by_cases h332_352 : b<342
            ·
              by_cases h332_342 : b<337
              ·
                by_cases h332_337 : b<334
                ·
                  by_cases h332_334 : b<333
                  ·
                    have he : b=332 := by omega
                    subst b
                    change heavyFrame05Block0332.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0332_size_checked)
                  ·
                    have he : b=333 := by omega
                    subst b
                    change heavyFrame05Block0333.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0333_size_checked)
                ·
                  by_cases h334_337 : b<335
                  ·
                    have he : b=334 := by omega
                    subst b
                    change heavyFrame05Block0334.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0334_size_checked)
                  ·
                    by_cases h335_337 : b<336
                    ·
                      have he : b=335 := by omega
                      subst b
                      change heavyFrame05Block0335.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0335_size_checked)
                    ·
                      have he : b=336 := by omega
                      subst b
                      change heavyFrame05Block0336.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0336_size_checked)
              ·
                by_cases h337_342 : b<339
                ·
                  by_cases h337_339 : b<338
                  ·
                    have he : b=337 := by omega
                    subst b
                    change heavyFrame05Block0337.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0337_size_checked)
                  ·
                    have he : b=338 := by omega
                    subst b
                    change heavyFrame05Block0338.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0338_size_checked)
                ·
                  by_cases h339_342 : b<340
                  ·
                    have he : b=339 := by omega
                    subst b
                    change heavyFrame05Block0339.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0339_size_checked)
                  ·
                    by_cases h340_342 : b<341
                    ·
                      have he : b=340 := by omega
                      subst b
                      change heavyFrame05Block0340.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0340_size_checked)
                    ·
                      have he : b=341 := by omega
                      subst b
                      change heavyFrame05Block0341.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0341_size_checked)
            ·
              by_cases h342_352 : b<347
              ·
                by_cases h342_347 : b<344
                ·
                  by_cases h342_344 : b<343
                  ·
                    have he : b=342 := by omega
                    subst b
                    change heavyFrame05Block0342.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0342_size_checked)
                  ·
                    have he : b=343 := by omega
                    subst b
                    change heavyFrame05Block0343.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0343_size_checked)
                ·
                  by_cases h344_347 : b<345
                  ·
                    have he : b=344 := by omega
                    subst b
                    change heavyFrame05Block0344.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0344_size_checked)
                  ·
                    by_cases h345_347 : b<346
                    ·
                      have he : b=345 := by omega
                      subst b
                      change heavyFrame05Block0345.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0345_size_checked)
                    ·
                      have he : b=346 := by omega
                      subst b
                      change heavyFrame05Block0346.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0346_size_checked)
              ·
                by_cases h347_352 : b<349
                ·
                  by_cases h347_349 : b<348
                  ·
                    have he : b=347 := by omega
                    subst b
                    change heavyFrame05Block0347.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0347_size_checked)
                  ·
                    have he : b=348 := by omega
                    subst b
                    change heavyFrame05Block0348.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0348_size_checked)
                ·
                  by_cases h349_352 : b<350
                  ·
                    have he : b=349 := by omega
                    subst b
                    change heavyFrame05Block0349.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0349_size_checked)
                  ·
                    by_cases h350_352 : b<351
                    ·
                      have he : b=350 := by omega
                      subst b
                      change heavyFrame05Block0350.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0350_size_checked)
                    ·
                      have he : b=351 := by omega
                      subst b
                      change heavyFrame05Block0351.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0351_size_checked)
          ·
            by_cases h352_373 : b<362
            ·
              by_cases h352_362 : b<357
              ·
                by_cases h352_357 : b<354
                ·
                  by_cases h352_354 : b<353
                  ·
                    have he : b=352 := by omega
                    subst b
                    change heavyFrame05Block0352.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0352_size_checked)
                  ·
                    have he : b=353 := by omega
                    subst b
                    change heavyFrame05Block0353.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0353_size_checked)
                ·
                  by_cases h354_357 : b<355
                  ·
                    have he : b=354 := by omega
                    subst b
                    change heavyFrame05Block0354.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0354_size_checked)
                  ·
                    by_cases h355_357 : b<356
                    ·
                      have he : b=355 := by omega
                      subst b
                      change heavyFrame05Block0355.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0355_size_checked)
                    ·
                      have he : b=356 := by omega
                      subst b
                      change heavyFrame05Block0356.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0356_size_checked)
              ·
                by_cases h357_362 : b<359
                ·
                  by_cases h357_359 : b<358
                  ·
                    have he : b=357 := by omega
                    subst b
                    change heavyFrame05Block0357.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0357_size_checked)
                  ·
                    have he : b=358 := by omega
                    subst b
                    change heavyFrame05Block0358.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0358_size_checked)
                ·
                  by_cases h359_362 : b<360
                  ·
                    have he : b=359 := by omega
                    subst b
                    change heavyFrame05Block0359.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0359_size_checked)
                  ·
                    by_cases h360_362 : b<361
                    ·
                      have he : b=360 := by omega
                      subst b
                      change heavyFrame05Block0360.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0360_size_checked)
                    ·
                      have he : b=361 := by omega
                      subst b
                      change heavyFrame05Block0361.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0361_size_checked)
            ·
              by_cases h362_373 : b<367
              ·
                by_cases h362_367 : b<364
                ·
                  by_cases h362_364 : b<363
                  ·
                    have he : b=362 := by omega
                    subst b
                    change heavyFrame05Block0362.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0362_size_checked)
                  ·
                    have he : b=363 := by omega
                    subst b
                    change heavyFrame05Block0363.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0363_size_checked)
                ·
                  by_cases h364_367 : b<365
                  ·
                    have he : b=364 := by omega
                    subst b
                    change heavyFrame05Block0364.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0364_size_checked)
                  ·
                    by_cases h365_367 : b<366
                    ·
                      have he : b=365 := by omega
                      subst b
                      change heavyFrame05Block0365.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0365_size_checked)
                    ·
                      have he : b=366 := by omega
                      subst b
                      change heavyFrame05Block0366.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0366_size_checked)
              ·
                by_cases h367_373 : b<370
                ·
                  by_cases h367_370 : b<368
                  ·
                    have he : b=367 := by omega
                    subst b
                    change heavyFrame05Block0367.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0367_size_checked)
                  ·
                    by_cases h368_370 : b<369
                    ·
                      have he : b=368 := by omega
                      subst b
                      change heavyFrame05Block0368.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0368_size_checked)
                    ·
                      have he : b=369 := by omega
                      subst b
                      change heavyFrame05Block0369.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0369_size_checked)
                ·
                  by_cases h370_373 : b<371
                  ·
                    have he : b=370 := by omega
                    subst b
                    change heavyFrame05Block0370.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0370_size_checked)
                  ·
                    by_cases h371_373 : b<372
                    ·
                      have he : b=371 := by omega
                      subst b
                      change heavyFrame05Block0371.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0371_size_checked)
                    ·
                      have he : b=372 := by omega
                      subst b
                      change heavyFrame05Block0372.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0372_size_checked)
        ·
          by_cases h373_415 : b<394
          ·
            by_cases h373_394 : b<383
            ·
              by_cases h373_383 : b<378
              ·
                by_cases h373_378 : b<375
                ·
                  by_cases h373_375 : b<374
                  ·
                    have he : b=373 := by omega
                    subst b
                    change heavyFrame05Block0373.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0373_size_checked)
                  ·
                    have he : b=374 := by omega
                    subst b
                    change heavyFrame05Block0374.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0374_size_checked)
                ·
                  by_cases h375_378 : b<376
                  ·
                    have he : b=375 := by omega
                    subst b
                    change heavyFrame05Block0375.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0375_size_checked)
                  ·
                    by_cases h376_378 : b<377
                    ·
                      have he : b=376 := by omega
                      subst b
                      change heavyFrame05Block0376.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0376_size_checked)
                    ·
                      have he : b=377 := by omega
                      subst b
                      change heavyFrame05Block0377.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0377_size_checked)
              ·
                by_cases h378_383 : b<380
                ·
                  by_cases h378_380 : b<379
                  ·
                    have he : b=378 := by omega
                    subst b
                    change heavyFrame05Block0378.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0378_size_checked)
                  ·
                    have he : b=379 := by omega
                    subst b
                    change heavyFrame05Block0379.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0379_size_checked)
                ·
                  by_cases h380_383 : b<381
                  ·
                    have he : b=380 := by omega
                    subst b
                    change heavyFrame05Block0380.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0380_size_checked)
                  ·
                    by_cases h381_383 : b<382
                    ·
                      have he : b=381 := by omega
                      subst b
                      change heavyFrame05Block0381.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0381_size_checked)
                    ·
                      have he : b=382 := by omega
                      subst b
                      change heavyFrame05Block0382.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0382_size_checked)
            ·
              by_cases h383_394 : b<388
              ·
                by_cases h383_388 : b<385
                ·
                  by_cases h383_385 : b<384
                  ·
                    have he : b=383 := by omega
                    subst b
                    change heavyFrame05Block0383.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0383_size_checked)
                  ·
                    have he : b=384 := by omega
                    subst b
                    change heavyFrame05Block0384.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0384_size_checked)
                ·
                  by_cases h385_388 : b<386
                  ·
                    have he : b=385 := by omega
                    subst b
                    change heavyFrame05Block0385.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0385_size_checked)
                  ·
                    by_cases h386_388 : b<387
                    ·
                      have he : b=386 := by omega
                      subst b
                      change heavyFrame05Block0386.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0386_size_checked)
                    ·
                      have he : b=387 := by omega
                      subst b
                      change heavyFrame05Block0387.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0387_size_checked)
              ·
                by_cases h388_394 : b<391
                ·
                  by_cases h388_391 : b<389
                  ·
                    have he : b=388 := by omega
                    subst b
                    change heavyFrame05Block0388.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0388_size_checked)
                  ·
                    by_cases h389_391 : b<390
                    ·
                      have he : b=389 := by omega
                      subst b
                      change heavyFrame05Block0389.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0389_size_checked)
                    ·
                      have he : b=390 := by omega
                      subst b
                      change heavyFrame05Block0390.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0390_size_checked)
                ·
                  by_cases h391_394 : b<392
                  ·
                    have he : b=391 := by omega
                    subst b
                    change heavyFrame05Block0391.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0391_size_checked)
                  ·
                    by_cases h392_394 : b<393
                    ·
                      have he : b=392 := by omega
                      subst b
                      change heavyFrame05Block0392.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0392_size_checked)
                    ·
                      have he : b=393 := by omega
                      subst b
                      change heavyFrame05Block0393.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0393_size_checked)
          ·
            by_cases h394_415 : b<404
            ·
              by_cases h394_404 : b<399
              ·
                by_cases h394_399 : b<396
                ·
                  by_cases h394_396 : b<395
                  ·
                    have he : b=394 := by omega
                    subst b
                    change heavyFrame05Block0394.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0394_size_checked)
                  ·
                    have he : b=395 := by omega
                    subst b
                    change heavyFrame05Block0395.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0395_size_checked)
                ·
                  by_cases h396_399 : b<397
                  ·
                    have he : b=396 := by omega
                    subst b
                    change heavyFrame05Block0396.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0396_size_checked)
                  ·
                    by_cases h397_399 : b<398
                    ·
                      have he : b=397 := by omega
                      subst b
                      change heavyFrame05Block0397.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0397_size_checked)
                    ·
                      have he : b=398 := by omega
                      subst b
                      change heavyFrame05Block0398.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0398_size_checked)
              ·
                by_cases h399_404 : b<401
                ·
                  by_cases h399_401 : b<400
                  ·
                    have he : b=399 := by omega
                    subst b
                    change heavyFrame05Block0399.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0399_size_checked)
                  ·
                    have he : b=400 := by omega
                    subst b
                    change heavyFrame05Block0400.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0400_size_checked)
                ·
                  by_cases h401_404 : b<402
                  ·
                    have he : b=401 := by omega
                    subst b
                    change heavyFrame05Block0401.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0401_size_checked)
                  ·
                    by_cases h402_404 : b<403
                    ·
                      have he : b=402 := by omega
                      subst b
                      change heavyFrame05Block0402.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0402_size_checked)
                    ·
                      have he : b=403 := by omega
                      subst b
                      change heavyFrame05Block0403.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0403_size_checked)
            ·
              by_cases h404_415 : b<409
              ·
                by_cases h404_409 : b<406
                ·
                  by_cases h404_406 : b<405
                  ·
                    have he : b=404 := by omega
                    subst b
                    change heavyFrame05Block0404.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0404_size_checked)
                  ·
                    have he : b=405 := by omega
                    subst b
                    change heavyFrame05Block0405.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0405_size_checked)
                ·
                  by_cases h406_409 : b<407
                  ·
                    have he : b=406 := by omega
                    subst b
                    change heavyFrame05Block0406.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0406_size_checked)
                  ·
                    by_cases h407_409 : b<408
                    ·
                      have he : b=407 := by omega
                      subst b
                      change heavyFrame05Block0407.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0407_size_checked)
                    ·
                      have he : b=408 := by omega
                      subst b
                      change heavyFrame05Block0408.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0408_size_checked)
              ·
                by_cases h409_415 : b<412
                ·
                  by_cases h409_412 : b<410
                  ·
                    have he : b=409 := by omega
                    subst b
                    change heavyFrame05Block0409.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0409_size_checked)
                  ·
                    by_cases h410_412 : b<411
                    ·
                      have he : b=410 := by omega
                      subst b
                      change heavyFrame05Block0410.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0410_size_checked)
                    ·
                      have he : b=411 := by omega
                      subst b
                      change heavyFrame05Block0411.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0411_size_checked)
                ·
                  by_cases h412_415 : b<413
                  ·
                    have he : b=412 := by omega
                    subst b
                    change heavyFrame05Block0412.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0412_size_checked)
                  ·
                    by_cases h413_415 : b<414
                    ·
                      have he : b=413 := by omega
                      subst b
                      change heavyFrame05Block0413.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0413_size_checked)
                    ·
                      have he : b=414 := by omega
                      subst b
                      change heavyFrame05Block0414.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0414_size_checked)
      ·
        by_cases h415_498 : b<456
        ·
          by_cases h415_456 : b<435
          ·
            by_cases h415_435 : b<425
            ·
              by_cases h415_425 : b<420
              ·
                by_cases h415_420 : b<417
                ·
                  by_cases h415_417 : b<416
                  ·
                    have he : b=415 := by omega
                    subst b
                    change heavyFrame05Block0415.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0415_size_checked)
                  ·
                    have he : b=416 := by omega
                    subst b
                    change heavyFrame05Block0416.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0416_size_checked)
                ·
                  by_cases h417_420 : b<418
                  ·
                    have he : b=417 := by omega
                    subst b
                    change heavyFrame05Block0417.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0417_size_checked)
                  ·
                    by_cases h418_420 : b<419
                    ·
                      have he : b=418 := by omega
                      subst b
                      change heavyFrame05Block0418.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0418_size_checked)
                    ·
                      have he : b=419 := by omega
                      subst b
                      change heavyFrame05Block0419.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0419_size_checked)
              ·
                by_cases h420_425 : b<422
                ·
                  by_cases h420_422 : b<421
                  ·
                    have he : b=420 := by omega
                    subst b
                    change heavyFrame05Block0420.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0420_size_checked)
                  ·
                    have he : b=421 := by omega
                    subst b
                    change heavyFrame05Block0421.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0421_size_checked)
                ·
                  by_cases h422_425 : b<423
                  ·
                    have he : b=422 := by omega
                    subst b
                    change heavyFrame05Block0422.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0422_size_checked)
                  ·
                    by_cases h423_425 : b<424
                    ·
                      have he : b=423 := by omega
                      subst b
                      change heavyFrame05Block0423.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0423_size_checked)
                    ·
                      have he : b=424 := by omega
                      subst b
                      change heavyFrame05Block0424.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0424_size_checked)
            ·
              by_cases h425_435 : b<430
              ·
                by_cases h425_430 : b<427
                ·
                  by_cases h425_427 : b<426
                  ·
                    have he : b=425 := by omega
                    subst b
                    change heavyFrame05Block0425.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0425_size_checked)
                  ·
                    have he : b=426 := by omega
                    subst b
                    change heavyFrame05Block0426.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0426_size_checked)
                ·
                  by_cases h427_430 : b<428
                  ·
                    have he : b=427 := by omega
                    subst b
                    change heavyFrame05Block0427.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0427_size_checked)
                  ·
                    by_cases h428_430 : b<429
                    ·
                      have he : b=428 := by omega
                      subst b
                      change heavyFrame05Block0428.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0428_size_checked)
                    ·
                      have he : b=429 := by omega
                      subst b
                      change heavyFrame05Block0429.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0429_size_checked)
              ·
                by_cases h430_435 : b<432
                ·
                  by_cases h430_432 : b<431
                  ·
                    have he : b=430 := by omega
                    subst b
                    change heavyFrame05Block0430.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0430_size_checked)
                  ·
                    have he : b=431 := by omega
                    subst b
                    change heavyFrame05Block0431.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0431_size_checked)
                ·
                  by_cases h432_435 : b<433
                  ·
                    have he : b=432 := by omega
                    subst b
                    change heavyFrame05Block0432.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0432_size_checked)
                  ·
                    by_cases h433_435 : b<434
                    ·
                      have he : b=433 := by omega
                      subst b
                      change heavyFrame05Block0433.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0433_size_checked)
                    ·
                      have he : b=434 := by omega
                      subst b
                      change heavyFrame05Block0434.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0434_size_checked)
          ·
            by_cases h435_456 : b<445
            ·
              by_cases h435_445 : b<440
              ·
                by_cases h435_440 : b<437
                ·
                  by_cases h435_437 : b<436
                  ·
                    have he : b=435 := by omega
                    subst b
                    change heavyFrame05Block0435.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0435_size_checked)
                  ·
                    have he : b=436 := by omega
                    subst b
                    change heavyFrame05Block0436.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0436_size_checked)
                ·
                  by_cases h437_440 : b<438
                  ·
                    have he : b=437 := by omega
                    subst b
                    change heavyFrame05Block0437.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0437_size_checked)
                  ·
                    by_cases h438_440 : b<439
                    ·
                      have he : b=438 := by omega
                      subst b
                      change heavyFrame05Block0438.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0438_size_checked)
                    ·
                      have he : b=439 := by omega
                      subst b
                      change heavyFrame05Block0439.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0439_size_checked)
              ·
                by_cases h440_445 : b<442
                ·
                  by_cases h440_442 : b<441
                  ·
                    have he : b=440 := by omega
                    subst b
                    change heavyFrame05Block0440.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0440_size_checked)
                  ·
                    have he : b=441 := by omega
                    subst b
                    change heavyFrame05Block0441.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0441_size_checked)
                ·
                  by_cases h442_445 : b<443
                  ·
                    have he : b=442 := by omega
                    subst b
                    change heavyFrame05Block0442.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0442_size_checked)
                  ·
                    by_cases h443_445 : b<444
                    ·
                      have he : b=443 := by omega
                      subst b
                      change heavyFrame05Block0443.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0443_size_checked)
                    ·
                      have he : b=444 := by omega
                      subst b
                      change heavyFrame05Block0444.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0444_size_checked)
            ·
              by_cases h445_456 : b<450
              ·
                by_cases h445_450 : b<447
                ·
                  by_cases h445_447 : b<446
                  ·
                    have he : b=445 := by omega
                    subst b
                    change heavyFrame05Block0445.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0445_size_checked)
                  ·
                    have he : b=446 := by omega
                    subst b
                    change heavyFrame05Block0446.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0446_size_checked)
                ·
                  by_cases h447_450 : b<448
                  ·
                    have he : b=447 := by omega
                    subst b
                    change heavyFrame05Block0447.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0447_size_checked)
                  ·
                    by_cases h448_450 : b<449
                    ·
                      have he : b=448 := by omega
                      subst b
                      change heavyFrame05Block0448.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0448_size_checked)
                    ·
                      have he : b=449 := by omega
                      subst b
                      change heavyFrame05Block0449.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0449_size_checked)
              ·
                by_cases h450_456 : b<453
                ·
                  by_cases h450_453 : b<451
                  ·
                    have he : b=450 := by omega
                    subst b
                    change heavyFrame05Block0450.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0450_size_checked)
                  ·
                    by_cases h451_453 : b<452
                    ·
                      have he : b=451 := by omega
                      subst b
                      change heavyFrame05Block0451.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0451_size_checked)
                    ·
                      have he : b=452 := by omega
                      subst b
                      change heavyFrame05Block0452.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0452_size_checked)
                ·
                  by_cases h453_456 : b<454
                  ·
                    have he : b=453 := by omega
                    subst b
                    change heavyFrame05Block0453.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0453_size_checked)
                  ·
                    by_cases h454_456 : b<455
                    ·
                      have he : b=454 := by omega
                      subst b
                      change heavyFrame05Block0454.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0454_size_checked)
                    ·
                      have he : b=455 := by omega
                      subst b
                      change heavyFrame05Block0455.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0455_size_checked)
        ·
          by_cases h456_498 : b<477
          ·
            by_cases h456_477 : b<466
            ·
              by_cases h456_466 : b<461
              ·
                by_cases h456_461 : b<458
                ·
                  by_cases h456_458 : b<457
                  ·
                    have he : b=456 := by omega
                    subst b
                    change heavyFrame05Block0456.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0456_size_checked)
                  ·
                    have he : b=457 := by omega
                    subst b
                    change heavyFrame05Block0457.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0457_size_checked)
                ·
                  by_cases h458_461 : b<459
                  ·
                    have he : b=458 := by omega
                    subst b
                    change heavyFrame05Block0458.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0458_size_checked)
                  ·
                    by_cases h459_461 : b<460
                    ·
                      have he : b=459 := by omega
                      subst b
                      change heavyFrame05Block0459.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0459_size_checked)
                    ·
                      have he : b=460 := by omega
                      subst b
                      change heavyFrame05Block0460.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0460_size_checked)
              ·
                by_cases h461_466 : b<463
                ·
                  by_cases h461_463 : b<462
                  ·
                    have he : b=461 := by omega
                    subst b
                    change heavyFrame05Block0461.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0461_size_checked)
                  ·
                    have he : b=462 := by omega
                    subst b
                    change heavyFrame05Block0462.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0462_size_checked)
                ·
                  by_cases h463_466 : b<464
                  ·
                    have he : b=463 := by omega
                    subst b
                    change heavyFrame05Block0463.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0463_size_checked)
                  ·
                    by_cases h464_466 : b<465
                    ·
                      have he : b=464 := by omega
                      subst b
                      change heavyFrame05Block0464.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0464_size_checked)
                    ·
                      have he : b=465 := by omega
                      subst b
                      change heavyFrame05Block0465.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0465_size_checked)
            ·
              by_cases h466_477 : b<471
              ·
                by_cases h466_471 : b<468
                ·
                  by_cases h466_468 : b<467
                  ·
                    have he : b=466 := by omega
                    subst b
                    change heavyFrame05Block0466.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0466_size_checked)
                  ·
                    have he : b=467 := by omega
                    subst b
                    change heavyFrame05Block0467.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0467_size_checked)
                ·
                  by_cases h468_471 : b<469
                  ·
                    have he : b=468 := by omega
                    subst b
                    change heavyFrame05Block0468.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0468_size_checked)
                  ·
                    by_cases h469_471 : b<470
                    ·
                      have he : b=469 := by omega
                      subst b
                      change heavyFrame05Block0469.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0469_size_checked)
                    ·
                      have he : b=470 := by omega
                      subst b
                      change heavyFrame05Block0470.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0470_size_checked)
              ·
                by_cases h471_477 : b<474
                ·
                  by_cases h471_474 : b<472
                  ·
                    have he : b=471 := by omega
                    subst b
                    change heavyFrame05Block0471.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0471_size_checked)
                  ·
                    by_cases h472_474 : b<473
                    ·
                      have he : b=472 := by omega
                      subst b
                      change heavyFrame05Block0472.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0472_size_checked)
                    ·
                      have he : b=473 := by omega
                      subst b
                      change heavyFrame05Block0473.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0473_size_checked)
                ·
                  by_cases h474_477 : b<475
                  ·
                    have he : b=474 := by omega
                    subst b
                    change heavyFrame05Block0474.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0474_size_checked)
                  ·
                    by_cases h475_477 : b<476
                    ·
                      have he : b=475 := by omega
                      subst b
                      change heavyFrame05Block0475.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0475_size_checked)
                    ·
                      have he : b=476 := by omega
                      subst b
                      change heavyFrame05Block0476.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0476_size_checked)
          ·
            by_cases h477_498 : b<487
            ·
              by_cases h477_487 : b<482
              ·
                by_cases h477_482 : b<479
                ·
                  by_cases h477_479 : b<478
                  ·
                    have he : b=477 := by omega
                    subst b
                    change heavyFrame05Block0477.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0477_size_checked)
                  ·
                    have he : b=478 := by omega
                    subst b
                    change heavyFrame05Block0478.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0478_size_checked)
                ·
                  by_cases h479_482 : b<480
                  ·
                    have he : b=479 := by omega
                    subst b
                    change heavyFrame05Block0479.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0479_size_checked)
                  ·
                    by_cases h480_482 : b<481
                    ·
                      have he : b=480 := by omega
                      subst b
                      change heavyFrame05Block0480.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0480_size_checked)
                    ·
                      have he : b=481 := by omega
                      subst b
                      change heavyFrame05Block0481.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0481_size_checked)
              ·
                by_cases h482_487 : b<484
                ·
                  by_cases h482_484 : b<483
                  ·
                    have he : b=482 := by omega
                    subst b
                    change heavyFrame05Block0482.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0482_size_checked)
                  ·
                    have he : b=483 := by omega
                    subst b
                    change heavyFrame05Block0483.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0483_size_checked)
                ·
                  by_cases h484_487 : b<485
                  ·
                    have he : b=484 := by omega
                    subst b
                    change heavyFrame05Block0484.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0484_size_checked)
                  ·
                    by_cases h485_487 : b<486
                    ·
                      have he : b=485 := by omega
                      subst b
                      change heavyFrame05Block0485.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0485_size_checked)
                    ·
                      have he : b=486 := by omega
                      subst b
                      change heavyFrame05Block0486.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0486_size_checked)
            ·
              by_cases h487_498 : b<492
              ·
                by_cases h487_492 : b<489
                ·
                  by_cases h487_489 : b<488
                  ·
                    have he : b=487 := by omega
                    subst b
                    change heavyFrame05Block0487.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0487_size_checked)
                  ·
                    have he : b=488 := by omega
                    subst b
                    change heavyFrame05Block0488.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0488_size_checked)
                ·
                  by_cases h489_492 : b<490
                  ·
                    have he : b=489 := by omega
                    subst b
                    change heavyFrame05Block0489.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0489_size_checked)
                  ·
                    by_cases h490_492 : b<491
                    ·
                      have he : b=490 := by omega
                      subst b
                      change heavyFrame05Block0490.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0490_size_checked)
                    ·
                      have he : b=491 := by omega
                      subst b
                      change heavyFrame05Block0491.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0491_size_checked)
              ·
                by_cases h492_498 : b<495
                ·
                  by_cases h492_495 : b<493
                  ·
                    have he : b=492 := by omega
                    subst b
                    change heavyFrame05Block0492.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0492_size_checked)
                  ·
                    by_cases h493_495 : b<494
                    ·
                      have he : b=493 := by omega
                      subst b
                      change heavyFrame05Block0493.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0493_size_checked)
                    ·
                      have he : b=494 := by omega
                      subst b
                      change heavyFrame05Block0494.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0494_size_checked)
                ·
                  by_cases h495_498 : b<496
                  ·
                    have he : b=495 := by omega
                    subst b
                    change heavyFrame05Block0495.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0495_size_checked)
                  ·
                    by_cases h496_498 : b<497
                    ·
                      have he : b=496 := by omega
                      subst b
                      change heavyFrame05Block0496.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0496_size_checked)
                    ·
                      have he : b=497 := by omega
                      subst b
                      change heavyFrame05Block0497.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0497_size_checked)
    ·
      by_cases h498_664 : b<581
      ·
        by_cases h498_581 : b<539
        ·
          by_cases h498_539 : b<518
          ·
            by_cases h498_518 : b<508
            ·
              by_cases h498_508 : b<503
              ·
                by_cases h498_503 : b<500
                ·
                  by_cases h498_500 : b<499
                  ·
                    have he : b=498 := by omega
                    subst b
                    change heavyFrame05Block0498.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0498_size_checked)
                  ·
                    have he : b=499 := by omega
                    subst b
                    change heavyFrame05Block0499.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0499_size_checked)
                ·
                  by_cases h500_503 : b<501
                  ·
                    have he : b=500 := by omega
                    subst b
                    change heavyFrame05Block0500.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0500_size_checked)
                  ·
                    by_cases h501_503 : b<502
                    ·
                      have he : b=501 := by omega
                      subst b
                      change heavyFrame05Block0501.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0501_size_checked)
                    ·
                      have he : b=502 := by omega
                      subst b
                      change heavyFrame05Block0502.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0502_size_checked)
              ·
                by_cases h503_508 : b<505
                ·
                  by_cases h503_505 : b<504
                  ·
                    have he : b=503 := by omega
                    subst b
                    change heavyFrame05Block0503.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0503_size_checked)
                  ·
                    have he : b=504 := by omega
                    subst b
                    change heavyFrame05Block0504.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0504_size_checked)
                ·
                  by_cases h505_508 : b<506
                  ·
                    have he : b=505 := by omega
                    subst b
                    change heavyFrame05Block0505.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0505_size_checked)
                  ·
                    by_cases h506_508 : b<507
                    ·
                      have he : b=506 := by omega
                      subst b
                      change heavyFrame05Block0506.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0506_size_checked)
                    ·
                      have he : b=507 := by omega
                      subst b
                      change heavyFrame05Block0507.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0507_size_checked)
            ·
              by_cases h508_518 : b<513
              ·
                by_cases h508_513 : b<510
                ·
                  by_cases h508_510 : b<509
                  ·
                    have he : b=508 := by omega
                    subst b
                    change heavyFrame05Block0508.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0508_size_checked)
                  ·
                    have he : b=509 := by omega
                    subst b
                    change heavyFrame05Block0509.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0509_size_checked)
                ·
                  by_cases h510_513 : b<511
                  ·
                    have he : b=510 := by omega
                    subst b
                    change heavyFrame05Block0510.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0510_size_checked)
                  ·
                    by_cases h511_513 : b<512
                    ·
                      have he : b=511 := by omega
                      subst b
                      change heavyFrame05Block0511.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0511_size_checked)
                    ·
                      have he : b=512 := by omega
                      subst b
                      change heavyFrame05Block0512.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0512_size_checked)
              ·
                by_cases h513_518 : b<515
                ·
                  by_cases h513_515 : b<514
                  ·
                    have he : b=513 := by omega
                    subst b
                    change heavyFrame05Block0513.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0513_size_checked)
                  ·
                    have he : b=514 := by omega
                    subst b
                    change heavyFrame05Block0514.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0514_size_checked)
                ·
                  by_cases h515_518 : b<516
                  ·
                    have he : b=515 := by omega
                    subst b
                    change heavyFrame05Block0515.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0515_size_checked)
                  ·
                    by_cases h516_518 : b<517
                    ·
                      have he : b=516 := by omega
                      subst b
                      change heavyFrame05Block0516.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0516_size_checked)
                    ·
                      have he : b=517 := by omega
                      subst b
                      change heavyFrame05Block0517.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0517_size_checked)
          ·
            by_cases h518_539 : b<528
            ·
              by_cases h518_528 : b<523
              ·
                by_cases h518_523 : b<520
                ·
                  by_cases h518_520 : b<519
                  ·
                    have he : b=518 := by omega
                    subst b
                    change heavyFrame05Block0518.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0518_size_checked)
                  ·
                    have he : b=519 := by omega
                    subst b
                    change heavyFrame05Block0519.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0519_size_checked)
                ·
                  by_cases h520_523 : b<521
                  ·
                    have he : b=520 := by omega
                    subst b
                    change heavyFrame05Block0520.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0520_size_checked)
                  ·
                    by_cases h521_523 : b<522
                    ·
                      have he : b=521 := by omega
                      subst b
                      change heavyFrame05Block0521.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0521_size_checked)
                    ·
                      have he : b=522 := by omega
                      subst b
                      change heavyFrame05Block0522.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0522_size_checked)
              ·
                by_cases h523_528 : b<525
                ·
                  by_cases h523_525 : b<524
                  ·
                    have he : b=523 := by omega
                    subst b
                    change heavyFrame05Block0523.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0523_size_checked)
                  ·
                    have he : b=524 := by omega
                    subst b
                    change heavyFrame05Block0524.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0524_size_checked)
                ·
                  by_cases h525_528 : b<526
                  ·
                    have he : b=525 := by omega
                    subst b
                    change heavyFrame05Block0525.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0525_size_checked)
                  ·
                    by_cases h526_528 : b<527
                    ·
                      have he : b=526 := by omega
                      subst b
                      change heavyFrame05Block0526.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0526_size_checked)
                    ·
                      have he : b=527 := by omega
                      subst b
                      change heavyFrame05Block0527.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0527_size_checked)
            ·
              by_cases h528_539 : b<533
              ·
                by_cases h528_533 : b<530
                ·
                  by_cases h528_530 : b<529
                  ·
                    have he : b=528 := by omega
                    subst b
                    change heavyFrame05Block0528.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0528_size_checked)
                  ·
                    have he : b=529 := by omega
                    subst b
                    change heavyFrame05Block0529.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0529_size_checked)
                ·
                  by_cases h530_533 : b<531
                  ·
                    have he : b=530 := by omega
                    subst b
                    change heavyFrame05Block0530.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0530_size_checked)
                  ·
                    by_cases h531_533 : b<532
                    ·
                      have he : b=531 := by omega
                      subst b
                      change heavyFrame05Block0531.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0531_size_checked)
                    ·
                      have he : b=532 := by omega
                      subst b
                      change heavyFrame05Block0532.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0532_size_checked)
              ·
                by_cases h533_539 : b<536
                ·
                  by_cases h533_536 : b<534
                  ·
                    have he : b=533 := by omega
                    subst b
                    change heavyFrame05Block0533.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0533_size_checked)
                  ·
                    by_cases h534_536 : b<535
                    ·
                      have he : b=534 := by omega
                      subst b
                      change heavyFrame05Block0534.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0534_size_checked)
                    ·
                      have he : b=535 := by omega
                      subst b
                      change heavyFrame05Block0535.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0535_size_checked)
                ·
                  by_cases h536_539 : b<537
                  ·
                    have he : b=536 := by omega
                    subst b
                    change heavyFrame05Block0536.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0536_size_checked)
                  ·
                    by_cases h537_539 : b<538
                    ·
                      have he : b=537 := by omega
                      subst b
                      change heavyFrame05Block0537.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0537_size_checked)
                    ·
                      have he : b=538 := by omega
                      subst b
                      change heavyFrame05Block0538.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0538_size_checked)
        ·
          by_cases h539_581 : b<560
          ·
            by_cases h539_560 : b<549
            ·
              by_cases h539_549 : b<544
              ·
                by_cases h539_544 : b<541
                ·
                  by_cases h539_541 : b<540
                  ·
                    have he : b=539 := by omega
                    subst b
                    change heavyFrame05Block0539.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0539_size_checked)
                  ·
                    have he : b=540 := by omega
                    subst b
                    change heavyFrame05Block0540.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0540_size_checked)
                ·
                  by_cases h541_544 : b<542
                  ·
                    have he : b=541 := by omega
                    subst b
                    change heavyFrame05Block0541.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0541_size_checked)
                  ·
                    by_cases h542_544 : b<543
                    ·
                      have he : b=542 := by omega
                      subst b
                      change heavyFrame05Block0542.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0542_size_checked)
                    ·
                      have he : b=543 := by omega
                      subst b
                      change heavyFrame05Block0543.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0543_size_checked)
              ·
                by_cases h544_549 : b<546
                ·
                  by_cases h544_546 : b<545
                  ·
                    have he : b=544 := by omega
                    subst b
                    change heavyFrame05Block0544.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0544_size_checked)
                  ·
                    have he : b=545 := by omega
                    subst b
                    change heavyFrame05Block0545.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0545_size_checked)
                ·
                  by_cases h546_549 : b<547
                  ·
                    have he : b=546 := by omega
                    subst b
                    change heavyFrame05Block0546.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0546_size_checked)
                  ·
                    by_cases h547_549 : b<548
                    ·
                      have he : b=547 := by omega
                      subst b
                      change heavyFrame05Block0547.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0547_size_checked)
                    ·
                      have he : b=548 := by omega
                      subst b
                      change heavyFrame05Block0548.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0548_size_checked)
            ·
              by_cases h549_560 : b<554
              ·
                by_cases h549_554 : b<551
                ·
                  by_cases h549_551 : b<550
                  ·
                    have he : b=549 := by omega
                    subst b
                    change heavyFrame05Block0549.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0549_size_checked)
                  ·
                    have he : b=550 := by omega
                    subst b
                    change heavyFrame05Block0550.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0550_size_checked)
                ·
                  by_cases h551_554 : b<552
                  ·
                    have he : b=551 := by omega
                    subst b
                    change heavyFrame05Block0551.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0551_size_checked)
                  ·
                    by_cases h552_554 : b<553
                    ·
                      have he : b=552 := by omega
                      subst b
                      change heavyFrame05Block0552.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0552_size_checked)
                    ·
                      have he : b=553 := by omega
                      subst b
                      change heavyFrame05Block0553.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0553_size_checked)
              ·
                by_cases h554_560 : b<557
                ·
                  by_cases h554_557 : b<555
                  ·
                    have he : b=554 := by omega
                    subst b
                    change heavyFrame05Block0554.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0554_size_checked)
                  ·
                    by_cases h555_557 : b<556
                    ·
                      have he : b=555 := by omega
                      subst b
                      change heavyFrame05Block0555.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0555_size_checked)
                    ·
                      have he : b=556 := by omega
                      subst b
                      change heavyFrame05Block0556.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0556_size_checked)
                ·
                  by_cases h557_560 : b<558
                  ·
                    have he : b=557 := by omega
                    subst b
                    change heavyFrame05Block0557.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0557_size_checked)
                  ·
                    by_cases h558_560 : b<559
                    ·
                      have he : b=558 := by omega
                      subst b
                      change heavyFrame05Block0558.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0558_size_checked)
                    ·
                      have he : b=559 := by omega
                      subst b
                      change heavyFrame05Block0559.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0559_size_checked)
          ·
            by_cases h560_581 : b<570
            ·
              by_cases h560_570 : b<565
              ·
                by_cases h560_565 : b<562
                ·
                  by_cases h560_562 : b<561
                  ·
                    have he : b=560 := by omega
                    subst b
                    change heavyFrame05Block0560.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0560_size_checked)
                  ·
                    have he : b=561 := by omega
                    subst b
                    change heavyFrame05Block0561.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0561_size_checked)
                ·
                  by_cases h562_565 : b<563
                  ·
                    have he : b=562 := by omega
                    subst b
                    change heavyFrame05Block0562.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0562_size_checked)
                  ·
                    by_cases h563_565 : b<564
                    ·
                      have he : b=563 := by omega
                      subst b
                      change heavyFrame05Block0563.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0563_size_checked)
                    ·
                      have he : b=564 := by omega
                      subst b
                      change heavyFrame05Block0564.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0564_size_checked)
              ·
                by_cases h565_570 : b<567
                ·
                  by_cases h565_567 : b<566
                  ·
                    have he : b=565 := by omega
                    subst b
                    change heavyFrame05Block0565.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0565_size_checked)
                  ·
                    have he : b=566 := by omega
                    subst b
                    change heavyFrame05Block0566.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0566_size_checked)
                ·
                  by_cases h567_570 : b<568
                  ·
                    have he : b=567 := by omega
                    subst b
                    change heavyFrame05Block0567.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0567_size_checked)
                  ·
                    by_cases h568_570 : b<569
                    ·
                      have he : b=568 := by omega
                      subst b
                      change heavyFrame05Block0568.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0568_size_checked)
                    ·
                      have he : b=569 := by omega
                      subst b
                      change heavyFrame05Block0569.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0569_size_checked)
            ·
              by_cases h570_581 : b<575
              ·
                by_cases h570_575 : b<572
                ·
                  by_cases h570_572 : b<571
                  ·
                    have he : b=570 := by omega
                    subst b
                    change heavyFrame05Block0570.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0570_size_checked)
                  ·
                    have he : b=571 := by omega
                    subst b
                    change heavyFrame05Block0571.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0571_size_checked)
                ·
                  by_cases h572_575 : b<573
                  ·
                    have he : b=572 := by omega
                    subst b
                    change heavyFrame05Block0572.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0572_size_checked)
                  ·
                    by_cases h573_575 : b<574
                    ·
                      have he : b=573 := by omega
                      subst b
                      change heavyFrame05Block0573.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0573_size_checked)
                    ·
                      have he : b=574 := by omega
                      subst b
                      change heavyFrame05Block0574.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0574_size_checked)
              ·
                by_cases h575_581 : b<578
                ·
                  by_cases h575_578 : b<576
                  ·
                    have he : b=575 := by omega
                    subst b
                    change heavyFrame05Block0575.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0575_size_checked)
                  ·
                    by_cases h576_578 : b<577
                    ·
                      have he : b=576 := by omega
                      subst b
                      change heavyFrame05Block0576.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0576_size_checked)
                    ·
                      have he : b=577 := by omega
                      subst b
                      change heavyFrame05Block0577.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0577_size_checked)
                ·
                  by_cases h578_581 : b<579
                  ·
                    have he : b=578 := by omega
                    subst b
                    change heavyFrame05Block0578.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0578_size_checked)
                  ·
                    by_cases h579_581 : b<580
                    ·
                      have he : b=579 := by omega
                      subst b
                      change heavyFrame05Block0579.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0579_size_checked)
                    ·
                      have he : b=580 := by omega
                      subst b
                      change heavyFrame05Block0580.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0580_size_checked)
      ·
        by_cases h581_664 : b<622
        ·
          by_cases h581_622 : b<601
          ·
            by_cases h581_601 : b<591
            ·
              by_cases h581_591 : b<586
              ·
                by_cases h581_586 : b<583
                ·
                  by_cases h581_583 : b<582
                  ·
                    have he : b=581 := by omega
                    subst b
                    change heavyFrame05Block0581.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0581_size_checked)
                  ·
                    have he : b=582 := by omega
                    subst b
                    change heavyFrame05Block0582.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0582_size_checked)
                ·
                  by_cases h583_586 : b<584
                  ·
                    have he : b=583 := by omega
                    subst b
                    change heavyFrame05Block0583.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0583_size_checked)
                  ·
                    by_cases h584_586 : b<585
                    ·
                      have he : b=584 := by omega
                      subst b
                      change heavyFrame05Block0584.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0584_size_checked)
                    ·
                      have he : b=585 := by omega
                      subst b
                      change heavyFrame05Block0585.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0585_size_checked)
              ·
                by_cases h586_591 : b<588
                ·
                  by_cases h586_588 : b<587
                  ·
                    have he : b=586 := by omega
                    subst b
                    change heavyFrame05Block0586.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0586_size_checked)
                  ·
                    have he : b=587 := by omega
                    subst b
                    change heavyFrame05Block0587.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0587_size_checked)
                ·
                  by_cases h588_591 : b<589
                  ·
                    have he : b=588 := by omega
                    subst b
                    change heavyFrame05Block0588.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0588_size_checked)
                  ·
                    by_cases h589_591 : b<590
                    ·
                      have he : b=589 := by omega
                      subst b
                      change heavyFrame05Block0589.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0589_size_checked)
                    ·
                      have he : b=590 := by omega
                      subst b
                      change heavyFrame05Block0590.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0590_size_checked)
            ·
              by_cases h591_601 : b<596
              ·
                by_cases h591_596 : b<593
                ·
                  by_cases h591_593 : b<592
                  ·
                    have he : b=591 := by omega
                    subst b
                    change heavyFrame05Block0591.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0591_size_checked)
                  ·
                    have he : b=592 := by omega
                    subst b
                    change heavyFrame05Block0592.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0592_size_checked)
                ·
                  by_cases h593_596 : b<594
                  ·
                    have he : b=593 := by omega
                    subst b
                    change heavyFrame05Block0593.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0593_size_checked)
                  ·
                    by_cases h594_596 : b<595
                    ·
                      have he : b=594 := by omega
                      subst b
                      change heavyFrame05Block0594.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0594_size_checked)
                    ·
                      have he : b=595 := by omega
                      subst b
                      change heavyFrame05Block0595.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0595_size_checked)
              ·
                by_cases h596_601 : b<598
                ·
                  by_cases h596_598 : b<597
                  ·
                    have he : b=596 := by omega
                    subst b
                    change heavyFrame05Block0596.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0596_size_checked)
                  ·
                    have he : b=597 := by omega
                    subst b
                    change heavyFrame05Block0597.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0597_size_checked)
                ·
                  by_cases h598_601 : b<599
                  ·
                    have he : b=598 := by omega
                    subst b
                    change heavyFrame05Block0598.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0598_size_checked)
                  ·
                    by_cases h599_601 : b<600
                    ·
                      have he : b=599 := by omega
                      subst b
                      change heavyFrame05Block0599.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0599_size_checked)
                    ·
                      have he : b=600 := by omega
                      subst b
                      change heavyFrame05Block0600.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0600_size_checked)
          ·
            by_cases h601_622 : b<611
            ·
              by_cases h601_611 : b<606
              ·
                by_cases h601_606 : b<603
                ·
                  by_cases h601_603 : b<602
                  ·
                    have he : b=601 := by omega
                    subst b
                    change heavyFrame05Block0601.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0601_size_checked)
                  ·
                    have he : b=602 := by omega
                    subst b
                    change heavyFrame05Block0602.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0602_size_checked)
                ·
                  by_cases h603_606 : b<604
                  ·
                    have he : b=603 := by omega
                    subst b
                    change heavyFrame05Block0603.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0603_size_checked)
                  ·
                    by_cases h604_606 : b<605
                    ·
                      have he : b=604 := by omega
                      subst b
                      change heavyFrame05Block0604.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0604_size_checked)
                    ·
                      have he : b=605 := by omega
                      subst b
                      change heavyFrame05Block0605.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0605_size_checked)
              ·
                by_cases h606_611 : b<608
                ·
                  by_cases h606_608 : b<607
                  ·
                    have he : b=606 := by omega
                    subst b
                    change heavyFrame05Block0606.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0606_size_checked)
                  ·
                    have he : b=607 := by omega
                    subst b
                    change heavyFrame05Block0607.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0607_size_checked)
                ·
                  by_cases h608_611 : b<609
                  ·
                    have he : b=608 := by omega
                    subst b
                    change heavyFrame05Block0608.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0608_size_checked)
                  ·
                    by_cases h609_611 : b<610
                    ·
                      have he : b=609 := by omega
                      subst b
                      change heavyFrame05Block0609.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0609_size_checked)
                    ·
                      have he : b=610 := by omega
                      subst b
                      change heavyFrame05Block0610.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0610_size_checked)
            ·
              by_cases h611_622 : b<616
              ·
                by_cases h611_616 : b<613
                ·
                  by_cases h611_613 : b<612
                  ·
                    have he : b=611 := by omega
                    subst b
                    change heavyFrame05Block0611.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0611_size_checked)
                  ·
                    have he : b=612 := by omega
                    subst b
                    change heavyFrame05Block0612.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0612_size_checked)
                ·
                  by_cases h613_616 : b<614
                  ·
                    have he : b=613 := by omega
                    subst b
                    change heavyFrame05Block0613.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0613_size_checked)
                  ·
                    by_cases h614_616 : b<615
                    ·
                      have he : b=614 := by omega
                      subst b
                      change heavyFrame05Block0614.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0614_size_checked)
                    ·
                      have he : b=615 := by omega
                      subst b
                      change heavyFrame05Block0615.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0615_size_checked)
              ·
                by_cases h616_622 : b<619
                ·
                  by_cases h616_619 : b<617
                  ·
                    have he : b=616 := by omega
                    subst b
                    change heavyFrame05Block0616.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0616_size_checked)
                  ·
                    by_cases h617_619 : b<618
                    ·
                      have he : b=617 := by omega
                      subst b
                      change heavyFrame05Block0617.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0617_size_checked)
                    ·
                      have he : b=618 := by omega
                      subst b
                      change heavyFrame05Block0618.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0618_size_checked)
                ·
                  by_cases h619_622 : b<620
                  ·
                    have he : b=619 := by omega
                    subst b
                    change heavyFrame05Block0619.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0619_size_checked)
                  ·
                    by_cases h620_622 : b<621
                    ·
                      have he : b=620 := by omega
                      subst b
                      change heavyFrame05Block0620.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0620_size_checked)
                    ·
                      have he : b=621 := by omega
                      subst b
                      change heavyFrame05Block0621.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0621_size_checked)
        ·
          by_cases h622_664 : b<643
          ·
            by_cases h622_643 : b<632
            ·
              by_cases h622_632 : b<627
              ·
                by_cases h622_627 : b<624
                ·
                  by_cases h622_624 : b<623
                  ·
                    have he : b=622 := by omega
                    subst b
                    change heavyFrame05Block0622.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0622_size_checked)
                  ·
                    have he : b=623 := by omega
                    subst b
                    change heavyFrame05Block0623.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0623_size_checked)
                ·
                  by_cases h624_627 : b<625
                  ·
                    have he : b=624 := by omega
                    subst b
                    change heavyFrame05Block0624.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0624_size_checked)
                  ·
                    by_cases h625_627 : b<626
                    ·
                      have he : b=625 := by omega
                      subst b
                      change heavyFrame05Block0625.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0625_size_checked)
                    ·
                      have he : b=626 := by omega
                      subst b
                      change heavyFrame05Block0626.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0626_size_checked)
              ·
                by_cases h627_632 : b<629
                ·
                  by_cases h627_629 : b<628
                  ·
                    have he : b=627 := by omega
                    subst b
                    change heavyFrame05Block0627.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0627_size_checked)
                  ·
                    have he : b=628 := by omega
                    subst b
                    change heavyFrame05Block0628.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0628_size_checked)
                ·
                  by_cases h629_632 : b<630
                  ·
                    have he : b=629 := by omega
                    subst b
                    change heavyFrame05Block0629.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0629_size_checked)
                  ·
                    by_cases h630_632 : b<631
                    ·
                      have he : b=630 := by omega
                      subst b
                      change heavyFrame05Block0630.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0630_size_checked)
                    ·
                      have he : b=631 := by omega
                      subst b
                      change heavyFrame05Block0631.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0631_size_checked)
            ·
              by_cases h632_643 : b<637
              ·
                by_cases h632_637 : b<634
                ·
                  by_cases h632_634 : b<633
                  ·
                    have he : b=632 := by omega
                    subst b
                    change heavyFrame05Block0632.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0632_size_checked)
                  ·
                    have he : b=633 := by omega
                    subst b
                    change heavyFrame05Block0633.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0633_size_checked)
                ·
                  by_cases h634_637 : b<635
                  ·
                    have he : b=634 := by omega
                    subst b
                    change heavyFrame05Block0634.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0634_size_checked)
                  ·
                    by_cases h635_637 : b<636
                    ·
                      have he : b=635 := by omega
                      subst b
                      change heavyFrame05Block0635.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0635_size_checked)
                    ·
                      have he : b=636 := by omega
                      subst b
                      change heavyFrame05Block0636.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0636_size_checked)
              ·
                by_cases h637_643 : b<640
                ·
                  by_cases h637_640 : b<638
                  ·
                    have he : b=637 := by omega
                    subst b
                    change heavyFrame05Block0637.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0637_size_checked)
                  ·
                    by_cases h638_640 : b<639
                    ·
                      have he : b=638 := by omega
                      subst b
                      change heavyFrame05Block0638.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0638_size_checked)
                    ·
                      have he : b=639 := by omega
                      subst b
                      change heavyFrame05Block0639.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0639_size_checked)
                ·
                  by_cases h640_643 : b<641
                  ·
                    have he : b=640 := by omega
                    subst b
                    change heavyFrame05Block0640.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0640_size_checked)
                  ·
                    by_cases h641_643 : b<642
                    ·
                      have he : b=641 := by omega
                      subst b
                      change heavyFrame05Block0641.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0641_size_checked)
                    ·
                      have he : b=642 := by omega
                      subst b
                      change heavyFrame05Block0642.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0642_size_checked)
          ·
            by_cases h643_664 : b<653
            ·
              by_cases h643_653 : b<648
              ·
                by_cases h643_648 : b<645
                ·
                  by_cases h643_645 : b<644
                  ·
                    have he : b=643 := by omega
                    subst b
                    change heavyFrame05Block0643.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0643_size_checked)
                  ·
                    have he : b=644 := by omega
                    subst b
                    change heavyFrame05Block0644.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0644_size_checked)
                ·
                  by_cases h645_648 : b<646
                  ·
                    have he : b=645 := by omega
                    subst b
                    change heavyFrame05Block0645.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0645_size_checked)
                  ·
                    by_cases h646_648 : b<647
                    ·
                      have he : b=646 := by omega
                      subst b
                      change heavyFrame05Block0646.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0646_size_checked)
                    ·
                      have he : b=647 := by omega
                      subst b
                      change heavyFrame05Block0647.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0647_size_checked)
              ·
                by_cases h648_653 : b<650
                ·
                  by_cases h648_650 : b<649
                  ·
                    have he : b=648 := by omega
                    subst b
                    change heavyFrame05Block0648.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0648_size_checked)
                  ·
                    have he : b=649 := by omega
                    subst b
                    change heavyFrame05Block0649.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0649_size_checked)
                ·
                  by_cases h650_653 : b<651
                  ·
                    have he : b=650 := by omega
                    subst b
                    change heavyFrame05Block0650.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0650_size_checked)
                  ·
                    by_cases h651_653 : b<652
                    ·
                      have he : b=651 := by omega
                      subst b
                      change heavyFrame05Block0651.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0651_size_checked)
                    ·
                      have he : b=652 := by omega
                      subst b
                      change heavyFrame05Block0652.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0652_size_checked)
            ·
              by_cases h653_664 : b<658
              ·
                by_cases h653_658 : b<655
                ·
                  by_cases h653_655 : b<654
                  ·
                    have he : b=653 := by omega
                    subst b
                    change heavyFrame05Block0653.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0653_size_checked)
                  ·
                    have he : b=654 := by omega
                    subst b
                    change heavyFrame05Block0654.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0654_size_checked)
                ·
                  by_cases h655_658 : b<656
                  ·
                    have he : b=655 := by omega
                    subst b
                    change heavyFrame05Block0655.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0655_size_checked)
                  ·
                    by_cases h656_658 : b<657
                    ·
                      have he : b=656 := by omega
                      subst b
                      change heavyFrame05Block0656.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0656_size_checked)
                    ·
                      have he : b=657 := by omega
                      subst b
                      change heavyFrame05Block0657.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0657_size_checked)
              ·
                by_cases h658_664 : b<661
                ·
                  by_cases h658_661 : b<659
                  ·
                    have he : b=658 := by omega
                    subst b
                    change heavyFrame05Block0658.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0658_size_checked)
                  ·
                    by_cases h659_661 : b<660
                    ·
                      have he : b=659 := by omega
                      subst b
                      change heavyFrame05Block0659.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0659_size_checked)
                    ·
                      have he : b=660 := by omega
                      subst b
                      change heavyFrame05Block0660.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0660_size_checked)
                ·
                  by_cases h661_664 : b<662
                  ·
                    have he : b=661 := by omega
                    subst b
                    change heavyFrame05Block0661.size=256
                    exact (beq_iff_eq.mp heavyFrame05Block0661_size_checked)
                  ·
                    by_cases h662_664 : b<663
                    ·
                      have he : b=662 := by omega
                      subst b
                      change heavyFrame05Block0662.size=256
                      exact (beq_iff_eq.mp heavyFrame05Block0662_size_checked)
                    ·
                      have he : b=663 := by omega
                      subst b
                      change heavyFrame05Block0663.size=183
                      exact (beq_iff_eq.mp heavyFrame05Block0663_size_checked)

theorem frame05_blocks_boundary (b : Nat) (hb : 256*(b+1)<169911) :
    recordKey false (heavyFrame05Block b)[255]!<recordKey false (heavyFrame05Block (b+1))[0]! := by
  have bound : b<663 := by omega
  by_cases h0_663 : b<331
  ·
    by_cases h0_331 : b<165
    ·
      by_cases h0_165 : b<82
      ·
        by_cases h0_82 : b<41
        ·
          by_cases h0_41 : b<20
          ·
            by_cases h0_20 : b<10
            ·
              by_cases h0_10 : b<5
              ·
                by_cases h0_5 : b<2
                ·
                  by_cases h0_2 : b<1
                  ·
                    have he : b=0 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0000[255]!<recordKey false heavyFrame05Block0001[0]!
                    have h := of_decide_eq_true heavyFrame05Block0001_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0000_size_checked)] at h
                    exact h
                  ·
                    have he : b=1 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0001[255]!<recordKey false heavyFrame05Block0002[0]!
                    have h := of_decide_eq_true heavyFrame05Block0002_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0001_size_checked)] at h
                    exact h
                ·
                  by_cases h2_5 : b<3
                  ·
                    have he : b=2 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0002[255]!<recordKey false heavyFrame05Block0003[0]!
                    have h := of_decide_eq_true heavyFrame05Block0003_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0002_size_checked)] at h
                    exact h
                  ·
                    by_cases h3_5 : b<4
                    ·
                      have he : b=3 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0003[255]!<recordKey false heavyFrame05Block0004[0]!
                      have h := of_decide_eq_true heavyFrame05Block0004_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0003_size_checked)] at h
                      exact h
                    ·
                      have he : b=4 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0004[255]!<recordKey false heavyFrame05Block0005[0]!
                      have h := of_decide_eq_true heavyFrame05Block0005_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0004_size_checked)] at h
                      exact h
              ·
                by_cases h5_10 : b<7
                ·
                  by_cases h5_7 : b<6
                  ·
                    have he : b=5 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0005[255]!<recordKey false heavyFrame05Block0006[0]!
                    have h := of_decide_eq_true heavyFrame05Block0006_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0005_size_checked)] at h
                    exact h
                  ·
                    have he : b=6 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0006[255]!<recordKey false heavyFrame05Block0007[0]!
                    have h := of_decide_eq_true heavyFrame05Block0007_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0006_size_checked)] at h
                    exact h
                ·
                  by_cases h7_10 : b<8
                  ·
                    have he : b=7 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0007[255]!<recordKey false heavyFrame05Block0008[0]!
                    have h := of_decide_eq_true heavyFrame05Block0008_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0007_size_checked)] at h
                    exact h
                  ·
                    by_cases h8_10 : b<9
                    ·
                      have he : b=8 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0008[255]!<recordKey false heavyFrame05Block0009[0]!
                      have h := of_decide_eq_true heavyFrame05Block0009_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0008_size_checked)] at h
                      exact h
                    ·
                      have he : b=9 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0009[255]!<recordKey false heavyFrame05Block0010[0]!
                      have h := of_decide_eq_true heavyFrame05Block0010_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0009_size_checked)] at h
                      exact h
            ·
              by_cases h10_20 : b<15
              ·
                by_cases h10_15 : b<12
                ·
                  by_cases h10_12 : b<11
                  ·
                    have he : b=10 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0010[255]!<recordKey false heavyFrame05Block0011[0]!
                    have h := of_decide_eq_true heavyFrame05Block0011_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0010_size_checked)] at h
                    exact h
                  ·
                    have he : b=11 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0011[255]!<recordKey false heavyFrame05Block0012[0]!
                    have h := of_decide_eq_true heavyFrame05Block0012_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0011_size_checked)] at h
                    exact h
                ·
                  by_cases h12_15 : b<13
                  ·
                    have he : b=12 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0012[255]!<recordKey false heavyFrame05Block0013[0]!
                    have h := of_decide_eq_true heavyFrame05Block0013_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0012_size_checked)] at h
                    exact h
                  ·
                    by_cases h13_15 : b<14
                    ·
                      have he : b=13 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0013[255]!<recordKey false heavyFrame05Block0014[0]!
                      have h := of_decide_eq_true heavyFrame05Block0014_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0013_size_checked)] at h
                      exact h
                    ·
                      have he : b=14 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0014[255]!<recordKey false heavyFrame05Block0015[0]!
                      have h := of_decide_eq_true heavyFrame05Block0015_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0014_size_checked)] at h
                      exact h
              ·
                by_cases h15_20 : b<17
                ·
                  by_cases h15_17 : b<16
                  ·
                    have he : b=15 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0015[255]!<recordKey false heavyFrame05Block0016[0]!
                    have h := of_decide_eq_true heavyFrame05Block0016_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0015_size_checked)] at h
                    exact h
                  ·
                    have he : b=16 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0016[255]!<recordKey false heavyFrame05Block0017[0]!
                    have h := of_decide_eq_true heavyFrame05Block0017_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0016_size_checked)] at h
                    exact h
                ·
                  by_cases h17_20 : b<18
                  ·
                    have he : b=17 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0017[255]!<recordKey false heavyFrame05Block0018[0]!
                    have h := of_decide_eq_true heavyFrame05Block0018_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0017_size_checked)] at h
                    exact h
                  ·
                    by_cases h18_20 : b<19
                    ·
                      have he : b=18 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0018[255]!<recordKey false heavyFrame05Block0019[0]!
                      have h := of_decide_eq_true heavyFrame05Block0019_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0018_size_checked)] at h
                      exact h
                    ·
                      have he : b=19 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0019[255]!<recordKey false heavyFrame05Block0020[0]!
                      have h := of_decide_eq_true heavyFrame05Block0020_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0019_size_checked)] at h
                      exact h
          ·
            by_cases h20_41 : b<30
            ·
              by_cases h20_30 : b<25
              ·
                by_cases h20_25 : b<22
                ·
                  by_cases h20_22 : b<21
                  ·
                    have he : b=20 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0020[255]!<recordKey false heavyFrame05Block0021[0]!
                    have h := of_decide_eq_true heavyFrame05Block0021_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0020_size_checked)] at h
                    exact h
                  ·
                    have he : b=21 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0021[255]!<recordKey false heavyFrame05Block0022[0]!
                    have h := of_decide_eq_true heavyFrame05Block0022_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0021_size_checked)] at h
                    exact h
                ·
                  by_cases h22_25 : b<23
                  ·
                    have he : b=22 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0022[255]!<recordKey false heavyFrame05Block0023[0]!
                    have h := of_decide_eq_true heavyFrame05Block0023_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0022_size_checked)] at h
                    exact h
                  ·
                    by_cases h23_25 : b<24
                    ·
                      have he : b=23 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0023[255]!<recordKey false heavyFrame05Block0024[0]!
                      have h := of_decide_eq_true heavyFrame05Block0024_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0023_size_checked)] at h
                      exact h
                    ·
                      have he : b=24 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0024[255]!<recordKey false heavyFrame05Block0025[0]!
                      have h := of_decide_eq_true heavyFrame05Block0025_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0024_size_checked)] at h
                      exact h
              ·
                by_cases h25_30 : b<27
                ·
                  by_cases h25_27 : b<26
                  ·
                    have he : b=25 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0025[255]!<recordKey false heavyFrame05Block0026[0]!
                    have h := of_decide_eq_true heavyFrame05Block0026_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0025_size_checked)] at h
                    exact h
                  ·
                    have he : b=26 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0026[255]!<recordKey false heavyFrame05Block0027[0]!
                    have h := of_decide_eq_true heavyFrame05Block0027_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0026_size_checked)] at h
                    exact h
                ·
                  by_cases h27_30 : b<28
                  ·
                    have he : b=27 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0027[255]!<recordKey false heavyFrame05Block0028[0]!
                    have h := of_decide_eq_true heavyFrame05Block0028_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0027_size_checked)] at h
                    exact h
                  ·
                    by_cases h28_30 : b<29
                    ·
                      have he : b=28 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0028[255]!<recordKey false heavyFrame05Block0029[0]!
                      have h := of_decide_eq_true heavyFrame05Block0029_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0028_size_checked)] at h
                      exact h
                    ·
                      have he : b=29 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0029[255]!<recordKey false heavyFrame05Block0030[0]!
                      have h := of_decide_eq_true heavyFrame05Block0030_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0029_size_checked)] at h
                      exact h
            ·
              by_cases h30_41 : b<35
              ·
                by_cases h30_35 : b<32
                ·
                  by_cases h30_32 : b<31
                  ·
                    have he : b=30 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0030[255]!<recordKey false heavyFrame05Block0031[0]!
                    have h := of_decide_eq_true heavyFrame05Block0031_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0030_size_checked)] at h
                    exact h
                  ·
                    have he : b=31 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0031[255]!<recordKey false heavyFrame05Block0032[0]!
                    have h := of_decide_eq_true heavyFrame05Block0032_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0031_size_checked)] at h
                    exact h
                ·
                  by_cases h32_35 : b<33
                  ·
                    have he : b=32 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0032[255]!<recordKey false heavyFrame05Block0033[0]!
                    have h := of_decide_eq_true heavyFrame05Block0033_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0032_size_checked)] at h
                    exact h
                  ·
                    by_cases h33_35 : b<34
                    ·
                      have he : b=33 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0033[255]!<recordKey false heavyFrame05Block0034[0]!
                      have h := of_decide_eq_true heavyFrame05Block0034_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0033_size_checked)] at h
                      exact h
                    ·
                      have he : b=34 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0034[255]!<recordKey false heavyFrame05Block0035[0]!
                      have h := of_decide_eq_true heavyFrame05Block0035_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0034_size_checked)] at h
                      exact h
              ·
                by_cases h35_41 : b<38
                ·
                  by_cases h35_38 : b<36
                  ·
                    have he : b=35 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0035[255]!<recordKey false heavyFrame05Block0036[0]!
                    have h := of_decide_eq_true heavyFrame05Block0036_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0035_size_checked)] at h
                    exact h
                  ·
                    by_cases h36_38 : b<37
                    ·
                      have he : b=36 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0036[255]!<recordKey false heavyFrame05Block0037[0]!
                      have h := of_decide_eq_true heavyFrame05Block0037_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0036_size_checked)] at h
                      exact h
                    ·
                      have he : b=37 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0037[255]!<recordKey false heavyFrame05Block0038[0]!
                      have h := of_decide_eq_true heavyFrame05Block0038_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0037_size_checked)] at h
                      exact h
                ·
                  by_cases h38_41 : b<39
                  ·
                    have he : b=38 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0038[255]!<recordKey false heavyFrame05Block0039[0]!
                    have h := of_decide_eq_true heavyFrame05Block0039_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0038_size_checked)] at h
                    exact h
                  ·
                    by_cases h39_41 : b<40
                    ·
                      have he : b=39 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0039[255]!<recordKey false heavyFrame05Block0040[0]!
                      have h := of_decide_eq_true heavyFrame05Block0040_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0039_size_checked)] at h
                      exact h
                    ·
                      have he : b=40 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0040[255]!<recordKey false heavyFrame05Block0041[0]!
                      have h := of_decide_eq_true heavyFrame05Block0041_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0040_size_checked)] at h
                      exact h
        ·
          by_cases h41_82 : b<61
          ·
            by_cases h41_61 : b<51
            ·
              by_cases h41_51 : b<46
              ·
                by_cases h41_46 : b<43
                ·
                  by_cases h41_43 : b<42
                  ·
                    have he : b=41 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0041[255]!<recordKey false heavyFrame05Block0042[0]!
                    have h := of_decide_eq_true heavyFrame05Block0042_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0041_size_checked)] at h
                    exact h
                  ·
                    have he : b=42 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0042[255]!<recordKey false heavyFrame05Block0043[0]!
                    have h := of_decide_eq_true heavyFrame05Block0043_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0042_size_checked)] at h
                    exact h
                ·
                  by_cases h43_46 : b<44
                  ·
                    have he : b=43 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0043[255]!<recordKey false heavyFrame05Block0044[0]!
                    have h := of_decide_eq_true heavyFrame05Block0044_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0043_size_checked)] at h
                    exact h
                  ·
                    by_cases h44_46 : b<45
                    ·
                      have he : b=44 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0044[255]!<recordKey false heavyFrame05Block0045[0]!
                      have h := of_decide_eq_true heavyFrame05Block0045_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0044_size_checked)] at h
                      exact h
                    ·
                      have he : b=45 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0045[255]!<recordKey false heavyFrame05Block0046[0]!
                      have h := of_decide_eq_true heavyFrame05Block0046_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0045_size_checked)] at h
                      exact h
              ·
                by_cases h46_51 : b<48
                ·
                  by_cases h46_48 : b<47
                  ·
                    have he : b=46 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0046[255]!<recordKey false heavyFrame05Block0047[0]!
                    have h := of_decide_eq_true heavyFrame05Block0047_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0046_size_checked)] at h
                    exact h
                  ·
                    have he : b=47 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0047[255]!<recordKey false heavyFrame05Block0048[0]!
                    have h := of_decide_eq_true heavyFrame05Block0048_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0047_size_checked)] at h
                    exact h
                ·
                  by_cases h48_51 : b<49
                  ·
                    have he : b=48 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0048[255]!<recordKey false heavyFrame05Block0049[0]!
                    have h := of_decide_eq_true heavyFrame05Block0049_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0048_size_checked)] at h
                    exact h
                  ·
                    by_cases h49_51 : b<50
                    ·
                      have he : b=49 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0049[255]!<recordKey false heavyFrame05Block0050[0]!
                      have h := of_decide_eq_true heavyFrame05Block0050_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0049_size_checked)] at h
                      exact h
                    ·
                      have he : b=50 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0050[255]!<recordKey false heavyFrame05Block0051[0]!
                      have h := of_decide_eq_true heavyFrame05Block0051_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0050_size_checked)] at h
                      exact h
            ·
              by_cases h51_61 : b<56
              ·
                by_cases h51_56 : b<53
                ·
                  by_cases h51_53 : b<52
                  ·
                    have he : b=51 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0051[255]!<recordKey false heavyFrame05Block0052[0]!
                    have h := of_decide_eq_true heavyFrame05Block0052_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0051_size_checked)] at h
                    exact h
                  ·
                    have he : b=52 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0052[255]!<recordKey false heavyFrame05Block0053[0]!
                    have h := of_decide_eq_true heavyFrame05Block0053_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0052_size_checked)] at h
                    exact h
                ·
                  by_cases h53_56 : b<54
                  ·
                    have he : b=53 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0053[255]!<recordKey false heavyFrame05Block0054[0]!
                    have h := of_decide_eq_true heavyFrame05Block0054_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0053_size_checked)] at h
                    exact h
                  ·
                    by_cases h54_56 : b<55
                    ·
                      have he : b=54 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0054[255]!<recordKey false heavyFrame05Block0055[0]!
                      have h := of_decide_eq_true heavyFrame05Block0055_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0054_size_checked)] at h
                      exact h
                    ·
                      have he : b=55 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0055[255]!<recordKey false heavyFrame05Block0056[0]!
                      have h := of_decide_eq_true heavyFrame05Block0056_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0055_size_checked)] at h
                      exact h
              ·
                by_cases h56_61 : b<58
                ·
                  by_cases h56_58 : b<57
                  ·
                    have he : b=56 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0056[255]!<recordKey false heavyFrame05Block0057[0]!
                    have h := of_decide_eq_true heavyFrame05Block0057_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0056_size_checked)] at h
                    exact h
                  ·
                    have he : b=57 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0057[255]!<recordKey false heavyFrame05Block0058[0]!
                    have h := of_decide_eq_true heavyFrame05Block0058_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0057_size_checked)] at h
                    exact h
                ·
                  by_cases h58_61 : b<59
                  ·
                    have he : b=58 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0058[255]!<recordKey false heavyFrame05Block0059[0]!
                    have h := of_decide_eq_true heavyFrame05Block0059_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0058_size_checked)] at h
                    exact h
                  ·
                    by_cases h59_61 : b<60
                    ·
                      have he : b=59 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0059[255]!<recordKey false heavyFrame05Block0060[0]!
                      have h := of_decide_eq_true heavyFrame05Block0060_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0059_size_checked)] at h
                      exact h
                    ·
                      have he : b=60 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0060[255]!<recordKey false heavyFrame05Block0061[0]!
                      have h := of_decide_eq_true heavyFrame05Block0061_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0060_size_checked)] at h
                      exact h
          ·
            by_cases h61_82 : b<71
            ·
              by_cases h61_71 : b<66
              ·
                by_cases h61_66 : b<63
                ·
                  by_cases h61_63 : b<62
                  ·
                    have he : b=61 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0061[255]!<recordKey false heavyFrame05Block0062[0]!
                    have h := of_decide_eq_true heavyFrame05Block0062_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0061_size_checked)] at h
                    exact h
                  ·
                    have he : b=62 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0062[255]!<recordKey false heavyFrame05Block0063[0]!
                    have h := of_decide_eq_true heavyFrame05Block0063_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0062_size_checked)] at h
                    exact h
                ·
                  by_cases h63_66 : b<64
                  ·
                    have he : b=63 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0063[255]!<recordKey false heavyFrame05Block0064[0]!
                    have h := of_decide_eq_true heavyFrame05Block0064_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0063_size_checked)] at h
                    exact h
                  ·
                    by_cases h64_66 : b<65
                    ·
                      have he : b=64 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0064[255]!<recordKey false heavyFrame05Block0065[0]!
                      have h := of_decide_eq_true heavyFrame05Block0065_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0064_size_checked)] at h
                      exact h
                    ·
                      have he : b=65 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0065[255]!<recordKey false heavyFrame05Block0066[0]!
                      have h := of_decide_eq_true heavyFrame05Block0066_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0065_size_checked)] at h
                      exact h
              ·
                by_cases h66_71 : b<68
                ·
                  by_cases h66_68 : b<67
                  ·
                    have he : b=66 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0066[255]!<recordKey false heavyFrame05Block0067[0]!
                    have h := of_decide_eq_true heavyFrame05Block0067_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0066_size_checked)] at h
                    exact h
                  ·
                    have he : b=67 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0067[255]!<recordKey false heavyFrame05Block0068[0]!
                    have h := of_decide_eq_true heavyFrame05Block0068_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0067_size_checked)] at h
                    exact h
                ·
                  by_cases h68_71 : b<69
                  ·
                    have he : b=68 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0068[255]!<recordKey false heavyFrame05Block0069[0]!
                    have h := of_decide_eq_true heavyFrame05Block0069_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0068_size_checked)] at h
                    exact h
                  ·
                    by_cases h69_71 : b<70
                    ·
                      have he : b=69 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0069[255]!<recordKey false heavyFrame05Block0070[0]!
                      have h := of_decide_eq_true heavyFrame05Block0070_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0069_size_checked)] at h
                      exact h
                    ·
                      have he : b=70 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0070[255]!<recordKey false heavyFrame05Block0071[0]!
                      have h := of_decide_eq_true heavyFrame05Block0071_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0070_size_checked)] at h
                      exact h
            ·
              by_cases h71_82 : b<76
              ·
                by_cases h71_76 : b<73
                ·
                  by_cases h71_73 : b<72
                  ·
                    have he : b=71 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0071[255]!<recordKey false heavyFrame05Block0072[0]!
                    have h := of_decide_eq_true heavyFrame05Block0072_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0071_size_checked)] at h
                    exact h
                  ·
                    have he : b=72 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0072[255]!<recordKey false heavyFrame05Block0073[0]!
                    have h := of_decide_eq_true heavyFrame05Block0073_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0072_size_checked)] at h
                    exact h
                ·
                  by_cases h73_76 : b<74
                  ·
                    have he : b=73 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0073[255]!<recordKey false heavyFrame05Block0074[0]!
                    have h := of_decide_eq_true heavyFrame05Block0074_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0073_size_checked)] at h
                    exact h
                  ·
                    by_cases h74_76 : b<75
                    ·
                      have he : b=74 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0074[255]!<recordKey false heavyFrame05Block0075[0]!
                      have h := of_decide_eq_true heavyFrame05Block0075_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0074_size_checked)] at h
                      exact h
                    ·
                      have he : b=75 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0075[255]!<recordKey false heavyFrame05Block0076[0]!
                      have h := of_decide_eq_true heavyFrame05Block0076_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0075_size_checked)] at h
                      exact h
              ·
                by_cases h76_82 : b<79
                ·
                  by_cases h76_79 : b<77
                  ·
                    have he : b=76 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0076[255]!<recordKey false heavyFrame05Block0077[0]!
                    have h := of_decide_eq_true heavyFrame05Block0077_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0076_size_checked)] at h
                    exact h
                  ·
                    by_cases h77_79 : b<78
                    ·
                      have he : b=77 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0077[255]!<recordKey false heavyFrame05Block0078[0]!
                      have h := of_decide_eq_true heavyFrame05Block0078_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0077_size_checked)] at h
                      exact h
                    ·
                      have he : b=78 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0078[255]!<recordKey false heavyFrame05Block0079[0]!
                      have h := of_decide_eq_true heavyFrame05Block0079_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0078_size_checked)] at h
                      exact h
                ·
                  by_cases h79_82 : b<80
                  ·
                    have he : b=79 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0079[255]!<recordKey false heavyFrame05Block0080[0]!
                    have h := of_decide_eq_true heavyFrame05Block0080_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0079_size_checked)] at h
                    exact h
                  ·
                    by_cases h80_82 : b<81
                    ·
                      have he : b=80 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0080[255]!<recordKey false heavyFrame05Block0081[0]!
                      have h := of_decide_eq_true heavyFrame05Block0081_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0080_size_checked)] at h
                      exact h
                    ·
                      have he : b=81 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0081[255]!<recordKey false heavyFrame05Block0082[0]!
                      have h := of_decide_eq_true heavyFrame05Block0082_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0081_size_checked)] at h
                      exact h
      ·
        by_cases h82_165 : b<123
        ·
          by_cases h82_123 : b<102
          ·
            by_cases h82_102 : b<92
            ·
              by_cases h82_92 : b<87
              ·
                by_cases h82_87 : b<84
                ·
                  by_cases h82_84 : b<83
                  ·
                    have he : b=82 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0082[255]!<recordKey false heavyFrame05Block0083[0]!
                    have h := of_decide_eq_true heavyFrame05Block0083_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0082_size_checked)] at h
                    exact h
                  ·
                    have he : b=83 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0083[255]!<recordKey false heavyFrame05Block0084[0]!
                    have h := of_decide_eq_true heavyFrame05Block0084_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0083_size_checked)] at h
                    exact h
                ·
                  by_cases h84_87 : b<85
                  ·
                    have he : b=84 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0084[255]!<recordKey false heavyFrame05Block0085[0]!
                    have h := of_decide_eq_true heavyFrame05Block0085_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0084_size_checked)] at h
                    exact h
                  ·
                    by_cases h85_87 : b<86
                    ·
                      have he : b=85 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0085[255]!<recordKey false heavyFrame05Block0086[0]!
                      have h := of_decide_eq_true heavyFrame05Block0086_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0085_size_checked)] at h
                      exact h
                    ·
                      have he : b=86 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0086[255]!<recordKey false heavyFrame05Block0087[0]!
                      have h := of_decide_eq_true heavyFrame05Block0087_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0086_size_checked)] at h
                      exact h
              ·
                by_cases h87_92 : b<89
                ·
                  by_cases h87_89 : b<88
                  ·
                    have he : b=87 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0087[255]!<recordKey false heavyFrame05Block0088[0]!
                    have h := of_decide_eq_true heavyFrame05Block0088_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0087_size_checked)] at h
                    exact h
                  ·
                    have he : b=88 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0088[255]!<recordKey false heavyFrame05Block0089[0]!
                    have h := of_decide_eq_true heavyFrame05Block0089_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0088_size_checked)] at h
                    exact h
                ·
                  by_cases h89_92 : b<90
                  ·
                    have he : b=89 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0089[255]!<recordKey false heavyFrame05Block0090[0]!
                    have h := of_decide_eq_true heavyFrame05Block0090_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0089_size_checked)] at h
                    exact h
                  ·
                    by_cases h90_92 : b<91
                    ·
                      have he : b=90 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0090[255]!<recordKey false heavyFrame05Block0091[0]!
                      have h := of_decide_eq_true heavyFrame05Block0091_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0090_size_checked)] at h
                      exact h
                    ·
                      have he : b=91 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0091[255]!<recordKey false heavyFrame05Block0092[0]!
                      have h := of_decide_eq_true heavyFrame05Block0092_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0091_size_checked)] at h
                      exact h
            ·
              by_cases h92_102 : b<97
              ·
                by_cases h92_97 : b<94
                ·
                  by_cases h92_94 : b<93
                  ·
                    have he : b=92 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0092[255]!<recordKey false heavyFrame05Block0093[0]!
                    have h := of_decide_eq_true heavyFrame05Block0093_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0092_size_checked)] at h
                    exact h
                  ·
                    have he : b=93 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0093[255]!<recordKey false heavyFrame05Block0094[0]!
                    have h := of_decide_eq_true heavyFrame05Block0094_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0093_size_checked)] at h
                    exact h
                ·
                  by_cases h94_97 : b<95
                  ·
                    have he : b=94 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0094[255]!<recordKey false heavyFrame05Block0095[0]!
                    have h := of_decide_eq_true heavyFrame05Block0095_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0094_size_checked)] at h
                    exact h
                  ·
                    by_cases h95_97 : b<96
                    ·
                      have he : b=95 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0095[255]!<recordKey false heavyFrame05Block0096[0]!
                      have h := of_decide_eq_true heavyFrame05Block0096_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0095_size_checked)] at h
                      exact h
                    ·
                      have he : b=96 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0096[255]!<recordKey false heavyFrame05Block0097[0]!
                      have h := of_decide_eq_true heavyFrame05Block0097_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0096_size_checked)] at h
                      exact h
              ·
                by_cases h97_102 : b<99
                ·
                  by_cases h97_99 : b<98
                  ·
                    have he : b=97 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0097[255]!<recordKey false heavyFrame05Block0098[0]!
                    have h := of_decide_eq_true heavyFrame05Block0098_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0097_size_checked)] at h
                    exact h
                  ·
                    have he : b=98 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0098[255]!<recordKey false heavyFrame05Block0099[0]!
                    have h := of_decide_eq_true heavyFrame05Block0099_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0098_size_checked)] at h
                    exact h
                ·
                  by_cases h99_102 : b<100
                  ·
                    have he : b=99 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0099[255]!<recordKey false heavyFrame05Block0100[0]!
                    have h := of_decide_eq_true heavyFrame05Block0100_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0099_size_checked)] at h
                    exact h
                  ·
                    by_cases h100_102 : b<101
                    ·
                      have he : b=100 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0100[255]!<recordKey false heavyFrame05Block0101[0]!
                      have h := of_decide_eq_true heavyFrame05Block0101_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0100_size_checked)] at h
                      exact h
                    ·
                      have he : b=101 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0101[255]!<recordKey false heavyFrame05Block0102[0]!
                      have h := of_decide_eq_true heavyFrame05Block0102_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0101_size_checked)] at h
                      exact h
          ·
            by_cases h102_123 : b<112
            ·
              by_cases h102_112 : b<107
              ·
                by_cases h102_107 : b<104
                ·
                  by_cases h102_104 : b<103
                  ·
                    have he : b=102 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0102[255]!<recordKey false heavyFrame05Block0103[0]!
                    have h := of_decide_eq_true heavyFrame05Block0103_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0102_size_checked)] at h
                    exact h
                  ·
                    have he : b=103 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0103[255]!<recordKey false heavyFrame05Block0104[0]!
                    have h := of_decide_eq_true heavyFrame05Block0104_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0103_size_checked)] at h
                    exact h
                ·
                  by_cases h104_107 : b<105
                  ·
                    have he : b=104 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0104[255]!<recordKey false heavyFrame05Block0105[0]!
                    have h := of_decide_eq_true heavyFrame05Block0105_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0104_size_checked)] at h
                    exact h
                  ·
                    by_cases h105_107 : b<106
                    ·
                      have he : b=105 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0105[255]!<recordKey false heavyFrame05Block0106[0]!
                      have h := of_decide_eq_true heavyFrame05Block0106_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0105_size_checked)] at h
                      exact h
                    ·
                      have he : b=106 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0106[255]!<recordKey false heavyFrame05Block0107[0]!
                      have h := of_decide_eq_true heavyFrame05Block0107_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0106_size_checked)] at h
                      exact h
              ·
                by_cases h107_112 : b<109
                ·
                  by_cases h107_109 : b<108
                  ·
                    have he : b=107 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0107[255]!<recordKey false heavyFrame05Block0108[0]!
                    have h := of_decide_eq_true heavyFrame05Block0108_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0107_size_checked)] at h
                    exact h
                  ·
                    have he : b=108 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0108[255]!<recordKey false heavyFrame05Block0109[0]!
                    have h := of_decide_eq_true heavyFrame05Block0109_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0108_size_checked)] at h
                    exact h
                ·
                  by_cases h109_112 : b<110
                  ·
                    have he : b=109 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0109[255]!<recordKey false heavyFrame05Block0110[0]!
                    have h := of_decide_eq_true heavyFrame05Block0110_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0109_size_checked)] at h
                    exact h
                  ·
                    by_cases h110_112 : b<111
                    ·
                      have he : b=110 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0110[255]!<recordKey false heavyFrame05Block0111[0]!
                      have h := of_decide_eq_true heavyFrame05Block0111_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0110_size_checked)] at h
                      exact h
                    ·
                      have he : b=111 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0111[255]!<recordKey false heavyFrame05Block0112[0]!
                      have h := of_decide_eq_true heavyFrame05Block0112_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0111_size_checked)] at h
                      exact h
            ·
              by_cases h112_123 : b<117
              ·
                by_cases h112_117 : b<114
                ·
                  by_cases h112_114 : b<113
                  ·
                    have he : b=112 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0112[255]!<recordKey false heavyFrame05Block0113[0]!
                    have h := of_decide_eq_true heavyFrame05Block0113_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0112_size_checked)] at h
                    exact h
                  ·
                    have he : b=113 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0113[255]!<recordKey false heavyFrame05Block0114[0]!
                    have h := of_decide_eq_true heavyFrame05Block0114_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0113_size_checked)] at h
                    exact h
                ·
                  by_cases h114_117 : b<115
                  ·
                    have he : b=114 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0114[255]!<recordKey false heavyFrame05Block0115[0]!
                    have h := of_decide_eq_true heavyFrame05Block0115_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0114_size_checked)] at h
                    exact h
                  ·
                    by_cases h115_117 : b<116
                    ·
                      have he : b=115 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0115[255]!<recordKey false heavyFrame05Block0116[0]!
                      have h := of_decide_eq_true heavyFrame05Block0116_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0115_size_checked)] at h
                      exact h
                    ·
                      have he : b=116 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0116[255]!<recordKey false heavyFrame05Block0117[0]!
                      have h := of_decide_eq_true heavyFrame05Block0117_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0116_size_checked)] at h
                      exact h
              ·
                by_cases h117_123 : b<120
                ·
                  by_cases h117_120 : b<118
                  ·
                    have he : b=117 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0117[255]!<recordKey false heavyFrame05Block0118[0]!
                    have h := of_decide_eq_true heavyFrame05Block0118_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0117_size_checked)] at h
                    exact h
                  ·
                    by_cases h118_120 : b<119
                    ·
                      have he : b=118 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0118[255]!<recordKey false heavyFrame05Block0119[0]!
                      have h := of_decide_eq_true heavyFrame05Block0119_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0118_size_checked)] at h
                      exact h
                    ·
                      have he : b=119 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0119[255]!<recordKey false heavyFrame05Block0120[0]!
                      have h := of_decide_eq_true heavyFrame05Block0120_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0119_size_checked)] at h
                      exact h
                ·
                  by_cases h120_123 : b<121
                  ·
                    have he : b=120 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0120[255]!<recordKey false heavyFrame05Block0121[0]!
                    have h := of_decide_eq_true heavyFrame05Block0121_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0120_size_checked)] at h
                    exact h
                  ·
                    by_cases h121_123 : b<122
                    ·
                      have he : b=121 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0121[255]!<recordKey false heavyFrame05Block0122[0]!
                      have h := of_decide_eq_true heavyFrame05Block0122_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0121_size_checked)] at h
                      exact h
                    ·
                      have he : b=122 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0122[255]!<recordKey false heavyFrame05Block0123[0]!
                      have h := of_decide_eq_true heavyFrame05Block0123_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0122_size_checked)] at h
                      exact h
        ·
          by_cases h123_165 : b<144
          ·
            by_cases h123_144 : b<133
            ·
              by_cases h123_133 : b<128
              ·
                by_cases h123_128 : b<125
                ·
                  by_cases h123_125 : b<124
                  ·
                    have he : b=123 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0123[255]!<recordKey false heavyFrame05Block0124[0]!
                    have h := of_decide_eq_true heavyFrame05Block0124_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0123_size_checked)] at h
                    exact h
                  ·
                    have he : b=124 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0124[255]!<recordKey false heavyFrame05Block0125[0]!
                    have h := of_decide_eq_true heavyFrame05Block0125_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0124_size_checked)] at h
                    exact h
                ·
                  by_cases h125_128 : b<126
                  ·
                    have he : b=125 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0125[255]!<recordKey false heavyFrame05Block0126[0]!
                    have h := of_decide_eq_true heavyFrame05Block0126_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0125_size_checked)] at h
                    exact h
                  ·
                    by_cases h126_128 : b<127
                    ·
                      have he : b=126 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0126[255]!<recordKey false heavyFrame05Block0127[0]!
                      have h := of_decide_eq_true heavyFrame05Block0127_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0126_size_checked)] at h
                      exact h
                    ·
                      have he : b=127 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0127[255]!<recordKey false heavyFrame05Block0128[0]!
                      have h := of_decide_eq_true heavyFrame05Block0128_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0127_size_checked)] at h
                      exact h
              ·
                by_cases h128_133 : b<130
                ·
                  by_cases h128_130 : b<129
                  ·
                    have he : b=128 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0128[255]!<recordKey false heavyFrame05Block0129[0]!
                    have h := of_decide_eq_true heavyFrame05Block0129_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0128_size_checked)] at h
                    exact h
                  ·
                    have he : b=129 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0129[255]!<recordKey false heavyFrame05Block0130[0]!
                    have h := of_decide_eq_true heavyFrame05Block0130_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0129_size_checked)] at h
                    exact h
                ·
                  by_cases h130_133 : b<131
                  ·
                    have he : b=130 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0130[255]!<recordKey false heavyFrame05Block0131[0]!
                    have h := of_decide_eq_true heavyFrame05Block0131_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0130_size_checked)] at h
                    exact h
                  ·
                    by_cases h131_133 : b<132
                    ·
                      have he : b=131 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0131[255]!<recordKey false heavyFrame05Block0132[0]!
                      have h := of_decide_eq_true heavyFrame05Block0132_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0131_size_checked)] at h
                      exact h
                    ·
                      have he : b=132 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0132[255]!<recordKey false heavyFrame05Block0133[0]!
                      have h := of_decide_eq_true heavyFrame05Block0133_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0132_size_checked)] at h
                      exact h
            ·
              by_cases h133_144 : b<138
              ·
                by_cases h133_138 : b<135
                ·
                  by_cases h133_135 : b<134
                  ·
                    have he : b=133 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0133[255]!<recordKey false heavyFrame05Block0134[0]!
                    have h := of_decide_eq_true heavyFrame05Block0134_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0133_size_checked)] at h
                    exact h
                  ·
                    have he : b=134 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0134[255]!<recordKey false heavyFrame05Block0135[0]!
                    have h := of_decide_eq_true heavyFrame05Block0135_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0134_size_checked)] at h
                    exact h
                ·
                  by_cases h135_138 : b<136
                  ·
                    have he : b=135 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0135[255]!<recordKey false heavyFrame05Block0136[0]!
                    have h := of_decide_eq_true heavyFrame05Block0136_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0135_size_checked)] at h
                    exact h
                  ·
                    by_cases h136_138 : b<137
                    ·
                      have he : b=136 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0136[255]!<recordKey false heavyFrame05Block0137[0]!
                      have h := of_decide_eq_true heavyFrame05Block0137_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0136_size_checked)] at h
                      exact h
                    ·
                      have he : b=137 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0137[255]!<recordKey false heavyFrame05Block0138[0]!
                      have h := of_decide_eq_true heavyFrame05Block0138_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0137_size_checked)] at h
                      exact h
              ·
                by_cases h138_144 : b<141
                ·
                  by_cases h138_141 : b<139
                  ·
                    have he : b=138 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0138[255]!<recordKey false heavyFrame05Block0139[0]!
                    have h := of_decide_eq_true heavyFrame05Block0139_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0138_size_checked)] at h
                    exact h
                  ·
                    by_cases h139_141 : b<140
                    ·
                      have he : b=139 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0139[255]!<recordKey false heavyFrame05Block0140[0]!
                      have h := of_decide_eq_true heavyFrame05Block0140_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0139_size_checked)] at h
                      exact h
                    ·
                      have he : b=140 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0140[255]!<recordKey false heavyFrame05Block0141[0]!
                      have h := of_decide_eq_true heavyFrame05Block0141_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0140_size_checked)] at h
                      exact h
                ·
                  by_cases h141_144 : b<142
                  ·
                    have he : b=141 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0141[255]!<recordKey false heavyFrame05Block0142[0]!
                    have h := of_decide_eq_true heavyFrame05Block0142_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0141_size_checked)] at h
                    exact h
                  ·
                    by_cases h142_144 : b<143
                    ·
                      have he : b=142 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0142[255]!<recordKey false heavyFrame05Block0143[0]!
                      have h := of_decide_eq_true heavyFrame05Block0143_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0142_size_checked)] at h
                      exact h
                    ·
                      have he : b=143 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0143[255]!<recordKey false heavyFrame05Block0144[0]!
                      have h := of_decide_eq_true heavyFrame05Block0144_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0143_size_checked)] at h
                      exact h
          ·
            by_cases h144_165 : b<154
            ·
              by_cases h144_154 : b<149
              ·
                by_cases h144_149 : b<146
                ·
                  by_cases h144_146 : b<145
                  ·
                    have he : b=144 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0144[255]!<recordKey false heavyFrame05Block0145[0]!
                    have h := of_decide_eq_true heavyFrame05Block0145_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0144_size_checked)] at h
                    exact h
                  ·
                    have he : b=145 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0145[255]!<recordKey false heavyFrame05Block0146[0]!
                    have h := of_decide_eq_true heavyFrame05Block0146_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0145_size_checked)] at h
                    exact h
                ·
                  by_cases h146_149 : b<147
                  ·
                    have he : b=146 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0146[255]!<recordKey false heavyFrame05Block0147[0]!
                    have h := of_decide_eq_true heavyFrame05Block0147_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0146_size_checked)] at h
                    exact h
                  ·
                    by_cases h147_149 : b<148
                    ·
                      have he : b=147 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0147[255]!<recordKey false heavyFrame05Block0148[0]!
                      have h := of_decide_eq_true heavyFrame05Block0148_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0147_size_checked)] at h
                      exact h
                    ·
                      have he : b=148 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0148[255]!<recordKey false heavyFrame05Block0149[0]!
                      have h := of_decide_eq_true heavyFrame05Block0149_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0148_size_checked)] at h
                      exact h
              ·
                by_cases h149_154 : b<151
                ·
                  by_cases h149_151 : b<150
                  ·
                    have he : b=149 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0149[255]!<recordKey false heavyFrame05Block0150[0]!
                    have h := of_decide_eq_true heavyFrame05Block0150_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0149_size_checked)] at h
                    exact h
                  ·
                    have he : b=150 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0150[255]!<recordKey false heavyFrame05Block0151[0]!
                    have h := of_decide_eq_true heavyFrame05Block0151_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0150_size_checked)] at h
                    exact h
                ·
                  by_cases h151_154 : b<152
                  ·
                    have he : b=151 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0151[255]!<recordKey false heavyFrame05Block0152[0]!
                    have h := of_decide_eq_true heavyFrame05Block0152_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0151_size_checked)] at h
                    exact h
                  ·
                    by_cases h152_154 : b<153
                    ·
                      have he : b=152 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0152[255]!<recordKey false heavyFrame05Block0153[0]!
                      have h := of_decide_eq_true heavyFrame05Block0153_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0152_size_checked)] at h
                      exact h
                    ·
                      have he : b=153 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0153[255]!<recordKey false heavyFrame05Block0154[0]!
                      have h := of_decide_eq_true heavyFrame05Block0154_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0153_size_checked)] at h
                      exact h
            ·
              by_cases h154_165 : b<159
              ·
                by_cases h154_159 : b<156
                ·
                  by_cases h154_156 : b<155
                  ·
                    have he : b=154 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0154[255]!<recordKey false heavyFrame05Block0155[0]!
                    have h := of_decide_eq_true heavyFrame05Block0155_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0154_size_checked)] at h
                    exact h
                  ·
                    have he : b=155 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0155[255]!<recordKey false heavyFrame05Block0156[0]!
                    have h := of_decide_eq_true heavyFrame05Block0156_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0155_size_checked)] at h
                    exact h
                ·
                  by_cases h156_159 : b<157
                  ·
                    have he : b=156 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0156[255]!<recordKey false heavyFrame05Block0157[0]!
                    have h := of_decide_eq_true heavyFrame05Block0157_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0156_size_checked)] at h
                    exact h
                  ·
                    by_cases h157_159 : b<158
                    ·
                      have he : b=157 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0157[255]!<recordKey false heavyFrame05Block0158[0]!
                      have h := of_decide_eq_true heavyFrame05Block0158_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0157_size_checked)] at h
                      exact h
                    ·
                      have he : b=158 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0158[255]!<recordKey false heavyFrame05Block0159[0]!
                      have h := of_decide_eq_true heavyFrame05Block0159_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0158_size_checked)] at h
                      exact h
              ·
                by_cases h159_165 : b<162
                ·
                  by_cases h159_162 : b<160
                  ·
                    have he : b=159 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0159[255]!<recordKey false heavyFrame05Block0160[0]!
                    have h := of_decide_eq_true heavyFrame05Block0160_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0159_size_checked)] at h
                    exact h
                  ·
                    by_cases h160_162 : b<161
                    ·
                      have he : b=160 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0160[255]!<recordKey false heavyFrame05Block0161[0]!
                      have h := of_decide_eq_true heavyFrame05Block0161_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0160_size_checked)] at h
                      exact h
                    ·
                      have he : b=161 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0161[255]!<recordKey false heavyFrame05Block0162[0]!
                      have h := of_decide_eq_true heavyFrame05Block0162_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0161_size_checked)] at h
                      exact h
                ·
                  by_cases h162_165 : b<163
                  ·
                    have he : b=162 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0162[255]!<recordKey false heavyFrame05Block0163[0]!
                    have h := of_decide_eq_true heavyFrame05Block0163_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0162_size_checked)] at h
                    exact h
                  ·
                    by_cases h163_165 : b<164
                    ·
                      have he : b=163 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0163[255]!<recordKey false heavyFrame05Block0164[0]!
                      have h := of_decide_eq_true heavyFrame05Block0164_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0163_size_checked)] at h
                      exact h
                    ·
                      have he : b=164 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0164[255]!<recordKey false heavyFrame05Block0165[0]!
                      have h := of_decide_eq_true heavyFrame05Block0165_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0164_size_checked)] at h
                      exact h
    ·
      by_cases h165_331 : b<248
      ·
        by_cases h165_248 : b<206
        ·
          by_cases h165_206 : b<185
          ·
            by_cases h165_185 : b<175
            ·
              by_cases h165_175 : b<170
              ·
                by_cases h165_170 : b<167
                ·
                  by_cases h165_167 : b<166
                  ·
                    have he : b=165 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0165[255]!<recordKey false heavyFrame05Block0166[0]!
                    have h := of_decide_eq_true heavyFrame05Block0166_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0165_size_checked)] at h
                    exact h
                  ·
                    have he : b=166 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0166[255]!<recordKey false heavyFrame05Block0167[0]!
                    have h := of_decide_eq_true heavyFrame05Block0167_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0166_size_checked)] at h
                    exact h
                ·
                  by_cases h167_170 : b<168
                  ·
                    have he : b=167 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0167[255]!<recordKey false heavyFrame05Block0168[0]!
                    have h := of_decide_eq_true heavyFrame05Block0168_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0167_size_checked)] at h
                    exact h
                  ·
                    by_cases h168_170 : b<169
                    ·
                      have he : b=168 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0168[255]!<recordKey false heavyFrame05Block0169[0]!
                      have h := of_decide_eq_true heavyFrame05Block0169_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0168_size_checked)] at h
                      exact h
                    ·
                      have he : b=169 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0169[255]!<recordKey false heavyFrame05Block0170[0]!
                      have h := of_decide_eq_true heavyFrame05Block0170_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0169_size_checked)] at h
                      exact h
              ·
                by_cases h170_175 : b<172
                ·
                  by_cases h170_172 : b<171
                  ·
                    have he : b=170 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0170[255]!<recordKey false heavyFrame05Block0171[0]!
                    have h := of_decide_eq_true heavyFrame05Block0171_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0170_size_checked)] at h
                    exact h
                  ·
                    have he : b=171 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0171[255]!<recordKey false heavyFrame05Block0172[0]!
                    have h := of_decide_eq_true heavyFrame05Block0172_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0171_size_checked)] at h
                    exact h
                ·
                  by_cases h172_175 : b<173
                  ·
                    have he : b=172 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0172[255]!<recordKey false heavyFrame05Block0173[0]!
                    have h := of_decide_eq_true heavyFrame05Block0173_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0172_size_checked)] at h
                    exact h
                  ·
                    by_cases h173_175 : b<174
                    ·
                      have he : b=173 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0173[255]!<recordKey false heavyFrame05Block0174[0]!
                      have h := of_decide_eq_true heavyFrame05Block0174_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0173_size_checked)] at h
                      exact h
                    ·
                      have he : b=174 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0174[255]!<recordKey false heavyFrame05Block0175[0]!
                      have h := of_decide_eq_true heavyFrame05Block0175_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0174_size_checked)] at h
                      exact h
            ·
              by_cases h175_185 : b<180
              ·
                by_cases h175_180 : b<177
                ·
                  by_cases h175_177 : b<176
                  ·
                    have he : b=175 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0175[255]!<recordKey false heavyFrame05Block0176[0]!
                    have h := of_decide_eq_true heavyFrame05Block0176_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0175_size_checked)] at h
                    exact h
                  ·
                    have he : b=176 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0176[255]!<recordKey false heavyFrame05Block0177[0]!
                    have h := of_decide_eq_true heavyFrame05Block0177_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0176_size_checked)] at h
                    exact h
                ·
                  by_cases h177_180 : b<178
                  ·
                    have he : b=177 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0177[255]!<recordKey false heavyFrame05Block0178[0]!
                    have h := of_decide_eq_true heavyFrame05Block0178_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0177_size_checked)] at h
                    exact h
                  ·
                    by_cases h178_180 : b<179
                    ·
                      have he : b=178 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0178[255]!<recordKey false heavyFrame05Block0179[0]!
                      have h := of_decide_eq_true heavyFrame05Block0179_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0178_size_checked)] at h
                      exact h
                    ·
                      have he : b=179 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0179[255]!<recordKey false heavyFrame05Block0180[0]!
                      have h := of_decide_eq_true heavyFrame05Block0180_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0179_size_checked)] at h
                      exact h
              ·
                by_cases h180_185 : b<182
                ·
                  by_cases h180_182 : b<181
                  ·
                    have he : b=180 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0180[255]!<recordKey false heavyFrame05Block0181[0]!
                    have h := of_decide_eq_true heavyFrame05Block0181_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0180_size_checked)] at h
                    exact h
                  ·
                    have he : b=181 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0181[255]!<recordKey false heavyFrame05Block0182[0]!
                    have h := of_decide_eq_true heavyFrame05Block0182_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0181_size_checked)] at h
                    exact h
                ·
                  by_cases h182_185 : b<183
                  ·
                    have he : b=182 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0182[255]!<recordKey false heavyFrame05Block0183[0]!
                    have h := of_decide_eq_true heavyFrame05Block0183_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0182_size_checked)] at h
                    exact h
                  ·
                    by_cases h183_185 : b<184
                    ·
                      have he : b=183 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0183[255]!<recordKey false heavyFrame05Block0184[0]!
                      have h := of_decide_eq_true heavyFrame05Block0184_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0183_size_checked)] at h
                      exact h
                    ·
                      have he : b=184 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0184[255]!<recordKey false heavyFrame05Block0185[0]!
                      have h := of_decide_eq_true heavyFrame05Block0185_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0184_size_checked)] at h
                      exact h
          ·
            by_cases h185_206 : b<195
            ·
              by_cases h185_195 : b<190
              ·
                by_cases h185_190 : b<187
                ·
                  by_cases h185_187 : b<186
                  ·
                    have he : b=185 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0185[255]!<recordKey false heavyFrame05Block0186[0]!
                    have h := of_decide_eq_true heavyFrame05Block0186_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0185_size_checked)] at h
                    exact h
                  ·
                    have he : b=186 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0186[255]!<recordKey false heavyFrame05Block0187[0]!
                    have h := of_decide_eq_true heavyFrame05Block0187_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0186_size_checked)] at h
                    exact h
                ·
                  by_cases h187_190 : b<188
                  ·
                    have he : b=187 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0187[255]!<recordKey false heavyFrame05Block0188[0]!
                    have h := of_decide_eq_true heavyFrame05Block0188_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0187_size_checked)] at h
                    exact h
                  ·
                    by_cases h188_190 : b<189
                    ·
                      have he : b=188 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0188[255]!<recordKey false heavyFrame05Block0189[0]!
                      have h := of_decide_eq_true heavyFrame05Block0189_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0188_size_checked)] at h
                      exact h
                    ·
                      have he : b=189 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0189[255]!<recordKey false heavyFrame05Block0190[0]!
                      have h := of_decide_eq_true heavyFrame05Block0190_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0189_size_checked)] at h
                      exact h
              ·
                by_cases h190_195 : b<192
                ·
                  by_cases h190_192 : b<191
                  ·
                    have he : b=190 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0190[255]!<recordKey false heavyFrame05Block0191[0]!
                    have h := of_decide_eq_true heavyFrame05Block0191_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0190_size_checked)] at h
                    exact h
                  ·
                    have he : b=191 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0191[255]!<recordKey false heavyFrame05Block0192[0]!
                    have h := of_decide_eq_true heavyFrame05Block0192_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0191_size_checked)] at h
                    exact h
                ·
                  by_cases h192_195 : b<193
                  ·
                    have he : b=192 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0192[255]!<recordKey false heavyFrame05Block0193[0]!
                    have h := of_decide_eq_true heavyFrame05Block0193_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0192_size_checked)] at h
                    exact h
                  ·
                    by_cases h193_195 : b<194
                    ·
                      have he : b=193 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0193[255]!<recordKey false heavyFrame05Block0194[0]!
                      have h := of_decide_eq_true heavyFrame05Block0194_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0193_size_checked)] at h
                      exact h
                    ·
                      have he : b=194 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0194[255]!<recordKey false heavyFrame05Block0195[0]!
                      have h := of_decide_eq_true heavyFrame05Block0195_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0194_size_checked)] at h
                      exact h
            ·
              by_cases h195_206 : b<200
              ·
                by_cases h195_200 : b<197
                ·
                  by_cases h195_197 : b<196
                  ·
                    have he : b=195 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0195[255]!<recordKey false heavyFrame05Block0196[0]!
                    have h := of_decide_eq_true heavyFrame05Block0196_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0195_size_checked)] at h
                    exact h
                  ·
                    have he : b=196 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0196[255]!<recordKey false heavyFrame05Block0197[0]!
                    have h := of_decide_eq_true heavyFrame05Block0197_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0196_size_checked)] at h
                    exact h
                ·
                  by_cases h197_200 : b<198
                  ·
                    have he : b=197 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0197[255]!<recordKey false heavyFrame05Block0198[0]!
                    have h := of_decide_eq_true heavyFrame05Block0198_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0197_size_checked)] at h
                    exact h
                  ·
                    by_cases h198_200 : b<199
                    ·
                      have he : b=198 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0198[255]!<recordKey false heavyFrame05Block0199[0]!
                      have h := of_decide_eq_true heavyFrame05Block0199_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0198_size_checked)] at h
                      exact h
                    ·
                      have he : b=199 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0199[255]!<recordKey false heavyFrame05Block0200[0]!
                      have h := of_decide_eq_true heavyFrame05Block0200_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0199_size_checked)] at h
                      exact h
              ·
                by_cases h200_206 : b<203
                ·
                  by_cases h200_203 : b<201
                  ·
                    have he : b=200 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0200[255]!<recordKey false heavyFrame05Block0201[0]!
                    have h := of_decide_eq_true heavyFrame05Block0201_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0200_size_checked)] at h
                    exact h
                  ·
                    by_cases h201_203 : b<202
                    ·
                      have he : b=201 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0201[255]!<recordKey false heavyFrame05Block0202[0]!
                      have h := of_decide_eq_true heavyFrame05Block0202_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0201_size_checked)] at h
                      exact h
                    ·
                      have he : b=202 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0202[255]!<recordKey false heavyFrame05Block0203[0]!
                      have h := of_decide_eq_true heavyFrame05Block0203_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0202_size_checked)] at h
                      exact h
                ·
                  by_cases h203_206 : b<204
                  ·
                    have he : b=203 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0203[255]!<recordKey false heavyFrame05Block0204[0]!
                    have h := of_decide_eq_true heavyFrame05Block0204_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0203_size_checked)] at h
                    exact h
                  ·
                    by_cases h204_206 : b<205
                    ·
                      have he : b=204 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0204[255]!<recordKey false heavyFrame05Block0205[0]!
                      have h := of_decide_eq_true heavyFrame05Block0205_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0204_size_checked)] at h
                      exact h
                    ·
                      have he : b=205 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0205[255]!<recordKey false heavyFrame05Block0206[0]!
                      have h := of_decide_eq_true heavyFrame05Block0206_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0205_size_checked)] at h
                      exact h
        ·
          by_cases h206_248 : b<227
          ·
            by_cases h206_227 : b<216
            ·
              by_cases h206_216 : b<211
              ·
                by_cases h206_211 : b<208
                ·
                  by_cases h206_208 : b<207
                  ·
                    have he : b=206 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0206[255]!<recordKey false heavyFrame05Block0207[0]!
                    have h := of_decide_eq_true heavyFrame05Block0207_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0206_size_checked)] at h
                    exact h
                  ·
                    have he : b=207 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0207[255]!<recordKey false heavyFrame05Block0208[0]!
                    have h := of_decide_eq_true heavyFrame05Block0208_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0207_size_checked)] at h
                    exact h
                ·
                  by_cases h208_211 : b<209
                  ·
                    have he : b=208 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0208[255]!<recordKey false heavyFrame05Block0209[0]!
                    have h := of_decide_eq_true heavyFrame05Block0209_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0208_size_checked)] at h
                    exact h
                  ·
                    by_cases h209_211 : b<210
                    ·
                      have he : b=209 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0209[255]!<recordKey false heavyFrame05Block0210[0]!
                      have h := of_decide_eq_true heavyFrame05Block0210_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0209_size_checked)] at h
                      exact h
                    ·
                      have he : b=210 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0210[255]!<recordKey false heavyFrame05Block0211[0]!
                      have h := of_decide_eq_true heavyFrame05Block0211_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0210_size_checked)] at h
                      exact h
              ·
                by_cases h211_216 : b<213
                ·
                  by_cases h211_213 : b<212
                  ·
                    have he : b=211 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0211[255]!<recordKey false heavyFrame05Block0212[0]!
                    have h := of_decide_eq_true heavyFrame05Block0212_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0211_size_checked)] at h
                    exact h
                  ·
                    have he : b=212 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0212[255]!<recordKey false heavyFrame05Block0213[0]!
                    have h := of_decide_eq_true heavyFrame05Block0213_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0212_size_checked)] at h
                    exact h
                ·
                  by_cases h213_216 : b<214
                  ·
                    have he : b=213 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0213[255]!<recordKey false heavyFrame05Block0214[0]!
                    have h := of_decide_eq_true heavyFrame05Block0214_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0213_size_checked)] at h
                    exact h
                  ·
                    by_cases h214_216 : b<215
                    ·
                      have he : b=214 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0214[255]!<recordKey false heavyFrame05Block0215[0]!
                      have h := of_decide_eq_true heavyFrame05Block0215_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0214_size_checked)] at h
                      exact h
                    ·
                      have he : b=215 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0215[255]!<recordKey false heavyFrame05Block0216[0]!
                      have h := of_decide_eq_true heavyFrame05Block0216_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0215_size_checked)] at h
                      exact h
            ·
              by_cases h216_227 : b<221
              ·
                by_cases h216_221 : b<218
                ·
                  by_cases h216_218 : b<217
                  ·
                    have he : b=216 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0216[255]!<recordKey false heavyFrame05Block0217[0]!
                    have h := of_decide_eq_true heavyFrame05Block0217_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0216_size_checked)] at h
                    exact h
                  ·
                    have he : b=217 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0217[255]!<recordKey false heavyFrame05Block0218[0]!
                    have h := of_decide_eq_true heavyFrame05Block0218_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0217_size_checked)] at h
                    exact h
                ·
                  by_cases h218_221 : b<219
                  ·
                    have he : b=218 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0218[255]!<recordKey false heavyFrame05Block0219[0]!
                    have h := of_decide_eq_true heavyFrame05Block0219_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0218_size_checked)] at h
                    exact h
                  ·
                    by_cases h219_221 : b<220
                    ·
                      have he : b=219 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0219[255]!<recordKey false heavyFrame05Block0220[0]!
                      have h := of_decide_eq_true heavyFrame05Block0220_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0219_size_checked)] at h
                      exact h
                    ·
                      have he : b=220 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0220[255]!<recordKey false heavyFrame05Block0221[0]!
                      have h := of_decide_eq_true heavyFrame05Block0221_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0220_size_checked)] at h
                      exact h
              ·
                by_cases h221_227 : b<224
                ·
                  by_cases h221_224 : b<222
                  ·
                    have he : b=221 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0221[255]!<recordKey false heavyFrame05Block0222[0]!
                    have h := of_decide_eq_true heavyFrame05Block0222_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0221_size_checked)] at h
                    exact h
                  ·
                    by_cases h222_224 : b<223
                    ·
                      have he : b=222 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0222[255]!<recordKey false heavyFrame05Block0223[0]!
                      have h := of_decide_eq_true heavyFrame05Block0223_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0222_size_checked)] at h
                      exact h
                    ·
                      have he : b=223 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0223[255]!<recordKey false heavyFrame05Block0224[0]!
                      have h := of_decide_eq_true heavyFrame05Block0224_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0223_size_checked)] at h
                      exact h
                ·
                  by_cases h224_227 : b<225
                  ·
                    have he : b=224 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0224[255]!<recordKey false heavyFrame05Block0225[0]!
                    have h := of_decide_eq_true heavyFrame05Block0225_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0224_size_checked)] at h
                    exact h
                  ·
                    by_cases h225_227 : b<226
                    ·
                      have he : b=225 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0225[255]!<recordKey false heavyFrame05Block0226[0]!
                      have h := of_decide_eq_true heavyFrame05Block0226_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0225_size_checked)] at h
                      exact h
                    ·
                      have he : b=226 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0226[255]!<recordKey false heavyFrame05Block0227[0]!
                      have h := of_decide_eq_true heavyFrame05Block0227_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0226_size_checked)] at h
                      exact h
          ·
            by_cases h227_248 : b<237
            ·
              by_cases h227_237 : b<232
              ·
                by_cases h227_232 : b<229
                ·
                  by_cases h227_229 : b<228
                  ·
                    have he : b=227 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0227[255]!<recordKey false heavyFrame05Block0228[0]!
                    have h := of_decide_eq_true heavyFrame05Block0228_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0227_size_checked)] at h
                    exact h
                  ·
                    have he : b=228 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0228[255]!<recordKey false heavyFrame05Block0229[0]!
                    have h := of_decide_eq_true heavyFrame05Block0229_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0228_size_checked)] at h
                    exact h
                ·
                  by_cases h229_232 : b<230
                  ·
                    have he : b=229 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0229[255]!<recordKey false heavyFrame05Block0230[0]!
                    have h := of_decide_eq_true heavyFrame05Block0230_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0229_size_checked)] at h
                    exact h
                  ·
                    by_cases h230_232 : b<231
                    ·
                      have he : b=230 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0230[255]!<recordKey false heavyFrame05Block0231[0]!
                      have h := of_decide_eq_true heavyFrame05Block0231_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0230_size_checked)] at h
                      exact h
                    ·
                      have he : b=231 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0231[255]!<recordKey false heavyFrame05Block0232[0]!
                      have h := of_decide_eq_true heavyFrame05Block0232_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0231_size_checked)] at h
                      exact h
              ·
                by_cases h232_237 : b<234
                ·
                  by_cases h232_234 : b<233
                  ·
                    have he : b=232 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0232[255]!<recordKey false heavyFrame05Block0233[0]!
                    have h := of_decide_eq_true heavyFrame05Block0233_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0232_size_checked)] at h
                    exact h
                  ·
                    have he : b=233 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0233[255]!<recordKey false heavyFrame05Block0234[0]!
                    have h := of_decide_eq_true heavyFrame05Block0234_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0233_size_checked)] at h
                    exact h
                ·
                  by_cases h234_237 : b<235
                  ·
                    have he : b=234 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0234[255]!<recordKey false heavyFrame05Block0235[0]!
                    have h := of_decide_eq_true heavyFrame05Block0235_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0234_size_checked)] at h
                    exact h
                  ·
                    by_cases h235_237 : b<236
                    ·
                      have he : b=235 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0235[255]!<recordKey false heavyFrame05Block0236[0]!
                      have h := of_decide_eq_true heavyFrame05Block0236_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0235_size_checked)] at h
                      exact h
                    ·
                      have he : b=236 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0236[255]!<recordKey false heavyFrame05Block0237[0]!
                      have h := of_decide_eq_true heavyFrame05Block0237_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0236_size_checked)] at h
                      exact h
            ·
              by_cases h237_248 : b<242
              ·
                by_cases h237_242 : b<239
                ·
                  by_cases h237_239 : b<238
                  ·
                    have he : b=237 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0237[255]!<recordKey false heavyFrame05Block0238[0]!
                    have h := of_decide_eq_true heavyFrame05Block0238_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0237_size_checked)] at h
                    exact h
                  ·
                    have he : b=238 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0238[255]!<recordKey false heavyFrame05Block0239[0]!
                    have h := of_decide_eq_true heavyFrame05Block0239_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0238_size_checked)] at h
                    exact h
                ·
                  by_cases h239_242 : b<240
                  ·
                    have he : b=239 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0239[255]!<recordKey false heavyFrame05Block0240[0]!
                    have h := of_decide_eq_true heavyFrame05Block0240_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0239_size_checked)] at h
                    exact h
                  ·
                    by_cases h240_242 : b<241
                    ·
                      have he : b=240 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0240[255]!<recordKey false heavyFrame05Block0241[0]!
                      have h := of_decide_eq_true heavyFrame05Block0241_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0240_size_checked)] at h
                      exact h
                    ·
                      have he : b=241 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0241[255]!<recordKey false heavyFrame05Block0242[0]!
                      have h := of_decide_eq_true heavyFrame05Block0242_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0241_size_checked)] at h
                      exact h
              ·
                by_cases h242_248 : b<245
                ·
                  by_cases h242_245 : b<243
                  ·
                    have he : b=242 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0242[255]!<recordKey false heavyFrame05Block0243[0]!
                    have h := of_decide_eq_true heavyFrame05Block0243_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0242_size_checked)] at h
                    exact h
                  ·
                    by_cases h243_245 : b<244
                    ·
                      have he : b=243 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0243[255]!<recordKey false heavyFrame05Block0244[0]!
                      have h := of_decide_eq_true heavyFrame05Block0244_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0243_size_checked)] at h
                      exact h
                    ·
                      have he : b=244 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0244[255]!<recordKey false heavyFrame05Block0245[0]!
                      have h := of_decide_eq_true heavyFrame05Block0245_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0244_size_checked)] at h
                      exact h
                ·
                  by_cases h245_248 : b<246
                  ·
                    have he : b=245 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0245[255]!<recordKey false heavyFrame05Block0246[0]!
                    have h := of_decide_eq_true heavyFrame05Block0246_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0245_size_checked)] at h
                    exact h
                  ·
                    by_cases h246_248 : b<247
                    ·
                      have he : b=246 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0246[255]!<recordKey false heavyFrame05Block0247[0]!
                      have h := of_decide_eq_true heavyFrame05Block0247_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0246_size_checked)] at h
                      exact h
                    ·
                      have he : b=247 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0247[255]!<recordKey false heavyFrame05Block0248[0]!
                      have h := of_decide_eq_true heavyFrame05Block0248_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0247_size_checked)] at h
                      exact h
      ·
        by_cases h248_331 : b<289
        ·
          by_cases h248_289 : b<268
          ·
            by_cases h248_268 : b<258
            ·
              by_cases h248_258 : b<253
              ·
                by_cases h248_253 : b<250
                ·
                  by_cases h248_250 : b<249
                  ·
                    have he : b=248 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0248[255]!<recordKey false heavyFrame05Block0249[0]!
                    have h := of_decide_eq_true heavyFrame05Block0249_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0248_size_checked)] at h
                    exact h
                  ·
                    have he : b=249 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0249[255]!<recordKey false heavyFrame05Block0250[0]!
                    have h := of_decide_eq_true heavyFrame05Block0250_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0249_size_checked)] at h
                    exact h
                ·
                  by_cases h250_253 : b<251
                  ·
                    have he : b=250 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0250[255]!<recordKey false heavyFrame05Block0251[0]!
                    have h := of_decide_eq_true heavyFrame05Block0251_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0250_size_checked)] at h
                    exact h
                  ·
                    by_cases h251_253 : b<252
                    ·
                      have he : b=251 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0251[255]!<recordKey false heavyFrame05Block0252[0]!
                      have h := of_decide_eq_true heavyFrame05Block0252_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0251_size_checked)] at h
                      exact h
                    ·
                      have he : b=252 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0252[255]!<recordKey false heavyFrame05Block0253[0]!
                      have h := of_decide_eq_true heavyFrame05Block0253_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0252_size_checked)] at h
                      exact h
              ·
                by_cases h253_258 : b<255
                ·
                  by_cases h253_255 : b<254
                  ·
                    have he : b=253 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0253[255]!<recordKey false heavyFrame05Block0254[0]!
                    have h := of_decide_eq_true heavyFrame05Block0254_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0253_size_checked)] at h
                    exact h
                  ·
                    have he : b=254 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0254[255]!<recordKey false heavyFrame05Block0255[0]!
                    have h := of_decide_eq_true heavyFrame05Block0255_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0254_size_checked)] at h
                    exact h
                ·
                  by_cases h255_258 : b<256
                  ·
                    have he : b=255 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0255[255]!<recordKey false heavyFrame05Block0256[0]!
                    have h := of_decide_eq_true heavyFrame05Block0256_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0255_size_checked)] at h
                    exact h
                  ·
                    by_cases h256_258 : b<257
                    ·
                      have he : b=256 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0256[255]!<recordKey false heavyFrame05Block0257[0]!
                      have h := of_decide_eq_true heavyFrame05Block0257_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0256_size_checked)] at h
                      exact h
                    ·
                      have he : b=257 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0257[255]!<recordKey false heavyFrame05Block0258[0]!
                      have h := of_decide_eq_true heavyFrame05Block0258_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0257_size_checked)] at h
                      exact h
            ·
              by_cases h258_268 : b<263
              ·
                by_cases h258_263 : b<260
                ·
                  by_cases h258_260 : b<259
                  ·
                    have he : b=258 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0258[255]!<recordKey false heavyFrame05Block0259[0]!
                    have h := of_decide_eq_true heavyFrame05Block0259_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0258_size_checked)] at h
                    exact h
                  ·
                    have he : b=259 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0259[255]!<recordKey false heavyFrame05Block0260[0]!
                    have h := of_decide_eq_true heavyFrame05Block0260_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0259_size_checked)] at h
                    exact h
                ·
                  by_cases h260_263 : b<261
                  ·
                    have he : b=260 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0260[255]!<recordKey false heavyFrame05Block0261[0]!
                    have h := of_decide_eq_true heavyFrame05Block0261_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0260_size_checked)] at h
                    exact h
                  ·
                    by_cases h261_263 : b<262
                    ·
                      have he : b=261 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0261[255]!<recordKey false heavyFrame05Block0262[0]!
                      have h := of_decide_eq_true heavyFrame05Block0262_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0261_size_checked)] at h
                      exact h
                    ·
                      have he : b=262 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0262[255]!<recordKey false heavyFrame05Block0263[0]!
                      have h := of_decide_eq_true heavyFrame05Block0263_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0262_size_checked)] at h
                      exact h
              ·
                by_cases h263_268 : b<265
                ·
                  by_cases h263_265 : b<264
                  ·
                    have he : b=263 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0263[255]!<recordKey false heavyFrame05Block0264[0]!
                    have h := of_decide_eq_true heavyFrame05Block0264_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0263_size_checked)] at h
                    exact h
                  ·
                    have he : b=264 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0264[255]!<recordKey false heavyFrame05Block0265[0]!
                    have h := of_decide_eq_true heavyFrame05Block0265_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0264_size_checked)] at h
                    exact h
                ·
                  by_cases h265_268 : b<266
                  ·
                    have he : b=265 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0265[255]!<recordKey false heavyFrame05Block0266[0]!
                    have h := of_decide_eq_true heavyFrame05Block0266_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0265_size_checked)] at h
                    exact h
                  ·
                    by_cases h266_268 : b<267
                    ·
                      have he : b=266 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0266[255]!<recordKey false heavyFrame05Block0267[0]!
                      have h := of_decide_eq_true heavyFrame05Block0267_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0266_size_checked)] at h
                      exact h
                    ·
                      have he : b=267 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0267[255]!<recordKey false heavyFrame05Block0268[0]!
                      have h := of_decide_eq_true heavyFrame05Block0268_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0267_size_checked)] at h
                      exact h
          ·
            by_cases h268_289 : b<278
            ·
              by_cases h268_278 : b<273
              ·
                by_cases h268_273 : b<270
                ·
                  by_cases h268_270 : b<269
                  ·
                    have he : b=268 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0268[255]!<recordKey false heavyFrame05Block0269[0]!
                    have h := of_decide_eq_true heavyFrame05Block0269_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0268_size_checked)] at h
                    exact h
                  ·
                    have he : b=269 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0269[255]!<recordKey false heavyFrame05Block0270[0]!
                    have h := of_decide_eq_true heavyFrame05Block0270_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0269_size_checked)] at h
                    exact h
                ·
                  by_cases h270_273 : b<271
                  ·
                    have he : b=270 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0270[255]!<recordKey false heavyFrame05Block0271[0]!
                    have h := of_decide_eq_true heavyFrame05Block0271_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0270_size_checked)] at h
                    exact h
                  ·
                    by_cases h271_273 : b<272
                    ·
                      have he : b=271 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0271[255]!<recordKey false heavyFrame05Block0272[0]!
                      have h := of_decide_eq_true heavyFrame05Block0272_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0271_size_checked)] at h
                      exact h
                    ·
                      have he : b=272 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0272[255]!<recordKey false heavyFrame05Block0273[0]!
                      have h := of_decide_eq_true heavyFrame05Block0273_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0272_size_checked)] at h
                      exact h
              ·
                by_cases h273_278 : b<275
                ·
                  by_cases h273_275 : b<274
                  ·
                    have he : b=273 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0273[255]!<recordKey false heavyFrame05Block0274[0]!
                    have h := of_decide_eq_true heavyFrame05Block0274_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0273_size_checked)] at h
                    exact h
                  ·
                    have he : b=274 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0274[255]!<recordKey false heavyFrame05Block0275[0]!
                    have h := of_decide_eq_true heavyFrame05Block0275_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0274_size_checked)] at h
                    exact h
                ·
                  by_cases h275_278 : b<276
                  ·
                    have he : b=275 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0275[255]!<recordKey false heavyFrame05Block0276[0]!
                    have h := of_decide_eq_true heavyFrame05Block0276_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0275_size_checked)] at h
                    exact h
                  ·
                    by_cases h276_278 : b<277
                    ·
                      have he : b=276 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0276[255]!<recordKey false heavyFrame05Block0277[0]!
                      have h := of_decide_eq_true heavyFrame05Block0277_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0276_size_checked)] at h
                      exact h
                    ·
                      have he : b=277 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0277[255]!<recordKey false heavyFrame05Block0278[0]!
                      have h := of_decide_eq_true heavyFrame05Block0278_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0277_size_checked)] at h
                      exact h
            ·
              by_cases h278_289 : b<283
              ·
                by_cases h278_283 : b<280
                ·
                  by_cases h278_280 : b<279
                  ·
                    have he : b=278 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0278[255]!<recordKey false heavyFrame05Block0279[0]!
                    have h := of_decide_eq_true heavyFrame05Block0279_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0278_size_checked)] at h
                    exact h
                  ·
                    have he : b=279 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0279[255]!<recordKey false heavyFrame05Block0280[0]!
                    have h := of_decide_eq_true heavyFrame05Block0280_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0279_size_checked)] at h
                    exact h
                ·
                  by_cases h280_283 : b<281
                  ·
                    have he : b=280 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0280[255]!<recordKey false heavyFrame05Block0281[0]!
                    have h := of_decide_eq_true heavyFrame05Block0281_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0280_size_checked)] at h
                    exact h
                  ·
                    by_cases h281_283 : b<282
                    ·
                      have he : b=281 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0281[255]!<recordKey false heavyFrame05Block0282[0]!
                      have h := of_decide_eq_true heavyFrame05Block0282_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0281_size_checked)] at h
                      exact h
                    ·
                      have he : b=282 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0282[255]!<recordKey false heavyFrame05Block0283[0]!
                      have h := of_decide_eq_true heavyFrame05Block0283_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0282_size_checked)] at h
                      exact h
              ·
                by_cases h283_289 : b<286
                ·
                  by_cases h283_286 : b<284
                  ·
                    have he : b=283 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0283[255]!<recordKey false heavyFrame05Block0284[0]!
                    have h := of_decide_eq_true heavyFrame05Block0284_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0283_size_checked)] at h
                    exact h
                  ·
                    by_cases h284_286 : b<285
                    ·
                      have he : b=284 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0284[255]!<recordKey false heavyFrame05Block0285[0]!
                      have h := of_decide_eq_true heavyFrame05Block0285_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0284_size_checked)] at h
                      exact h
                    ·
                      have he : b=285 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0285[255]!<recordKey false heavyFrame05Block0286[0]!
                      have h := of_decide_eq_true heavyFrame05Block0286_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0285_size_checked)] at h
                      exact h
                ·
                  by_cases h286_289 : b<287
                  ·
                    have he : b=286 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0286[255]!<recordKey false heavyFrame05Block0287[0]!
                    have h := of_decide_eq_true heavyFrame05Block0287_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0286_size_checked)] at h
                    exact h
                  ·
                    by_cases h287_289 : b<288
                    ·
                      have he : b=287 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0287[255]!<recordKey false heavyFrame05Block0288[0]!
                      have h := of_decide_eq_true heavyFrame05Block0288_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0287_size_checked)] at h
                      exact h
                    ·
                      have he : b=288 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0288[255]!<recordKey false heavyFrame05Block0289[0]!
                      have h := of_decide_eq_true heavyFrame05Block0289_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0288_size_checked)] at h
                      exact h
        ·
          by_cases h289_331 : b<310
          ·
            by_cases h289_310 : b<299
            ·
              by_cases h289_299 : b<294
              ·
                by_cases h289_294 : b<291
                ·
                  by_cases h289_291 : b<290
                  ·
                    have he : b=289 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0289[255]!<recordKey false heavyFrame05Block0290[0]!
                    have h := of_decide_eq_true heavyFrame05Block0290_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0289_size_checked)] at h
                    exact h
                  ·
                    have he : b=290 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0290[255]!<recordKey false heavyFrame05Block0291[0]!
                    have h := of_decide_eq_true heavyFrame05Block0291_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0290_size_checked)] at h
                    exact h
                ·
                  by_cases h291_294 : b<292
                  ·
                    have he : b=291 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0291[255]!<recordKey false heavyFrame05Block0292[0]!
                    have h := of_decide_eq_true heavyFrame05Block0292_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0291_size_checked)] at h
                    exact h
                  ·
                    by_cases h292_294 : b<293
                    ·
                      have he : b=292 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0292[255]!<recordKey false heavyFrame05Block0293[0]!
                      have h := of_decide_eq_true heavyFrame05Block0293_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0292_size_checked)] at h
                      exact h
                    ·
                      have he : b=293 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0293[255]!<recordKey false heavyFrame05Block0294[0]!
                      have h := of_decide_eq_true heavyFrame05Block0294_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0293_size_checked)] at h
                      exact h
              ·
                by_cases h294_299 : b<296
                ·
                  by_cases h294_296 : b<295
                  ·
                    have he : b=294 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0294[255]!<recordKey false heavyFrame05Block0295[0]!
                    have h := of_decide_eq_true heavyFrame05Block0295_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0294_size_checked)] at h
                    exact h
                  ·
                    have he : b=295 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0295[255]!<recordKey false heavyFrame05Block0296[0]!
                    have h := of_decide_eq_true heavyFrame05Block0296_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0295_size_checked)] at h
                    exact h
                ·
                  by_cases h296_299 : b<297
                  ·
                    have he : b=296 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0296[255]!<recordKey false heavyFrame05Block0297[0]!
                    have h := of_decide_eq_true heavyFrame05Block0297_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0296_size_checked)] at h
                    exact h
                  ·
                    by_cases h297_299 : b<298
                    ·
                      have he : b=297 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0297[255]!<recordKey false heavyFrame05Block0298[0]!
                      have h := of_decide_eq_true heavyFrame05Block0298_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0297_size_checked)] at h
                      exact h
                    ·
                      have he : b=298 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0298[255]!<recordKey false heavyFrame05Block0299[0]!
                      have h := of_decide_eq_true heavyFrame05Block0299_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0298_size_checked)] at h
                      exact h
            ·
              by_cases h299_310 : b<304
              ·
                by_cases h299_304 : b<301
                ·
                  by_cases h299_301 : b<300
                  ·
                    have he : b=299 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0299[255]!<recordKey false heavyFrame05Block0300[0]!
                    have h := of_decide_eq_true heavyFrame05Block0300_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0299_size_checked)] at h
                    exact h
                  ·
                    have he : b=300 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0300[255]!<recordKey false heavyFrame05Block0301[0]!
                    have h := of_decide_eq_true heavyFrame05Block0301_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0300_size_checked)] at h
                    exact h
                ·
                  by_cases h301_304 : b<302
                  ·
                    have he : b=301 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0301[255]!<recordKey false heavyFrame05Block0302[0]!
                    have h := of_decide_eq_true heavyFrame05Block0302_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0301_size_checked)] at h
                    exact h
                  ·
                    by_cases h302_304 : b<303
                    ·
                      have he : b=302 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0302[255]!<recordKey false heavyFrame05Block0303[0]!
                      have h := of_decide_eq_true heavyFrame05Block0303_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0302_size_checked)] at h
                      exact h
                    ·
                      have he : b=303 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0303[255]!<recordKey false heavyFrame05Block0304[0]!
                      have h := of_decide_eq_true heavyFrame05Block0304_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0303_size_checked)] at h
                      exact h
              ·
                by_cases h304_310 : b<307
                ·
                  by_cases h304_307 : b<305
                  ·
                    have he : b=304 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0304[255]!<recordKey false heavyFrame05Block0305[0]!
                    have h := of_decide_eq_true heavyFrame05Block0305_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0304_size_checked)] at h
                    exact h
                  ·
                    by_cases h305_307 : b<306
                    ·
                      have he : b=305 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0305[255]!<recordKey false heavyFrame05Block0306[0]!
                      have h := of_decide_eq_true heavyFrame05Block0306_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0305_size_checked)] at h
                      exact h
                    ·
                      have he : b=306 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0306[255]!<recordKey false heavyFrame05Block0307[0]!
                      have h := of_decide_eq_true heavyFrame05Block0307_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0306_size_checked)] at h
                      exact h
                ·
                  by_cases h307_310 : b<308
                  ·
                    have he : b=307 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0307[255]!<recordKey false heavyFrame05Block0308[0]!
                    have h := of_decide_eq_true heavyFrame05Block0308_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0307_size_checked)] at h
                    exact h
                  ·
                    by_cases h308_310 : b<309
                    ·
                      have he : b=308 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0308[255]!<recordKey false heavyFrame05Block0309[0]!
                      have h := of_decide_eq_true heavyFrame05Block0309_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0308_size_checked)] at h
                      exact h
                    ·
                      have he : b=309 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0309[255]!<recordKey false heavyFrame05Block0310[0]!
                      have h := of_decide_eq_true heavyFrame05Block0310_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0309_size_checked)] at h
                      exact h
          ·
            by_cases h310_331 : b<320
            ·
              by_cases h310_320 : b<315
              ·
                by_cases h310_315 : b<312
                ·
                  by_cases h310_312 : b<311
                  ·
                    have he : b=310 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0310[255]!<recordKey false heavyFrame05Block0311[0]!
                    have h := of_decide_eq_true heavyFrame05Block0311_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0310_size_checked)] at h
                    exact h
                  ·
                    have he : b=311 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0311[255]!<recordKey false heavyFrame05Block0312[0]!
                    have h := of_decide_eq_true heavyFrame05Block0312_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0311_size_checked)] at h
                    exact h
                ·
                  by_cases h312_315 : b<313
                  ·
                    have he : b=312 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0312[255]!<recordKey false heavyFrame05Block0313[0]!
                    have h := of_decide_eq_true heavyFrame05Block0313_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0312_size_checked)] at h
                    exact h
                  ·
                    by_cases h313_315 : b<314
                    ·
                      have he : b=313 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0313[255]!<recordKey false heavyFrame05Block0314[0]!
                      have h := of_decide_eq_true heavyFrame05Block0314_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0313_size_checked)] at h
                      exact h
                    ·
                      have he : b=314 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0314[255]!<recordKey false heavyFrame05Block0315[0]!
                      have h := of_decide_eq_true heavyFrame05Block0315_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0314_size_checked)] at h
                      exact h
              ·
                by_cases h315_320 : b<317
                ·
                  by_cases h315_317 : b<316
                  ·
                    have he : b=315 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0315[255]!<recordKey false heavyFrame05Block0316[0]!
                    have h := of_decide_eq_true heavyFrame05Block0316_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0315_size_checked)] at h
                    exact h
                  ·
                    have he : b=316 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0316[255]!<recordKey false heavyFrame05Block0317[0]!
                    have h := of_decide_eq_true heavyFrame05Block0317_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0316_size_checked)] at h
                    exact h
                ·
                  by_cases h317_320 : b<318
                  ·
                    have he : b=317 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0317[255]!<recordKey false heavyFrame05Block0318[0]!
                    have h := of_decide_eq_true heavyFrame05Block0318_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0317_size_checked)] at h
                    exact h
                  ·
                    by_cases h318_320 : b<319
                    ·
                      have he : b=318 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0318[255]!<recordKey false heavyFrame05Block0319[0]!
                      have h := of_decide_eq_true heavyFrame05Block0319_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0318_size_checked)] at h
                      exact h
                    ·
                      have he : b=319 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0319[255]!<recordKey false heavyFrame05Block0320[0]!
                      have h := of_decide_eq_true heavyFrame05Block0320_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0319_size_checked)] at h
                      exact h
            ·
              by_cases h320_331 : b<325
              ·
                by_cases h320_325 : b<322
                ·
                  by_cases h320_322 : b<321
                  ·
                    have he : b=320 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0320[255]!<recordKey false heavyFrame05Block0321[0]!
                    have h := of_decide_eq_true heavyFrame05Block0321_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0320_size_checked)] at h
                    exact h
                  ·
                    have he : b=321 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0321[255]!<recordKey false heavyFrame05Block0322[0]!
                    have h := of_decide_eq_true heavyFrame05Block0322_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0321_size_checked)] at h
                    exact h
                ·
                  by_cases h322_325 : b<323
                  ·
                    have he : b=322 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0322[255]!<recordKey false heavyFrame05Block0323[0]!
                    have h := of_decide_eq_true heavyFrame05Block0323_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0322_size_checked)] at h
                    exact h
                  ·
                    by_cases h323_325 : b<324
                    ·
                      have he : b=323 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0323[255]!<recordKey false heavyFrame05Block0324[0]!
                      have h := of_decide_eq_true heavyFrame05Block0324_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0323_size_checked)] at h
                      exact h
                    ·
                      have he : b=324 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0324[255]!<recordKey false heavyFrame05Block0325[0]!
                      have h := of_decide_eq_true heavyFrame05Block0325_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0324_size_checked)] at h
                      exact h
              ·
                by_cases h325_331 : b<328
                ·
                  by_cases h325_328 : b<326
                  ·
                    have he : b=325 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0325[255]!<recordKey false heavyFrame05Block0326[0]!
                    have h := of_decide_eq_true heavyFrame05Block0326_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0325_size_checked)] at h
                    exact h
                  ·
                    by_cases h326_328 : b<327
                    ·
                      have he : b=326 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0326[255]!<recordKey false heavyFrame05Block0327[0]!
                      have h := of_decide_eq_true heavyFrame05Block0327_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0326_size_checked)] at h
                      exact h
                    ·
                      have he : b=327 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0327[255]!<recordKey false heavyFrame05Block0328[0]!
                      have h := of_decide_eq_true heavyFrame05Block0328_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0327_size_checked)] at h
                      exact h
                ·
                  by_cases h328_331 : b<329
                  ·
                    have he : b=328 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0328[255]!<recordKey false heavyFrame05Block0329[0]!
                    have h := of_decide_eq_true heavyFrame05Block0329_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0328_size_checked)] at h
                    exact h
                  ·
                    by_cases h329_331 : b<330
                    ·
                      have he : b=329 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0329[255]!<recordKey false heavyFrame05Block0330[0]!
                      have h := of_decide_eq_true heavyFrame05Block0330_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0329_size_checked)] at h
                      exact h
                    ·
                      have he : b=330 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0330[255]!<recordKey false heavyFrame05Block0331[0]!
                      have h := of_decide_eq_true heavyFrame05Block0331_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0330_size_checked)] at h
                      exact h
  ·
    by_cases h331_663 : b<497
    ·
      by_cases h331_497 : b<414
      ·
        by_cases h331_414 : b<372
        ·
          by_cases h331_372 : b<351
          ·
            by_cases h331_351 : b<341
            ·
              by_cases h331_341 : b<336
              ·
                by_cases h331_336 : b<333
                ·
                  by_cases h331_333 : b<332
                  ·
                    have he : b=331 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0331[255]!<recordKey false heavyFrame05Block0332[0]!
                    have h := of_decide_eq_true heavyFrame05Block0332_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0331_size_checked)] at h
                    exact h
                  ·
                    have he : b=332 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0332[255]!<recordKey false heavyFrame05Block0333[0]!
                    have h := of_decide_eq_true heavyFrame05Block0333_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0332_size_checked)] at h
                    exact h
                ·
                  by_cases h333_336 : b<334
                  ·
                    have he : b=333 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0333[255]!<recordKey false heavyFrame05Block0334[0]!
                    have h := of_decide_eq_true heavyFrame05Block0334_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0333_size_checked)] at h
                    exact h
                  ·
                    by_cases h334_336 : b<335
                    ·
                      have he : b=334 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0334[255]!<recordKey false heavyFrame05Block0335[0]!
                      have h := of_decide_eq_true heavyFrame05Block0335_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0334_size_checked)] at h
                      exact h
                    ·
                      have he : b=335 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0335[255]!<recordKey false heavyFrame05Block0336[0]!
                      have h := of_decide_eq_true heavyFrame05Block0336_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0335_size_checked)] at h
                      exact h
              ·
                by_cases h336_341 : b<338
                ·
                  by_cases h336_338 : b<337
                  ·
                    have he : b=336 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0336[255]!<recordKey false heavyFrame05Block0337[0]!
                    have h := of_decide_eq_true heavyFrame05Block0337_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0336_size_checked)] at h
                    exact h
                  ·
                    have he : b=337 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0337[255]!<recordKey false heavyFrame05Block0338[0]!
                    have h := of_decide_eq_true heavyFrame05Block0338_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0337_size_checked)] at h
                    exact h
                ·
                  by_cases h338_341 : b<339
                  ·
                    have he : b=338 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0338[255]!<recordKey false heavyFrame05Block0339[0]!
                    have h := of_decide_eq_true heavyFrame05Block0339_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0338_size_checked)] at h
                    exact h
                  ·
                    by_cases h339_341 : b<340
                    ·
                      have he : b=339 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0339[255]!<recordKey false heavyFrame05Block0340[0]!
                      have h := of_decide_eq_true heavyFrame05Block0340_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0339_size_checked)] at h
                      exact h
                    ·
                      have he : b=340 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0340[255]!<recordKey false heavyFrame05Block0341[0]!
                      have h := of_decide_eq_true heavyFrame05Block0341_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0340_size_checked)] at h
                      exact h
            ·
              by_cases h341_351 : b<346
              ·
                by_cases h341_346 : b<343
                ·
                  by_cases h341_343 : b<342
                  ·
                    have he : b=341 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0341[255]!<recordKey false heavyFrame05Block0342[0]!
                    have h := of_decide_eq_true heavyFrame05Block0342_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0341_size_checked)] at h
                    exact h
                  ·
                    have he : b=342 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0342[255]!<recordKey false heavyFrame05Block0343[0]!
                    have h := of_decide_eq_true heavyFrame05Block0343_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0342_size_checked)] at h
                    exact h
                ·
                  by_cases h343_346 : b<344
                  ·
                    have he : b=343 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0343[255]!<recordKey false heavyFrame05Block0344[0]!
                    have h := of_decide_eq_true heavyFrame05Block0344_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0343_size_checked)] at h
                    exact h
                  ·
                    by_cases h344_346 : b<345
                    ·
                      have he : b=344 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0344[255]!<recordKey false heavyFrame05Block0345[0]!
                      have h := of_decide_eq_true heavyFrame05Block0345_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0344_size_checked)] at h
                      exact h
                    ·
                      have he : b=345 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0345[255]!<recordKey false heavyFrame05Block0346[0]!
                      have h := of_decide_eq_true heavyFrame05Block0346_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0345_size_checked)] at h
                      exact h
              ·
                by_cases h346_351 : b<348
                ·
                  by_cases h346_348 : b<347
                  ·
                    have he : b=346 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0346[255]!<recordKey false heavyFrame05Block0347[0]!
                    have h := of_decide_eq_true heavyFrame05Block0347_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0346_size_checked)] at h
                    exact h
                  ·
                    have he : b=347 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0347[255]!<recordKey false heavyFrame05Block0348[0]!
                    have h := of_decide_eq_true heavyFrame05Block0348_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0347_size_checked)] at h
                    exact h
                ·
                  by_cases h348_351 : b<349
                  ·
                    have he : b=348 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0348[255]!<recordKey false heavyFrame05Block0349[0]!
                    have h := of_decide_eq_true heavyFrame05Block0349_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0348_size_checked)] at h
                    exact h
                  ·
                    by_cases h349_351 : b<350
                    ·
                      have he : b=349 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0349[255]!<recordKey false heavyFrame05Block0350[0]!
                      have h := of_decide_eq_true heavyFrame05Block0350_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0349_size_checked)] at h
                      exact h
                    ·
                      have he : b=350 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0350[255]!<recordKey false heavyFrame05Block0351[0]!
                      have h := of_decide_eq_true heavyFrame05Block0351_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0350_size_checked)] at h
                      exact h
          ·
            by_cases h351_372 : b<361
            ·
              by_cases h351_361 : b<356
              ·
                by_cases h351_356 : b<353
                ·
                  by_cases h351_353 : b<352
                  ·
                    have he : b=351 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0351[255]!<recordKey false heavyFrame05Block0352[0]!
                    have h := of_decide_eq_true heavyFrame05Block0352_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0351_size_checked)] at h
                    exact h
                  ·
                    have he : b=352 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0352[255]!<recordKey false heavyFrame05Block0353[0]!
                    have h := of_decide_eq_true heavyFrame05Block0353_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0352_size_checked)] at h
                    exact h
                ·
                  by_cases h353_356 : b<354
                  ·
                    have he : b=353 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0353[255]!<recordKey false heavyFrame05Block0354[0]!
                    have h := of_decide_eq_true heavyFrame05Block0354_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0353_size_checked)] at h
                    exact h
                  ·
                    by_cases h354_356 : b<355
                    ·
                      have he : b=354 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0354[255]!<recordKey false heavyFrame05Block0355[0]!
                      have h := of_decide_eq_true heavyFrame05Block0355_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0354_size_checked)] at h
                      exact h
                    ·
                      have he : b=355 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0355[255]!<recordKey false heavyFrame05Block0356[0]!
                      have h := of_decide_eq_true heavyFrame05Block0356_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0355_size_checked)] at h
                      exact h
              ·
                by_cases h356_361 : b<358
                ·
                  by_cases h356_358 : b<357
                  ·
                    have he : b=356 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0356[255]!<recordKey false heavyFrame05Block0357[0]!
                    have h := of_decide_eq_true heavyFrame05Block0357_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0356_size_checked)] at h
                    exact h
                  ·
                    have he : b=357 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0357[255]!<recordKey false heavyFrame05Block0358[0]!
                    have h := of_decide_eq_true heavyFrame05Block0358_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0357_size_checked)] at h
                    exact h
                ·
                  by_cases h358_361 : b<359
                  ·
                    have he : b=358 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0358[255]!<recordKey false heavyFrame05Block0359[0]!
                    have h := of_decide_eq_true heavyFrame05Block0359_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0358_size_checked)] at h
                    exact h
                  ·
                    by_cases h359_361 : b<360
                    ·
                      have he : b=359 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0359[255]!<recordKey false heavyFrame05Block0360[0]!
                      have h := of_decide_eq_true heavyFrame05Block0360_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0359_size_checked)] at h
                      exact h
                    ·
                      have he : b=360 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0360[255]!<recordKey false heavyFrame05Block0361[0]!
                      have h := of_decide_eq_true heavyFrame05Block0361_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0360_size_checked)] at h
                      exact h
            ·
              by_cases h361_372 : b<366
              ·
                by_cases h361_366 : b<363
                ·
                  by_cases h361_363 : b<362
                  ·
                    have he : b=361 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0361[255]!<recordKey false heavyFrame05Block0362[0]!
                    have h := of_decide_eq_true heavyFrame05Block0362_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0361_size_checked)] at h
                    exact h
                  ·
                    have he : b=362 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0362[255]!<recordKey false heavyFrame05Block0363[0]!
                    have h := of_decide_eq_true heavyFrame05Block0363_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0362_size_checked)] at h
                    exact h
                ·
                  by_cases h363_366 : b<364
                  ·
                    have he : b=363 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0363[255]!<recordKey false heavyFrame05Block0364[0]!
                    have h := of_decide_eq_true heavyFrame05Block0364_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0363_size_checked)] at h
                    exact h
                  ·
                    by_cases h364_366 : b<365
                    ·
                      have he : b=364 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0364[255]!<recordKey false heavyFrame05Block0365[0]!
                      have h := of_decide_eq_true heavyFrame05Block0365_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0364_size_checked)] at h
                      exact h
                    ·
                      have he : b=365 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0365[255]!<recordKey false heavyFrame05Block0366[0]!
                      have h := of_decide_eq_true heavyFrame05Block0366_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0365_size_checked)] at h
                      exact h
              ·
                by_cases h366_372 : b<369
                ·
                  by_cases h366_369 : b<367
                  ·
                    have he : b=366 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0366[255]!<recordKey false heavyFrame05Block0367[0]!
                    have h := of_decide_eq_true heavyFrame05Block0367_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0366_size_checked)] at h
                    exact h
                  ·
                    by_cases h367_369 : b<368
                    ·
                      have he : b=367 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0367[255]!<recordKey false heavyFrame05Block0368[0]!
                      have h := of_decide_eq_true heavyFrame05Block0368_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0367_size_checked)] at h
                      exact h
                    ·
                      have he : b=368 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0368[255]!<recordKey false heavyFrame05Block0369[0]!
                      have h := of_decide_eq_true heavyFrame05Block0369_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0368_size_checked)] at h
                      exact h
                ·
                  by_cases h369_372 : b<370
                  ·
                    have he : b=369 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0369[255]!<recordKey false heavyFrame05Block0370[0]!
                    have h := of_decide_eq_true heavyFrame05Block0370_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0369_size_checked)] at h
                    exact h
                  ·
                    by_cases h370_372 : b<371
                    ·
                      have he : b=370 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0370[255]!<recordKey false heavyFrame05Block0371[0]!
                      have h := of_decide_eq_true heavyFrame05Block0371_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0370_size_checked)] at h
                      exact h
                    ·
                      have he : b=371 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0371[255]!<recordKey false heavyFrame05Block0372[0]!
                      have h := of_decide_eq_true heavyFrame05Block0372_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0371_size_checked)] at h
                      exact h
        ·
          by_cases h372_414 : b<393
          ·
            by_cases h372_393 : b<382
            ·
              by_cases h372_382 : b<377
              ·
                by_cases h372_377 : b<374
                ·
                  by_cases h372_374 : b<373
                  ·
                    have he : b=372 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0372[255]!<recordKey false heavyFrame05Block0373[0]!
                    have h := of_decide_eq_true heavyFrame05Block0373_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0372_size_checked)] at h
                    exact h
                  ·
                    have he : b=373 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0373[255]!<recordKey false heavyFrame05Block0374[0]!
                    have h := of_decide_eq_true heavyFrame05Block0374_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0373_size_checked)] at h
                    exact h
                ·
                  by_cases h374_377 : b<375
                  ·
                    have he : b=374 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0374[255]!<recordKey false heavyFrame05Block0375[0]!
                    have h := of_decide_eq_true heavyFrame05Block0375_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0374_size_checked)] at h
                    exact h
                  ·
                    by_cases h375_377 : b<376
                    ·
                      have he : b=375 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0375[255]!<recordKey false heavyFrame05Block0376[0]!
                      have h := of_decide_eq_true heavyFrame05Block0376_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0375_size_checked)] at h
                      exact h
                    ·
                      have he : b=376 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0376[255]!<recordKey false heavyFrame05Block0377[0]!
                      have h := of_decide_eq_true heavyFrame05Block0377_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0376_size_checked)] at h
                      exact h
              ·
                by_cases h377_382 : b<379
                ·
                  by_cases h377_379 : b<378
                  ·
                    have he : b=377 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0377[255]!<recordKey false heavyFrame05Block0378[0]!
                    have h := of_decide_eq_true heavyFrame05Block0378_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0377_size_checked)] at h
                    exact h
                  ·
                    have he : b=378 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0378[255]!<recordKey false heavyFrame05Block0379[0]!
                    have h := of_decide_eq_true heavyFrame05Block0379_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0378_size_checked)] at h
                    exact h
                ·
                  by_cases h379_382 : b<380
                  ·
                    have he : b=379 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0379[255]!<recordKey false heavyFrame05Block0380[0]!
                    have h := of_decide_eq_true heavyFrame05Block0380_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0379_size_checked)] at h
                    exact h
                  ·
                    by_cases h380_382 : b<381
                    ·
                      have he : b=380 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0380[255]!<recordKey false heavyFrame05Block0381[0]!
                      have h := of_decide_eq_true heavyFrame05Block0381_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0380_size_checked)] at h
                      exact h
                    ·
                      have he : b=381 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0381[255]!<recordKey false heavyFrame05Block0382[0]!
                      have h := of_decide_eq_true heavyFrame05Block0382_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0381_size_checked)] at h
                      exact h
            ·
              by_cases h382_393 : b<387
              ·
                by_cases h382_387 : b<384
                ·
                  by_cases h382_384 : b<383
                  ·
                    have he : b=382 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0382[255]!<recordKey false heavyFrame05Block0383[0]!
                    have h := of_decide_eq_true heavyFrame05Block0383_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0382_size_checked)] at h
                    exact h
                  ·
                    have he : b=383 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0383[255]!<recordKey false heavyFrame05Block0384[0]!
                    have h := of_decide_eq_true heavyFrame05Block0384_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0383_size_checked)] at h
                    exact h
                ·
                  by_cases h384_387 : b<385
                  ·
                    have he : b=384 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0384[255]!<recordKey false heavyFrame05Block0385[0]!
                    have h := of_decide_eq_true heavyFrame05Block0385_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0384_size_checked)] at h
                    exact h
                  ·
                    by_cases h385_387 : b<386
                    ·
                      have he : b=385 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0385[255]!<recordKey false heavyFrame05Block0386[0]!
                      have h := of_decide_eq_true heavyFrame05Block0386_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0385_size_checked)] at h
                      exact h
                    ·
                      have he : b=386 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0386[255]!<recordKey false heavyFrame05Block0387[0]!
                      have h := of_decide_eq_true heavyFrame05Block0387_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0386_size_checked)] at h
                      exact h
              ·
                by_cases h387_393 : b<390
                ·
                  by_cases h387_390 : b<388
                  ·
                    have he : b=387 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0387[255]!<recordKey false heavyFrame05Block0388[0]!
                    have h := of_decide_eq_true heavyFrame05Block0388_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0387_size_checked)] at h
                    exact h
                  ·
                    by_cases h388_390 : b<389
                    ·
                      have he : b=388 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0388[255]!<recordKey false heavyFrame05Block0389[0]!
                      have h := of_decide_eq_true heavyFrame05Block0389_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0388_size_checked)] at h
                      exact h
                    ·
                      have he : b=389 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0389[255]!<recordKey false heavyFrame05Block0390[0]!
                      have h := of_decide_eq_true heavyFrame05Block0390_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0389_size_checked)] at h
                      exact h
                ·
                  by_cases h390_393 : b<391
                  ·
                    have he : b=390 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0390[255]!<recordKey false heavyFrame05Block0391[0]!
                    have h := of_decide_eq_true heavyFrame05Block0391_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0390_size_checked)] at h
                    exact h
                  ·
                    by_cases h391_393 : b<392
                    ·
                      have he : b=391 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0391[255]!<recordKey false heavyFrame05Block0392[0]!
                      have h := of_decide_eq_true heavyFrame05Block0392_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0391_size_checked)] at h
                      exact h
                    ·
                      have he : b=392 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0392[255]!<recordKey false heavyFrame05Block0393[0]!
                      have h := of_decide_eq_true heavyFrame05Block0393_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0392_size_checked)] at h
                      exact h
          ·
            by_cases h393_414 : b<403
            ·
              by_cases h393_403 : b<398
              ·
                by_cases h393_398 : b<395
                ·
                  by_cases h393_395 : b<394
                  ·
                    have he : b=393 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0393[255]!<recordKey false heavyFrame05Block0394[0]!
                    have h := of_decide_eq_true heavyFrame05Block0394_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0393_size_checked)] at h
                    exact h
                  ·
                    have he : b=394 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0394[255]!<recordKey false heavyFrame05Block0395[0]!
                    have h := of_decide_eq_true heavyFrame05Block0395_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0394_size_checked)] at h
                    exact h
                ·
                  by_cases h395_398 : b<396
                  ·
                    have he : b=395 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0395[255]!<recordKey false heavyFrame05Block0396[0]!
                    have h := of_decide_eq_true heavyFrame05Block0396_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0395_size_checked)] at h
                    exact h
                  ·
                    by_cases h396_398 : b<397
                    ·
                      have he : b=396 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0396[255]!<recordKey false heavyFrame05Block0397[0]!
                      have h := of_decide_eq_true heavyFrame05Block0397_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0396_size_checked)] at h
                      exact h
                    ·
                      have he : b=397 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0397[255]!<recordKey false heavyFrame05Block0398[0]!
                      have h := of_decide_eq_true heavyFrame05Block0398_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0397_size_checked)] at h
                      exact h
              ·
                by_cases h398_403 : b<400
                ·
                  by_cases h398_400 : b<399
                  ·
                    have he : b=398 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0398[255]!<recordKey false heavyFrame05Block0399[0]!
                    have h := of_decide_eq_true heavyFrame05Block0399_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0398_size_checked)] at h
                    exact h
                  ·
                    have he : b=399 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0399[255]!<recordKey false heavyFrame05Block0400[0]!
                    have h := of_decide_eq_true heavyFrame05Block0400_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0399_size_checked)] at h
                    exact h
                ·
                  by_cases h400_403 : b<401
                  ·
                    have he : b=400 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0400[255]!<recordKey false heavyFrame05Block0401[0]!
                    have h := of_decide_eq_true heavyFrame05Block0401_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0400_size_checked)] at h
                    exact h
                  ·
                    by_cases h401_403 : b<402
                    ·
                      have he : b=401 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0401[255]!<recordKey false heavyFrame05Block0402[0]!
                      have h := of_decide_eq_true heavyFrame05Block0402_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0401_size_checked)] at h
                      exact h
                    ·
                      have he : b=402 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0402[255]!<recordKey false heavyFrame05Block0403[0]!
                      have h := of_decide_eq_true heavyFrame05Block0403_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0402_size_checked)] at h
                      exact h
            ·
              by_cases h403_414 : b<408
              ·
                by_cases h403_408 : b<405
                ·
                  by_cases h403_405 : b<404
                  ·
                    have he : b=403 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0403[255]!<recordKey false heavyFrame05Block0404[0]!
                    have h := of_decide_eq_true heavyFrame05Block0404_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0403_size_checked)] at h
                    exact h
                  ·
                    have he : b=404 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0404[255]!<recordKey false heavyFrame05Block0405[0]!
                    have h := of_decide_eq_true heavyFrame05Block0405_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0404_size_checked)] at h
                    exact h
                ·
                  by_cases h405_408 : b<406
                  ·
                    have he : b=405 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0405[255]!<recordKey false heavyFrame05Block0406[0]!
                    have h := of_decide_eq_true heavyFrame05Block0406_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0405_size_checked)] at h
                    exact h
                  ·
                    by_cases h406_408 : b<407
                    ·
                      have he : b=406 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0406[255]!<recordKey false heavyFrame05Block0407[0]!
                      have h := of_decide_eq_true heavyFrame05Block0407_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0406_size_checked)] at h
                      exact h
                    ·
                      have he : b=407 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0407[255]!<recordKey false heavyFrame05Block0408[0]!
                      have h := of_decide_eq_true heavyFrame05Block0408_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0407_size_checked)] at h
                      exact h
              ·
                by_cases h408_414 : b<411
                ·
                  by_cases h408_411 : b<409
                  ·
                    have he : b=408 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0408[255]!<recordKey false heavyFrame05Block0409[0]!
                    have h := of_decide_eq_true heavyFrame05Block0409_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0408_size_checked)] at h
                    exact h
                  ·
                    by_cases h409_411 : b<410
                    ·
                      have he : b=409 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0409[255]!<recordKey false heavyFrame05Block0410[0]!
                      have h := of_decide_eq_true heavyFrame05Block0410_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0409_size_checked)] at h
                      exact h
                    ·
                      have he : b=410 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0410[255]!<recordKey false heavyFrame05Block0411[0]!
                      have h := of_decide_eq_true heavyFrame05Block0411_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0410_size_checked)] at h
                      exact h
                ·
                  by_cases h411_414 : b<412
                  ·
                    have he : b=411 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0411[255]!<recordKey false heavyFrame05Block0412[0]!
                    have h := of_decide_eq_true heavyFrame05Block0412_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0411_size_checked)] at h
                    exact h
                  ·
                    by_cases h412_414 : b<413
                    ·
                      have he : b=412 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0412[255]!<recordKey false heavyFrame05Block0413[0]!
                      have h := of_decide_eq_true heavyFrame05Block0413_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0412_size_checked)] at h
                      exact h
                    ·
                      have he : b=413 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0413[255]!<recordKey false heavyFrame05Block0414[0]!
                      have h := of_decide_eq_true heavyFrame05Block0414_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0413_size_checked)] at h
                      exact h
      ·
        by_cases h414_497 : b<455
        ·
          by_cases h414_455 : b<434
          ·
            by_cases h414_434 : b<424
            ·
              by_cases h414_424 : b<419
              ·
                by_cases h414_419 : b<416
                ·
                  by_cases h414_416 : b<415
                  ·
                    have he : b=414 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0414[255]!<recordKey false heavyFrame05Block0415[0]!
                    have h := of_decide_eq_true heavyFrame05Block0415_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0414_size_checked)] at h
                    exact h
                  ·
                    have he : b=415 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0415[255]!<recordKey false heavyFrame05Block0416[0]!
                    have h := of_decide_eq_true heavyFrame05Block0416_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0415_size_checked)] at h
                    exact h
                ·
                  by_cases h416_419 : b<417
                  ·
                    have he : b=416 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0416[255]!<recordKey false heavyFrame05Block0417[0]!
                    have h := of_decide_eq_true heavyFrame05Block0417_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0416_size_checked)] at h
                    exact h
                  ·
                    by_cases h417_419 : b<418
                    ·
                      have he : b=417 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0417[255]!<recordKey false heavyFrame05Block0418[0]!
                      have h := of_decide_eq_true heavyFrame05Block0418_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0417_size_checked)] at h
                      exact h
                    ·
                      have he : b=418 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0418[255]!<recordKey false heavyFrame05Block0419[0]!
                      have h := of_decide_eq_true heavyFrame05Block0419_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0418_size_checked)] at h
                      exact h
              ·
                by_cases h419_424 : b<421
                ·
                  by_cases h419_421 : b<420
                  ·
                    have he : b=419 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0419[255]!<recordKey false heavyFrame05Block0420[0]!
                    have h := of_decide_eq_true heavyFrame05Block0420_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0419_size_checked)] at h
                    exact h
                  ·
                    have he : b=420 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0420[255]!<recordKey false heavyFrame05Block0421[0]!
                    have h := of_decide_eq_true heavyFrame05Block0421_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0420_size_checked)] at h
                    exact h
                ·
                  by_cases h421_424 : b<422
                  ·
                    have he : b=421 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0421[255]!<recordKey false heavyFrame05Block0422[0]!
                    have h := of_decide_eq_true heavyFrame05Block0422_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0421_size_checked)] at h
                    exact h
                  ·
                    by_cases h422_424 : b<423
                    ·
                      have he : b=422 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0422[255]!<recordKey false heavyFrame05Block0423[0]!
                      have h := of_decide_eq_true heavyFrame05Block0423_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0422_size_checked)] at h
                      exact h
                    ·
                      have he : b=423 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0423[255]!<recordKey false heavyFrame05Block0424[0]!
                      have h := of_decide_eq_true heavyFrame05Block0424_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0423_size_checked)] at h
                      exact h
            ·
              by_cases h424_434 : b<429
              ·
                by_cases h424_429 : b<426
                ·
                  by_cases h424_426 : b<425
                  ·
                    have he : b=424 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0424[255]!<recordKey false heavyFrame05Block0425[0]!
                    have h := of_decide_eq_true heavyFrame05Block0425_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0424_size_checked)] at h
                    exact h
                  ·
                    have he : b=425 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0425[255]!<recordKey false heavyFrame05Block0426[0]!
                    have h := of_decide_eq_true heavyFrame05Block0426_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0425_size_checked)] at h
                    exact h
                ·
                  by_cases h426_429 : b<427
                  ·
                    have he : b=426 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0426[255]!<recordKey false heavyFrame05Block0427[0]!
                    have h := of_decide_eq_true heavyFrame05Block0427_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0426_size_checked)] at h
                    exact h
                  ·
                    by_cases h427_429 : b<428
                    ·
                      have he : b=427 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0427[255]!<recordKey false heavyFrame05Block0428[0]!
                      have h := of_decide_eq_true heavyFrame05Block0428_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0427_size_checked)] at h
                      exact h
                    ·
                      have he : b=428 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0428[255]!<recordKey false heavyFrame05Block0429[0]!
                      have h := of_decide_eq_true heavyFrame05Block0429_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0428_size_checked)] at h
                      exact h
              ·
                by_cases h429_434 : b<431
                ·
                  by_cases h429_431 : b<430
                  ·
                    have he : b=429 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0429[255]!<recordKey false heavyFrame05Block0430[0]!
                    have h := of_decide_eq_true heavyFrame05Block0430_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0429_size_checked)] at h
                    exact h
                  ·
                    have he : b=430 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0430[255]!<recordKey false heavyFrame05Block0431[0]!
                    have h := of_decide_eq_true heavyFrame05Block0431_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0430_size_checked)] at h
                    exact h
                ·
                  by_cases h431_434 : b<432
                  ·
                    have he : b=431 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0431[255]!<recordKey false heavyFrame05Block0432[0]!
                    have h := of_decide_eq_true heavyFrame05Block0432_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0431_size_checked)] at h
                    exact h
                  ·
                    by_cases h432_434 : b<433
                    ·
                      have he : b=432 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0432[255]!<recordKey false heavyFrame05Block0433[0]!
                      have h := of_decide_eq_true heavyFrame05Block0433_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0432_size_checked)] at h
                      exact h
                    ·
                      have he : b=433 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0433[255]!<recordKey false heavyFrame05Block0434[0]!
                      have h := of_decide_eq_true heavyFrame05Block0434_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0433_size_checked)] at h
                      exact h
          ·
            by_cases h434_455 : b<444
            ·
              by_cases h434_444 : b<439
              ·
                by_cases h434_439 : b<436
                ·
                  by_cases h434_436 : b<435
                  ·
                    have he : b=434 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0434[255]!<recordKey false heavyFrame05Block0435[0]!
                    have h := of_decide_eq_true heavyFrame05Block0435_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0434_size_checked)] at h
                    exact h
                  ·
                    have he : b=435 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0435[255]!<recordKey false heavyFrame05Block0436[0]!
                    have h := of_decide_eq_true heavyFrame05Block0436_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0435_size_checked)] at h
                    exact h
                ·
                  by_cases h436_439 : b<437
                  ·
                    have he : b=436 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0436[255]!<recordKey false heavyFrame05Block0437[0]!
                    have h := of_decide_eq_true heavyFrame05Block0437_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0436_size_checked)] at h
                    exact h
                  ·
                    by_cases h437_439 : b<438
                    ·
                      have he : b=437 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0437[255]!<recordKey false heavyFrame05Block0438[0]!
                      have h := of_decide_eq_true heavyFrame05Block0438_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0437_size_checked)] at h
                      exact h
                    ·
                      have he : b=438 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0438[255]!<recordKey false heavyFrame05Block0439[0]!
                      have h := of_decide_eq_true heavyFrame05Block0439_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0438_size_checked)] at h
                      exact h
              ·
                by_cases h439_444 : b<441
                ·
                  by_cases h439_441 : b<440
                  ·
                    have he : b=439 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0439[255]!<recordKey false heavyFrame05Block0440[0]!
                    have h := of_decide_eq_true heavyFrame05Block0440_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0439_size_checked)] at h
                    exact h
                  ·
                    have he : b=440 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0440[255]!<recordKey false heavyFrame05Block0441[0]!
                    have h := of_decide_eq_true heavyFrame05Block0441_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0440_size_checked)] at h
                    exact h
                ·
                  by_cases h441_444 : b<442
                  ·
                    have he : b=441 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0441[255]!<recordKey false heavyFrame05Block0442[0]!
                    have h := of_decide_eq_true heavyFrame05Block0442_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0441_size_checked)] at h
                    exact h
                  ·
                    by_cases h442_444 : b<443
                    ·
                      have he : b=442 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0442[255]!<recordKey false heavyFrame05Block0443[0]!
                      have h := of_decide_eq_true heavyFrame05Block0443_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0442_size_checked)] at h
                      exact h
                    ·
                      have he : b=443 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0443[255]!<recordKey false heavyFrame05Block0444[0]!
                      have h := of_decide_eq_true heavyFrame05Block0444_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0443_size_checked)] at h
                      exact h
            ·
              by_cases h444_455 : b<449
              ·
                by_cases h444_449 : b<446
                ·
                  by_cases h444_446 : b<445
                  ·
                    have he : b=444 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0444[255]!<recordKey false heavyFrame05Block0445[0]!
                    have h := of_decide_eq_true heavyFrame05Block0445_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0444_size_checked)] at h
                    exact h
                  ·
                    have he : b=445 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0445[255]!<recordKey false heavyFrame05Block0446[0]!
                    have h := of_decide_eq_true heavyFrame05Block0446_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0445_size_checked)] at h
                    exact h
                ·
                  by_cases h446_449 : b<447
                  ·
                    have he : b=446 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0446[255]!<recordKey false heavyFrame05Block0447[0]!
                    have h := of_decide_eq_true heavyFrame05Block0447_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0446_size_checked)] at h
                    exact h
                  ·
                    by_cases h447_449 : b<448
                    ·
                      have he : b=447 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0447[255]!<recordKey false heavyFrame05Block0448[0]!
                      have h := of_decide_eq_true heavyFrame05Block0448_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0447_size_checked)] at h
                      exact h
                    ·
                      have he : b=448 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0448[255]!<recordKey false heavyFrame05Block0449[0]!
                      have h := of_decide_eq_true heavyFrame05Block0449_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0448_size_checked)] at h
                      exact h
              ·
                by_cases h449_455 : b<452
                ·
                  by_cases h449_452 : b<450
                  ·
                    have he : b=449 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0449[255]!<recordKey false heavyFrame05Block0450[0]!
                    have h := of_decide_eq_true heavyFrame05Block0450_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0449_size_checked)] at h
                    exact h
                  ·
                    by_cases h450_452 : b<451
                    ·
                      have he : b=450 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0450[255]!<recordKey false heavyFrame05Block0451[0]!
                      have h := of_decide_eq_true heavyFrame05Block0451_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0450_size_checked)] at h
                      exact h
                    ·
                      have he : b=451 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0451[255]!<recordKey false heavyFrame05Block0452[0]!
                      have h := of_decide_eq_true heavyFrame05Block0452_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0451_size_checked)] at h
                      exact h
                ·
                  by_cases h452_455 : b<453
                  ·
                    have he : b=452 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0452[255]!<recordKey false heavyFrame05Block0453[0]!
                    have h := of_decide_eq_true heavyFrame05Block0453_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0452_size_checked)] at h
                    exact h
                  ·
                    by_cases h453_455 : b<454
                    ·
                      have he : b=453 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0453[255]!<recordKey false heavyFrame05Block0454[0]!
                      have h := of_decide_eq_true heavyFrame05Block0454_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0453_size_checked)] at h
                      exact h
                    ·
                      have he : b=454 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0454[255]!<recordKey false heavyFrame05Block0455[0]!
                      have h := of_decide_eq_true heavyFrame05Block0455_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0454_size_checked)] at h
                      exact h
        ·
          by_cases h455_497 : b<476
          ·
            by_cases h455_476 : b<465
            ·
              by_cases h455_465 : b<460
              ·
                by_cases h455_460 : b<457
                ·
                  by_cases h455_457 : b<456
                  ·
                    have he : b=455 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0455[255]!<recordKey false heavyFrame05Block0456[0]!
                    have h := of_decide_eq_true heavyFrame05Block0456_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0455_size_checked)] at h
                    exact h
                  ·
                    have he : b=456 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0456[255]!<recordKey false heavyFrame05Block0457[0]!
                    have h := of_decide_eq_true heavyFrame05Block0457_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0456_size_checked)] at h
                    exact h
                ·
                  by_cases h457_460 : b<458
                  ·
                    have he : b=457 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0457[255]!<recordKey false heavyFrame05Block0458[0]!
                    have h := of_decide_eq_true heavyFrame05Block0458_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0457_size_checked)] at h
                    exact h
                  ·
                    by_cases h458_460 : b<459
                    ·
                      have he : b=458 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0458[255]!<recordKey false heavyFrame05Block0459[0]!
                      have h := of_decide_eq_true heavyFrame05Block0459_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0458_size_checked)] at h
                      exact h
                    ·
                      have he : b=459 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0459[255]!<recordKey false heavyFrame05Block0460[0]!
                      have h := of_decide_eq_true heavyFrame05Block0460_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0459_size_checked)] at h
                      exact h
              ·
                by_cases h460_465 : b<462
                ·
                  by_cases h460_462 : b<461
                  ·
                    have he : b=460 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0460[255]!<recordKey false heavyFrame05Block0461[0]!
                    have h := of_decide_eq_true heavyFrame05Block0461_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0460_size_checked)] at h
                    exact h
                  ·
                    have he : b=461 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0461[255]!<recordKey false heavyFrame05Block0462[0]!
                    have h := of_decide_eq_true heavyFrame05Block0462_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0461_size_checked)] at h
                    exact h
                ·
                  by_cases h462_465 : b<463
                  ·
                    have he : b=462 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0462[255]!<recordKey false heavyFrame05Block0463[0]!
                    have h := of_decide_eq_true heavyFrame05Block0463_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0462_size_checked)] at h
                    exact h
                  ·
                    by_cases h463_465 : b<464
                    ·
                      have he : b=463 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0463[255]!<recordKey false heavyFrame05Block0464[0]!
                      have h := of_decide_eq_true heavyFrame05Block0464_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0463_size_checked)] at h
                      exact h
                    ·
                      have he : b=464 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0464[255]!<recordKey false heavyFrame05Block0465[0]!
                      have h := of_decide_eq_true heavyFrame05Block0465_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0464_size_checked)] at h
                      exact h
            ·
              by_cases h465_476 : b<470
              ·
                by_cases h465_470 : b<467
                ·
                  by_cases h465_467 : b<466
                  ·
                    have he : b=465 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0465[255]!<recordKey false heavyFrame05Block0466[0]!
                    have h := of_decide_eq_true heavyFrame05Block0466_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0465_size_checked)] at h
                    exact h
                  ·
                    have he : b=466 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0466[255]!<recordKey false heavyFrame05Block0467[0]!
                    have h := of_decide_eq_true heavyFrame05Block0467_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0466_size_checked)] at h
                    exact h
                ·
                  by_cases h467_470 : b<468
                  ·
                    have he : b=467 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0467[255]!<recordKey false heavyFrame05Block0468[0]!
                    have h := of_decide_eq_true heavyFrame05Block0468_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0467_size_checked)] at h
                    exact h
                  ·
                    by_cases h468_470 : b<469
                    ·
                      have he : b=468 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0468[255]!<recordKey false heavyFrame05Block0469[0]!
                      have h := of_decide_eq_true heavyFrame05Block0469_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0468_size_checked)] at h
                      exact h
                    ·
                      have he : b=469 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0469[255]!<recordKey false heavyFrame05Block0470[0]!
                      have h := of_decide_eq_true heavyFrame05Block0470_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0469_size_checked)] at h
                      exact h
              ·
                by_cases h470_476 : b<473
                ·
                  by_cases h470_473 : b<471
                  ·
                    have he : b=470 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0470[255]!<recordKey false heavyFrame05Block0471[0]!
                    have h := of_decide_eq_true heavyFrame05Block0471_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0470_size_checked)] at h
                    exact h
                  ·
                    by_cases h471_473 : b<472
                    ·
                      have he : b=471 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0471[255]!<recordKey false heavyFrame05Block0472[0]!
                      have h := of_decide_eq_true heavyFrame05Block0472_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0471_size_checked)] at h
                      exact h
                    ·
                      have he : b=472 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0472[255]!<recordKey false heavyFrame05Block0473[0]!
                      have h := of_decide_eq_true heavyFrame05Block0473_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0472_size_checked)] at h
                      exact h
                ·
                  by_cases h473_476 : b<474
                  ·
                    have he : b=473 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0473[255]!<recordKey false heavyFrame05Block0474[0]!
                    have h := of_decide_eq_true heavyFrame05Block0474_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0473_size_checked)] at h
                    exact h
                  ·
                    by_cases h474_476 : b<475
                    ·
                      have he : b=474 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0474[255]!<recordKey false heavyFrame05Block0475[0]!
                      have h := of_decide_eq_true heavyFrame05Block0475_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0474_size_checked)] at h
                      exact h
                    ·
                      have he : b=475 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0475[255]!<recordKey false heavyFrame05Block0476[0]!
                      have h := of_decide_eq_true heavyFrame05Block0476_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0475_size_checked)] at h
                      exact h
          ·
            by_cases h476_497 : b<486
            ·
              by_cases h476_486 : b<481
              ·
                by_cases h476_481 : b<478
                ·
                  by_cases h476_478 : b<477
                  ·
                    have he : b=476 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0476[255]!<recordKey false heavyFrame05Block0477[0]!
                    have h := of_decide_eq_true heavyFrame05Block0477_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0476_size_checked)] at h
                    exact h
                  ·
                    have he : b=477 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0477[255]!<recordKey false heavyFrame05Block0478[0]!
                    have h := of_decide_eq_true heavyFrame05Block0478_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0477_size_checked)] at h
                    exact h
                ·
                  by_cases h478_481 : b<479
                  ·
                    have he : b=478 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0478[255]!<recordKey false heavyFrame05Block0479[0]!
                    have h := of_decide_eq_true heavyFrame05Block0479_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0478_size_checked)] at h
                    exact h
                  ·
                    by_cases h479_481 : b<480
                    ·
                      have he : b=479 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0479[255]!<recordKey false heavyFrame05Block0480[0]!
                      have h := of_decide_eq_true heavyFrame05Block0480_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0479_size_checked)] at h
                      exact h
                    ·
                      have he : b=480 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0480[255]!<recordKey false heavyFrame05Block0481[0]!
                      have h := of_decide_eq_true heavyFrame05Block0481_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0480_size_checked)] at h
                      exact h
              ·
                by_cases h481_486 : b<483
                ·
                  by_cases h481_483 : b<482
                  ·
                    have he : b=481 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0481[255]!<recordKey false heavyFrame05Block0482[0]!
                    have h := of_decide_eq_true heavyFrame05Block0482_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0481_size_checked)] at h
                    exact h
                  ·
                    have he : b=482 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0482[255]!<recordKey false heavyFrame05Block0483[0]!
                    have h := of_decide_eq_true heavyFrame05Block0483_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0482_size_checked)] at h
                    exact h
                ·
                  by_cases h483_486 : b<484
                  ·
                    have he : b=483 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0483[255]!<recordKey false heavyFrame05Block0484[0]!
                    have h := of_decide_eq_true heavyFrame05Block0484_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0483_size_checked)] at h
                    exact h
                  ·
                    by_cases h484_486 : b<485
                    ·
                      have he : b=484 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0484[255]!<recordKey false heavyFrame05Block0485[0]!
                      have h := of_decide_eq_true heavyFrame05Block0485_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0484_size_checked)] at h
                      exact h
                    ·
                      have he : b=485 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0485[255]!<recordKey false heavyFrame05Block0486[0]!
                      have h := of_decide_eq_true heavyFrame05Block0486_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0485_size_checked)] at h
                      exact h
            ·
              by_cases h486_497 : b<491
              ·
                by_cases h486_491 : b<488
                ·
                  by_cases h486_488 : b<487
                  ·
                    have he : b=486 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0486[255]!<recordKey false heavyFrame05Block0487[0]!
                    have h := of_decide_eq_true heavyFrame05Block0487_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0486_size_checked)] at h
                    exact h
                  ·
                    have he : b=487 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0487[255]!<recordKey false heavyFrame05Block0488[0]!
                    have h := of_decide_eq_true heavyFrame05Block0488_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0487_size_checked)] at h
                    exact h
                ·
                  by_cases h488_491 : b<489
                  ·
                    have he : b=488 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0488[255]!<recordKey false heavyFrame05Block0489[0]!
                    have h := of_decide_eq_true heavyFrame05Block0489_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0488_size_checked)] at h
                    exact h
                  ·
                    by_cases h489_491 : b<490
                    ·
                      have he : b=489 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0489[255]!<recordKey false heavyFrame05Block0490[0]!
                      have h := of_decide_eq_true heavyFrame05Block0490_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0489_size_checked)] at h
                      exact h
                    ·
                      have he : b=490 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0490[255]!<recordKey false heavyFrame05Block0491[0]!
                      have h := of_decide_eq_true heavyFrame05Block0491_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0490_size_checked)] at h
                      exact h
              ·
                by_cases h491_497 : b<494
                ·
                  by_cases h491_494 : b<492
                  ·
                    have he : b=491 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0491[255]!<recordKey false heavyFrame05Block0492[0]!
                    have h := of_decide_eq_true heavyFrame05Block0492_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0491_size_checked)] at h
                    exact h
                  ·
                    by_cases h492_494 : b<493
                    ·
                      have he : b=492 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0492[255]!<recordKey false heavyFrame05Block0493[0]!
                      have h := of_decide_eq_true heavyFrame05Block0493_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0492_size_checked)] at h
                      exact h
                    ·
                      have he : b=493 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0493[255]!<recordKey false heavyFrame05Block0494[0]!
                      have h := of_decide_eq_true heavyFrame05Block0494_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0493_size_checked)] at h
                      exact h
                ·
                  by_cases h494_497 : b<495
                  ·
                    have he : b=494 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0494[255]!<recordKey false heavyFrame05Block0495[0]!
                    have h := of_decide_eq_true heavyFrame05Block0495_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0494_size_checked)] at h
                    exact h
                  ·
                    by_cases h495_497 : b<496
                    ·
                      have he : b=495 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0495[255]!<recordKey false heavyFrame05Block0496[0]!
                      have h := of_decide_eq_true heavyFrame05Block0496_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0495_size_checked)] at h
                      exact h
                    ·
                      have he : b=496 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0496[255]!<recordKey false heavyFrame05Block0497[0]!
                      have h := of_decide_eq_true heavyFrame05Block0497_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0496_size_checked)] at h
                      exact h
    ·
      by_cases h497_663 : b<580
      ·
        by_cases h497_580 : b<538
        ·
          by_cases h497_538 : b<517
          ·
            by_cases h497_517 : b<507
            ·
              by_cases h497_507 : b<502
              ·
                by_cases h497_502 : b<499
                ·
                  by_cases h497_499 : b<498
                  ·
                    have he : b=497 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0497[255]!<recordKey false heavyFrame05Block0498[0]!
                    have h := of_decide_eq_true heavyFrame05Block0498_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0497_size_checked)] at h
                    exact h
                  ·
                    have he : b=498 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0498[255]!<recordKey false heavyFrame05Block0499[0]!
                    have h := of_decide_eq_true heavyFrame05Block0499_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0498_size_checked)] at h
                    exact h
                ·
                  by_cases h499_502 : b<500
                  ·
                    have he : b=499 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0499[255]!<recordKey false heavyFrame05Block0500[0]!
                    have h := of_decide_eq_true heavyFrame05Block0500_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0499_size_checked)] at h
                    exact h
                  ·
                    by_cases h500_502 : b<501
                    ·
                      have he : b=500 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0500[255]!<recordKey false heavyFrame05Block0501[0]!
                      have h := of_decide_eq_true heavyFrame05Block0501_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0500_size_checked)] at h
                      exact h
                    ·
                      have he : b=501 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0501[255]!<recordKey false heavyFrame05Block0502[0]!
                      have h := of_decide_eq_true heavyFrame05Block0502_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0501_size_checked)] at h
                      exact h
              ·
                by_cases h502_507 : b<504
                ·
                  by_cases h502_504 : b<503
                  ·
                    have he : b=502 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0502[255]!<recordKey false heavyFrame05Block0503[0]!
                    have h := of_decide_eq_true heavyFrame05Block0503_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0502_size_checked)] at h
                    exact h
                  ·
                    have he : b=503 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0503[255]!<recordKey false heavyFrame05Block0504[0]!
                    have h := of_decide_eq_true heavyFrame05Block0504_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0503_size_checked)] at h
                    exact h
                ·
                  by_cases h504_507 : b<505
                  ·
                    have he : b=504 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0504[255]!<recordKey false heavyFrame05Block0505[0]!
                    have h := of_decide_eq_true heavyFrame05Block0505_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0504_size_checked)] at h
                    exact h
                  ·
                    by_cases h505_507 : b<506
                    ·
                      have he : b=505 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0505[255]!<recordKey false heavyFrame05Block0506[0]!
                      have h := of_decide_eq_true heavyFrame05Block0506_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0505_size_checked)] at h
                      exact h
                    ·
                      have he : b=506 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0506[255]!<recordKey false heavyFrame05Block0507[0]!
                      have h := of_decide_eq_true heavyFrame05Block0507_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0506_size_checked)] at h
                      exact h
            ·
              by_cases h507_517 : b<512
              ·
                by_cases h507_512 : b<509
                ·
                  by_cases h507_509 : b<508
                  ·
                    have he : b=507 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0507[255]!<recordKey false heavyFrame05Block0508[0]!
                    have h := of_decide_eq_true heavyFrame05Block0508_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0507_size_checked)] at h
                    exact h
                  ·
                    have he : b=508 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0508[255]!<recordKey false heavyFrame05Block0509[0]!
                    have h := of_decide_eq_true heavyFrame05Block0509_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0508_size_checked)] at h
                    exact h
                ·
                  by_cases h509_512 : b<510
                  ·
                    have he : b=509 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0509[255]!<recordKey false heavyFrame05Block0510[0]!
                    have h := of_decide_eq_true heavyFrame05Block0510_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0509_size_checked)] at h
                    exact h
                  ·
                    by_cases h510_512 : b<511
                    ·
                      have he : b=510 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0510[255]!<recordKey false heavyFrame05Block0511[0]!
                      have h := of_decide_eq_true heavyFrame05Block0511_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0510_size_checked)] at h
                      exact h
                    ·
                      have he : b=511 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0511[255]!<recordKey false heavyFrame05Block0512[0]!
                      have h := of_decide_eq_true heavyFrame05Block0512_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0511_size_checked)] at h
                      exact h
              ·
                by_cases h512_517 : b<514
                ·
                  by_cases h512_514 : b<513
                  ·
                    have he : b=512 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0512[255]!<recordKey false heavyFrame05Block0513[0]!
                    have h := of_decide_eq_true heavyFrame05Block0513_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0512_size_checked)] at h
                    exact h
                  ·
                    have he : b=513 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0513[255]!<recordKey false heavyFrame05Block0514[0]!
                    have h := of_decide_eq_true heavyFrame05Block0514_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0513_size_checked)] at h
                    exact h
                ·
                  by_cases h514_517 : b<515
                  ·
                    have he : b=514 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0514[255]!<recordKey false heavyFrame05Block0515[0]!
                    have h := of_decide_eq_true heavyFrame05Block0515_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0514_size_checked)] at h
                    exact h
                  ·
                    by_cases h515_517 : b<516
                    ·
                      have he : b=515 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0515[255]!<recordKey false heavyFrame05Block0516[0]!
                      have h := of_decide_eq_true heavyFrame05Block0516_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0515_size_checked)] at h
                      exact h
                    ·
                      have he : b=516 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0516[255]!<recordKey false heavyFrame05Block0517[0]!
                      have h := of_decide_eq_true heavyFrame05Block0517_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0516_size_checked)] at h
                      exact h
          ·
            by_cases h517_538 : b<527
            ·
              by_cases h517_527 : b<522
              ·
                by_cases h517_522 : b<519
                ·
                  by_cases h517_519 : b<518
                  ·
                    have he : b=517 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0517[255]!<recordKey false heavyFrame05Block0518[0]!
                    have h := of_decide_eq_true heavyFrame05Block0518_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0517_size_checked)] at h
                    exact h
                  ·
                    have he : b=518 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0518[255]!<recordKey false heavyFrame05Block0519[0]!
                    have h := of_decide_eq_true heavyFrame05Block0519_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0518_size_checked)] at h
                    exact h
                ·
                  by_cases h519_522 : b<520
                  ·
                    have he : b=519 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0519[255]!<recordKey false heavyFrame05Block0520[0]!
                    have h := of_decide_eq_true heavyFrame05Block0520_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0519_size_checked)] at h
                    exact h
                  ·
                    by_cases h520_522 : b<521
                    ·
                      have he : b=520 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0520[255]!<recordKey false heavyFrame05Block0521[0]!
                      have h := of_decide_eq_true heavyFrame05Block0521_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0520_size_checked)] at h
                      exact h
                    ·
                      have he : b=521 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0521[255]!<recordKey false heavyFrame05Block0522[0]!
                      have h := of_decide_eq_true heavyFrame05Block0522_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0521_size_checked)] at h
                      exact h
              ·
                by_cases h522_527 : b<524
                ·
                  by_cases h522_524 : b<523
                  ·
                    have he : b=522 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0522[255]!<recordKey false heavyFrame05Block0523[0]!
                    have h := of_decide_eq_true heavyFrame05Block0523_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0522_size_checked)] at h
                    exact h
                  ·
                    have he : b=523 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0523[255]!<recordKey false heavyFrame05Block0524[0]!
                    have h := of_decide_eq_true heavyFrame05Block0524_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0523_size_checked)] at h
                    exact h
                ·
                  by_cases h524_527 : b<525
                  ·
                    have he : b=524 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0524[255]!<recordKey false heavyFrame05Block0525[0]!
                    have h := of_decide_eq_true heavyFrame05Block0525_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0524_size_checked)] at h
                    exact h
                  ·
                    by_cases h525_527 : b<526
                    ·
                      have he : b=525 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0525[255]!<recordKey false heavyFrame05Block0526[0]!
                      have h := of_decide_eq_true heavyFrame05Block0526_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0525_size_checked)] at h
                      exact h
                    ·
                      have he : b=526 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0526[255]!<recordKey false heavyFrame05Block0527[0]!
                      have h := of_decide_eq_true heavyFrame05Block0527_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0526_size_checked)] at h
                      exact h
            ·
              by_cases h527_538 : b<532
              ·
                by_cases h527_532 : b<529
                ·
                  by_cases h527_529 : b<528
                  ·
                    have he : b=527 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0527[255]!<recordKey false heavyFrame05Block0528[0]!
                    have h := of_decide_eq_true heavyFrame05Block0528_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0527_size_checked)] at h
                    exact h
                  ·
                    have he : b=528 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0528[255]!<recordKey false heavyFrame05Block0529[0]!
                    have h := of_decide_eq_true heavyFrame05Block0529_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0528_size_checked)] at h
                    exact h
                ·
                  by_cases h529_532 : b<530
                  ·
                    have he : b=529 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0529[255]!<recordKey false heavyFrame05Block0530[0]!
                    have h := of_decide_eq_true heavyFrame05Block0530_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0529_size_checked)] at h
                    exact h
                  ·
                    by_cases h530_532 : b<531
                    ·
                      have he : b=530 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0530[255]!<recordKey false heavyFrame05Block0531[0]!
                      have h := of_decide_eq_true heavyFrame05Block0531_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0530_size_checked)] at h
                      exact h
                    ·
                      have he : b=531 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0531[255]!<recordKey false heavyFrame05Block0532[0]!
                      have h := of_decide_eq_true heavyFrame05Block0532_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0531_size_checked)] at h
                      exact h
              ·
                by_cases h532_538 : b<535
                ·
                  by_cases h532_535 : b<533
                  ·
                    have he : b=532 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0532[255]!<recordKey false heavyFrame05Block0533[0]!
                    have h := of_decide_eq_true heavyFrame05Block0533_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0532_size_checked)] at h
                    exact h
                  ·
                    by_cases h533_535 : b<534
                    ·
                      have he : b=533 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0533[255]!<recordKey false heavyFrame05Block0534[0]!
                      have h := of_decide_eq_true heavyFrame05Block0534_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0533_size_checked)] at h
                      exact h
                    ·
                      have he : b=534 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0534[255]!<recordKey false heavyFrame05Block0535[0]!
                      have h := of_decide_eq_true heavyFrame05Block0535_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0534_size_checked)] at h
                      exact h
                ·
                  by_cases h535_538 : b<536
                  ·
                    have he : b=535 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0535[255]!<recordKey false heavyFrame05Block0536[0]!
                    have h := of_decide_eq_true heavyFrame05Block0536_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0535_size_checked)] at h
                    exact h
                  ·
                    by_cases h536_538 : b<537
                    ·
                      have he : b=536 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0536[255]!<recordKey false heavyFrame05Block0537[0]!
                      have h := of_decide_eq_true heavyFrame05Block0537_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0536_size_checked)] at h
                      exact h
                    ·
                      have he : b=537 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0537[255]!<recordKey false heavyFrame05Block0538[0]!
                      have h := of_decide_eq_true heavyFrame05Block0538_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0537_size_checked)] at h
                      exact h
        ·
          by_cases h538_580 : b<559
          ·
            by_cases h538_559 : b<548
            ·
              by_cases h538_548 : b<543
              ·
                by_cases h538_543 : b<540
                ·
                  by_cases h538_540 : b<539
                  ·
                    have he : b=538 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0538[255]!<recordKey false heavyFrame05Block0539[0]!
                    have h := of_decide_eq_true heavyFrame05Block0539_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0538_size_checked)] at h
                    exact h
                  ·
                    have he : b=539 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0539[255]!<recordKey false heavyFrame05Block0540[0]!
                    have h := of_decide_eq_true heavyFrame05Block0540_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0539_size_checked)] at h
                    exact h
                ·
                  by_cases h540_543 : b<541
                  ·
                    have he : b=540 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0540[255]!<recordKey false heavyFrame05Block0541[0]!
                    have h := of_decide_eq_true heavyFrame05Block0541_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0540_size_checked)] at h
                    exact h
                  ·
                    by_cases h541_543 : b<542
                    ·
                      have he : b=541 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0541[255]!<recordKey false heavyFrame05Block0542[0]!
                      have h := of_decide_eq_true heavyFrame05Block0542_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0541_size_checked)] at h
                      exact h
                    ·
                      have he : b=542 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0542[255]!<recordKey false heavyFrame05Block0543[0]!
                      have h := of_decide_eq_true heavyFrame05Block0543_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0542_size_checked)] at h
                      exact h
              ·
                by_cases h543_548 : b<545
                ·
                  by_cases h543_545 : b<544
                  ·
                    have he : b=543 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0543[255]!<recordKey false heavyFrame05Block0544[0]!
                    have h := of_decide_eq_true heavyFrame05Block0544_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0543_size_checked)] at h
                    exact h
                  ·
                    have he : b=544 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0544[255]!<recordKey false heavyFrame05Block0545[0]!
                    have h := of_decide_eq_true heavyFrame05Block0545_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0544_size_checked)] at h
                    exact h
                ·
                  by_cases h545_548 : b<546
                  ·
                    have he : b=545 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0545[255]!<recordKey false heavyFrame05Block0546[0]!
                    have h := of_decide_eq_true heavyFrame05Block0546_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0545_size_checked)] at h
                    exact h
                  ·
                    by_cases h546_548 : b<547
                    ·
                      have he : b=546 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0546[255]!<recordKey false heavyFrame05Block0547[0]!
                      have h := of_decide_eq_true heavyFrame05Block0547_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0546_size_checked)] at h
                      exact h
                    ·
                      have he : b=547 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0547[255]!<recordKey false heavyFrame05Block0548[0]!
                      have h := of_decide_eq_true heavyFrame05Block0548_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0547_size_checked)] at h
                      exact h
            ·
              by_cases h548_559 : b<553
              ·
                by_cases h548_553 : b<550
                ·
                  by_cases h548_550 : b<549
                  ·
                    have he : b=548 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0548[255]!<recordKey false heavyFrame05Block0549[0]!
                    have h := of_decide_eq_true heavyFrame05Block0549_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0548_size_checked)] at h
                    exact h
                  ·
                    have he : b=549 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0549[255]!<recordKey false heavyFrame05Block0550[0]!
                    have h := of_decide_eq_true heavyFrame05Block0550_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0549_size_checked)] at h
                    exact h
                ·
                  by_cases h550_553 : b<551
                  ·
                    have he : b=550 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0550[255]!<recordKey false heavyFrame05Block0551[0]!
                    have h := of_decide_eq_true heavyFrame05Block0551_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0550_size_checked)] at h
                    exact h
                  ·
                    by_cases h551_553 : b<552
                    ·
                      have he : b=551 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0551[255]!<recordKey false heavyFrame05Block0552[0]!
                      have h := of_decide_eq_true heavyFrame05Block0552_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0551_size_checked)] at h
                      exact h
                    ·
                      have he : b=552 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0552[255]!<recordKey false heavyFrame05Block0553[0]!
                      have h := of_decide_eq_true heavyFrame05Block0553_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0552_size_checked)] at h
                      exact h
              ·
                by_cases h553_559 : b<556
                ·
                  by_cases h553_556 : b<554
                  ·
                    have he : b=553 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0553[255]!<recordKey false heavyFrame05Block0554[0]!
                    have h := of_decide_eq_true heavyFrame05Block0554_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0553_size_checked)] at h
                    exact h
                  ·
                    by_cases h554_556 : b<555
                    ·
                      have he : b=554 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0554[255]!<recordKey false heavyFrame05Block0555[0]!
                      have h := of_decide_eq_true heavyFrame05Block0555_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0554_size_checked)] at h
                      exact h
                    ·
                      have he : b=555 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0555[255]!<recordKey false heavyFrame05Block0556[0]!
                      have h := of_decide_eq_true heavyFrame05Block0556_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0555_size_checked)] at h
                      exact h
                ·
                  by_cases h556_559 : b<557
                  ·
                    have he : b=556 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0556[255]!<recordKey false heavyFrame05Block0557[0]!
                    have h := of_decide_eq_true heavyFrame05Block0557_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0556_size_checked)] at h
                    exact h
                  ·
                    by_cases h557_559 : b<558
                    ·
                      have he : b=557 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0557[255]!<recordKey false heavyFrame05Block0558[0]!
                      have h := of_decide_eq_true heavyFrame05Block0558_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0557_size_checked)] at h
                      exact h
                    ·
                      have he : b=558 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0558[255]!<recordKey false heavyFrame05Block0559[0]!
                      have h := of_decide_eq_true heavyFrame05Block0559_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0558_size_checked)] at h
                      exact h
          ·
            by_cases h559_580 : b<569
            ·
              by_cases h559_569 : b<564
              ·
                by_cases h559_564 : b<561
                ·
                  by_cases h559_561 : b<560
                  ·
                    have he : b=559 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0559[255]!<recordKey false heavyFrame05Block0560[0]!
                    have h := of_decide_eq_true heavyFrame05Block0560_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0559_size_checked)] at h
                    exact h
                  ·
                    have he : b=560 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0560[255]!<recordKey false heavyFrame05Block0561[0]!
                    have h := of_decide_eq_true heavyFrame05Block0561_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0560_size_checked)] at h
                    exact h
                ·
                  by_cases h561_564 : b<562
                  ·
                    have he : b=561 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0561[255]!<recordKey false heavyFrame05Block0562[0]!
                    have h := of_decide_eq_true heavyFrame05Block0562_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0561_size_checked)] at h
                    exact h
                  ·
                    by_cases h562_564 : b<563
                    ·
                      have he : b=562 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0562[255]!<recordKey false heavyFrame05Block0563[0]!
                      have h := of_decide_eq_true heavyFrame05Block0563_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0562_size_checked)] at h
                      exact h
                    ·
                      have he : b=563 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0563[255]!<recordKey false heavyFrame05Block0564[0]!
                      have h := of_decide_eq_true heavyFrame05Block0564_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0563_size_checked)] at h
                      exact h
              ·
                by_cases h564_569 : b<566
                ·
                  by_cases h564_566 : b<565
                  ·
                    have he : b=564 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0564[255]!<recordKey false heavyFrame05Block0565[0]!
                    have h := of_decide_eq_true heavyFrame05Block0565_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0564_size_checked)] at h
                    exact h
                  ·
                    have he : b=565 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0565[255]!<recordKey false heavyFrame05Block0566[0]!
                    have h := of_decide_eq_true heavyFrame05Block0566_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0565_size_checked)] at h
                    exact h
                ·
                  by_cases h566_569 : b<567
                  ·
                    have he : b=566 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0566[255]!<recordKey false heavyFrame05Block0567[0]!
                    have h := of_decide_eq_true heavyFrame05Block0567_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0566_size_checked)] at h
                    exact h
                  ·
                    by_cases h567_569 : b<568
                    ·
                      have he : b=567 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0567[255]!<recordKey false heavyFrame05Block0568[0]!
                      have h := of_decide_eq_true heavyFrame05Block0568_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0567_size_checked)] at h
                      exact h
                    ·
                      have he : b=568 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0568[255]!<recordKey false heavyFrame05Block0569[0]!
                      have h := of_decide_eq_true heavyFrame05Block0569_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0568_size_checked)] at h
                      exact h
            ·
              by_cases h569_580 : b<574
              ·
                by_cases h569_574 : b<571
                ·
                  by_cases h569_571 : b<570
                  ·
                    have he : b=569 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0569[255]!<recordKey false heavyFrame05Block0570[0]!
                    have h := of_decide_eq_true heavyFrame05Block0570_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0569_size_checked)] at h
                    exact h
                  ·
                    have he : b=570 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0570[255]!<recordKey false heavyFrame05Block0571[0]!
                    have h := of_decide_eq_true heavyFrame05Block0571_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0570_size_checked)] at h
                    exact h
                ·
                  by_cases h571_574 : b<572
                  ·
                    have he : b=571 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0571[255]!<recordKey false heavyFrame05Block0572[0]!
                    have h := of_decide_eq_true heavyFrame05Block0572_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0571_size_checked)] at h
                    exact h
                  ·
                    by_cases h572_574 : b<573
                    ·
                      have he : b=572 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0572[255]!<recordKey false heavyFrame05Block0573[0]!
                      have h := of_decide_eq_true heavyFrame05Block0573_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0572_size_checked)] at h
                      exact h
                    ·
                      have he : b=573 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0573[255]!<recordKey false heavyFrame05Block0574[0]!
                      have h := of_decide_eq_true heavyFrame05Block0574_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0573_size_checked)] at h
                      exact h
              ·
                by_cases h574_580 : b<577
                ·
                  by_cases h574_577 : b<575
                  ·
                    have he : b=574 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0574[255]!<recordKey false heavyFrame05Block0575[0]!
                    have h := of_decide_eq_true heavyFrame05Block0575_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0574_size_checked)] at h
                    exact h
                  ·
                    by_cases h575_577 : b<576
                    ·
                      have he : b=575 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0575[255]!<recordKey false heavyFrame05Block0576[0]!
                      have h := of_decide_eq_true heavyFrame05Block0576_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0575_size_checked)] at h
                      exact h
                    ·
                      have he : b=576 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0576[255]!<recordKey false heavyFrame05Block0577[0]!
                      have h := of_decide_eq_true heavyFrame05Block0577_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0576_size_checked)] at h
                      exact h
                ·
                  by_cases h577_580 : b<578
                  ·
                    have he : b=577 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0577[255]!<recordKey false heavyFrame05Block0578[0]!
                    have h := of_decide_eq_true heavyFrame05Block0578_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0577_size_checked)] at h
                    exact h
                  ·
                    by_cases h578_580 : b<579
                    ·
                      have he : b=578 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0578[255]!<recordKey false heavyFrame05Block0579[0]!
                      have h := of_decide_eq_true heavyFrame05Block0579_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0578_size_checked)] at h
                      exact h
                    ·
                      have he : b=579 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0579[255]!<recordKey false heavyFrame05Block0580[0]!
                      have h := of_decide_eq_true heavyFrame05Block0580_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0579_size_checked)] at h
                      exact h
      ·
        by_cases h580_663 : b<621
        ·
          by_cases h580_621 : b<600
          ·
            by_cases h580_600 : b<590
            ·
              by_cases h580_590 : b<585
              ·
                by_cases h580_585 : b<582
                ·
                  by_cases h580_582 : b<581
                  ·
                    have he : b=580 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0580[255]!<recordKey false heavyFrame05Block0581[0]!
                    have h := of_decide_eq_true heavyFrame05Block0581_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0580_size_checked)] at h
                    exact h
                  ·
                    have he : b=581 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0581[255]!<recordKey false heavyFrame05Block0582[0]!
                    have h := of_decide_eq_true heavyFrame05Block0582_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0581_size_checked)] at h
                    exact h
                ·
                  by_cases h582_585 : b<583
                  ·
                    have he : b=582 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0582[255]!<recordKey false heavyFrame05Block0583[0]!
                    have h := of_decide_eq_true heavyFrame05Block0583_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0582_size_checked)] at h
                    exact h
                  ·
                    by_cases h583_585 : b<584
                    ·
                      have he : b=583 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0583[255]!<recordKey false heavyFrame05Block0584[0]!
                      have h := of_decide_eq_true heavyFrame05Block0584_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0583_size_checked)] at h
                      exact h
                    ·
                      have he : b=584 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0584[255]!<recordKey false heavyFrame05Block0585[0]!
                      have h := of_decide_eq_true heavyFrame05Block0585_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0584_size_checked)] at h
                      exact h
              ·
                by_cases h585_590 : b<587
                ·
                  by_cases h585_587 : b<586
                  ·
                    have he : b=585 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0585[255]!<recordKey false heavyFrame05Block0586[0]!
                    have h := of_decide_eq_true heavyFrame05Block0586_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0585_size_checked)] at h
                    exact h
                  ·
                    have he : b=586 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0586[255]!<recordKey false heavyFrame05Block0587[0]!
                    have h := of_decide_eq_true heavyFrame05Block0587_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0586_size_checked)] at h
                    exact h
                ·
                  by_cases h587_590 : b<588
                  ·
                    have he : b=587 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0587[255]!<recordKey false heavyFrame05Block0588[0]!
                    have h := of_decide_eq_true heavyFrame05Block0588_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0587_size_checked)] at h
                    exact h
                  ·
                    by_cases h588_590 : b<589
                    ·
                      have he : b=588 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0588[255]!<recordKey false heavyFrame05Block0589[0]!
                      have h := of_decide_eq_true heavyFrame05Block0589_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0588_size_checked)] at h
                      exact h
                    ·
                      have he : b=589 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0589[255]!<recordKey false heavyFrame05Block0590[0]!
                      have h := of_decide_eq_true heavyFrame05Block0590_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0589_size_checked)] at h
                      exact h
            ·
              by_cases h590_600 : b<595
              ·
                by_cases h590_595 : b<592
                ·
                  by_cases h590_592 : b<591
                  ·
                    have he : b=590 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0590[255]!<recordKey false heavyFrame05Block0591[0]!
                    have h := of_decide_eq_true heavyFrame05Block0591_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0590_size_checked)] at h
                    exact h
                  ·
                    have he : b=591 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0591[255]!<recordKey false heavyFrame05Block0592[0]!
                    have h := of_decide_eq_true heavyFrame05Block0592_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0591_size_checked)] at h
                    exact h
                ·
                  by_cases h592_595 : b<593
                  ·
                    have he : b=592 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0592[255]!<recordKey false heavyFrame05Block0593[0]!
                    have h := of_decide_eq_true heavyFrame05Block0593_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0592_size_checked)] at h
                    exact h
                  ·
                    by_cases h593_595 : b<594
                    ·
                      have he : b=593 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0593[255]!<recordKey false heavyFrame05Block0594[0]!
                      have h := of_decide_eq_true heavyFrame05Block0594_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0593_size_checked)] at h
                      exact h
                    ·
                      have he : b=594 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0594[255]!<recordKey false heavyFrame05Block0595[0]!
                      have h := of_decide_eq_true heavyFrame05Block0595_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0594_size_checked)] at h
                      exact h
              ·
                by_cases h595_600 : b<597
                ·
                  by_cases h595_597 : b<596
                  ·
                    have he : b=595 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0595[255]!<recordKey false heavyFrame05Block0596[0]!
                    have h := of_decide_eq_true heavyFrame05Block0596_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0595_size_checked)] at h
                    exact h
                  ·
                    have he : b=596 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0596[255]!<recordKey false heavyFrame05Block0597[0]!
                    have h := of_decide_eq_true heavyFrame05Block0597_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0596_size_checked)] at h
                    exact h
                ·
                  by_cases h597_600 : b<598
                  ·
                    have he : b=597 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0597[255]!<recordKey false heavyFrame05Block0598[0]!
                    have h := of_decide_eq_true heavyFrame05Block0598_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0597_size_checked)] at h
                    exact h
                  ·
                    by_cases h598_600 : b<599
                    ·
                      have he : b=598 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0598[255]!<recordKey false heavyFrame05Block0599[0]!
                      have h := of_decide_eq_true heavyFrame05Block0599_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0598_size_checked)] at h
                      exact h
                    ·
                      have he : b=599 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0599[255]!<recordKey false heavyFrame05Block0600[0]!
                      have h := of_decide_eq_true heavyFrame05Block0600_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0599_size_checked)] at h
                      exact h
          ·
            by_cases h600_621 : b<610
            ·
              by_cases h600_610 : b<605
              ·
                by_cases h600_605 : b<602
                ·
                  by_cases h600_602 : b<601
                  ·
                    have he : b=600 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0600[255]!<recordKey false heavyFrame05Block0601[0]!
                    have h := of_decide_eq_true heavyFrame05Block0601_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0600_size_checked)] at h
                    exact h
                  ·
                    have he : b=601 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0601[255]!<recordKey false heavyFrame05Block0602[0]!
                    have h := of_decide_eq_true heavyFrame05Block0602_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0601_size_checked)] at h
                    exact h
                ·
                  by_cases h602_605 : b<603
                  ·
                    have he : b=602 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0602[255]!<recordKey false heavyFrame05Block0603[0]!
                    have h := of_decide_eq_true heavyFrame05Block0603_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0602_size_checked)] at h
                    exact h
                  ·
                    by_cases h603_605 : b<604
                    ·
                      have he : b=603 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0603[255]!<recordKey false heavyFrame05Block0604[0]!
                      have h := of_decide_eq_true heavyFrame05Block0604_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0603_size_checked)] at h
                      exact h
                    ·
                      have he : b=604 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0604[255]!<recordKey false heavyFrame05Block0605[0]!
                      have h := of_decide_eq_true heavyFrame05Block0605_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0604_size_checked)] at h
                      exact h
              ·
                by_cases h605_610 : b<607
                ·
                  by_cases h605_607 : b<606
                  ·
                    have he : b=605 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0605[255]!<recordKey false heavyFrame05Block0606[0]!
                    have h := of_decide_eq_true heavyFrame05Block0606_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0605_size_checked)] at h
                    exact h
                  ·
                    have he : b=606 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0606[255]!<recordKey false heavyFrame05Block0607[0]!
                    have h := of_decide_eq_true heavyFrame05Block0607_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0606_size_checked)] at h
                    exact h
                ·
                  by_cases h607_610 : b<608
                  ·
                    have he : b=607 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0607[255]!<recordKey false heavyFrame05Block0608[0]!
                    have h := of_decide_eq_true heavyFrame05Block0608_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0607_size_checked)] at h
                    exact h
                  ·
                    by_cases h608_610 : b<609
                    ·
                      have he : b=608 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0608[255]!<recordKey false heavyFrame05Block0609[0]!
                      have h := of_decide_eq_true heavyFrame05Block0609_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0608_size_checked)] at h
                      exact h
                    ·
                      have he : b=609 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0609[255]!<recordKey false heavyFrame05Block0610[0]!
                      have h := of_decide_eq_true heavyFrame05Block0610_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0609_size_checked)] at h
                      exact h
            ·
              by_cases h610_621 : b<615
              ·
                by_cases h610_615 : b<612
                ·
                  by_cases h610_612 : b<611
                  ·
                    have he : b=610 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0610[255]!<recordKey false heavyFrame05Block0611[0]!
                    have h := of_decide_eq_true heavyFrame05Block0611_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0610_size_checked)] at h
                    exact h
                  ·
                    have he : b=611 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0611[255]!<recordKey false heavyFrame05Block0612[0]!
                    have h := of_decide_eq_true heavyFrame05Block0612_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0611_size_checked)] at h
                    exact h
                ·
                  by_cases h612_615 : b<613
                  ·
                    have he : b=612 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0612[255]!<recordKey false heavyFrame05Block0613[0]!
                    have h := of_decide_eq_true heavyFrame05Block0613_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0612_size_checked)] at h
                    exact h
                  ·
                    by_cases h613_615 : b<614
                    ·
                      have he : b=613 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0613[255]!<recordKey false heavyFrame05Block0614[0]!
                      have h := of_decide_eq_true heavyFrame05Block0614_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0613_size_checked)] at h
                      exact h
                    ·
                      have he : b=614 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0614[255]!<recordKey false heavyFrame05Block0615[0]!
                      have h := of_decide_eq_true heavyFrame05Block0615_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0614_size_checked)] at h
                      exact h
              ·
                by_cases h615_621 : b<618
                ·
                  by_cases h615_618 : b<616
                  ·
                    have he : b=615 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0615[255]!<recordKey false heavyFrame05Block0616[0]!
                    have h := of_decide_eq_true heavyFrame05Block0616_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0615_size_checked)] at h
                    exact h
                  ·
                    by_cases h616_618 : b<617
                    ·
                      have he : b=616 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0616[255]!<recordKey false heavyFrame05Block0617[0]!
                      have h := of_decide_eq_true heavyFrame05Block0617_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0616_size_checked)] at h
                      exact h
                    ·
                      have he : b=617 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0617[255]!<recordKey false heavyFrame05Block0618[0]!
                      have h := of_decide_eq_true heavyFrame05Block0618_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0617_size_checked)] at h
                      exact h
                ·
                  by_cases h618_621 : b<619
                  ·
                    have he : b=618 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0618[255]!<recordKey false heavyFrame05Block0619[0]!
                    have h := of_decide_eq_true heavyFrame05Block0619_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0618_size_checked)] at h
                    exact h
                  ·
                    by_cases h619_621 : b<620
                    ·
                      have he : b=619 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0619[255]!<recordKey false heavyFrame05Block0620[0]!
                      have h := of_decide_eq_true heavyFrame05Block0620_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0619_size_checked)] at h
                      exact h
                    ·
                      have he : b=620 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0620[255]!<recordKey false heavyFrame05Block0621[0]!
                      have h := of_decide_eq_true heavyFrame05Block0621_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0620_size_checked)] at h
                      exact h
        ·
          by_cases h621_663 : b<642
          ·
            by_cases h621_642 : b<631
            ·
              by_cases h621_631 : b<626
              ·
                by_cases h621_626 : b<623
                ·
                  by_cases h621_623 : b<622
                  ·
                    have he : b=621 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0621[255]!<recordKey false heavyFrame05Block0622[0]!
                    have h := of_decide_eq_true heavyFrame05Block0622_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0621_size_checked)] at h
                    exact h
                  ·
                    have he : b=622 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0622[255]!<recordKey false heavyFrame05Block0623[0]!
                    have h := of_decide_eq_true heavyFrame05Block0623_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0622_size_checked)] at h
                    exact h
                ·
                  by_cases h623_626 : b<624
                  ·
                    have he : b=623 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0623[255]!<recordKey false heavyFrame05Block0624[0]!
                    have h := of_decide_eq_true heavyFrame05Block0624_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0623_size_checked)] at h
                    exact h
                  ·
                    by_cases h624_626 : b<625
                    ·
                      have he : b=624 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0624[255]!<recordKey false heavyFrame05Block0625[0]!
                      have h := of_decide_eq_true heavyFrame05Block0625_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0624_size_checked)] at h
                      exact h
                    ·
                      have he : b=625 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0625[255]!<recordKey false heavyFrame05Block0626[0]!
                      have h := of_decide_eq_true heavyFrame05Block0626_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0625_size_checked)] at h
                      exact h
              ·
                by_cases h626_631 : b<628
                ·
                  by_cases h626_628 : b<627
                  ·
                    have he : b=626 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0626[255]!<recordKey false heavyFrame05Block0627[0]!
                    have h := of_decide_eq_true heavyFrame05Block0627_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0626_size_checked)] at h
                    exact h
                  ·
                    have he : b=627 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0627[255]!<recordKey false heavyFrame05Block0628[0]!
                    have h := of_decide_eq_true heavyFrame05Block0628_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0627_size_checked)] at h
                    exact h
                ·
                  by_cases h628_631 : b<629
                  ·
                    have he : b=628 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0628[255]!<recordKey false heavyFrame05Block0629[0]!
                    have h := of_decide_eq_true heavyFrame05Block0629_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0628_size_checked)] at h
                    exact h
                  ·
                    by_cases h629_631 : b<630
                    ·
                      have he : b=629 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0629[255]!<recordKey false heavyFrame05Block0630[0]!
                      have h := of_decide_eq_true heavyFrame05Block0630_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0629_size_checked)] at h
                      exact h
                    ·
                      have he : b=630 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0630[255]!<recordKey false heavyFrame05Block0631[0]!
                      have h := of_decide_eq_true heavyFrame05Block0631_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0630_size_checked)] at h
                      exact h
            ·
              by_cases h631_642 : b<636
              ·
                by_cases h631_636 : b<633
                ·
                  by_cases h631_633 : b<632
                  ·
                    have he : b=631 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0631[255]!<recordKey false heavyFrame05Block0632[0]!
                    have h := of_decide_eq_true heavyFrame05Block0632_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0631_size_checked)] at h
                    exact h
                  ·
                    have he : b=632 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0632[255]!<recordKey false heavyFrame05Block0633[0]!
                    have h := of_decide_eq_true heavyFrame05Block0633_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0632_size_checked)] at h
                    exact h
                ·
                  by_cases h633_636 : b<634
                  ·
                    have he : b=633 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0633[255]!<recordKey false heavyFrame05Block0634[0]!
                    have h := of_decide_eq_true heavyFrame05Block0634_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0633_size_checked)] at h
                    exact h
                  ·
                    by_cases h634_636 : b<635
                    ·
                      have he : b=634 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0634[255]!<recordKey false heavyFrame05Block0635[0]!
                      have h := of_decide_eq_true heavyFrame05Block0635_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0634_size_checked)] at h
                      exact h
                    ·
                      have he : b=635 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0635[255]!<recordKey false heavyFrame05Block0636[0]!
                      have h := of_decide_eq_true heavyFrame05Block0636_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0635_size_checked)] at h
                      exact h
              ·
                by_cases h636_642 : b<639
                ·
                  by_cases h636_639 : b<637
                  ·
                    have he : b=636 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0636[255]!<recordKey false heavyFrame05Block0637[0]!
                    have h := of_decide_eq_true heavyFrame05Block0637_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0636_size_checked)] at h
                    exact h
                  ·
                    by_cases h637_639 : b<638
                    ·
                      have he : b=637 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0637[255]!<recordKey false heavyFrame05Block0638[0]!
                      have h := of_decide_eq_true heavyFrame05Block0638_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0637_size_checked)] at h
                      exact h
                    ·
                      have he : b=638 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0638[255]!<recordKey false heavyFrame05Block0639[0]!
                      have h := of_decide_eq_true heavyFrame05Block0639_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0638_size_checked)] at h
                      exact h
                ·
                  by_cases h639_642 : b<640
                  ·
                    have he : b=639 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0639[255]!<recordKey false heavyFrame05Block0640[0]!
                    have h := of_decide_eq_true heavyFrame05Block0640_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0639_size_checked)] at h
                    exact h
                  ·
                    by_cases h640_642 : b<641
                    ·
                      have he : b=640 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0640[255]!<recordKey false heavyFrame05Block0641[0]!
                      have h := of_decide_eq_true heavyFrame05Block0641_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0640_size_checked)] at h
                      exact h
                    ·
                      have he : b=641 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0641[255]!<recordKey false heavyFrame05Block0642[0]!
                      have h := of_decide_eq_true heavyFrame05Block0642_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0641_size_checked)] at h
                      exact h
          ·
            by_cases h642_663 : b<652
            ·
              by_cases h642_652 : b<647
              ·
                by_cases h642_647 : b<644
                ·
                  by_cases h642_644 : b<643
                  ·
                    have he : b=642 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0642[255]!<recordKey false heavyFrame05Block0643[0]!
                    have h := of_decide_eq_true heavyFrame05Block0643_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0642_size_checked)] at h
                    exact h
                  ·
                    have he : b=643 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0643[255]!<recordKey false heavyFrame05Block0644[0]!
                    have h := of_decide_eq_true heavyFrame05Block0644_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0643_size_checked)] at h
                    exact h
                ·
                  by_cases h644_647 : b<645
                  ·
                    have he : b=644 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0644[255]!<recordKey false heavyFrame05Block0645[0]!
                    have h := of_decide_eq_true heavyFrame05Block0645_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0644_size_checked)] at h
                    exact h
                  ·
                    by_cases h645_647 : b<646
                    ·
                      have he : b=645 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0645[255]!<recordKey false heavyFrame05Block0646[0]!
                      have h := of_decide_eq_true heavyFrame05Block0646_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0645_size_checked)] at h
                      exact h
                    ·
                      have he : b=646 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0646[255]!<recordKey false heavyFrame05Block0647[0]!
                      have h := of_decide_eq_true heavyFrame05Block0647_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0646_size_checked)] at h
                      exact h
              ·
                by_cases h647_652 : b<649
                ·
                  by_cases h647_649 : b<648
                  ·
                    have he : b=647 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0647[255]!<recordKey false heavyFrame05Block0648[0]!
                    have h := of_decide_eq_true heavyFrame05Block0648_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0647_size_checked)] at h
                    exact h
                  ·
                    have he : b=648 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0648[255]!<recordKey false heavyFrame05Block0649[0]!
                    have h := of_decide_eq_true heavyFrame05Block0649_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0648_size_checked)] at h
                    exact h
                ·
                  by_cases h649_652 : b<650
                  ·
                    have he : b=649 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0649[255]!<recordKey false heavyFrame05Block0650[0]!
                    have h := of_decide_eq_true heavyFrame05Block0650_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0649_size_checked)] at h
                    exact h
                  ·
                    by_cases h650_652 : b<651
                    ·
                      have he : b=650 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0650[255]!<recordKey false heavyFrame05Block0651[0]!
                      have h := of_decide_eq_true heavyFrame05Block0651_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0650_size_checked)] at h
                      exact h
                    ·
                      have he : b=651 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0651[255]!<recordKey false heavyFrame05Block0652[0]!
                      have h := of_decide_eq_true heavyFrame05Block0652_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0651_size_checked)] at h
                      exact h
            ·
              by_cases h652_663 : b<657
              ·
                by_cases h652_657 : b<654
                ·
                  by_cases h652_654 : b<653
                  ·
                    have he : b=652 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0652[255]!<recordKey false heavyFrame05Block0653[0]!
                    have h := of_decide_eq_true heavyFrame05Block0653_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0652_size_checked)] at h
                    exact h
                  ·
                    have he : b=653 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0653[255]!<recordKey false heavyFrame05Block0654[0]!
                    have h := of_decide_eq_true heavyFrame05Block0654_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0653_size_checked)] at h
                    exact h
                ·
                  by_cases h654_657 : b<655
                  ·
                    have he : b=654 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0654[255]!<recordKey false heavyFrame05Block0655[0]!
                    have h := of_decide_eq_true heavyFrame05Block0655_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0654_size_checked)] at h
                    exact h
                  ·
                    by_cases h655_657 : b<656
                    ·
                      have he : b=655 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0655[255]!<recordKey false heavyFrame05Block0656[0]!
                      have h := of_decide_eq_true heavyFrame05Block0656_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0655_size_checked)] at h
                      exact h
                    ·
                      have he : b=656 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0656[255]!<recordKey false heavyFrame05Block0657[0]!
                      have h := of_decide_eq_true heavyFrame05Block0657_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0656_size_checked)] at h
                      exact h
              ·
                by_cases h657_663 : b<660
                ·
                  by_cases h657_660 : b<658
                  ·
                    have he : b=657 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0657[255]!<recordKey false heavyFrame05Block0658[0]!
                    have h := of_decide_eq_true heavyFrame05Block0658_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0657_size_checked)] at h
                    exact h
                  ·
                    by_cases h658_660 : b<659
                    ·
                      have he : b=658 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0658[255]!<recordKey false heavyFrame05Block0659[0]!
                      have h := of_decide_eq_true heavyFrame05Block0659_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0658_size_checked)] at h
                      exact h
                    ·
                      have he : b=659 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0659[255]!<recordKey false heavyFrame05Block0660[0]!
                      have h := of_decide_eq_true heavyFrame05Block0660_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0659_size_checked)] at h
                      exact h
                ·
                  by_cases h660_663 : b<661
                  ·
                    have he : b=660 := by omega
                    subst b
                    change recordKey false heavyFrame05Block0660[255]!<recordKey false heavyFrame05Block0661[0]!
                    have h := of_decide_eq_true heavyFrame05Block0661_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame05Block0660_size_checked)] at h
                    exact h
                  ·
                    by_cases h661_663 : b<662
                    ·
                      have he : b=661 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0661[255]!<recordKey false heavyFrame05Block0662[0]!
                      have h := of_decide_eq_true heavyFrame05Block0662_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0661_size_checked)] at h
                      exact h
                    ·
                      have he : b=662 := by omega
                      subst b
                      change recordKey false heavyFrame05Block0662[255]!<recordKey false heavyFrame05Block0663[0]!
                      have h := of_decide_eq_true heavyFrame05Block0663_boundary_checked
                      rw [(beq_iff_eq.mp heavyFrame05Block0662_size_checked)] at h
                      exact h

theorem frame05_stream : FiniteCertificateBlocks.CheckedStream 169911 heavyFrame05Block (recordCheck false 5) (recordKey false) := by
  refine ⟨frame05_blocks_size,?_,?_,frame05_blocks_boundary⟩
  · intro b i hi
    exact block_records_sound _ _ _ (frame05_blocks_checked b) i hi
  · intro b i hi
    exact block_adjacent_sound _ _ _ (frame05_blocks_checked b) i hi

theorem frame05_accepted : AcceptedFrame false 5 169911 (fun i => FiniteCertificateBlocks.get heavyFrame05Block i.val) := by
  apply accepted_frame_of_stream _ _ _ _ frame05_stream
  decide +kernel

#print axioms frame05_stream
#print axioms frame05_accepted

end TanukiP62.HeavyShapeCover.CertificateData
