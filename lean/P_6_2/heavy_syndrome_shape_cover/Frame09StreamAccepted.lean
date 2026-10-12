import P_6_2.heavy_syndrome_shape_cover.StreamChecks
import P_6_2.heavy_syndrome_shape_cover.Frame09
import P_6_2.heavy_syndrome_shape_cover.Frame09Part000Acceptance
import P_6_2.heavy_syndrome_shape_cover.Frame09Part001Acceptance
import P_6_2.heavy_syndrome_shape_cover.Frame09Part002Acceptance
import P_6_2.heavy_syndrome_shape_cover.Frame09Part003Acceptance
import P_6_2.heavy_syndrome_shape_cover.Frame09Part004Acceptance
import P_6_2.heavy_syndrome_shape_cover.Frame09Part005Acceptance
import P_6_2.heavy_syndrome_shape_cover.Frame09Part006Acceptance
import P_6_2.heavy_syndrome_shape_cover.Frame09Part007Acceptance
import P_6_2.heavy_syndrome_shape_cover.Frame09Part008Acceptance
import P_6_2.heavy_syndrome_shape_cover.Frame09Part009Acceptance
import P_6_2.heavy_syndrome_shape_cover.Frame09Part010Acceptance
import P_6_2.heavy_syndrome_shape_cover.Frame09Part011Acceptance
import P_6_2.heavy_syndrome_shape_cover.Frame09Part012Acceptance
import P_6_2.heavy_syndrome_shape_cover.Frame09Part013Acceptance
import P_6_2.heavy_syndrome_shape_cover.Frame09Part014Acceptance
import P_6_2.heavy_syndrome_shape_cover.Frame09Part015Acceptance

namespace TanukiP62.HeavyShapeCover.CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem frame09_blocks_checked (b : Nat) : blockCheck true 4 (heavyFrame09Block b)=true := by
  by_cases hb : b<492
  ·
    by_cases h0_492 : b<246
    ·
      by_cases h0_246 : b<123
      ·
        by_cases h0_123 : b<61
        ·
          by_cases h0_61 : b<30
          ·
            by_cases h0_30 : b<15
            ·
              by_cases h0_15 : b<7
              ·
                by_cases h0_7 : b<3
                ·
                  by_cases h0_3 : b<1
                  ·
                    have he : b=0 := by omega
                    subst b
                    change blockCheck true 4 heavyFrame09Block0000=true
                    exact heavyFrame09Block0000_checked
                  ·
                    by_cases h1_3 : b<2
                    ·
                      have he : b=1 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0001=true
                      exact heavyFrame09Block0001_checked
                    ·
                      have he : b=2 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0002=true
                      exact heavyFrame09Block0002_checked
                ·
                  by_cases h3_7 : b<5
                  ·
                    by_cases h3_5 : b<4
                    ·
                      have he : b=3 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0003=true
                      exact heavyFrame09Block0003_checked
                    ·
                      have he : b=4 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0004=true
                      exact heavyFrame09Block0004_checked
                  ·
                    by_cases h5_7 : b<6
                    ·
                      have he : b=5 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0005=true
                      exact heavyFrame09Block0005_checked
                    ·
                      have he : b=6 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0006=true
                      exact heavyFrame09Block0006_checked
              ·
                by_cases h7_15 : b<11
                ·
                  by_cases h7_11 : b<9
                  ·
                    by_cases h7_9 : b<8
                    ·
                      have he : b=7 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0007=true
                      exact heavyFrame09Block0007_checked
                    ·
                      have he : b=8 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0008=true
                      exact heavyFrame09Block0008_checked
                  ·
                    by_cases h9_11 : b<10
                    ·
                      have he : b=9 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0009=true
                      exact heavyFrame09Block0009_checked
                    ·
                      have he : b=10 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0010=true
                      exact heavyFrame09Block0010_checked
                ·
                  by_cases h11_15 : b<13
                  ·
                    by_cases h11_13 : b<12
                    ·
                      have he : b=11 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0011=true
                      exact heavyFrame09Block0011_checked
                    ·
                      have he : b=12 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0012=true
                      exact heavyFrame09Block0012_checked
                  ·
                    by_cases h13_15 : b<14
                    ·
                      have he : b=13 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0013=true
                      exact heavyFrame09Block0013_checked
                    ·
                      have he : b=14 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0014=true
                      exact heavyFrame09Block0014_checked
            ·
              by_cases h15_30 : b<22
              ·
                by_cases h15_22 : b<18
                ·
                  by_cases h15_18 : b<16
                  ·
                    have he : b=15 := by omega
                    subst b
                    change blockCheck true 4 heavyFrame09Block0015=true
                    exact heavyFrame09Block0015_checked
                  ·
                    by_cases h16_18 : b<17
                    ·
                      have he : b=16 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0016=true
                      exact heavyFrame09Block0016_checked
                    ·
                      have he : b=17 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0017=true
                      exact heavyFrame09Block0017_checked
                ·
                  by_cases h18_22 : b<20
                  ·
                    by_cases h18_20 : b<19
                    ·
                      have he : b=18 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0018=true
                      exact heavyFrame09Block0018_checked
                    ·
                      have he : b=19 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0019=true
                      exact heavyFrame09Block0019_checked
                  ·
                    by_cases h20_22 : b<21
                    ·
                      have he : b=20 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0020=true
                      exact heavyFrame09Block0020_checked
                    ·
                      have he : b=21 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0021=true
                      exact heavyFrame09Block0021_checked
              ·
                by_cases h22_30 : b<26
                ·
                  by_cases h22_26 : b<24
                  ·
                    by_cases h22_24 : b<23
                    ·
                      have he : b=22 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0022=true
                      exact heavyFrame09Block0022_checked
                    ·
                      have he : b=23 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0023=true
                      exact heavyFrame09Block0023_checked
                  ·
                    by_cases h24_26 : b<25
                    ·
                      have he : b=24 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0024=true
                      exact heavyFrame09Block0024_checked
                    ·
                      have he : b=25 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0025=true
                      exact heavyFrame09Block0025_checked
                ·
                  by_cases h26_30 : b<28
                  ·
                    by_cases h26_28 : b<27
                    ·
                      have he : b=26 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0026=true
                      exact heavyFrame09Block0026_checked
                    ·
                      have he : b=27 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0027=true
                      exact heavyFrame09Block0027_checked
                  ·
                    by_cases h28_30 : b<29
                    ·
                      have he : b=28 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0028=true
                      exact heavyFrame09Block0028_checked
                    ·
                      have he : b=29 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0029=true
                      exact heavyFrame09Block0029_checked
          ·
            by_cases h30_61 : b<45
            ·
              by_cases h30_45 : b<37
              ·
                by_cases h30_37 : b<33
                ·
                  by_cases h30_33 : b<31
                  ·
                    have he : b=30 := by omega
                    subst b
                    change blockCheck true 4 heavyFrame09Block0030=true
                    exact heavyFrame09Block0030_checked
                  ·
                    by_cases h31_33 : b<32
                    ·
                      have he : b=31 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0031=true
                      exact heavyFrame09Block0031_checked
                    ·
                      have he : b=32 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0032=true
                      exact heavyFrame09Block0032_checked
                ·
                  by_cases h33_37 : b<35
                  ·
                    by_cases h33_35 : b<34
                    ·
                      have he : b=33 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0033=true
                      exact heavyFrame09Block0033_checked
                    ·
                      have he : b=34 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0034=true
                      exact heavyFrame09Block0034_checked
                  ·
                    by_cases h35_37 : b<36
                    ·
                      have he : b=35 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0035=true
                      exact heavyFrame09Block0035_checked
                    ·
                      have he : b=36 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0036=true
                      exact heavyFrame09Block0036_checked
              ·
                by_cases h37_45 : b<41
                ·
                  by_cases h37_41 : b<39
                  ·
                    by_cases h37_39 : b<38
                    ·
                      have he : b=37 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0037=true
                      exact heavyFrame09Block0037_checked
                    ·
                      have he : b=38 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0038=true
                      exact heavyFrame09Block0038_checked
                  ·
                    by_cases h39_41 : b<40
                    ·
                      have he : b=39 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0039=true
                      exact heavyFrame09Block0039_checked
                    ·
                      have he : b=40 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0040=true
                      exact heavyFrame09Block0040_checked
                ·
                  by_cases h41_45 : b<43
                  ·
                    by_cases h41_43 : b<42
                    ·
                      have he : b=41 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0041=true
                      exact heavyFrame09Block0041_checked
                    ·
                      have he : b=42 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0042=true
                      exact heavyFrame09Block0042_checked
                  ·
                    by_cases h43_45 : b<44
                    ·
                      have he : b=43 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0043=true
                      exact heavyFrame09Block0043_checked
                    ·
                      have he : b=44 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0044=true
                      exact heavyFrame09Block0044_checked
            ·
              by_cases h45_61 : b<53
              ·
                by_cases h45_53 : b<49
                ·
                  by_cases h45_49 : b<47
                  ·
                    by_cases h45_47 : b<46
                    ·
                      have he : b=45 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0045=true
                      exact heavyFrame09Block0045_checked
                    ·
                      have he : b=46 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0046=true
                      exact heavyFrame09Block0046_checked
                  ·
                    by_cases h47_49 : b<48
                    ·
                      have he : b=47 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0047=true
                      exact heavyFrame09Block0047_checked
                    ·
                      have he : b=48 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0048=true
                      exact heavyFrame09Block0048_checked
                ·
                  by_cases h49_53 : b<51
                  ·
                    by_cases h49_51 : b<50
                    ·
                      have he : b=49 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0049=true
                      exact heavyFrame09Block0049_checked
                    ·
                      have he : b=50 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0050=true
                      exact heavyFrame09Block0050_checked
                  ·
                    by_cases h51_53 : b<52
                    ·
                      have he : b=51 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0051=true
                      exact heavyFrame09Block0051_checked
                    ·
                      have he : b=52 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0052=true
                      exact heavyFrame09Block0052_checked
              ·
                by_cases h53_61 : b<57
                ·
                  by_cases h53_57 : b<55
                  ·
                    by_cases h53_55 : b<54
                    ·
                      have he : b=53 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0053=true
                      exact heavyFrame09Block0053_checked
                    ·
                      have he : b=54 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0054=true
                      exact heavyFrame09Block0054_checked
                  ·
                    by_cases h55_57 : b<56
                    ·
                      have he : b=55 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0055=true
                      exact heavyFrame09Block0055_checked
                    ·
                      have he : b=56 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0056=true
                      exact heavyFrame09Block0056_checked
                ·
                  by_cases h57_61 : b<59
                  ·
                    by_cases h57_59 : b<58
                    ·
                      have he : b=57 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0057=true
                      exact heavyFrame09Block0057_checked
                    ·
                      have he : b=58 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0058=true
                      exact heavyFrame09Block0058_checked
                  ·
                    by_cases h59_61 : b<60
                    ·
                      have he : b=59 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0059=true
                      exact heavyFrame09Block0059_checked
                    ·
                      have he : b=60 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0060=true
                      exact heavyFrame09Block0060_checked
        ·
          by_cases h61_123 : b<92
          ·
            by_cases h61_92 : b<76
            ·
              by_cases h61_76 : b<68
              ·
                by_cases h61_68 : b<64
                ·
                  by_cases h61_64 : b<62
                  ·
                    have he : b=61 := by omega
                    subst b
                    change blockCheck true 4 heavyFrame09Block0061=true
                    exact heavyFrame09Block0061_checked
                  ·
                    by_cases h62_64 : b<63
                    ·
                      have he : b=62 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0062=true
                      exact heavyFrame09Block0062_checked
                    ·
                      have he : b=63 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0063=true
                      exact heavyFrame09Block0063_checked
                ·
                  by_cases h64_68 : b<66
                  ·
                    by_cases h64_66 : b<65
                    ·
                      have he : b=64 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0064=true
                      exact heavyFrame09Block0064_checked
                    ·
                      have he : b=65 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0065=true
                      exact heavyFrame09Block0065_checked
                  ·
                    by_cases h66_68 : b<67
                    ·
                      have he : b=66 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0066=true
                      exact heavyFrame09Block0066_checked
                    ·
                      have he : b=67 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0067=true
                      exact heavyFrame09Block0067_checked
              ·
                by_cases h68_76 : b<72
                ·
                  by_cases h68_72 : b<70
                  ·
                    by_cases h68_70 : b<69
                    ·
                      have he : b=68 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0068=true
                      exact heavyFrame09Block0068_checked
                    ·
                      have he : b=69 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0069=true
                      exact heavyFrame09Block0069_checked
                  ·
                    by_cases h70_72 : b<71
                    ·
                      have he : b=70 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0070=true
                      exact heavyFrame09Block0070_checked
                    ·
                      have he : b=71 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0071=true
                      exact heavyFrame09Block0071_checked
                ·
                  by_cases h72_76 : b<74
                  ·
                    by_cases h72_74 : b<73
                    ·
                      have he : b=72 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0072=true
                      exact heavyFrame09Block0072_checked
                    ·
                      have he : b=73 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0073=true
                      exact heavyFrame09Block0073_checked
                  ·
                    by_cases h74_76 : b<75
                    ·
                      have he : b=74 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0074=true
                      exact heavyFrame09Block0074_checked
                    ·
                      have he : b=75 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0075=true
                      exact heavyFrame09Block0075_checked
            ·
              by_cases h76_92 : b<84
              ·
                by_cases h76_84 : b<80
                ·
                  by_cases h76_80 : b<78
                  ·
                    by_cases h76_78 : b<77
                    ·
                      have he : b=76 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0076=true
                      exact heavyFrame09Block0076_checked
                    ·
                      have he : b=77 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0077=true
                      exact heavyFrame09Block0077_checked
                  ·
                    by_cases h78_80 : b<79
                    ·
                      have he : b=78 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0078=true
                      exact heavyFrame09Block0078_checked
                    ·
                      have he : b=79 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0079=true
                      exact heavyFrame09Block0079_checked
                ·
                  by_cases h80_84 : b<82
                  ·
                    by_cases h80_82 : b<81
                    ·
                      have he : b=80 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0080=true
                      exact heavyFrame09Block0080_checked
                    ·
                      have he : b=81 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0081=true
                      exact heavyFrame09Block0081_checked
                  ·
                    by_cases h82_84 : b<83
                    ·
                      have he : b=82 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0082=true
                      exact heavyFrame09Block0082_checked
                    ·
                      have he : b=83 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0083=true
                      exact heavyFrame09Block0083_checked
              ·
                by_cases h84_92 : b<88
                ·
                  by_cases h84_88 : b<86
                  ·
                    by_cases h84_86 : b<85
                    ·
                      have he : b=84 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0084=true
                      exact heavyFrame09Block0084_checked
                    ·
                      have he : b=85 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0085=true
                      exact heavyFrame09Block0085_checked
                  ·
                    by_cases h86_88 : b<87
                    ·
                      have he : b=86 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0086=true
                      exact heavyFrame09Block0086_checked
                    ·
                      have he : b=87 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0087=true
                      exact heavyFrame09Block0087_checked
                ·
                  by_cases h88_92 : b<90
                  ·
                    by_cases h88_90 : b<89
                    ·
                      have he : b=88 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0088=true
                      exact heavyFrame09Block0088_checked
                    ·
                      have he : b=89 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0089=true
                      exact heavyFrame09Block0089_checked
                  ·
                    by_cases h90_92 : b<91
                    ·
                      have he : b=90 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0090=true
                      exact heavyFrame09Block0090_checked
                    ·
                      have he : b=91 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0091=true
                      exact heavyFrame09Block0091_checked
          ·
            by_cases h92_123 : b<107
            ·
              by_cases h92_107 : b<99
              ·
                by_cases h92_99 : b<95
                ·
                  by_cases h92_95 : b<93
                  ·
                    have he : b=92 := by omega
                    subst b
                    change blockCheck true 4 heavyFrame09Block0092=true
                    exact heavyFrame09Block0092_checked
                  ·
                    by_cases h93_95 : b<94
                    ·
                      have he : b=93 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0093=true
                      exact heavyFrame09Block0093_checked
                    ·
                      have he : b=94 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0094=true
                      exact heavyFrame09Block0094_checked
                ·
                  by_cases h95_99 : b<97
                  ·
                    by_cases h95_97 : b<96
                    ·
                      have he : b=95 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0095=true
                      exact heavyFrame09Block0095_checked
                    ·
                      have he : b=96 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0096=true
                      exact heavyFrame09Block0096_checked
                  ·
                    by_cases h97_99 : b<98
                    ·
                      have he : b=97 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0097=true
                      exact heavyFrame09Block0097_checked
                    ·
                      have he : b=98 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0098=true
                      exact heavyFrame09Block0098_checked
              ·
                by_cases h99_107 : b<103
                ·
                  by_cases h99_103 : b<101
                  ·
                    by_cases h99_101 : b<100
                    ·
                      have he : b=99 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0099=true
                      exact heavyFrame09Block0099_checked
                    ·
                      have he : b=100 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0100=true
                      exact heavyFrame09Block0100_checked
                  ·
                    by_cases h101_103 : b<102
                    ·
                      have he : b=101 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0101=true
                      exact heavyFrame09Block0101_checked
                    ·
                      have he : b=102 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0102=true
                      exact heavyFrame09Block0102_checked
                ·
                  by_cases h103_107 : b<105
                  ·
                    by_cases h103_105 : b<104
                    ·
                      have he : b=103 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0103=true
                      exact heavyFrame09Block0103_checked
                    ·
                      have he : b=104 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0104=true
                      exact heavyFrame09Block0104_checked
                  ·
                    by_cases h105_107 : b<106
                    ·
                      have he : b=105 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0105=true
                      exact heavyFrame09Block0105_checked
                    ·
                      have he : b=106 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0106=true
                      exact heavyFrame09Block0106_checked
            ·
              by_cases h107_123 : b<115
              ·
                by_cases h107_115 : b<111
                ·
                  by_cases h107_111 : b<109
                  ·
                    by_cases h107_109 : b<108
                    ·
                      have he : b=107 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0107=true
                      exact heavyFrame09Block0107_checked
                    ·
                      have he : b=108 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0108=true
                      exact heavyFrame09Block0108_checked
                  ·
                    by_cases h109_111 : b<110
                    ·
                      have he : b=109 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0109=true
                      exact heavyFrame09Block0109_checked
                    ·
                      have he : b=110 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0110=true
                      exact heavyFrame09Block0110_checked
                ·
                  by_cases h111_115 : b<113
                  ·
                    by_cases h111_113 : b<112
                    ·
                      have he : b=111 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0111=true
                      exact heavyFrame09Block0111_checked
                    ·
                      have he : b=112 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0112=true
                      exact heavyFrame09Block0112_checked
                  ·
                    by_cases h113_115 : b<114
                    ·
                      have he : b=113 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0113=true
                      exact heavyFrame09Block0113_checked
                    ·
                      have he : b=114 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0114=true
                      exact heavyFrame09Block0114_checked
              ·
                by_cases h115_123 : b<119
                ·
                  by_cases h115_119 : b<117
                  ·
                    by_cases h115_117 : b<116
                    ·
                      have he : b=115 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0115=true
                      exact heavyFrame09Block0115_checked
                    ·
                      have he : b=116 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0116=true
                      exact heavyFrame09Block0116_checked
                  ·
                    by_cases h117_119 : b<118
                    ·
                      have he : b=117 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0117=true
                      exact heavyFrame09Block0117_checked
                    ·
                      have he : b=118 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0118=true
                      exact heavyFrame09Block0118_checked
                ·
                  by_cases h119_123 : b<121
                  ·
                    by_cases h119_121 : b<120
                    ·
                      have he : b=119 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0119=true
                      exact heavyFrame09Block0119_checked
                    ·
                      have he : b=120 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0120=true
                      exact heavyFrame09Block0120_checked
                  ·
                    by_cases h121_123 : b<122
                    ·
                      have he : b=121 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0121=true
                      exact heavyFrame09Block0121_checked
                    ·
                      have he : b=122 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0122=true
                      exact heavyFrame09Block0122_checked
      ·
        by_cases h123_246 : b<184
        ·
          by_cases h123_184 : b<153
          ·
            by_cases h123_153 : b<138
            ·
              by_cases h123_138 : b<130
              ·
                by_cases h123_130 : b<126
                ·
                  by_cases h123_126 : b<124
                  ·
                    have he : b=123 := by omega
                    subst b
                    change blockCheck true 4 heavyFrame09Block0123=true
                    exact heavyFrame09Block0123_checked
                  ·
                    by_cases h124_126 : b<125
                    ·
                      have he : b=124 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0124=true
                      exact heavyFrame09Block0124_checked
                    ·
                      have he : b=125 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0125=true
                      exact heavyFrame09Block0125_checked
                ·
                  by_cases h126_130 : b<128
                  ·
                    by_cases h126_128 : b<127
                    ·
                      have he : b=126 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0126=true
                      exact heavyFrame09Block0126_checked
                    ·
                      have he : b=127 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0127=true
                      exact heavyFrame09Block0127_checked
                  ·
                    by_cases h128_130 : b<129
                    ·
                      have he : b=128 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0128=true
                      exact heavyFrame09Block0128_checked
                    ·
                      have he : b=129 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0129=true
                      exact heavyFrame09Block0129_checked
              ·
                by_cases h130_138 : b<134
                ·
                  by_cases h130_134 : b<132
                  ·
                    by_cases h130_132 : b<131
                    ·
                      have he : b=130 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0130=true
                      exact heavyFrame09Block0130_checked
                    ·
                      have he : b=131 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0131=true
                      exact heavyFrame09Block0131_checked
                  ·
                    by_cases h132_134 : b<133
                    ·
                      have he : b=132 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0132=true
                      exact heavyFrame09Block0132_checked
                    ·
                      have he : b=133 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0133=true
                      exact heavyFrame09Block0133_checked
                ·
                  by_cases h134_138 : b<136
                  ·
                    by_cases h134_136 : b<135
                    ·
                      have he : b=134 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0134=true
                      exact heavyFrame09Block0134_checked
                    ·
                      have he : b=135 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0135=true
                      exact heavyFrame09Block0135_checked
                  ·
                    by_cases h136_138 : b<137
                    ·
                      have he : b=136 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0136=true
                      exact heavyFrame09Block0136_checked
                    ·
                      have he : b=137 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0137=true
                      exact heavyFrame09Block0137_checked
            ·
              by_cases h138_153 : b<145
              ·
                by_cases h138_145 : b<141
                ·
                  by_cases h138_141 : b<139
                  ·
                    have he : b=138 := by omega
                    subst b
                    change blockCheck true 4 heavyFrame09Block0138=true
                    exact heavyFrame09Block0138_checked
                  ·
                    by_cases h139_141 : b<140
                    ·
                      have he : b=139 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0139=true
                      exact heavyFrame09Block0139_checked
                    ·
                      have he : b=140 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0140=true
                      exact heavyFrame09Block0140_checked
                ·
                  by_cases h141_145 : b<143
                  ·
                    by_cases h141_143 : b<142
                    ·
                      have he : b=141 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0141=true
                      exact heavyFrame09Block0141_checked
                    ·
                      have he : b=142 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0142=true
                      exact heavyFrame09Block0142_checked
                  ·
                    by_cases h143_145 : b<144
                    ·
                      have he : b=143 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0143=true
                      exact heavyFrame09Block0143_checked
                    ·
                      have he : b=144 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0144=true
                      exact heavyFrame09Block0144_checked
              ·
                by_cases h145_153 : b<149
                ·
                  by_cases h145_149 : b<147
                  ·
                    by_cases h145_147 : b<146
                    ·
                      have he : b=145 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0145=true
                      exact heavyFrame09Block0145_checked
                    ·
                      have he : b=146 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0146=true
                      exact heavyFrame09Block0146_checked
                  ·
                    by_cases h147_149 : b<148
                    ·
                      have he : b=147 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0147=true
                      exact heavyFrame09Block0147_checked
                    ·
                      have he : b=148 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0148=true
                      exact heavyFrame09Block0148_checked
                ·
                  by_cases h149_153 : b<151
                  ·
                    by_cases h149_151 : b<150
                    ·
                      have he : b=149 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0149=true
                      exact heavyFrame09Block0149_checked
                    ·
                      have he : b=150 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0150=true
                      exact heavyFrame09Block0150_checked
                  ·
                    by_cases h151_153 : b<152
                    ·
                      have he : b=151 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0151=true
                      exact heavyFrame09Block0151_checked
                    ·
                      have he : b=152 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0152=true
                      exact heavyFrame09Block0152_checked
          ·
            by_cases h153_184 : b<168
            ·
              by_cases h153_168 : b<160
              ·
                by_cases h153_160 : b<156
                ·
                  by_cases h153_156 : b<154
                  ·
                    have he : b=153 := by omega
                    subst b
                    change blockCheck true 4 heavyFrame09Block0153=true
                    exact heavyFrame09Block0153_checked
                  ·
                    by_cases h154_156 : b<155
                    ·
                      have he : b=154 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0154=true
                      exact heavyFrame09Block0154_checked
                    ·
                      have he : b=155 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0155=true
                      exact heavyFrame09Block0155_checked
                ·
                  by_cases h156_160 : b<158
                  ·
                    by_cases h156_158 : b<157
                    ·
                      have he : b=156 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0156=true
                      exact heavyFrame09Block0156_checked
                    ·
                      have he : b=157 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0157=true
                      exact heavyFrame09Block0157_checked
                  ·
                    by_cases h158_160 : b<159
                    ·
                      have he : b=158 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0158=true
                      exact heavyFrame09Block0158_checked
                    ·
                      have he : b=159 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0159=true
                      exact heavyFrame09Block0159_checked
              ·
                by_cases h160_168 : b<164
                ·
                  by_cases h160_164 : b<162
                  ·
                    by_cases h160_162 : b<161
                    ·
                      have he : b=160 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0160=true
                      exact heavyFrame09Block0160_checked
                    ·
                      have he : b=161 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0161=true
                      exact heavyFrame09Block0161_checked
                  ·
                    by_cases h162_164 : b<163
                    ·
                      have he : b=162 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0162=true
                      exact heavyFrame09Block0162_checked
                    ·
                      have he : b=163 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0163=true
                      exact heavyFrame09Block0163_checked
                ·
                  by_cases h164_168 : b<166
                  ·
                    by_cases h164_166 : b<165
                    ·
                      have he : b=164 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0164=true
                      exact heavyFrame09Block0164_checked
                    ·
                      have he : b=165 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0165=true
                      exact heavyFrame09Block0165_checked
                  ·
                    by_cases h166_168 : b<167
                    ·
                      have he : b=166 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0166=true
                      exact heavyFrame09Block0166_checked
                    ·
                      have he : b=167 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0167=true
                      exact heavyFrame09Block0167_checked
            ·
              by_cases h168_184 : b<176
              ·
                by_cases h168_176 : b<172
                ·
                  by_cases h168_172 : b<170
                  ·
                    by_cases h168_170 : b<169
                    ·
                      have he : b=168 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0168=true
                      exact heavyFrame09Block0168_checked
                    ·
                      have he : b=169 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0169=true
                      exact heavyFrame09Block0169_checked
                  ·
                    by_cases h170_172 : b<171
                    ·
                      have he : b=170 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0170=true
                      exact heavyFrame09Block0170_checked
                    ·
                      have he : b=171 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0171=true
                      exact heavyFrame09Block0171_checked
                ·
                  by_cases h172_176 : b<174
                  ·
                    by_cases h172_174 : b<173
                    ·
                      have he : b=172 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0172=true
                      exact heavyFrame09Block0172_checked
                    ·
                      have he : b=173 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0173=true
                      exact heavyFrame09Block0173_checked
                  ·
                    by_cases h174_176 : b<175
                    ·
                      have he : b=174 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0174=true
                      exact heavyFrame09Block0174_checked
                    ·
                      have he : b=175 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0175=true
                      exact heavyFrame09Block0175_checked
              ·
                by_cases h176_184 : b<180
                ·
                  by_cases h176_180 : b<178
                  ·
                    by_cases h176_178 : b<177
                    ·
                      have he : b=176 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0176=true
                      exact heavyFrame09Block0176_checked
                    ·
                      have he : b=177 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0177=true
                      exact heavyFrame09Block0177_checked
                  ·
                    by_cases h178_180 : b<179
                    ·
                      have he : b=178 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0178=true
                      exact heavyFrame09Block0178_checked
                    ·
                      have he : b=179 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0179=true
                      exact heavyFrame09Block0179_checked
                ·
                  by_cases h180_184 : b<182
                  ·
                    by_cases h180_182 : b<181
                    ·
                      have he : b=180 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0180=true
                      exact heavyFrame09Block0180_checked
                    ·
                      have he : b=181 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0181=true
                      exact heavyFrame09Block0181_checked
                  ·
                    by_cases h182_184 : b<183
                    ·
                      have he : b=182 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0182=true
                      exact heavyFrame09Block0182_checked
                    ·
                      have he : b=183 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0183=true
                      exact heavyFrame09Block0183_checked
        ·
          by_cases h184_246 : b<215
          ·
            by_cases h184_215 : b<199
            ·
              by_cases h184_199 : b<191
              ·
                by_cases h184_191 : b<187
                ·
                  by_cases h184_187 : b<185
                  ·
                    have he : b=184 := by omega
                    subst b
                    change blockCheck true 4 heavyFrame09Block0184=true
                    exact heavyFrame09Block0184_checked
                  ·
                    by_cases h185_187 : b<186
                    ·
                      have he : b=185 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0185=true
                      exact heavyFrame09Block0185_checked
                    ·
                      have he : b=186 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0186=true
                      exact heavyFrame09Block0186_checked
                ·
                  by_cases h187_191 : b<189
                  ·
                    by_cases h187_189 : b<188
                    ·
                      have he : b=187 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0187=true
                      exact heavyFrame09Block0187_checked
                    ·
                      have he : b=188 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0188=true
                      exact heavyFrame09Block0188_checked
                  ·
                    by_cases h189_191 : b<190
                    ·
                      have he : b=189 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0189=true
                      exact heavyFrame09Block0189_checked
                    ·
                      have he : b=190 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0190=true
                      exact heavyFrame09Block0190_checked
              ·
                by_cases h191_199 : b<195
                ·
                  by_cases h191_195 : b<193
                  ·
                    by_cases h191_193 : b<192
                    ·
                      have he : b=191 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0191=true
                      exact heavyFrame09Block0191_checked
                    ·
                      have he : b=192 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0192=true
                      exact heavyFrame09Block0192_checked
                  ·
                    by_cases h193_195 : b<194
                    ·
                      have he : b=193 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0193=true
                      exact heavyFrame09Block0193_checked
                    ·
                      have he : b=194 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0194=true
                      exact heavyFrame09Block0194_checked
                ·
                  by_cases h195_199 : b<197
                  ·
                    by_cases h195_197 : b<196
                    ·
                      have he : b=195 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0195=true
                      exact heavyFrame09Block0195_checked
                    ·
                      have he : b=196 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0196=true
                      exact heavyFrame09Block0196_checked
                  ·
                    by_cases h197_199 : b<198
                    ·
                      have he : b=197 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0197=true
                      exact heavyFrame09Block0197_checked
                    ·
                      have he : b=198 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0198=true
                      exact heavyFrame09Block0198_checked
            ·
              by_cases h199_215 : b<207
              ·
                by_cases h199_207 : b<203
                ·
                  by_cases h199_203 : b<201
                  ·
                    by_cases h199_201 : b<200
                    ·
                      have he : b=199 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0199=true
                      exact heavyFrame09Block0199_checked
                    ·
                      have he : b=200 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0200=true
                      exact heavyFrame09Block0200_checked
                  ·
                    by_cases h201_203 : b<202
                    ·
                      have he : b=201 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0201=true
                      exact heavyFrame09Block0201_checked
                    ·
                      have he : b=202 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0202=true
                      exact heavyFrame09Block0202_checked
                ·
                  by_cases h203_207 : b<205
                  ·
                    by_cases h203_205 : b<204
                    ·
                      have he : b=203 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0203=true
                      exact heavyFrame09Block0203_checked
                    ·
                      have he : b=204 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0204=true
                      exact heavyFrame09Block0204_checked
                  ·
                    by_cases h205_207 : b<206
                    ·
                      have he : b=205 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0205=true
                      exact heavyFrame09Block0205_checked
                    ·
                      have he : b=206 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0206=true
                      exact heavyFrame09Block0206_checked
              ·
                by_cases h207_215 : b<211
                ·
                  by_cases h207_211 : b<209
                  ·
                    by_cases h207_209 : b<208
                    ·
                      have he : b=207 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0207=true
                      exact heavyFrame09Block0207_checked
                    ·
                      have he : b=208 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0208=true
                      exact heavyFrame09Block0208_checked
                  ·
                    by_cases h209_211 : b<210
                    ·
                      have he : b=209 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0209=true
                      exact heavyFrame09Block0209_checked
                    ·
                      have he : b=210 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0210=true
                      exact heavyFrame09Block0210_checked
                ·
                  by_cases h211_215 : b<213
                  ·
                    by_cases h211_213 : b<212
                    ·
                      have he : b=211 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0211=true
                      exact heavyFrame09Block0211_checked
                    ·
                      have he : b=212 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0212=true
                      exact heavyFrame09Block0212_checked
                  ·
                    by_cases h213_215 : b<214
                    ·
                      have he : b=213 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0213=true
                      exact heavyFrame09Block0213_checked
                    ·
                      have he : b=214 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0214=true
                      exact heavyFrame09Block0214_checked
          ·
            by_cases h215_246 : b<230
            ·
              by_cases h215_230 : b<222
              ·
                by_cases h215_222 : b<218
                ·
                  by_cases h215_218 : b<216
                  ·
                    have he : b=215 := by omega
                    subst b
                    change blockCheck true 4 heavyFrame09Block0215=true
                    exact heavyFrame09Block0215_checked
                  ·
                    by_cases h216_218 : b<217
                    ·
                      have he : b=216 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0216=true
                      exact heavyFrame09Block0216_checked
                    ·
                      have he : b=217 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0217=true
                      exact heavyFrame09Block0217_checked
                ·
                  by_cases h218_222 : b<220
                  ·
                    by_cases h218_220 : b<219
                    ·
                      have he : b=218 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0218=true
                      exact heavyFrame09Block0218_checked
                    ·
                      have he : b=219 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0219=true
                      exact heavyFrame09Block0219_checked
                  ·
                    by_cases h220_222 : b<221
                    ·
                      have he : b=220 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0220=true
                      exact heavyFrame09Block0220_checked
                    ·
                      have he : b=221 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0221=true
                      exact heavyFrame09Block0221_checked
              ·
                by_cases h222_230 : b<226
                ·
                  by_cases h222_226 : b<224
                  ·
                    by_cases h222_224 : b<223
                    ·
                      have he : b=222 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0222=true
                      exact heavyFrame09Block0222_checked
                    ·
                      have he : b=223 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0223=true
                      exact heavyFrame09Block0223_checked
                  ·
                    by_cases h224_226 : b<225
                    ·
                      have he : b=224 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0224=true
                      exact heavyFrame09Block0224_checked
                    ·
                      have he : b=225 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0225=true
                      exact heavyFrame09Block0225_checked
                ·
                  by_cases h226_230 : b<228
                  ·
                    by_cases h226_228 : b<227
                    ·
                      have he : b=226 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0226=true
                      exact heavyFrame09Block0226_checked
                    ·
                      have he : b=227 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0227=true
                      exact heavyFrame09Block0227_checked
                  ·
                    by_cases h228_230 : b<229
                    ·
                      have he : b=228 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0228=true
                      exact heavyFrame09Block0228_checked
                    ·
                      have he : b=229 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0229=true
                      exact heavyFrame09Block0229_checked
            ·
              by_cases h230_246 : b<238
              ·
                by_cases h230_238 : b<234
                ·
                  by_cases h230_234 : b<232
                  ·
                    by_cases h230_232 : b<231
                    ·
                      have he : b=230 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0230=true
                      exact heavyFrame09Block0230_checked
                    ·
                      have he : b=231 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0231=true
                      exact heavyFrame09Block0231_checked
                  ·
                    by_cases h232_234 : b<233
                    ·
                      have he : b=232 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0232=true
                      exact heavyFrame09Block0232_checked
                    ·
                      have he : b=233 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0233=true
                      exact heavyFrame09Block0233_checked
                ·
                  by_cases h234_238 : b<236
                  ·
                    by_cases h234_236 : b<235
                    ·
                      have he : b=234 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0234=true
                      exact heavyFrame09Block0234_checked
                    ·
                      have he : b=235 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0235=true
                      exact heavyFrame09Block0235_checked
                  ·
                    by_cases h236_238 : b<237
                    ·
                      have he : b=236 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0236=true
                      exact heavyFrame09Block0236_checked
                    ·
                      have he : b=237 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0237=true
                      exact heavyFrame09Block0237_checked
              ·
                by_cases h238_246 : b<242
                ·
                  by_cases h238_242 : b<240
                  ·
                    by_cases h238_240 : b<239
                    ·
                      have he : b=238 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0238=true
                      exact heavyFrame09Block0238_checked
                    ·
                      have he : b=239 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0239=true
                      exact heavyFrame09Block0239_checked
                  ·
                    by_cases h240_242 : b<241
                    ·
                      have he : b=240 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0240=true
                      exact heavyFrame09Block0240_checked
                    ·
                      have he : b=241 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0241=true
                      exact heavyFrame09Block0241_checked
                ·
                  by_cases h242_246 : b<244
                  ·
                    by_cases h242_244 : b<243
                    ·
                      have he : b=242 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0242=true
                      exact heavyFrame09Block0242_checked
                    ·
                      have he : b=243 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0243=true
                      exact heavyFrame09Block0243_checked
                  ·
                    by_cases h244_246 : b<245
                    ·
                      have he : b=244 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0244=true
                      exact heavyFrame09Block0244_checked
                    ·
                      have he : b=245 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0245=true
                      exact heavyFrame09Block0245_checked
    ·
      by_cases h246_492 : b<369
      ·
        by_cases h246_369 : b<307
        ·
          by_cases h246_307 : b<276
          ·
            by_cases h246_276 : b<261
            ·
              by_cases h246_261 : b<253
              ·
                by_cases h246_253 : b<249
                ·
                  by_cases h246_249 : b<247
                  ·
                    have he : b=246 := by omega
                    subst b
                    change blockCheck true 4 heavyFrame09Block0246=true
                    exact heavyFrame09Block0246_checked
                  ·
                    by_cases h247_249 : b<248
                    ·
                      have he : b=247 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0247=true
                      exact heavyFrame09Block0247_checked
                    ·
                      have he : b=248 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0248=true
                      exact heavyFrame09Block0248_checked
                ·
                  by_cases h249_253 : b<251
                  ·
                    by_cases h249_251 : b<250
                    ·
                      have he : b=249 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0249=true
                      exact heavyFrame09Block0249_checked
                    ·
                      have he : b=250 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0250=true
                      exact heavyFrame09Block0250_checked
                  ·
                    by_cases h251_253 : b<252
                    ·
                      have he : b=251 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0251=true
                      exact heavyFrame09Block0251_checked
                    ·
                      have he : b=252 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0252=true
                      exact heavyFrame09Block0252_checked
              ·
                by_cases h253_261 : b<257
                ·
                  by_cases h253_257 : b<255
                  ·
                    by_cases h253_255 : b<254
                    ·
                      have he : b=253 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0253=true
                      exact heavyFrame09Block0253_checked
                    ·
                      have he : b=254 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0254=true
                      exact heavyFrame09Block0254_checked
                  ·
                    by_cases h255_257 : b<256
                    ·
                      have he : b=255 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0255=true
                      exact heavyFrame09Block0255_checked
                    ·
                      have he : b=256 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0256=true
                      exact heavyFrame09Block0256_checked
                ·
                  by_cases h257_261 : b<259
                  ·
                    by_cases h257_259 : b<258
                    ·
                      have he : b=257 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0257=true
                      exact heavyFrame09Block0257_checked
                    ·
                      have he : b=258 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0258=true
                      exact heavyFrame09Block0258_checked
                  ·
                    by_cases h259_261 : b<260
                    ·
                      have he : b=259 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0259=true
                      exact heavyFrame09Block0259_checked
                    ·
                      have he : b=260 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0260=true
                      exact heavyFrame09Block0260_checked
            ·
              by_cases h261_276 : b<268
              ·
                by_cases h261_268 : b<264
                ·
                  by_cases h261_264 : b<262
                  ·
                    have he : b=261 := by omega
                    subst b
                    change blockCheck true 4 heavyFrame09Block0261=true
                    exact heavyFrame09Block0261_checked
                  ·
                    by_cases h262_264 : b<263
                    ·
                      have he : b=262 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0262=true
                      exact heavyFrame09Block0262_checked
                    ·
                      have he : b=263 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0263=true
                      exact heavyFrame09Block0263_checked
                ·
                  by_cases h264_268 : b<266
                  ·
                    by_cases h264_266 : b<265
                    ·
                      have he : b=264 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0264=true
                      exact heavyFrame09Block0264_checked
                    ·
                      have he : b=265 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0265=true
                      exact heavyFrame09Block0265_checked
                  ·
                    by_cases h266_268 : b<267
                    ·
                      have he : b=266 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0266=true
                      exact heavyFrame09Block0266_checked
                    ·
                      have he : b=267 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0267=true
                      exact heavyFrame09Block0267_checked
              ·
                by_cases h268_276 : b<272
                ·
                  by_cases h268_272 : b<270
                  ·
                    by_cases h268_270 : b<269
                    ·
                      have he : b=268 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0268=true
                      exact heavyFrame09Block0268_checked
                    ·
                      have he : b=269 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0269=true
                      exact heavyFrame09Block0269_checked
                  ·
                    by_cases h270_272 : b<271
                    ·
                      have he : b=270 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0270=true
                      exact heavyFrame09Block0270_checked
                    ·
                      have he : b=271 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0271=true
                      exact heavyFrame09Block0271_checked
                ·
                  by_cases h272_276 : b<274
                  ·
                    by_cases h272_274 : b<273
                    ·
                      have he : b=272 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0272=true
                      exact heavyFrame09Block0272_checked
                    ·
                      have he : b=273 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0273=true
                      exact heavyFrame09Block0273_checked
                  ·
                    by_cases h274_276 : b<275
                    ·
                      have he : b=274 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0274=true
                      exact heavyFrame09Block0274_checked
                    ·
                      have he : b=275 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0275=true
                      exact heavyFrame09Block0275_checked
          ·
            by_cases h276_307 : b<291
            ·
              by_cases h276_291 : b<283
              ·
                by_cases h276_283 : b<279
                ·
                  by_cases h276_279 : b<277
                  ·
                    have he : b=276 := by omega
                    subst b
                    change blockCheck true 4 heavyFrame09Block0276=true
                    exact heavyFrame09Block0276_checked
                  ·
                    by_cases h277_279 : b<278
                    ·
                      have he : b=277 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0277=true
                      exact heavyFrame09Block0277_checked
                    ·
                      have he : b=278 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0278=true
                      exact heavyFrame09Block0278_checked
                ·
                  by_cases h279_283 : b<281
                  ·
                    by_cases h279_281 : b<280
                    ·
                      have he : b=279 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0279=true
                      exact heavyFrame09Block0279_checked
                    ·
                      have he : b=280 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0280=true
                      exact heavyFrame09Block0280_checked
                  ·
                    by_cases h281_283 : b<282
                    ·
                      have he : b=281 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0281=true
                      exact heavyFrame09Block0281_checked
                    ·
                      have he : b=282 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0282=true
                      exact heavyFrame09Block0282_checked
              ·
                by_cases h283_291 : b<287
                ·
                  by_cases h283_287 : b<285
                  ·
                    by_cases h283_285 : b<284
                    ·
                      have he : b=283 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0283=true
                      exact heavyFrame09Block0283_checked
                    ·
                      have he : b=284 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0284=true
                      exact heavyFrame09Block0284_checked
                  ·
                    by_cases h285_287 : b<286
                    ·
                      have he : b=285 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0285=true
                      exact heavyFrame09Block0285_checked
                    ·
                      have he : b=286 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0286=true
                      exact heavyFrame09Block0286_checked
                ·
                  by_cases h287_291 : b<289
                  ·
                    by_cases h287_289 : b<288
                    ·
                      have he : b=287 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0287=true
                      exact heavyFrame09Block0287_checked
                    ·
                      have he : b=288 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0288=true
                      exact heavyFrame09Block0288_checked
                  ·
                    by_cases h289_291 : b<290
                    ·
                      have he : b=289 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0289=true
                      exact heavyFrame09Block0289_checked
                    ·
                      have he : b=290 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0290=true
                      exact heavyFrame09Block0290_checked
            ·
              by_cases h291_307 : b<299
              ·
                by_cases h291_299 : b<295
                ·
                  by_cases h291_295 : b<293
                  ·
                    by_cases h291_293 : b<292
                    ·
                      have he : b=291 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0291=true
                      exact heavyFrame09Block0291_checked
                    ·
                      have he : b=292 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0292=true
                      exact heavyFrame09Block0292_checked
                  ·
                    by_cases h293_295 : b<294
                    ·
                      have he : b=293 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0293=true
                      exact heavyFrame09Block0293_checked
                    ·
                      have he : b=294 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0294=true
                      exact heavyFrame09Block0294_checked
                ·
                  by_cases h295_299 : b<297
                  ·
                    by_cases h295_297 : b<296
                    ·
                      have he : b=295 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0295=true
                      exact heavyFrame09Block0295_checked
                    ·
                      have he : b=296 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0296=true
                      exact heavyFrame09Block0296_checked
                  ·
                    by_cases h297_299 : b<298
                    ·
                      have he : b=297 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0297=true
                      exact heavyFrame09Block0297_checked
                    ·
                      have he : b=298 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0298=true
                      exact heavyFrame09Block0298_checked
              ·
                by_cases h299_307 : b<303
                ·
                  by_cases h299_303 : b<301
                  ·
                    by_cases h299_301 : b<300
                    ·
                      have he : b=299 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0299=true
                      exact heavyFrame09Block0299_checked
                    ·
                      have he : b=300 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0300=true
                      exact heavyFrame09Block0300_checked
                  ·
                    by_cases h301_303 : b<302
                    ·
                      have he : b=301 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0301=true
                      exact heavyFrame09Block0301_checked
                    ·
                      have he : b=302 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0302=true
                      exact heavyFrame09Block0302_checked
                ·
                  by_cases h303_307 : b<305
                  ·
                    by_cases h303_305 : b<304
                    ·
                      have he : b=303 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0303=true
                      exact heavyFrame09Block0303_checked
                    ·
                      have he : b=304 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0304=true
                      exact heavyFrame09Block0304_checked
                  ·
                    by_cases h305_307 : b<306
                    ·
                      have he : b=305 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0305=true
                      exact heavyFrame09Block0305_checked
                    ·
                      have he : b=306 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0306=true
                      exact heavyFrame09Block0306_checked
        ·
          by_cases h307_369 : b<338
          ·
            by_cases h307_338 : b<322
            ·
              by_cases h307_322 : b<314
              ·
                by_cases h307_314 : b<310
                ·
                  by_cases h307_310 : b<308
                  ·
                    have he : b=307 := by omega
                    subst b
                    change blockCheck true 4 heavyFrame09Block0307=true
                    exact heavyFrame09Block0307_checked
                  ·
                    by_cases h308_310 : b<309
                    ·
                      have he : b=308 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0308=true
                      exact heavyFrame09Block0308_checked
                    ·
                      have he : b=309 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0309=true
                      exact heavyFrame09Block0309_checked
                ·
                  by_cases h310_314 : b<312
                  ·
                    by_cases h310_312 : b<311
                    ·
                      have he : b=310 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0310=true
                      exact heavyFrame09Block0310_checked
                    ·
                      have he : b=311 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0311=true
                      exact heavyFrame09Block0311_checked
                  ·
                    by_cases h312_314 : b<313
                    ·
                      have he : b=312 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0312=true
                      exact heavyFrame09Block0312_checked
                    ·
                      have he : b=313 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0313=true
                      exact heavyFrame09Block0313_checked
              ·
                by_cases h314_322 : b<318
                ·
                  by_cases h314_318 : b<316
                  ·
                    by_cases h314_316 : b<315
                    ·
                      have he : b=314 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0314=true
                      exact heavyFrame09Block0314_checked
                    ·
                      have he : b=315 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0315=true
                      exact heavyFrame09Block0315_checked
                  ·
                    by_cases h316_318 : b<317
                    ·
                      have he : b=316 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0316=true
                      exact heavyFrame09Block0316_checked
                    ·
                      have he : b=317 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0317=true
                      exact heavyFrame09Block0317_checked
                ·
                  by_cases h318_322 : b<320
                  ·
                    by_cases h318_320 : b<319
                    ·
                      have he : b=318 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0318=true
                      exact heavyFrame09Block0318_checked
                    ·
                      have he : b=319 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0319=true
                      exact heavyFrame09Block0319_checked
                  ·
                    by_cases h320_322 : b<321
                    ·
                      have he : b=320 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0320=true
                      exact heavyFrame09Block0320_checked
                    ·
                      have he : b=321 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0321=true
                      exact heavyFrame09Block0321_checked
            ·
              by_cases h322_338 : b<330
              ·
                by_cases h322_330 : b<326
                ·
                  by_cases h322_326 : b<324
                  ·
                    by_cases h322_324 : b<323
                    ·
                      have he : b=322 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0322=true
                      exact heavyFrame09Block0322_checked
                    ·
                      have he : b=323 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0323=true
                      exact heavyFrame09Block0323_checked
                  ·
                    by_cases h324_326 : b<325
                    ·
                      have he : b=324 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0324=true
                      exact heavyFrame09Block0324_checked
                    ·
                      have he : b=325 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0325=true
                      exact heavyFrame09Block0325_checked
                ·
                  by_cases h326_330 : b<328
                  ·
                    by_cases h326_328 : b<327
                    ·
                      have he : b=326 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0326=true
                      exact heavyFrame09Block0326_checked
                    ·
                      have he : b=327 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0327=true
                      exact heavyFrame09Block0327_checked
                  ·
                    by_cases h328_330 : b<329
                    ·
                      have he : b=328 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0328=true
                      exact heavyFrame09Block0328_checked
                    ·
                      have he : b=329 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0329=true
                      exact heavyFrame09Block0329_checked
              ·
                by_cases h330_338 : b<334
                ·
                  by_cases h330_334 : b<332
                  ·
                    by_cases h330_332 : b<331
                    ·
                      have he : b=330 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0330=true
                      exact heavyFrame09Block0330_checked
                    ·
                      have he : b=331 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0331=true
                      exact heavyFrame09Block0331_checked
                  ·
                    by_cases h332_334 : b<333
                    ·
                      have he : b=332 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0332=true
                      exact heavyFrame09Block0332_checked
                    ·
                      have he : b=333 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0333=true
                      exact heavyFrame09Block0333_checked
                ·
                  by_cases h334_338 : b<336
                  ·
                    by_cases h334_336 : b<335
                    ·
                      have he : b=334 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0334=true
                      exact heavyFrame09Block0334_checked
                    ·
                      have he : b=335 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0335=true
                      exact heavyFrame09Block0335_checked
                  ·
                    by_cases h336_338 : b<337
                    ·
                      have he : b=336 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0336=true
                      exact heavyFrame09Block0336_checked
                    ·
                      have he : b=337 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0337=true
                      exact heavyFrame09Block0337_checked
          ·
            by_cases h338_369 : b<353
            ·
              by_cases h338_353 : b<345
              ·
                by_cases h338_345 : b<341
                ·
                  by_cases h338_341 : b<339
                  ·
                    have he : b=338 := by omega
                    subst b
                    change blockCheck true 4 heavyFrame09Block0338=true
                    exact heavyFrame09Block0338_checked
                  ·
                    by_cases h339_341 : b<340
                    ·
                      have he : b=339 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0339=true
                      exact heavyFrame09Block0339_checked
                    ·
                      have he : b=340 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0340=true
                      exact heavyFrame09Block0340_checked
                ·
                  by_cases h341_345 : b<343
                  ·
                    by_cases h341_343 : b<342
                    ·
                      have he : b=341 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0341=true
                      exact heavyFrame09Block0341_checked
                    ·
                      have he : b=342 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0342=true
                      exact heavyFrame09Block0342_checked
                  ·
                    by_cases h343_345 : b<344
                    ·
                      have he : b=343 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0343=true
                      exact heavyFrame09Block0343_checked
                    ·
                      have he : b=344 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0344=true
                      exact heavyFrame09Block0344_checked
              ·
                by_cases h345_353 : b<349
                ·
                  by_cases h345_349 : b<347
                  ·
                    by_cases h345_347 : b<346
                    ·
                      have he : b=345 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0345=true
                      exact heavyFrame09Block0345_checked
                    ·
                      have he : b=346 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0346=true
                      exact heavyFrame09Block0346_checked
                  ·
                    by_cases h347_349 : b<348
                    ·
                      have he : b=347 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0347=true
                      exact heavyFrame09Block0347_checked
                    ·
                      have he : b=348 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0348=true
                      exact heavyFrame09Block0348_checked
                ·
                  by_cases h349_353 : b<351
                  ·
                    by_cases h349_351 : b<350
                    ·
                      have he : b=349 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0349=true
                      exact heavyFrame09Block0349_checked
                    ·
                      have he : b=350 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0350=true
                      exact heavyFrame09Block0350_checked
                  ·
                    by_cases h351_353 : b<352
                    ·
                      have he : b=351 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0351=true
                      exact heavyFrame09Block0351_checked
                    ·
                      have he : b=352 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0352=true
                      exact heavyFrame09Block0352_checked
            ·
              by_cases h353_369 : b<361
              ·
                by_cases h353_361 : b<357
                ·
                  by_cases h353_357 : b<355
                  ·
                    by_cases h353_355 : b<354
                    ·
                      have he : b=353 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0353=true
                      exact heavyFrame09Block0353_checked
                    ·
                      have he : b=354 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0354=true
                      exact heavyFrame09Block0354_checked
                  ·
                    by_cases h355_357 : b<356
                    ·
                      have he : b=355 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0355=true
                      exact heavyFrame09Block0355_checked
                    ·
                      have he : b=356 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0356=true
                      exact heavyFrame09Block0356_checked
                ·
                  by_cases h357_361 : b<359
                  ·
                    by_cases h357_359 : b<358
                    ·
                      have he : b=357 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0357=true
                      exact heavyFrame09Block0357_checked
                    ·
                      have he : b=358 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0358=true
                      exact heavyFrame09Block0358_checked
                  ·
                    by_cases h359_361 : b<360
                    ·
                      have he : b=359 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0359=true
                      exact heavyFrame09Block0359_checked
                    ·
                      have he : b=360 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0360=true
                      exact heavyFrame09Block0360_checked
              ·
                by_cases h361_369 : b<365
                ·
                  by_cases h361_365 : b<363
                  ·
                    by_cases h361_363 : b<362
                    ·
                      have he : b=361 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0361=true
                      exact heavyFrame09Block0361_checked
                    ·
                      have he : b=362 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0362=true
                      exact heavyFrame09Block0362_checked
                  ·
                    by_cases h363_365 : b<364
                    ·
                      have he : b=363 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0363=true
                      exact heavyFrame09Block0363_checked
                    ·
                      have he : b=364 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0364=true
                      exact heavyFrame09Block0364_checked
                ·
                  by_cases h365_369 : b<367
                  ·
                    by_cases h365_367 : b<366
                    ·
                      have he : b=365 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0365=true
                      exact heavyFrame09Block0365_checked
                    ·
                      have he : b=366 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0366=true
                      exact heavyFrame09Block0366_checked
                  ·
                    by_cases h367_369 : b<368
                    ·
                      have he : b=367 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0367=true
                      exact heavyFrame09Block0367_checked
                    ·
                      have he : b=368 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0368=true
                      exact heavyFrame09Block0368_checked
      ·
        by_cases h369_492 : b<430
        ·
          by_cases h369_430 : b<399
          ·
            by_cases h369_399 : b<384
            ·
              by_cases h369_384 : b<376
              ·
                by_cases h369_376 : b<372
                ·
                  by_cases h369_372 : b<370
                  ·
                    have he : b=369 := by omega
                    subst b
                    change blockCheck true 4 heavyFrame09Block0369=true
                    exact heavyFrame09Block0369_checked
                  ·
                    by_cases h370_372 : b<371
                    ·
                      have he : b=370 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0370=true
                      exact heavyFrame09Block0370_checked
                    ·
                      have he : b=371 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0371=true
                      exact heavyFrame09Block0371_checked
                ·
                  by_cases h372_376 : b<374
                  ·
                    by_cases h372_374 : b<373
                    ·
                      have he : b=372 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0372=true
                      exact heavyFrame09Block0372_checked
                    ·
                      have he : b=373 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0373=true
                      exact heavyFrame09Block0373_checked
                  ·
                    by_cases h374_376 : b<375
                    ·
                      have he : b=374 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0374=true
                      exact heavyFrame09Block0374_checked
                    ·
                      have he : b=375 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0375=true
                      exact heavyFrame09Block0375_checked
              ·
                by_cases h376_384 : b<380
                ·
                  by_cases h376_380 : b<378
                  ·
                    by_cases h376_378 : b<377
                    ·
                      have he : b=376 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0376=true
                      exact heavyFrame09Block0376_checked
                    ·
                      have he : b=377 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0377=true
                      exact heavyFrame09Block0377_checked
                  ·
                    by_cases h378_380 : b<379
                    ·
                      have he : b=378 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0378=true
                      exact heavyFrame09Block0378_checked
                    ·
                      have he : b=379 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0379=true
                      exact heavyFrame09Block0379_checked
                ·
                  by_cases h380_384 : b<382
                  ·
                    by_cases h380_382 : b<381
                    ·
                      have he : b=380 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0380=true
                      exact heavyFrame09Block0380_checked
                    ·
                      have he : b=381 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0381=true
                      exact heavyFrame09Block0381_checked
                  ·
                    by_cases h382_384 : b<383
                    ·
                      have he : b=382 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0382=true
                      exact heavyFrame09Block0382_checked
                    ·
                      have he : b=383 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0383=true
                      exact heavyFrame09Block0383_checked
            ·
              by_cases h384_399 : b<391
              ·
                by_cases h384_391 : b<387
                ·
                  by_cases h384_387 : b<385
                  ·
                    have he : b=384 := by omega
                    subst b
                    change blockCheck true 4 heavyFrame09Block0384=true
                    exact heavyFrame09Block0384_checked
                  ·
                    by_cases h385_387 : b<386
                    ·
                      have he : b=385 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0385=true
                      exact heavyFrame09Block0385_checked
                    ·
                      have he : b=386 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0386=true
                      exact heavyFrame09Block0386_checked
                ·
                  by_cases h387_391 : b<389
                  ·
                    by_cases h387_389 : b<388
                    ·
                      have he : b=387 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0387=true
                      exact heavyFrame09Block0387_checked
                    ·
                      have he : b=388 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0388=true
                      exact heavyFrame09Block0388_checked
                  ·
                    by_cases h389_391 : b<390
                    ·
                      have he : b=389 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0389=true
                      exact heavyFrame09Block0389_checked
                    ·
                      have he : b=390 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0390=true
                      exact heavyFrame09Block0390_checked
              ·
                by_cases h391_399 : b<395
                ·
                  by_cases h391_395 : b<393
                  ·
                    by_cases h391_393 : b<392
                    ·
                      have he : b=391 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0391=true
                      exact heavyFrame09Block0391_checked
                    ·
                      have he : b=392 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0392=true
                      exact heavyFrame09Block0392_checked
                  ·
                    by_cases h393_395 : b<394
                    ·
                      have he : b=393 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0393=true
                      exact heavyFrame09Block0393_checked
                    ·
                      have he : b=394 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0394=true
                      exact heavyFrame09Block0394_checked
                ·
                  by_cases h395_399 : b<397
                  ·
                    by_cases h395_397 : b<396
                    ·
                      have he : b=395 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0395=true
                      exact heavyFrame09Block0395_checked
                    ·
                      have he : b=396 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0396=true
                      exact heavyFrame09Block0396_checked
                  ·
                    by_cases h397_399 : b<398
                    ·
                      have he : b=397 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0397=true
                      exact heavyFrame09Block0397_checked
                    ·
                      have he : b=398 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0398=true
                      exact heavyFrame09Block0398_checked
          ·
            by_cases h399_430 : b<414
            ·
              by_cases h399_414 : b<406
              ·
                by_cases h399_406 : b<402
                ·
                  by_cases h399_402 : b<400
                  ·
                    have he : b=399 := by omega
                    subst b
                    change blockCheck true 4 heavyFrame09Block0399=true
                    exact heavyFrame09Block0399_checked
                  ·
                    by_cases h400_402 : b<401
                    ·
                      have he : b=400 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0400=true
                      exact heavyFrame09Block0400_checked
                    ·
                      have he : b=401 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0401=true
                      exact heavyFrame09Block0401_checked
                ·
                  by_cases h402_406 : b<404
                  ·
                    by_cases h402_404 : b<403
                    ·
                      have he : b=402 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0402=true
                      exact heavyFrame09Block0402_checked
                    ·
                      have he : b=403 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0403=true
                      exact heavyFrame09Block0403_checked
                  ·
                    by_cases h404_406 : b<405
                    ·
                      have he : b=404 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0404=true
                      exact heavyFrame09Block0404_checked
                    ·
                      have he : b=405 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0405=true
                      exact heavyFrame09Block0405_checked
              ·
                by_cases h406_414 : b<410
                ·
                  by_cases h406_410 : b<408
                  ·
                    by_cases h406_408 : b<407
                    ·
                      have he : b=406 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0406=true
                      exact heavyFrame09Block0406_checked
                    ·
                      have he : b=407 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0407=true
                      exact heavyFrame09Block0407_checked
                  ·
                    by_cases h408_410 : b<409
                    ·
                      have he : b=408 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0408=true
                      exact heavyFrame09Block0408_checked
                    ·
                      have he : b=409 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0409=true
                      exact heavyFrame09Block0409_checked
                ·
                  by_cases h410_414 : b<412
                  ·
                    by_cases h410_412 : b<411
                    ·
                      have he : b=410 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0410=true
                      exact heavyFrame09Block0410_checked
                    ·
                      have he : b=411 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0411=true
                      exact heavyFrame09Block0411_checked
                  ·
                    by_cases h412_414 : b<413
                    ·
                      have he : b=412 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0412=true
                      exact heavyFrame09Block0412_checked
                    ·
                      have he : b=413 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0413=true
                      exact heavyFrame09Block0413_checked
            ·
              by_cases h414_430 : b<422
              ·
                by_cases h414_422 : b<418
                ·
                  by_cases h414_418 : b<416
                  ·
                    by_cases h414_416 : b<415
                    ·
                      have he : b=414 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0414=true
                      exact heavyFrame09Block0414_checked
                    ·
                      have he : b=415 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0415=true
                      exact heavyFrame09Block0415_checked
                  ·
                    by_cases h416_418 : b<417
                    ·
                      have he : b=416 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0416=true
                      exact heavyFrame09Block0416_checked
                    ·
                      have he : b=417 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0417=true
                      exact heavyFrame09Block0417_checked
                ·
                  by_cases h418_422 : b<420
                  ·
                    by_cases h418_420 : b<419
                    ·
                      have he : b=418 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0418=true
                      exact heavyFrame09Block0418_checked
                    ·
                      have he : b=419 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0419=true
                      exact heavyFrame09Block0419_checked
                  ·
                    by_cases h420_422 : b<421
                    ·
                      have he : b=420 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0420=true
                      exact heavyFrame09Block0420_checked
                    ·
                      have he : b=421 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0421=true
                      exact heavyFrame09Block0421_checked
              ·
                by_cases h422_430 : b<426
                ·
                  by_cases h422_426 : b<424
                  ·
                    by_cases h422_424 : b<423
                    ·
                      have he : b=422 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0422=true
                      exact heavyFrame09Block0422_checked
                    ·
                      have he : b=423 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0423=true
                      exact heavyFrame09Block0423_checked
                  ·
                    by_cases h424_426 : b<425
                    ·
                      have he : b=424 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0424=true
                      exact heavyFrame09Block0424_checked
                    ·
                      have he : b=425 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0425=true
                      exact heavyFrame09Block0425_checked
                ·
                  by_cases h426_430 : b<428
                  ·
                    by_cases h426_428 : b<427
                    ·
                      have he : b=426 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0426=true
                      exact heavyFrame09Block0426_checked
                    ·
                      have he : b=427 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0427=true
                      exact heavyFrame09Block0427_checked
                  ·
                    by_cases h428_430 : b<429
                    ·
                      have he : b=428 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0428=true
                      exact heavyFrame09Block0428_checked
                    ·
                      have he : b=429 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0429=true
                      exact heavyFrame09Block0429_checked
        ·
          by_cases h430_492 : b<461
          ·
            by_cases h430_461 : b<445
            ·
              by_cases h430_445 : b<437
              ·
                by_cases h430_437 : b<433
                ·
                  by_cases h430_433 : b<431
                  ·
                    have he : b=430 := by omega
                    subst b
                    change blockCheck true 4 heavyFrame09Block0430=true
                    exact heavyFrame09Block0430_checked
                  ·
                    by_cases h431_433 : b<432
                    ·
                      have he : b=431 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0431=true
                      exact heavyFrame09Block0431_checked
                    ·
                      have he : b=432 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0432=true
                      exact heavyFrame09Block0432_checked
                ·
                  by_cases h433_437 : b<435
                  ·
                    by_cases h433_435 : b<434
                    ·
                      have he : b=433 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0433=true
                      exact heavyFrame09Block0433_checked
                    ·
                      have he : b=434 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0434=true
                      exact heavyFrame09Block0434_checked
                  ·
                    by_cases h435_437 : b<436
                    ·
                      have he : b=435 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0435=true
                      exact heavyFrame09Block0435_checked
                    ·
                      have he : b=436 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0436=true
                      exact heavyFrame09Block0436_checked
              ·
                by_cases h437_445 : b<441
                ·
                  by_cases h437_441 : b<439
                  ·
                    by_cases h437_439 : b<438
                    ·
                      have he : b=437 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0437=true
                      exact heavyFrame09Block0437_checked
                    ·
                      have he : b=438 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0438=true
                      exact heavyFrame09Block0438_checked
                  ·
                    by_cases h439_441 : b<440
                    ·
                      have he : b=439 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0439=true
                      exact heavyFrame09Block0439_checked
                    ·
                      have he : b=440 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0440=true
                      exact heavyFrame09Block0440_checked
                ·
                  by_cases h441_445 : b<443
                  ·
                    by_cases h441_443 : b<442
                    ·
                      have he : b=441 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0441=true
                      exact heavyFrame09Block0441_checked
                    ·
                      have he : b=442 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0442=true
                      exact heavyFrame09Block0442_checked
                  ·
                    by_cases h443_445 : b<444
                    ·
                      have he : b=443 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0443=true
                      exact heavyFrame09Block0443_checked
                    ·
                      have he : b=444 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0444=true
                      exact heavyFrame09Block0444_checked
            ·
              by_cases h445_461 : b<453
              ·
                by_cases h445_453 : b<449
                ·
                  by_cases h445_449 : b<447
                  ·
                    by_cases h445_447 : b<446
                    ·
                      have he : b=445 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0445=true
                      exact heavyFrame09Block0445_checked
                    ·
                      have he : b=446 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0446=true
                      exact heavyFrame09Block0446_checked
                  ·
                    by_cases h447_449 : b<448
                    ·
                      have he : b=447 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0447=true
                      exact heavyFrame09Block0447_checked
                    ·
                      have he : b=448 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0448=true
                      exact heavyFrame09Block0448_checked
                ·
                  by_cases h449_453 : b<451
                  ·
                    by_cases h449_451 : b<450
                    ·
                      have he : b=449 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0449=true
                      exact heavyFrame09Block0449_checked
                    ·
                      have he : b=450 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0450=true
                      exact heavyFrame09Block0450_checked
                  ·
                    by_cases h451_453 : b<452
                    ·
                      have he : b=451 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0451=true
                      exact heavyFrame09Block0451_checked
                    ·
                      have he : b=452 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0452=true
                      exact heavyFrame09Block0452_checked
              ·
                by_cases h453_461 : b<457
                ·
                  by_cases h453_457 : b<455
                  ·
                    by_cases h453_455 : b<454
                    ·
                      have he : b=453 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0453=true
                      exact heavyFrame09Block0453_checked
                    ·
                      have he : b=454 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0454=true
                      exact heavyFrame09Block0454_checked
                  ·
                    by_cases h455_457 : b<456
                    ·
                      have he : b=455 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0455=true
                      exact heavyFrame09Block0455_checked
                    ·
                      have he : b=456 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0456=true
                      exact heavyFrame09Block0456_checked
                ·
                  by_cases h457_461 : b<459
                  ·
                    by_cases h457_459 : b<458
                    ·
                      have he : b=457 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0457=true
                      exact heavyFrame09Block0457_checked
                    ·
                      have he : b=458 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0458=true
                      exact heavyFrame09Block0458_checked
                  ·
                    by_cases h459_461 : b<460
                    ·
                      have he : b=459 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0459=true
                      exact heavyFrame09Block0459_checked
                    ·
                      have he : b=460 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0460=true
                      exact heavyFrame09Block0460_checked
          ·
            by_cases h461_492 : b<476
            ·
              by_cases h461_476 : b<468
              ·
                by_cases h461_468 : b<464
                ·
                  by_cases h461_464 : b<462
                  ·
                    have he : b=461 := by omega
                    subst b
                    change blockCheck true 4 heavyFrame09Block0461=true
                    exact heavyFrame09Block0461_checked
                  ·
                    by_cases h462_464 : b<463
                    ·
                      have he : b=462 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0462=true
                      exact heavyFrame09Block0462_checked
                    ·
                      have he : b=463 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0463=true
                      exact heavyFrame09Block0463_checked
                ·
                  by_cases h464_468 : b<466
                  ·
                    by_cases h464_466 : b<465
                    ·
                      have he : b=464 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0464=true
                      exact heavyFrame09Block0464_checked
                    ·
                      have he : b=465 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0465=true
                      exact heavyFrame09Block0465_checked
                  ·
                    by_cases h466_468 : b<467
                    ·
                      have he : b=466 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0466=true
                      exact heavyFrame09Block0466_checked
                    ·
                      have he : b=467 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0467=true
                      exact heavyFrame09Block0467_checked
              ·
                by_cases h468_476 : b<472
                ·
                  by_cases h468_472 : b<470
                  ·
                    by_cases h468_470 : b<469
                    ·
                      have he : b=468 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0468=true
                      exact heavyFrame09Block0468_checked
                    ·
                      have he : b=469 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0469=true
                      exact heavyFrame09Block0469_checked
                  ·
                    by_cases h470_472 : b<471
                    ·
                      have he : b=470 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0470=true
                      exact heavyFrame09Block0470_checked
                    ·
                      have he : b=471 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0471=true
                      exact heavyFrame09Block0471_checked
                ·
                  by_cases h472_476 : b<474
                  ·
                    by_cases h472_474 : b<473
                    ·
                      have he : b=472 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0472=true
                      exact heavyFrame09Block0472_checked
                    ·
                      have he : b=473 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0473=true
                      exact heavyFrame09Block0473_checked
                  ·
                    by_cases h474_476 : b<475
                    ·
                      have he : b=474 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0474=true
                      exact heavyFrame09Block0474_checked
                    ·
                      have he : b=475 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0475=true
                      exact heavyFrame09Block0475_checked
            ·
              by_cases h476_492 : b<484
              ·
                by_cases h476_484 : b<480
                ·
                  by_cases h476_480 : b<478
                  ·
                    by_cases h476_478 : b<477
                    ·
                      have he : b=476 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0476=true
                      exact heavyFrame09Block0476_checked
                    ·
                      have he : b=477 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0477=true
                      exact heavyFrame09Block0477_checked
                  ·
                    by_cases h478_480 : b<479
                    ·
                      have he : b=478 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0478=true
                      exact heavyFrame09Block0478_checked
                    ·
                      have he : b=479 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0479=true
                      exact heavyFrame09Block0479_checked
                ·
                  by_cases h480_484 : b<482
                  ·
                    by_cases h480_482 : b<481
                    ·
                      have he : b=480 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0480=true
                      exact heavyFrame09Block0480_checked
                    ·
                      have he : b=481 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0481=true
                      exact heavyFrame09Block0481_checked
                  ·
                    by_cases h482_484 : b<483
                    ·
                      have he : b=482 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0482=true
                      exact heavyFrame09Block0482_checked
                    ·
                      have he : b=483 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0483=true
                      exact heavyFrame09Block0483_checked
              ·
                by_cases h484_492 : b<488
                ·
                  by_cases h484_488 : b<486
                  ·
                    by_cases h484_486 : b<485
                    ·
                      have he : b=484 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0484=true
                      exact heavyFrame09Block0484_checked
                    ·
                      have he : b=485 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0485=true
                      exact heavyFrame09Block0485_checked
                  ·
                    by_cases h486_488 : b<487
                    ·
                      have he : b=486 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0486=true
                      exact heavyFrame09Block0486_checked
                    ·
                      have he : b=487 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0487=true
                      exact heavyFrame09Block0487_checked
                ·
                  by_cases h488_492 : b<490
                  ·
                    by_cases h488_490 : b<489
                    ·
                      have he : b=488 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0488=true
                      exact heavyFrame09Block0488_checked
                    ·
                      have he : b=489 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0489=true
                      exact heavyFrame09Block0489_checked
                  ·
                    by_cases h490_492 : b<491
                    ·
                      have he : b=490 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0490=true
                      exact heavyFrame09Block0490_checked
                    ·
                      have he : b=491 := by omega
                      subst b
                      change blockCheck true 4 heavyFrame09Block0491=true
                      exact heavyFrame09Block0491_checked
  ·
    rw [heavyFrame09Block,if_neg hb]
    rfl

theorem frame09_blocks_size (b : Nat) (hb : 256*b<125860) : (heavyFrame09Block b).size=min 256 (125860-256*b) := by
  have bound : b<492 := by omega
  by_cases h0_492 : b<246
  ·
    by_cases h0_246 : b<123
    ·
      by_cases h0_123 : b<61
      ·
        by_cases h0_61 : b<30
        ·
          by_cases h0_30 : b<15
          ·
            by_cases h0_15 : b<7
            ·
              by_cases h0_7 : b<3
              ·
                by_cases h0_3 : b<1
                ·
                  have he : b=0 := by omega
                  subst b
                  change heavyFrame09Block0000.size=256
                  exact (beq_iff_eq.mp heavyFrame09Block0000_size_checked)
                ·
                  by_cases h1_3 : b<2
                  ·
                    have he : b=1 := by omega
                    subst b
                    change heavyFrame09Block0001.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0001_size_checked)
                  ·
                    have he : b=2 := by omega
                    subst b
                    change heavyFrame09Block0002.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0002_size_checked)
              ·
                by_cases h3_7 : b<5
                ·
                  by_cases h3_5 : b<4
                  ·
                    have he : b=3 := by omega
                    subst b
                    change heavyFrame09Block0003.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0003_size_checked)
                  ·
                    have he : b=4 := by omega
                    subst b
                    change heavyFrame09Block0004.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0004_size_checked)
                ·
                  by_cases h5_7 : b<6
                  ·
                    have he : b=5 := by omega
                    subst b
                    change heavyFrame09Block0005.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0005_size_checked)
                  ·
                    have he : b=6 := by omega
                    subst b
                    change heavyFrame09Block0006.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0006_size_checked)
            ·
              by_cases h7_15 : b<11
              ·
                by_cases h7_11 : b<9
                ·
                  by_cases h7_9 : b<8
                  ·
                    have he : b=7 := by omega
                    subst b
                    change heavyFrame09Block0007.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0007_size_checked)
                  ·
                    have he : b=8 := by omega
                    subst b
                    change heavyFrame09Block0008.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0008_size_checked)
                ·
                  by_cases h9_11 : b<10
                  ·
                    have he : b=9 := by omega
                    subst b
                    change heavyFrame09Block0009.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0009_size_checked)
                  ·
                    have he : b=10 := by omega
                    subst b
                    change heavyFrame09Block0010.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0010_size_checked)
              ·
                by_cases h11_15 : b<13
                ·
                  by_cases h11_13 : b<12
                  ·
                    have he : b=11 := by omega
                    subst b
                    change heavyFrame09Block0011.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0011_size_checked)
                  ·
                    have he : b=12 := by omega
                    subst b
                    change heavyFrame09Block0012.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0012_size_checked)
                ·
                  by_cases h13_15 : b<14
                  ·
                    have he : b=13 := by omega
                    subst b
                    change heavyFrame09Block0013.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0013_size_checked)
                  ·
                    have he : b=14 := by omega
                    subst b
                    change heavyFrame09Block0014.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0014_size_checked)
          ·
            by_cases h15_30 : b<22
            ·
              by_cases h15_22 : b<18
              ·
                by_cases h15_18 : b<16
                ·
                  have he : b=15 := by omega
                  subst b
                  change heavyFrame09Block0015.size=256
                  exact (beq_iff_eq.mp heavyFrame09Block0015_size_checked)
                ·
                  by_cases h16_18 : b<17
                  ·
                    have he : b=16 := by omega
                    subst b
                    change heavyFrame09Block0016.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0016_size_checked)
                  ·
                    have he : b=17 := by omega
                    subst b
                    change heavyFrame09Block0017.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0017_size_checked)
              ·
                by_cases h18_22 : b<20
                ·
                  by_cases h18_20 : b<19
                  ·
                    have he : b=18 := by omega
                    subst b
                    change heavyFrame09Block0018.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0018_size_checked)
                  ·
                    have he : b=19 := by omega
                    subst b
                    change heavyFrame09Block0019.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0019_size_checked)
                ·
                  by_cases h20_22 : b<21
                  ·
                    have he : b=20 := by omega
                    subst b
                    change heavyFrame09Block0020.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0020_size_checked)
                  ·
                    have he : b=21 := by omega
                    subst b
                    change heavyFrame09Block0021.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0021_size_checked)
            ·
              by_cases h22_30 : b<26
              ·
                by_cases h22_26 : b<24
                ·
                  by_cases h22_24 : b<23
                  ·
                    have he : b=22 := by omega
                    subst b
                    change heavyFrame09Block0022.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0022_size_checked)
                  ·
                    have he : b=23 := by omega
                    subst b
                    change heavyFrame09Block0023.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0023_size_checked)
                ·
                  by_cases h24_26 : b<25
                  ·
                    have he : b=24 := by omega
                    subst b
                    change heavyFrame09Block0024.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0024_size_checked)
                  ·
                    have he : b=25 := by omega
                    subst b
                    change heavyFrame09Block0025.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0025_size_checked)
              ·
                by_cases h26_30 : b<28
                ·
                  by_cases h26_28 : b<27
                  ·
                    have he : b=26 := by omega
                    subst b
                    change heavyFrame09Block0026.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0026_size_checked)
                  ·
                    have he : b=27 := by omega
                    subst b
                    change heavyFrame09Block0027.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0027_size_checked)
                ·
                  by_cases h28_30 : b<29
                  ·
                    have he : b=28 := by omega
                    subst b
                    change heavyFrame09Block0028.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0028_size_checked)
                  ·
                    have he : b=29 := by omega
                    subst b
                    change heavyFrame09Block0029.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0029_size_checked)
        ·
          by_cases h30_61 : b<45
          ·
            by_cases h30_45 : b<37
            ·
              by_cases h30_37 : b<33
              ·
                by_cases h30_33 : b<31
                ·
                  have he : b=30 := by omega
                  subst b
                  change heavyFrame09Block0030.size=256
                  exact (beq_iff_eq.mp heavyFrame09Block0030_size_checked)
                ·
                  by_cases h31_33 : b<32
                  ·
                    have he : b=31 := by omega
                    subst b
                    change heavyFrame09Block0031.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0031_size_checked)
                  ·
                    have he : b=32 := by omega
                    subst b
                    change heavyFrame09Block0032.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0032_size_checked)
              ·
                by_cases h33_37 : b<35
                ·
                  by_cases h33_35 : b<34
                  ·
                    have he : b=33 := by omega
                    subst b
                    change heavyFrame09Block0033.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0033_size_checked)
                  ·
                    have he : b=34 := by omega
                    subst b
                    change heavyFrame09Block0034.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0034_size_checked)
                ·
                  by_cases h35_37 : b<36
                  ·
                    have he : b=35 := by omega
                    subst b
                    change heavyFrame09Block0035.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0035_size_checked)
                  ·
                    have he : b=36 := by omega
                    subst b
                    change heavyFrame09Block0036.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0036_size_checked)
            ·
              by_cases h37_45 : b<41
              ·
                by_cases h37_41 : b<39
                ·
                  by_cases h37_39 : b<38
                  ·
                    have he : b=37 := by omega
                    subst b
                    change heavyFrame09Block0037.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0037_size_checked)
                  ·
                    have he : b=38 := by omega
                    subst b
                    change heavyFrame09Block0038.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0038_size_checked)
                ·
                  by_cases h39_41 : b<40
                  ·
                    have he : b=39 := by omega
                    subst b
                    change heavyFrame09Block0039.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0039_size_checked)
                  ·
                    have he : b=40 := by omega
                    subst b
                    change heavyFrame09Block0040.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0040_size_checked)
              ·
                by_cases h41_45 : b<43
                ·
                  by_cases h41_43 : b<42
                  ·
                    have he : b=41 := by omega
                    subst b
                    change heavyFrame09Block0041.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0041_size_checked)
                  ·
                    have he : b=42 := by omega
                    subst b
                    change heavyFrame09Block0042.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0042_size_checked)
                ·
                  by_cases h43_45 : b<44
                  ·
                    have he : b=43 := by omega
                    subst b
                    change heavyFrame09Block0043.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0043_size_checked)
                  ·
                    have he : b=44 := by omega
                    subst b
                    change heavyFrame09Block0044.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0044_size_checked)
          ·
            by_cases h45_61 : b<53
            ·
              by_cases h45_53 : b<49
              ·
                by_cases h45_49 : b<47
                ·
                  by_cases h45_47 : b<46
                  ·
                    have he : b=45 := by omega
                    subst b
                    change heavyFrame09Block0045.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0045_size_checked)
                  ·
                    have he : b=46 := by omega
                    subst b
                    change heavyFrame09Block0046.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0046_size_checked)
                ·
                  by_cases h47_49 : b<48
                  ·
                    have he : b=47 := by omega
                    subst b
                    change heavyFrame09Block0047.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0047_size_checked)
                  ·
                    have he : b=48 := by omega
                    subst b
                    change heavyFrame09Block0048.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0048_size_checked)
              ·
                by_cases h49_53 : b<51
                ·
                  by_cases h49_51 : b<50
                  ·
                    have he : b=49 := by omega
                    subst b
                    change heavyFrame09Block0049.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0049_size_checked)
                  ·
                    have he : b=50 := by omega
                    subst b
                    change heavyFrame09Block0050.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0050_size_checked)
                ·
                  by_cases h51_53 : b<52
                  ·
                    have he : b=51 := by omega
                    subst b
                    change heavyFrame09Block0051.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0051_size_checked)
                  ·
                    have he : b=52 := by omega
                    subst b
                    change heavyFrame09Block0052.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0052_size_checked)
            ·
              by_cases h53_61 : b<57
              ·
                by_cases h53_57 : b<55
                ·
                  by_cases h53_55 : b<54
                  ·
                    have he : b=53 := by omega
                    subst b
                    change heavyFrame09Block0053.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0053_size_checked)
                  ·
                    have he : b=54 := by omega
                    subst b
                    change heavyFrame09Block0054.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0054_size_checked)
                ·
                  by_cases h55_57 : b<56
                  ·
                    have he : b=55 := by omega
                    subst b
                    change heavyFrame09Block0055.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0055_size_checked)
                  ·
                    have he : b=56 := by omega
                    subst b
                    change heavyFrame09Block0056.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0056_size_checked)
              ·
                by_cases h57_61 : b<59
                ·
                  by_cases h57_59 : b<58
                  ·
                    have he : b=57 := by omega
                    subst b
                    change heavyFrame09Block0057.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0057_size_checked)
                  ·
                    have he : b=58 := by omega
                    subst b
                    change heavyFrame09Block0058.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0058_size_checked)
                ·
                  by_cases h59_61 : b<60
                  ·
                    have he : b=59 := by omega
                    subst b
                    change heavyFrame09Block0059.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0059_size_checked)
                  ·
                    have he : b=60 := by omega
                    subst b
                    change heavyFrame09Block0060.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0060_size_checked)
      ·
        by_cases h61_123 : b<92
        ·
          by_cases h61_92 : b<76
          ·
            by_cases h61_76 : b<68
            ·
              by_cases h61_68 : b<64
              ·
                by_cases h61_64 : b<62
                ·
                  have he : b=61 := by omega
                  subst b
                  change heavyFrame09Block0061.size=256
                  exact (beq_iff_eq.mp heavyFrame09Block0061_size_checked)
                ·
                  by_cases h62_64 : b<63
                  ·
                    have he : b=62 := by omega
                    subst b
                    change heavyFrame09Block0062.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0062_size_checked)
                  ·
                    have he : b=63 := by omega
                    subst b
                    change heavyFrame09Block0063.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0063_size_checked)
              ·
                by_cases h64_68 : b<66
                ·
                  by_cases h64_66 : b<65
                  ·
                    have he : b=64 := by omega
                    subst b
                    change heavyFrame09Block0064.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0064_size_checked)
                  ·
                    have he : b=65 := by omega
                    subst b
                    change heavyFrame09Block0065.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0065_size_checked)
                ·
                  by_cases h66_68 : b<67
                  ·
                    have he : b=66 := by omega
                    subst b
                    change heavyFrame09Block0066.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0066_size_checked)
                  ·
                    have he : b=67 := by omega
                    subst b
                    change heavyFrame09Block0067.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0067_size_checked)
            ·
              by_cases h68_76 : b<72
              ·
                by_cases h68_72 : b<70
                ·
                  by_cases h68_70 : b<69
                  ·
                    have he : b=68 := by omega
                    subst b
                    change heavyFrame09Block0068.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0068_size_checked)
                  ·
                    have he : b=69 := by omega
                    subst b
                    change heavyFrame09Block0069.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0069_size_checked)
                ·
                  by_cases h70_72 : b<71
                  ·
                    have he : b=70 := by omega
                    subst b
                    change heavyFrame09Block0070.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0070_size_checked)
                  ·
                    have he : b=71 := by omega
                    subst b
                    change heavyFrame09Block0071.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0071_size_checked)
              ·
                by_cases h72_76 : b<74
                ·
                  by_cases h72_74 : b<73
                  ·
                    have he : b=72 := by omega
                    subst b
                    change heavyFrame09Block0072.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0072_size_checked)
                  ·
                    have he : b=73 := by omega
                    subst b
                    change heavyFrame09Block0073.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0073_size_checked)
                ·
                  by_cases h74_76 : b<75
                  ·
                    have he : b=74 := by omega
                    subst b
                    change heavyFrame09Block0074.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0074_size_checked)
                  ·
                    have he : b=75 := by omega
                    subst b
                    change heavyFrame09Block0075.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0075_size_checked)
          ·
            by_cases h76_92 : b<84
            ·
              by_cases h76_84 : b<80
              ·
                by_cases h76_80 : b<78
                ·
                  by_cases h76_78 : b<77
                  ·
                    have he : b=76 := by omega
                    subst b
                    change heavyFrame09Block0076.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0076_size_checked)
                  ·
                    have he : b=77 := by omega
                    subst b
                    change heavyFrame09Block0077.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0077_size_checked)
                ·
                  by_cases h78_80 : b<79
                  ·
                    have he : b=78 := by omega
                    subst b
                    change heavyFrame09Block0078.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0078_size_checked)
                  ·
                    have he : b=79 := by omega
                    subst b
                    change heavyFrame09Block0079.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0079_size_checked)
              ·
                by_cases h80_84 : b<82
                ·
                  by_cases h80_82 : b<81
                  ·
                    have he : b=80 := by omega
                    subst b
                    change heavyFrame09Block0080.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0080_size_checked)
                  ·
                    have he : b=81 := by omega
                    subst b
                    change heavyFrame09Block0081.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0081_size_checked)
                ·
                  by_cases h82_84 : b<83
                  ·
                    have he : b=82 := by omega
                    subst b
                    change heavyFrame09Block0082.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0082_size_checked)
                  ·
                    have he : b=83 := by omega
                    subst b
                    change heavyFrame09Block0083.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0083_size_checked)
            ·
              by_cases h84_92 : b<88
              ·
                by_cases h84_88 : b<86
                ·
                  by_cases h84_86 : b<85
                  ·
                    have he : b=84 := by omega
                    subst b
                    change heavyFrame09Block0084.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0084_size_checked)
                  ·
                    have he : b=85 := by omega
                    subst b
                    change heavyFrame09Block0085.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0085_size_checked)
                ·
                  by_cases h86_88 : b<87
                  ·
                    have he : b=86 := by omega
                    subst b
                    change heavyFrame09Block0086.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0086_size_checked)
                  ·
                    have he : b=87 := by omega
                    subst b
                    change heavyFrame09Block0087.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0087_size_checked)
              ·
                by_cases h88_92 : b<90
                ·
                  by_cases h88_90 : b<89
                  ·
                    have he : b=88 := by omega
                    subst b
                    change heavyFrame09Block0088.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0088_size_checked)
                  ·
                    have he : b=89 := by omega
                    subst b
                    change heavyFrame09Block0089.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0089_size_checked)
                ·
                  by_cases h90_92 : b<91
                  ·
                    have he : b=90 := by omega
                    subst b
                    change heavyFrame09Block0090.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0090_size_checked)
                  ·
                    have he : b=91 := by omega
                    subst b
                    change heavyFrame09Block0091.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0091_size_checked)
        ·
          by_cases h92_123 : b<107
          ·
            by_cases h92_107 : b<99
            ·
              by_cases h92_99 : b<95
              ·
                by_cases h92_95 : b<93
                ·
                  have he : b=92 := by omega
                  subst b
                  change heavyFrame09Block0092.size=256
                  exact (beq_iff_eq.mp heavyFrame09Block0092_size_checked)
                ·
                  by_cases h93_95 : b<94
                  ·
                    have he : b=93 := by omega
                    subst b
                    change heavyFrame09Block0093.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0093_size_checked)
                  ·
                    have he : b=94 := by omega
                    subst b
                    change heavyFrame09Block0094.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0094_size_checked)
              ·
                by_cases h95_99 : b<97
                ·
                  by_cases h95_97 : b<96
                  ·
                    have he : b=95 := by omega
                    subst b
                    change heavyFrame09Block0095.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0095_size_checked)
                  ·
                    have he : b=96 := by omega
                    subst b
                    change heavyFrame09Block0096.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0096_size_checked)
                ·
                  by_cases h97_99 : b<98
                  ·
                    have he : b=97 := by omega
                    subst b
                    change heavyFrame09Block0097.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0097_size_checked)
                  ·
                    have he : b=98 := by omega
                    subst b
                    change heavyFrame09Block0098.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0098_size_checked)
            ·
              by_cases h99_107 : b<103
              ·
                by_cases h99_103 : b<101
                ·
                  by_cases h99_101 : b<100
                  ·
                    have he : b=99 := by omega
                    subst b
                    change heavyFrame09Block0099.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0099_size_checked)
                  ·
                    have he : b=100 := by omega
                    subst b
                    change heavyFrame09Block0100.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0100_size_checked)
                ·
                  by_cases h101_103 : b<102
                  ·
                    have he : b=101 := by omega
                    subst b
                    change heavyFrame09Block0101.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0101_size_checked)
                  ·
                    have he : b=102 := by omega
                    subst b
                    change heavyFrame09Block0102.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0102_size_checked)
              ·
                by_cases h103_107 : b<105
                ·
                  by_cases h103_105 : b<104
                  ·
                    have he : b=103 := by omega
                    subst b
                    change heavyFrame09Block0103.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0103_size_checked)
                  ·
                    have he : b=104 := by omega
                    subst b
                    change heavyFrame09Block0104.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0104_size_checked)
                ·
                  by_cases h105_107 : b<106
                  ·
                    have he : b=105 := by omega
                    subst b
                    change heavyFrame09Block0105.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0105_size_checked)
                  ·
                    have he : b=106 := by omega
                    subst b
                    change heavyFrame09Block0106.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0106_size_checked)
          ·
            by_cases h107_123 : b<115
            ·
              by_cases h107_115 : b<111
              ·
                by_cases h107_111 : b<109
                ·
                  by_cases h107_109 : b<108
                  ·
                    have he : b=107 := by omega
                    subst b
                    change heavyFrame09Block0107.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0107_size_checked)
                  ·
                    have he : b=108 := by omega
                    subst b
                    change heavyFrame09Block0108.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0108_size_checked)
                ·
                  by_cases h109_111 : b<110
                  ·
                    have he : b=109 := by omega
                    subst b
                    change heavyFrame09Block0109.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0109_size_checked)
                  ·
                    have he : b=110 := by omega
                    subst b
                    change heavyFrame09Block0110.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0110_size_checked)
              ·
                by_cases h111_115 : b<113
                ·
                  by_cases h111_113 : b<112
                  ·
                    have he : b=111 := by omega
                    subst b
                    change heavyFrame09Block0111.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0111_size_checked)
                  ·
                    have he : b=112 := by omega
                    subst b
                    change heavyFrame09Block0112.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0112_size_checked)
                ·
                  by_cases h113_115 : b<114
                  ·
                    have he : b=113 := by omega
                    subst b
                    change heavyFrame09Block0113.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0113_size_checked)
                  ·
                    have he : b=114 := by omega
                    subst b
                    change heavyFrame09Block0114.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0114_size_checked)
            ·
              by_cases h115_123 : b<119
              ·
                by_cases h115_119 : b<117
                ·
                  by_cases h115_117 : b<116
                  ·
                    have he : b=115 := by omega
                    subst b
                    change heavyFrame09Block0115.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0115_size_checked)
                  ·
                    have he : b=116 := by omega
                    subst b
                    change heavyFrame09Block0116.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0116_size_checked)
                ·
                  by_cases h117_119 : b<118
                  ·
                    have he : b=117 := by omega
                    subst b
                    change heavyFrame09Block0117.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0117_size_checked)
                  ·
                    have he : b=118 := by omega
                    subst b
                    change heavyFrame09Block0118.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0118_size_checked)
              ·
                by_cases h119_123 : b<121
                ·
                  by_cases h119_121 : b<120
                  ·
                    have he : b=119 := by omega
                    subst b
                    change heavyFrame09Block0119.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0119_size_checked)
                  ·
                    have he : b=120 := by omega
                    subst b
                    change heavyFrame09Block0120.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0120_size_checked)
                ·
                  by_cases h121_123 : b<122
                  ·
                    have he : b=121 := by omega
                    subst b
                    change heavyFrame09Block0121.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0121_size_checked)
                  ·
                    have he : b=122 := by omega
                    subst b
                    change heavyFrame09Block0122.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0122_size_checked)
    ·
      by_cases h123_246 : b<184
      ·
        by_cases h123_184 : b<153
        ·
          by_cases h123_153 : b<138
          ·
            by_cases h123_138 : b<130
            ·
              by_cases h123_130 : b<126
              ·
                by_cases h123_126 : b<124
                ·
                  have he : b=123 := by omega
                  subst b
                  change heavyFrame09Block0123.size=256
                  exact (beq_iff_eq.mp heavyFrame09Block0123_size_checked)
                ·
                  by_cases h124_126 : b<125
                  ·
                    have he : b=124 := by omega
                    subst b
                    change heavyFrame09Block0124.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0124_size_checked)
                  ·
                    have he : b=125 := by omega
                    subst b
                    change heavyFrame09Block0125.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0125_size_checked)
              ·
                by_cases h126_130 : b<128
                ·
                  by_cases h126_128 : b<127
                  ·
                    have he : b=126 := by omega
                    subst b
                    change heavyFrame09Block0126.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0126_size_checked)
                  ·
                    have he : b=127 := by omega
                    subst b
                    change heavyFrame09Block0127.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0127_size_checked)
                ·
                  by_cases h128_130 : b<129
                  ·
                    have he : b=128 := by omega
                    subst b
                    change heavyFrame09Block0128.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0128_size_checked)
                  ·
                    have he : b=129 := by omega
                    subst b
                    change heavyFrame09Block0129.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0129_size_checked)
            ·
              by_cases h130_138 : b<134
              ·
                by_cases h130_134 : b<132
                ·
                  by_cases h130_132 : b<131
                  ·
                    have he : b=130 := by omega
                    subst b
                    change heavyFrame09Block0130.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0130_size_checked)
                  ·
                    have he : b=131 := by omega
                    subst b
                    change heavyFrame09Block0131.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0131_size_checked)
                ·
                  by_cases h132_134 : b<133
                  ·
                    have he : b=132 := by omega
                    subst b
                    change heavyFrame09Block0132.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0132_size_checked)
                  ·
                    have he : b=133 := by omega
                    subst b
                    change heavyFrame09Block0133.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0133_size_checked)
              ·
                by_cases h134_138 : b<136
                ·
                  by_cases h134_136 : b<135
                  ·
                    have he : b=134 := by omega
                    subst b
                    change heavyFrame09Block0134.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0134_size_checked)
                  ·
                    have he : b=135 := by omega
                    subst b
                    change heavyFrame09Block0135.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0135_size_checked)
                ·
                  by_cases h136_138 : b<137
                  ·
                    have he : b=136 := by omega
                    subst b
                    change heavyFrame09Block0136.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0136_size_checked)
                  ·
                    have he : b=137 := by omega
                    subst b
                    change heavyFrame09Block0137.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0137_size_checked)
          ·
            by_cases h138_153 : b<145
            ·
              by_cases h138_145 : b<141
              ·
                by_cases h138_141 : b<139
                ·
                  have he : b=138 := by omega
                  subst b
                  change heavyFrame09Block0138.size=256
                  exact (beq_iff_eq.mp heavyFrame09Block0138_size_checked)
                ·
                  by_cases h139_141 : b<140
                  ·
                    have he : b=139 := by omega
                    subst b
                    change heavyFrame09Block0139.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0139_size_checked)
                  ·
                    have he : b=140 := by omega
                    subst b
                    change heavyFrame09Block0140.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0140_size_checked)
              ·
                by_cases h141_145 : b<143
                ·
                  by_cases h141_143 : b<142
                  ·
                    have he : b=141 := by omega
                    subst b
                    change heavyFrame09Block0141.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0141_size_checked)
                  ·
                    have he : b=142 := by omega
                    subst b
                    change heavyFrame09Block0142.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0142_size_checked)
                ·
                  by_cases h143_145 : b<144
                  ·
                    have he : b=143 := by omega
                    subst b
                    change heavyFrame09Block0143.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0143_size_checked)
                  ·
                    have he : b=144 := by omega
                    subst b
                    change heavyFrame09Block0144.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0144_size_checked)
            ·
              by_cases h145_153 : b<149
              ·
                by_cases h145_149 : b<147
                ·
                  by_cases h145_147 : b<146
                  ·
                    have he : b=145 := by omega
                    subst b
                    change heavyFrame09Block0145.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0145_size_checked)
                  ·
                    have he : b=146 := by omega
                    subst b
                    change heavyFrame09Block0146.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0146_size_checked)
                ·
                  by_cases h147_149 : b<148
                  ·
                    have he : b=147 := by omega
                    subst b
                    change heavyFrame09Block0147.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0147_size_checked)
                  ·
                    have he : b=148 := by omega
                    subst b
                    change heavyFrame09Block0148.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0148_size_checked)
              ·
                by_cases h149_153 : b<151
                ·
                  by_cases h149_151 : b<150
                  ·
                    have he : b=149 := by omega
                    subst b
                    change heavyFrame09Block0149.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0149_size_checked)
                  ·
                    have he : b=150 := by omega
                    subst b
                    change heavyFrame09Block0150.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0150_size_checked)
                ·
                  by_cases h151_153 : b<152
                  ·
                    have he : b=151 := by omega
                    subst b
                    change heavyFrame09Block0151.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0151_size_checked)
                  ·
                    have he : b=152 := by omega
                    subst b
                    change heavyFrame09Block0152.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0152_size_checked)
        ·
          by_cases h153_184 : b<168
          ·
            by_cases h153_168 : b<160
            ·
              by_cases h153_160 : b<156
              ·
                by_cases h153_156 : b<154
                ·
                  have he : b=153 := by omega
                  subst b
                  change heavyFrame09Block0153.size=256
                  exact (beq_iff_eq.mp heavyFrame09Block0153_size_checked)
                ·
                  by_cases h154_156 : b<155
                  ·
                    have he : b=154 := by omega
                    subst b
                    change heavyFrame09Block0154.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0154_size_checked)
                  ·
                    have he : b=155 := by omega
                    subst b
                    change heavyFrame09Block0155.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0155_size_checked)
              ·
                by_cases h156_160 : b<158
                ·
                  by_cases h156_158 : b<157
                  ·
                    have he : b=156 := by omega
                    subst b
                    change heavyFrame09Block0156.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0156_size_checked)
                  ·
                    have he : b=157 := by omega
                    subst b
                    change heavyFrame09Block0157.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0157_size_checked)
                ·
                  by_cases h158_160 : b<159
                  ·
                    have he : b=158 := by omega
                    subst b
                    change heavyFrame09Block0158.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0158_size_checked)
                  ·
                    have he : b=159 := by omega
                    subst b
                    change heavyFrame09Block0159.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0159_size_checked)
            ·
              by_cases h160_168 : b<164
              ·
                by_cases h160_164 : b<162
                ·
                  by_cases h160_162 : b<161
                  ·
                    have he : b=160 := by omega
                    subst b
                    change heavyFrame09Block0160.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0160_size_checked)
                  ·
                    have he : b=161 := by omega
                    subst b
                    change heavyFrame09Block0161.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0161_size_checked)
                ·
                  by_cases h162_164 : b<163
                  ·
                    have he : b=162 := by omega
                    subst b
                    change heavyFrame09Block0162.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0162_size_checked)
                  ·
                    have he : b=163 := by omega
                    subst b
                    change heavyFrame09Block0163.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0163_size_checked)
              ·
                by_cases h164_168 : b<166
                ·
                  by_cases h164_166 : b<165
                  ·
                    have he : b=164 := by omega
                    subst b
                    change heavyFrame09Block0164.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0164_size_checked)
                  ·
                    have he : b=165 := by omega
                    subst b
                    change heavyFrame09Block0165.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0165_size_checked)
                ·
                  by_cases h166_168 : b<167
                  ·
                    have he : b=166 := by omega
                    subst b
                    change heavyFrame09Block0166.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0166_size_checked)
                  ·
                    have he : b=167 := by omega
                    subst b
                    change heavyFrame09Block0167.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0167_size_checked)
          ·
            by_cases h168_184 : b<176
            ·
              by_cases h168_176 : b<172
              ·
                by_cases h168_172 : b<170
                ·
                  by_cases h168_170 : b<169
                  ·
                    have he : b=168 := by omega
                    subst b
                    change heavyFrame09Block0168.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0168_size_checked)
                  ·
                    have he : b=169 := by omega
                    subst b
                    change heavyFrame09Block0169.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0169_size_checked)
                ·
                  by_cases h170_172 : b<171
                  ·
                    have he : b=170 := by omega
                    subst b
                    change heavyFrame09Block0170.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0170_size_checked)
                  ·
                    have he : b=171 := by omega
                    subst b
                    change heavyFrame09Block0171.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0171_size_checked)
              ·
                by_cases h172_176 : b<174
                ·
                  by_cases h172_174 : b<173
                  ·
                    have he : b=172 := by omega
                    subst b
                    change heavyFrame09Block0172.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0172_size_checked)
                  ·
                    have he : b=173 := by omega
                    subst b
                    change heavyFrame09Block0173.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0173_size_checked)
                ·
                  by_cases h174_176 : b<175
                  ·
                    have he : b=174 := by omega
                    subst b
                    change heavyFrame09Block0174.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0174_size_checked)
                  ·
                    have he : b=175 := by omega
                    subst b
                    change heavyFrame09Block0175.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0175_size_checked)
            ·
              by_cases h176_184 : b<180
              ·
                by_cases h176_180 : b<178
                ·
                  by_cases h176_178 : b<177
                  ·
                    have he : b=176 := by omega
                    subst b
                    change heavyFrame09Block0176.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0176_size_checked)
                  ·
                    have he : b=177 := by omega
                    subst b
                    change heavyFrame09Block0177.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0177_size_checked)
                ·
                  by_cases h178_180 : b<179
                  ·
                    have he : b=178 := by omega
                    subst b
                    change heavyFrame09Block0178.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0178_size_checked)
                  ·
                    have he : b=179 := by omega
                    subst b
                    change heavyFrame09Block0179.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0179_size_checked)
              ·
                by_cases h180_184 : b<182
                ·
                  by_cases h180_182 : b<181
                  ·
                    have he : b=180 := by omega
                    subst b
                    change heavyFrame09Block0180.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0180_size_checked)
                  ·
                    have he : b=181 := by omega
                    subst b
                    change heavyFrame09Block0181.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0181_size_checked)
                ·
                  by_cases h182_184 : b<183
                  ·
                    have he : b=182 := by omega
                    subst b
                    change heavyFrame09Block0182.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0182_size_checked)
                  ·
                    have he : b=183 := by omega
                    subst b
                    change heavyFrame09Block0183.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0183_size_checked)
      ·
        by_cases h184_246 : b<215
        ·
          by_cases h184_215 : b<199
          ·
            by_cases h184_199 : b<191
            ·
              by_cases h184_191 : b<187
              ·
                by_cases h184_187 : b<185
                ·
                  have he : b=184 := by omega
                  subst b
                  change heavyFrame09Block0184.size=256
                  exact (beq_iff_eq.mp heavyFrame09Block0184_size_checked)
                ·
                  by_cases h185_187 : b<186
                  ·
                    have he : b=185 := by omega
                    subst b
                    change heavyFrame09Block0185.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0185_size_checked)
                  ·
                    have he : b=186 := by omega
                    subst b
                    change heavyFrame09Block0186.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0186_size_checked)
              ·
                by_cases h187_191 : b<189
                ·
                  by_cases h187_189 : b<188
                  ·
                    have he : b=187 := by omega
                    subst b
                    change heavyFrame09Block0187.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0187_size_checked)
                  ·
                    have he : b=188 := by omega
                    subst b
                    change heavyFrame09Block0188.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0188_size_checked)
                ·
                  by_cases h189_191 : b<190
                  ·
                    have he : b=189 := by omega
                    subst b
                    change heavyFrame09Block0189.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0189_size_checked)
                  ·
                    have he : b=190 := by omega
                    subst b
                    change heavyFrame09Block0190.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0190_size_checked)
            ·
              by_cases h191_199 : b<195
              ·
                by_cases h191_195 : b<193
                ·
                  by_cases h191_193 : b<192
                  ·
                    have he : b=191 := by omega
                    subst b
                    change heavyFrame09Block0191.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0191_size_checked)
                  ·
                    have he : b=192 := by omega
                    subst b
                    change heavyFrame09Block0192.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0192_size_checked)
                ·
                  by_cases h193_195 : b<194
                  ·
                    have he : b=193 := by omega
                    subst b
                    change heavyFrame09Block0193.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0193_size_checked)
                  ·
                    have he : b=194 := by omega
                    subst b
                    change heavyFrame09Block0194.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0194_size_checked)
              ·
                by_cases h195_199 : b<197
                ·
                  by_cases h195_197 : b<196
                  ·
                    have he : b=195 := by omega
                    subst b
                    change heavyFrame09Block0195.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0195_size_checked)
                  ·
                    have he : b=196 := by omega
                    subst b
                    change heavyFrame09Block0196.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0196_size_checked)
                ·
                  by_cases h197_199 : b<198
                  ·
                    have he : b=197 := by omega
                    subst b
                    change heavyFrame09Block0197.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0197_size_checked)
                  ·
                    have he : b=198 := by omega
                    subst b
                    change heavyFrame09Block0198.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0198_size_checked)
          ·
            by_cases h199_215 : b<207
            ·
              by_cases h199_207 : b<203
              ·
                by_cases h199_203 : b<201
                ·
                  by_cases h199_201 : b<200
                  ·
                    have he : b=199 := by omega
                    subst b
                    change heavyFrame09Block0199.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0199_size_checked)
                  ·
                    have he : b=200 := by omega
                    subst b
                    change heavyFrame09Block0200.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0200_size_checked)
                ·
                  by_cases h201_203 : b<202
                  ·
                    have he : b=201 := by omega
                    subst b
                    change heavyFrame09Block0201.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0201_size_checked)
                  ·
                    have he : b=202 := by omega
                    subst b
                    change heavyFrame09Block0202.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0202_size_checked)
              ·
                by_cases h203_207 : b<205
                ·
                  by_cases h203_205 : b<204
                  ·
                    have he : b=203 := by omega
                    subst b
                    change heavyFrame09Block0203.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0203_size_checked)
                  ·
                    have he : b=204 := by omega
                    subst b
                    change heavyFrame09Block0204.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0204_size_checked)
                ·
                  by_cases h205_207 : b<206
                  ·
                    have he : b=205 := by omega
                    subst b
                    change heavyFrame09Block0205.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0205_size_checked)
                  ·
                    have he : b=206 := by omega
                    subst b
                    change heavyFrame09Block0206.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0206_size_checked)
            ·
              by_cases h207_215 : b<211
              ·
                by_cases h207_211 : b<209
                ·
                  by_cases h207_209 : b<208
                  ·
                    have he : b=207 := by omega
                    subst b
                    change heavyFrame09Block0207.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0207_size_checked)
                  ·
                    have he : b=208 := by omega
                    subst b
                    change heavyFrame09Block0208.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0208_size_checked)
                ·
                  by_cases h209_211 : b<210
                  ·
                    have he : b=209 := by omega
                    subst b
                    change heavyFrame09Block0209.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0209_size_checked)
                  ·
                    have he : b=210 := by omega
                    subst b
                    change heavyFrame09Block0210.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0210_size_checked)
              ·
                by_cases h211_215 : b<213
                ·
                  by_cases h211_213 : b<212
                  ·
                    have he : b=211 := by omega
                    subst b
                    change heavyFrame09Block0211.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0211_size_checked)
                  ·
                    have he : b=212 := by omega
                    subst b
                    change heavyFrame09Block0212.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0212_size_checked)
                ·
                  by_cases h213_215 : b<214
                  ·
                    have he : b=213 := by omega
                    subst b
                    change heavyFrame09Block0213.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0213_size_checked)
                  ·
                    have he : b=214 := by omega
                    subst b
                    change heavyFrame09Block0214.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0214_size_checked)
        ·
          by_cases h215_246 : b<230
          ·
            by_cases h215_230 : b<222
            ·
              by_cases h215_222 : b<218
              ·
                by_cases h215_218 : b<216
                ·
                  have he : b=215 := by omega
                  subst b
                  change heavyFrame09Block0215.size=256
                  exact (beq_iff_eq.mp heavyFrame09Block0215_size_checked)
                ·
                  by_cases h216_218 : b<217
                  ·
                    have he : b=216 := by omega
                    subst b
                    change heavyFrame09Block0216.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0216_size_checked)
                  ·
                    have he : b=217 := by omega
                    subst b
                    change heavyFrame09Block0217.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0217_size_checked)
              ·
                by_cases h218_222 : b<220
                ·
                  by_cases h218_220 : b<219
                  ·
                    have he : b=218 := by omega
                    subst b
                    change heavyFrame09Block0218.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0218_size_checked)
                  ·
                    have he : b=219 := by omega
                    subst b
                    change heavyFrame09Block0219.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0219_size_checked)
                ·
                  by_cases h220_222 : b<221
                  ·
                    have he : b=220 := by omega
                    subst b
                    change heavyFrame09Block0220.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0220_size_checked)
                  ·
                    have he : b=221 := by omega
                    subst b
                    change heavyFrame09Block0221.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0221_size_checked)
            ·
              by_cases h222_230 : b<226
              ·
                by_cases h222_226 : b<224
                ·
                  by_cases h222_224 : b<223
                  ·
                    have he : b=222 := by omega
                    subst b
                    change heavyFrame09Block0222.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0222_size_checked)
                  ·
                    have he : b=223 := by omega
                    subst b
                    change heavyFrame09Block0223.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0223_size_checked)
                ·
                  by_cases h224_226 : b<225
                  ·
                    have he : b=224 := by omega
                    subst b
                    change heavyFrame09Block0224.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0224_size_checked)
                  ·
                    have he : b=225 := by omega
                    subst b
                    change heavyFrame09Block0225.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0225_size_checked)
              ·
                by_cases h226_230 : b<228
                ·
                  by_cases h226_228 : b<227
                  ·
                    have he : b=226 := by omega
                    subst b
                    change heavyFrame09Block0226.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0226_size_checked)
                  ·
                    have he : b=227 := by omega
                    subst b
                    change heavyFrame09Block0227.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0227_size_checked)
                ·
                  by_cases h228_230 : b<229
                  ·
                    have he : b=228 := by omega
                    subst b
                    change heavyFrame09Block0228.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0228_size_checked)
                  ·
                    have he : b=229 := by omega
                    subst b
                    change heavyFrame09Block0229.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0229_size_checked)
          ·
            by_cases h230_246 : b<238
            ·
              by_cases h230_238 : b<234
              ·
                by_cases h230_234 : b<232
                ·
                  by_cases h230_232 : b<231
                  ·
                    have he : b=230 := by omega
                    subst b
                    change heavyFrame09Block0230.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0230_size_checked)
                  ·
                    have he : b=231 := by omega
                    subst b
                    change heavyFrame09Block0231.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0231_size_checked)
                ·
                  by_cases h232_234 : b<233
                  ·
                    have he : b=232 := by omega
                    subst b
                    change heavyFrame09Block0232.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0232_size_checked)
                  ·
                    have he : b=233 := by omega
                    subst b
                    change heavyFrame09Block0233.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0233_size_checked)
              ·
                by_cases h234_238 : b<236
                ·
                  by_cases h234_236 : b<235
                  ·
                    have he : b=234 := by omega
                    subst b
                    change heavyFrame09Block0234.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0234_size_checked)
                  ·
                    have he : b=235 := by omega
                    subst b
                    change heavyFrame09Block0235.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0235_size_checked)
                ·
                  by_cases h236_238 : b<237
                  ·
                    have he : b=236 := by omega
                    subst b
                    change heavyFrame09Block0236.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0236_size_checked)
                  ·
                    have he : b=237 := by omega
                    subst b
                    change heavyFrame09Block0237.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0237_size_checked)
            ·
              by_cases h238_246 : b<242
              ·
                by_cases h238_242 : b<240
                ·
                  by_cases h238_240 : b<239
                  ·
                    have he : b=238 := by omega
                    subst b
                    change heavyFrame09Block0238.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0238_size_checked)
                  ·
                    have he : b=239 := by omega
                    subst b
                    change heavyFrame09Block0239.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0239_size_checked)
                ·
                  by_cases h240_242 : b<241
                  ·
                    have he : b=240 := by omega
                    subst b
                    change heavyFrame09Block0240.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0240_size_checked)
                  ·
                    have he : b=241 := by omega
                    subst b
                    change heavyFrame09Block0241.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0241_size_checked)
              ·
                by_cases h242_246 : b<244
                ·
                  by_cases h242_244 : b<243
                  ·
                    have he : b=242 := by omega
                    subst b
                    change heavyFrame09Block0242.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0242_size_checked)
                  ·
                    have he : b=243 := by omega
                    subst b
                    change heavyFrame09Block0243.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0243_size_checked)
                ·
                  by_cases h244_246 : b<245
                  ·
                    have he : b=244 := by omega
                    subst b
                    change heavyFrame09Block0244.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0244_size_checked)
                  ·
                    have he : b=245 := by omega
                    subst b
                    change heavyFrame09Block0245.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0245_size_checked)
  ·
    by_cases h246_492 : b<369
    ·
      by_cases h246_369 : b<307
      ·
        by_cases h246_307 : b<276
        ·
          by_cases h246_276 : b<261
          ·
            by_cases h246_261 : b<253
            ·
              by_cases h246_253 : b<249
              ·
                by_cases h246_249 : b<247
                ·
                  have he : b=246 := by omega
                  subst b
                  change heavyFrame09Block0246.size=256
                  exact (beq_iff_eq.mp heavyFrame09Block0246_size_checked)
                ·
                  by_cases h247_249 : b<248
                  ·
                    have he : b=247 := by omega
                    subst b
                    change heavyFrame09Block0247.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0247_size_checked)
                  ·
                    have he : b=248 := by omega
                    subst b
                    change heavyFrame09Block0248.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0248_size_checked)
              ·
                by_cases h249_253 : b<251
                ·
                  by_cases h249_251 : b<250
                  ·
                    have he : b=249 := by omega
                    subst b
                    change heavyFrame09Block0249.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0249_size_checked)
                  ·
                    have he : b=250 := by omega
                    subst b
                    change heavyFrame09Block0250.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0250_size_checked)
                ·
                  by_cases h251_253 : b<252
                  ·
                    have he : b=251 := by omega
                    subst b
                    change heavyFrame09Block0251.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0251_size_checked)
                  ·
                    have he : b=252 := by omega
                    subst b
                    change heavyFrame09Block0252.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0252_size_checked)
            ·
              by_cases h253_261 : b<257
              ·
                by_cases h253_257 : b<255
                ·
                  by_cases h253_255 : b<254
                  ·
                    have he : b=253 := by omega
                    subst b
                    change heavyFrame09Block0253.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0253_size_checked)
                  ·
                    have he : b=254 := by omega
                    subst b
                    change heavyFrame09Block0254.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0254_size_checked)
                ·
                  by_cases h255_257 : b<256
                  ·
                    have he : b=255 := by omega
                    subst b
                    change heavyFrame09Block0255.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0255_size_checked)
                  ·
                    have he : b=256 := by omega
                    subst b
                    change heavyFrame09Block0256.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0256_size_checked)
              ·
                by_cases h257_261 : b<259
                ·
                  by_cases h257_259 : b<258
                  ·
                    have he : b=257 := by omega
                    subst b
                    change heavyFrame09Block0257.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0257_size_checked)
                  ·
                    have he : b=258 := by omega
                    subst b
                    change heavyFrame09Block0258.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0258_size_checked)
                ·
                  by_cases h259_261 : b<260
                  ·
                    have he : b=259 := by omega
                    subst b
                    change heavyFrame09Block0259.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0259_size_checked)
                  ·
                    have he : b=260 := by omega
                    subst b
                    change heavyFrame09Block0260.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0260_size_checked)
          ·
            by_cases h261_276 : b<268
            ·
              by_cases h261_268 : b<264
              ·
                by_cases h261_264 : b<262
                ·
                  have he : b=261 := by omega
                  subst b
                  change heavyFrame09Block0261.size=256
                  exact (beq_iff_eq.mp heavyFrame09Block0261_size_checked)
                ·
                  by_cases h262_264 : b<263
                  ·
                    have he : b=262 := by omega
                    subst b
                    change heavyFrame09Block0262.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0262_size_checked)
                  ·
                    have he : b=263 := by omega
                    subst b
                    change heavyFrame09Block0263.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0263_size_checked)
              ·
                by_cases h264_268 : b<266
                ·
                  by_cases h264_266 : b<265
                  ·
                    have he : b=264 := by omega
                    subst b
                    change heavyFrame09Block0264.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0264_size_checked)
                  ·
                    have he : b=265 := by omega
                    subst b
                    change heavyFrame09Block0265.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0265_size_checked)
                ·
                  by_cases h266_268 : b<267
                  ·
                    have he : b=266 := by omega
                    subst b
                    change heavyFrame09Block0266.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0266_size_checked)
                  ·
                    have he : b=267 := by omega
                    subst b
                    change heavyFrame09Block0267.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0267_size_checked)
            ·
              by_cases h268_276 : b<272
              ·
                by_cases h268_272 : b<270
                ·
                  by_cases h268_270 : b<269
                  ·
                    have he : b=268 := by omega
                    subst b
                    change heavyFrame09Block0268.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0268_size_checked)
                  ·
                    have he : b=269 := by omega
                    subst b
                    change heavyFrame09Block0269.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0269_size_checked)
                ·
                  by_cases h270_272 : b<271
                  ·
                    have he : b=270 := by omega
                    subst b
                    change heavyFrame09Block0270.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0270_size_checked)
                  ·
                    have he : b=271 := by omega
                    subst b
                    change heavyFrame09Block0271.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0271_size_checked)
              ·
                by_cases h272_276 : b<274
                ·
                  by_cases h272_274 : b<273
                  ·
                    have he : b=272 := by omega
                    subst b
                    change heavyFrame09Block0272.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0272_size_checked)
                  ·
                    have he : b=273 := by omega
                    subst b
                    change heavyFrame09Block0273.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0273_size_checked)
                ·
                  by_cases h274_276 : b<275
                  ·
                    have he : b=274 := by omega
                    subst b
                    change heavyFrame09Block0274.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0274_size_checked)
                  ·
                    have he : b=275 := by omega
                    subst b
                    change heavyFrame09Block0275.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0275_size_checked)
        ·
          by_cases h276_307 : b<291
          ·
            by_cases h276_291 : b<283
            ·
              by_cases h276_283 : b<279
              ·
                by_cases h276_279 : b<277
                ·
                  have he : b=276 := by omega
                  subst b
                  change heavyFrame09Block0276.size=256
                  exact (beq_iff_eq.mp heavyFrame09Block0276_size_checked)
                ·
                  by_cases h277_279 : b<278
                  ·
                    have he : b=277 := by omega
                    subst b
                    change heavyFrame09Block0277.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0277_size_checked)
                  ·
                    have he : b=278 := by omega
                    subst b
                    change heavyFrame09Block0278.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0278_size_checked)
              ·
                by_cases h279_283 : b<281
                ·
                  by_cases h279_281 : b<280
                  ·
                    have he : b=279 := by omega
                    subst b
                    change heavyFrame09Block0279.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0279_size_checked)
                  ·
                    have he : b=280 := by omega
                    subst b
                    change heavyFrame09Block0280.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0280_size_checked)
                ·
                  by_cases h281_283 : b<282
                  ·
                    have he : b=281 := by omega
                    subst b
                    change heavyFrame09Block0281.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0281_size_checked)
                  ·
                    have he : b=282 := by omega
                    subst b
                    change heavyFrame09Block0282.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0282_size_checked)
            ·
              by_cases h283_291 : b<287
              ·
                by_cases h283_287 : b<285
                ·
                  by_cases h283_285 : b<284
                  ·
                    have he : b=283 := by omega
                    subst b
                    change heavyFrame09Block0283.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0283_size_checked)
                  ·
                    have he : b=284 := by omega
                    subst b
                    change heavyFrame09Block0284.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0284_size_checked)
                ·
                  by_cases h285_287 : b<286
                  ·
                    have he : b=285 := by omega
                    subst b
                    change heavyFrame09Block0285.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0285_size_checked)
                  ·
                    have he : b=286 := by omega
                    subst b
                    change heavyFrame09Block0286.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0286_size_checked)
              ·
                by_cases h287_291 : b<289
                ·
                  by_cases h287_289 : b<288
                  ·
                    have he : b=287 := by omega
                    subst b
                    change heavyFrame09Block0287.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0287_size_checked)
                  ·
                    have he : b=288 := by omega
                    subst b
                    change heavyFrame09Block0288.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0288_size_checked)
                ·
                  by_cases h289_291 : b<290
                  ·
                    have he : b=289 := by omega
                    subst b
                    change heavyFrame09Block0289.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0289_size_checked)
                  ·
                    have he : b=290 := by omega
                    subst b
                    change heavyFrame09Block0290.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0290_size_checked)
          ·
            by_cases h291_307 : b<299
            ·
              by_cases h291_299 : b<295
              ·
                by_cases h291_295 : b<293
                ·
                  by_cases h291_293 : b<292
                  ·
                    have he : b=291 := by omega
                    subst b
                    change heavyFrame09Block0291.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0291_size_checked)
                  ·
                    have he : b=292 := by omega
                    subst b
                    change heavyFrame09Block0292.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0292_size_checked)
                ·
                  by_cases h293_295 : b<294
                  ·
                    have he : b=293 := by omega
                    subst b
                    change heavyFrame09Block0293.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0293_size_checked)
                  ·
                    have he : b=294 := by omega
                    subst b
                    change heavyFrame09Block0294.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0294_size_checked)
              ·
                by_cases h295_299 : b<297
                ·
                  by_cases h295_297 : b<296
                  ·
                    have he : b=295 := by omega
                    subst b
                    change heavyFrame09Block0295.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0295_size_checked)
                  ·
                    have he : b=296 := by omega
                    subst b
                    change heavyFrame09Block0296.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0296_size_checked)
                ·
                  by_cases h297_299 : b<298
                  ·
                    have he : b=297 := by omega
                    subst b
                    change heavyFrame09Block0297.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0297_size_checked)
                  ·
                    have he : b=298 := by omega
                    subst b
                    change heavyFrame09Block0298.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0298_size_checked)
            ·
              by_cases h299_307 : b<303
              ·
                by_cases h299_303 : b<301
                ·
                  by_cases h299_301 : b<300
                  ·
                    have he : b=299 := by omega
                    subst b
                    change heavyFrame09Block0299.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0299_size_checked)
                  ·
                    have he : b=300 := by omega
                    subst b
                    change heavyFrame09Block0300.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0300_size_checked)
                ·
                  by_cases h301_303 : b<302
                  ·
                    have he : b=301 := by omega
                    subst b
                    change heavyFrame09Block0301.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0301_size_checked)
                  ·
                    have he : b=302 := by omega
                    subst b
                    change heavyFrame09Block0302.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0302_size_checked)
              ·
                by_cases h303_307 : b<305
                ·
                  by_cases h303_305 : b<304
                  ·
                    have he : b=303 := by omega
                    subst b
                    change heavyFrame09Block0303.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0303_size_checked)
                  ·
                    have he : b=304 := by omega
                    subst b
                    change heavyFrame09Block0304.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0304_size_checked)
                ·
                  by_cases h305_307 : b<306
                  ·
                    have he : b=305 := by omega
                    subst b
                    change heavyFrame09Block0305.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0305_size_checked)
                  ·
                    have he : b=306 := by omega
                    subst b
                    change heavyFrame09Block0306.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0306_size_checked)
      ·
        by_cases h307_369 : b<338
        ·
          by_cases h307_338 : b<322
          ·
            by_cases h307_322 : b<314
            ·
              by_cases h307_314 : b<310
              ·
                by_cases h307_310 : b<308
                ·
                  have he : b=307 := by omega
                  subst b
                  change heavyFrame09Block0307.size=256
                  exact (beq_iff_eq.mp heavyFrame09Block0307_size_checked)
                ·
                  by_cases h308_310 : b<309
                  ·
                    have he : b=308 := by omega
                    subst b
                    change heavyFrame09Block0308.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0308_size_checked)
                  ·
                    have he : b=309 := by omega
                    subst b
                    change heavyFrame09Block0309.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0309_size_checked)
              ·
                by_cases h310_314 : b<312
                ·
                  by_cases h310_312 : b<311
                  ·
                    have he : b=310 := by omega
                    subst b
                    change heavyFrame09Block0310.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0310_size_checked)
                  ·
                    have he : b=311 := by omega
                    subst b
                    change heavyFrame09Block0311.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0311_size_checked)
                ·
                  by_cases h312_314 : b<313
                  ·
                    have he : b=312 := by omega
                    subst b
                    change heavyFrame09Block0312.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0312_size_checked)
                  ·
                    have he : b=313 := by omega
                    subst b
                    change heavyFrame09Block0313.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0313_size_checked)
            ·
              by_cases h314_322 : b<318
              ·
                by_cases h314_318 : b<316
                ·
                  by_cases h314_316 : b<315
                  ·
                    have he : b=314 := by omega
                    subst b
                    change heavyFrame09Block0314.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0314_size_checked)
                  ·
                    have he : b=315 := by omega
                    subst b
                    change heavyFrame09Block0315.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0315_size_checked)
                ·
                  by_cases h316_318 : b<317
                  ·
                    have he : b=316 := by omega
                    subst b
                    change heavyFrame09Block0316.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0316_size_checked)
                  ·
                    have he : b=317 := by omega
                    subst b
                    change heavyFrame09Block0317.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0317_size_checked)
              ·
                by_cases h318_322 : b<320
                ·
                  by_cases h318_320 : b<319
                  ·
                    have he : b=318 := by omega
                    subst b
                    change heavyFrame09Block0318.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0318_size_checked)
                  ·
                    have he : b=319 := by omega
                    subst b
                    change heavyFrame09Block0319.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0319_size_checked)
                ·
                  by_cases h320_322 : b<321
                  ·
                    have he : b=320 := by omega
                    subst b
                    change heavyFrame09Block0320.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0320_size_checked)
                  ·
                    have he : b=321 := by omega
                    subst b
                    change heavyFrame09Block0321.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0321_size_checked)
          ·
            by_cases h322_338 : b<330
            ·
              by_cases h322_330 : b<326
              ·
                by_cases h322_326 : b<324
                ·
                  by_cases h322_324 : b<323
                  ·
                    have he : b=322 := by omega
                    subst b
                    change heavyFrame09Block0322.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0322_size_checked)
                  ·
                    have he : b=323 := by omega
                    subst b
                    change heavyFrame09Block0323.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0323_size_checked)
                ·
                  by_cases h324_326 : b<325
                  ·
                    have he : b=324 := by omega
                    subst b
                    change heavyFrame09Block0324.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0324_size_checked)
                  ·
                    have he : b=325 := by omega
                    subst b
                    change heavyFrame09Block0325.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0325_size_checked)
              ·
                by_cases h326_330 : b<328
                ·
                  by_cases h326_328 : b<327
                  ·
                    have he : b=326 := by omega
                    subst b
                    change heavyFrame09Block0326.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0326_size_checked)
                  ·
                    have he : b=327 := by omega
                    subst b
                    change heavyFrame09Block0327.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0327_size_checked)
                ·
                  by_cases h328_330 : b<329
                  ·
                    have he : b=328 := by omega
                    subst b
                    change heavyFrame09Block0328.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0328_size_checked)
                  ·
                    have he : b=329 := by omega
                    subst b
                    change heavyFrame09Block0329.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0329_size_checked)
            ·
              by_cases h330_338 : b<334
              ·
                by_cases h330_334 : b<332
                ·
                  by_cases h330_332 : b<331
                  ·
                    have he : b=330 := by omega
                    subst b
                    change heavyFrame09Block0330.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0330_size_checked)
                  ·
                    have he : b=331 := by omega
                    subst b
                    change heavyFrame09Block0331.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0331_size_checked)
                ·
                  by_cases h332_334 : b<333
                  ·
                    have he : b=332 := by omega
                    subst b
                    change heavyFrame09Block0332.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0332_size_checked)
                  ·
                    have he : b=333 := by omega
                    subst b
                    change heavyFrame09Block0333.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0333_size_checked)
              ·
                by_cases h334_338 : b<336
                ·
                  by_cases h334_336 : b<335
                  ·
                    have he : b=334 := by omega
                    subst b
                    change heavyFrame09Block0334.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0334_size_checked)
                  ·
                    have he : b=335 := by omega
                    subst b
                    change heavyFrame09Block0335.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0335_size_checked)
                ·
                  by_cases h336_338 : b<337
                  ·
                    have he : b=336 := by omega
                    subst b
                    change heavyFrame09Block0336.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0336_size_checked)
                  ·
                    have he : b=337 := by omega
                    subst b
                    change heavyFrame09Block0337.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0337_size_checked)
        ·
          by_cases h338_369 : b<353
          ·
            by_cases h338_353 : b<345
            ·
              by_cases h338_345 : b<341
              ·
                by_cases h338_341 : b<339
                ·
                  have he : b=338 := by omega
                  subst b
                  change heavyFrame09Block0338.size=256
                  exact (beq_iff_eq.mp heavyFrame09Block0338_size_checked)
                ·
                  by_cases h339_341 : b<340
                  ·
                    have he : b=339 := by omega
                    subst b
                    change heavyFrame09Block0339.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0339_size_checked)
                  ·
                    have he : b=340 := by omega
                    subst b
                    change heavyFrame09Block0340.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0340_size_checked)
              ·
                by_cases h341_345 : b<343
                ·
                  by_cases h341_343 : b<342
                  ·
                    have he : b=341 := by omega
                    subst b
                    change heavyFrame09Block0341.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0341_size_checked)
                  ·
                    have he : b=342 := by omega
                    subst b
                    change heavyFrame09Block0342.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0342_size_checked)
                ·
                  by_cases h343_345 : b<344
                  ·
                    have he : b=343 := by omega
                    subst b
                    change heavyFrame09Block0343.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0343_size_checked)
                  ·
                    have he : b=344 := by omega
                    subst b
                    change heavyFrame09Block0344.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0344_size_checked)
            ·
              by_cases h345_353 : b<349
              ·
                by_cases h345_349 : b<347
                ·
                  by_cases h345_347 : b<346
                  ·
                    have he : b=345 := by omega
                    subst b
                    change heavyFrame09Block0345.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0345_size_checked)
                  ·
                    have he : b=346 := by omega
                    subst b
                    change heavyFrame09Block0346.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0346_size_checked)
                ·
                  by_cases h347_349 : b<348
                  ·
                    have he : b=347 := by omega
                    subst b
                    change heavyFrame09Block0347.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0347_size_checked)
                  ·
                    have he : b=348 := by omega
                    subst b
                    change heavyFrame09Block0348.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0348_size_checked)
              ·
                by_cases h349_353 : b<351
                ·
                  by_cases h349_351 : b<350
                  ·
                    have he : b=349 := by omega
                    subst b
                    change heavyFrame09Block0349.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0349_size_checked)
                  ·
                    have he : b=350 := by omega
                    subst b
                    change heavyFrame09Block0350.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0350_size_checked)
                ·
                  by_cases h351_353 : b<352
                  ·
                    have he : b=351 := by omega
                    subst b
                    change heavyFrame09Block0351.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0351_size_checked)
                  ·
                    have he : b=352 := by omega
                    subst b
                    change heavyFrame09Block0352.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0352_size_checked)
          ·
            by_cases h353_369 : b<361
            ·
              by_cases h353_361 : b<357
              ·
                by_cases h353_357 : b<355
                ·
                  by_cases h353_355 : b<354
                  ·
                    have he : b=353 := by omega
                    subst b
                    change heavyFrame09Block0353.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0353_size_checked)
                  ·
                    have he : b=354 := by omega
                    subst b
                    change heavyFrame09Block0354.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0354_size_checked)
                ·
                  by_cases h355_357 : b<356
                  ·
                    have he : b=355 := by omega
                    subst b
                    change heavyFrame09Block0355.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0355_size_checked)
                  ·
                    have he : b=356 := by omega
                    subst b
                    change heavyFrame09Block0356.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0356_size_checked)
              ·
                by_cases h357_361 : b<359
                ·
                  by_cases h357_359 : b<358
                  ·
                    have he : b=357 := by omega
                    subst b
                    change heavyFrame09Block0357.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0357_size_checked)
                  ·
                    have he : b=358 := by omega
                    subst b
                    change heavyFrame09Block0358.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0358_size_checked)
                ·
                  by_cases h359_361 : b<360
                  ·
                    have he : b=359 := by omega
                    subst b
                    change heavyFrame09Block0359.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0359_size_checked)
                  ·
                    have he : b=360 := by omega
                    subst b
                    change heavyFrame09Block0360.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0360_size_checked)
            ·
              by_cases h361_369 : b<365
              ·
                by_cases h361_365 : b<363
                ·
                  by_cases h361_363 : b<362
                  ·
                    have he : b=361 := by omega
                    subst b
                    change heavyFrame09Block0361.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0361_size_checked)
                  ·
                    have he : b=362 := by omega
                    subst b
                    change heavyFrame09Block0362.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0362_size_checked)
                ·
                  by_cases h363_365 : b<364
                  ·
                    have he : b=363 := by omega
                    subst b
                    change heavyFrame09Block0363.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0363_size_checked)
                  ·
                    have he : b=364 := by omega
                    subst b
                    change heavyFrame09Block0364.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0364_size_checked)
              ·
                by_cases h365_369 : b<367
                ·
                  by_cases h365_367 : b<366
                  ·
                    have he : b=365 := by omega
                    subst b
                    change heavyFrame09Block0365.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0365_size_checked)
                  ·
                    have he : b=366 := by omega
                    subst b
                    change heavyFrame09Block0366.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0366_size_checked)
                ·
                  by_cases h367_369 : b<368
                  ·
                    have he : b=367 := by omega
                    subst b
                    change heavyFrame09Block0367.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0367_size_checked)
                  ·
                    have he : b=368 := by omega
                    subst b
                    change heavyFrame09Block0368.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0368_size_checked)
    ·
      by_cases h369_492 : b<430
      ·
        by_cases h369_430 : b<399
        ·
          by_cases h369_399 : b<384
          ·
            by_cases h369_384 : b<376
            ·
              by_cases h369_376 : b<372
              ·
                by_cases h369_372 : b<370
                ·
                  have he : b=369 := by omega
                  subst b
                  change heavyFrame09Block0369.size=256
                  exact (beq_iff_eq.mp heavyFrame09Block0369_size_checked)
                ·
                  by_cases h370_372 : b<371
                  ·
                    have he : b=370 := by omega
                    subst b
                    change heavyFrame09Block0370.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0370_size_checked)
                  ·
                    have he : b=371 := by omega
                    subst b
                    change heavyFrame09Block0371.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0371_size_checked)
              ·
                by_cases h372_376 : b<374
                ·
                  by_cases h372_374 : b<373
                  ·
                    have he : b=372 := by omega
                    subst b
                    change heavyFrame09Block0372.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0372_size_checked)
                  ·
                    have he : b=373 := by omega
                    subst b
                    change heavyFrame09Block0373.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0373_size_checked)
                ·
                  by_cases h374_376 : b<375
                  ·
                    have he : b=374 := by omega
                    subst b
                    change heavyFrame09Block0374.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0374_size_checked)
                  ·
                    have he : b=375 := by omega
                    subst b
                    change heavyFrame09Block0375.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0375_size_checked)
            ·
              by_cases h376_384 : b<380
              ·
                by_cases h376_380 : b<378
                ·
                  by_cases h376_378 : b<377
                  ·
                    have he : b=376 := by omega
                    subst b
                    change heavyFrame09Block0376.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0376_size_checked)
                  ·
                    have he : b=377 := by omega
                    subst b
                    change heavyFrame09Block0377.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0377_size_checked)
                ·
                  by_cases h378_380 : b<379
                  ·
                    have he : b=378 := by omega
                    subst b
                    change heavyFrame09Block0378.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0378_size_checked)
                  ·
                    have he : b=379 := by omega
                    subst b
                    change heavyFrame09Block0379.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0379_size_checked)
              ·
                by_cases h380_384 : b<382
                ·
                  by_cases h380_382 : b<381
                  ·
                    have he : b=380 := by omega
                    subst b
                    change heavyFrame09Block0380.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0380_size_checked)
                  ·
                    have he : b=381 := by omega
                    subst b
                    change heavyFrame09Block0381.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0381_size_checked)
                ·
                  by_cases h382_384 : b<383
                  ·
                    have he : b=382 := by omega
                    subst b
                    change heavyFrame09Block0382.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0382_size_checked)
                  ·
                    have he : b=383 := by omega
                    subst b
                    change heavyFrame09Block0383.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0383_size_checked)
          ·
            by_cases h384_399 : b<391
            ·
              by_cases h384_391 : b<387
              ·
                by_cases h384_387 : b<385
                ·
                  have he : b=384 := by omega
                  subst b
                  change heavyFrame09Block0384.size=256
                  exact (beq_iff_eq.mp heavyFrame09Block0384_size_checked)
                ·
                  by_cases h385_387 : b<386
                  ·
                    have he : b=385 := by omega
                    subst b
                    change heavyFrame09Block0385.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0385_size_checked)
                  ·
                    have he : b=386 := by omega
                    subst b
                    change heavyFrame09Block0386.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0386_size_checked)
              ·
                by_cases h387_391 : b<389
                ·
                  by_cases h387_389 : b<388
                  ·
                    have he : b=387 := by omega
                    subst b
                    change heavyFrame09Block0387.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0387_size_checked)
                  ·
                    have he : b=388 := by omega
                    subst b
                    change heavyFrame09Block0388.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0388_size_checked)
                ·
                  by_cases h389_391 : b<390
                  ·
                    have he : b=389 := by omega
                    subst b
                    change heavyFrame09Block0389.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0389_size_checked)
                  ·
                    have he : b=390 := by omega
                    subst b
                    change heavyFrame09Block0390.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0390_size_checked)
            ·
              by_cases h391_399 : b<395
              ·
                by_cases h391_395 : b<393
                ·
                  by_cases h391_393 : b<392
                  ·
                    have he : b=391 := by omega
                    subst b
                    change heavyFrame09Block0391.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0391_size_checked)
                  ·
                    have he : b=392 := by omega
                    subst b
                    change heavyFrame09Block0392.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0392_size_checked)
                ·
                  by_cases h393_395 : b<394
                  ·
                    have he : b=393 := by omega
                    subst b
                    change heavyFrame09Block0393.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0393_size_checked)
                  ·
                    have he : b=394 := by omega
                    subst b
                    change heavyFrame09Block0394.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0394_size_checked)
              ·
                by_cases h395_399 : b<397
                ·
                  by_cases h395_397 : b<396
                  ·
                    have he : b=395 := by omega
                    subst b
                    change heavyFrame09Block0395.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0395_size_checked)
                  ·
                    have he : b=396 := by omega
                    subst b
                    change heavyFrame09Block0396.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0396_size_checked)
                ·
                  by_cases h397_399 : b<398
                  ·
                    have he : b=397 := by omega
                    subst b
                    change heavyFrame09Block0397.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0397_size_checked)
                  ·
                    have he : b=398 := by omega
                    subst b
                    change heavyFrame09Block0398.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0398_size_checked)
        ·
          by_cases h399_430 : b<414
          ·
            by_cases h399_414 : b<406
            ·
              by_cases h399_406 : b<402
              ·
                by_cases h399_402 : b<400
                ·
                  have he : b=399 := by omega
                  subst b
                  change heavyFrame09Block0399.size=256
                  exact (beq_iff_eq.mp heavyFrame09Block0399_size_checked)
                ·
                  by_cases h400_402 : b<401
                  ·
                    have he : b=400 := by omega
                    subst b
                    change heavyFrame09Block0400.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0400_size_checked)
                  ·
                    have he : b=401 := by omega
                    subst b
                    change heavyFrame09Block0401.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0401_size_checked)
              ·
                by_cases h402_406 : b<404
                ·
                  by_cases h402_404 : b<403
                  ·
                    have he : b=402 := by omega
                    subst b
                    change heavyFrame09Block0402.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0402_size_checked)
                  ·
                    have he : b=403 := by omega
                    subst b
                    change heavyFrame09Block0403.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0403_size_checked)
                ·
                  by_cases h404_406 : b<405
                  ·
                    have he : b=404 := by omega
                    subst b
                    change heavyFrame09Block0404.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0404_size_checked)
                  ·
                    have he : b=405 := by omega
                    subst b
                    change heavyFrame09Block0405.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0405_size_checked)
            ·
              by_cases h406_414 : b<410
              ·
                by_cases h406_410 : b<408
                ·
                  by_cases h406_408 : b<407
                  ·
                    have he : b=406 := by omega
                    subst b
                    change heavyFrame09Block0406.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0406_size_checked)
                  ·
                    have he : b=407 := by omega
                    subst b
                    change heavyFrame09Block0407.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0407_size_checked)
                ·
                  by_cases h408_410 : b<409
                  ·
                    have he : b=408 := by omega
                    subst b
                    change heavyFrame09Block0408.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0408_size_checked)
                  ·
                    have he : b=409 := by omega
                    subst b
                    change heavyFrame09Block0409.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0409_size_checked)
              ·
                by_cases h410_414 : b<412
                ·
                  by_cases h410_412 : b<411
                  ·
                    have he : b=410 := by omega
                    subst b
                    change heavyFrame09Block0410.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0410_size_checked)
                  ·
                    have he : b=411 := by omega
                    subst b
                    change heavyFrame09Block0411.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0411_size_checked)
                ·
                  by_cases h412_414 : b<413
                  ·
                    have he : b=412 := by omega
                    subst b
                    change heavyFrame09Block0412.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0412_size_checked)
                  ·
                    have he : b=413 := by omega
                    subst b
                    change heavyFrame09Block0413.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0413_size_checked)
          ·
            by_cases h414_430 : b<422
            ·
              by_cases h414_422 : b<418
              ·
                by_cases h414_418 : b<416
                ·
                  by_cases h414_416 : b<415
                  ·
                    have he : b=414 := by omega
                    subst b
                    change heavyFrame09Block0414.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0414_size_checked)
                  ·
                    have he : b=415 := by omega
                    subst b
                    change heavyFrame09Block0415.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0415_size_checked)
                ·
                  by_cases h416_418 : b<417
                  ·
                    have he : b=416 := by omega
                    subst b
                    change heavyFrame09Block0416.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0416_size_checked)
                  ·
                    have he : b=417 := by omega
                    subst b
                    change heavyFrame09Block0417.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0417_size_checked)
              ·
                by_cases h418_422 : b<420
                ·
                  by_cases h418_420 : b<419
                  ·
                    have he : b=418 := by omega
                    subst b
                    change heavyFrame09Block0418.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0418_size_checked)
                  ·
                    have he : b=419 := by omega
                    subst b
                    change heavyFrame09Block0419.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0419_size_checked)
                ·
                  by_cases h420_422 : b<421
                  ·
                    have he : b=420 := by omega
                    subst b
                    change heavyFrame09Block0420.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0420_size_checked)
                  ·
                    have he : b=421 := by omega
                    subst b
                    change heavyFrame09Block0421.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0421_size_checked)
            ·
              by_cases h422_430 : b<426
              ·
                by_cases h422_426 : b<424
                ·
                  by_cases h422_424 : b<423
                  ·
                    have he : b=422 := by omega
                    subst b
                    change heavyFrame09Block0422.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0422_size_checked)
                  ·
                    have he : b=423 := by omega
                    subst b
                    change heavyFrame09Block0423.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0423_size_checked)
                ·
                  by_cases h424_426 : b<425
                  ·
                    have he : b=424 := by omega
                    subst b
                    change heavyFrame09Block0424.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0424_size_checked)
                  ·
                    have he : b=425 := by omega
                    subst b
                    change heavyFrame09Block0425.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0425_size_checked)
              ·
                by_cases h426_430 : b<428
                ·
                  by_cases h426_428 : b<427
                  ·
                    have he : b=426 := by omega
                    subst b
                    change heavyFrame09Block0426.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0426_size_checked)
                  ·
                    have he : b=427 := by omega
                    subst b
                    change heavyFrame09Block0427.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0427_size_checked)
                ·
                  by_cases h428_430 : b<429
                  ·
                    have he : b=428 := by omega
                    subst b
                    change heavyFrame09Block0428.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0428_size_checked)
                  ·
                    have he : b=429 := by omega
                    subst b
                    change heavyFrame09Block0429.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0429_size_checked)
      ·
        by_cases h430_492 : b<461
        ·
          by_cases h430_461 : b<445
          ·
            by_cases h430_445 : b<437
            ·
              by_cases h430_437 : b<433
              ·
                by_cases h430_433 : b<431
                ·
                  have he : b=430 := by omega
                  subst b
                  change heavyFrame09Block0430.size=256
                  exact (beq_iff_eq.mp heavyFrame09Block0430_size_checked)
                ·
                  by_cases h431_433 : b<432
                  ·
                    have he : b=431 := by omega
                    subst b
                    change heavyFrame09Block0431.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0431_size_checked)
                  ·
                    have he : b=432 := by omega
                    subst b
                    change heavyFrame09Block0432.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0432_size_checked)
              ·
                by_cases h433_437 : b<435
                ·
                  by_cases h433_435 : b<434
                  ·
                    have he : b=433 := by omega
                    subst b
                    change heavyFrame09Block0433.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0433_size_checked)
                  ·
                    have he : b=434 := by omega
                    subst b
                    change heavyFrame09Block0434.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0434_size_checked)
                ·
                  by_cases h435_437 : b<436
                  ·
                    have he : b=435 := by omega
                    subst b
                    change heavyFrame09Block0435.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0435_size_checked)
                  ·
                    have he : b=436 := by omega
                    subst b
                    change heavyFrame09Block0436.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0436_size_checked)
            ·
              by_cases h437_445 : b<441
              ·
                by_cases h437_441 : b<439
                ·
                  by_cases h437_439 : b<438
                  ·
                    have he : b=437 := by omega
                    subst b
                    change heavyFrame09Block0437.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0437_size_checked)
                  ·
                    have he : b=438 := by omega
                    subst b
                    change heavyFrame09Block0438.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0438_size_checked)
                ·
                  by_cases h439_441 : b<440
                  ·
                    have he : b=439 := by omega
                    subst b
                    change heavyFrame09Block0439.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0439_size_checked)
                  ·
                    have he : b=440 := by omega
                    subst b
                    change heavyFrame09Block0440.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0440_size_checked)
              ·
                by_cases h441_445 : b<443
                ·
                  by_cases h441_443 : b<442
                  ·
                    have he : b=441 := by omega
                    subst b
                    change heavyFrame09Block0441.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0441_size_checked)
                  ·
                    have he : b=442 := by omega
                    subst b
                    change heavyFrame09Block0442.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0442_size_checked)
                ·
                  by_cases h443_445 : b<444
                  ·
                    have he : b=443 := by omega
                    subst b
                    change heavyFrame09Block0443.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0443_size_checked)
                  ·
                    have he : b=444 := by omega
                    subst b
                    change heavyFrame09Block0444.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0444_size_checked)
          ·
            by_cases h445_461 : b<453
            ·
              by_cases h445_453 : b<449
              ·
                by_cases h445_449 : b<447
                ·
                  by_cases h445_447 : b<446
                  ·
                    have he : b=445 := by omega
                    subst b
                    change heavyFrame09Block0445.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0445_size_checked)
                  ·
                    have he : b=446 := by omega
                    subst b
                    change heavyFrame09Block0446.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0446_size_checked)
                ·
                  by_cases h447_449 : b<448
                  ·
                    have he : b=447 := by omega
                    subst b
                    change heavyFrame09Block0447.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0447_size_checked)
                  ·
                    have he : b=448 := by omega
                    subst b
                    change heavyFrame09Block0448.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0448_size_checked)
              ·
                by_cases h449_453 : b<451
                ·
                  by_cases h449_451 : b<450
                  ·
                    have he : b=449 := by omega
                    subst b
                    change heavyFrame09Block0449.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0449_size_checked)
                  ·
                    have he : b=450 := by omega
                    subst b
                    change heavyFrame09Block0450.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0450_size_checked)
                ·
                  by_cases h451_453 : b<452
                  ·
                    have he : b=451 := by omega
                    subst b
                    change heavyFrame09Block0451.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0451_size_checked)
                  ·
                    have he : b=452 := by omega
                    subst b
                    change heavyFrame09Block0452.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0452_size_checked)
            ·
              by_cases h453_461 : b<457
              ·
                by_cases h453_457 : b<455
                ·
                  by_cases h453_455 : b<454
                  ·
                    have he : b=453 := by omega
                    subst b
                    change heavyFrame09Block0453.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0453_size_checked)
                  ·
                    have he : b=454 := by omega
                    subst b
                    change heavyFrame09Block0454.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0454_size_checked)
                ·
                  by_cases h455_457 : b<456
                  ·
                    have he : b=455 := by omega
                    subst b
                    change heavyFrame09Block0455.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0455_size_checked)
                  ·
                    have he : b=456 := by omega
                    subst b
                    change heavyFrame09Block0456.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0456_size_checked)
              ·
                by_cases h457_461 : b<459
                ·
                  by_cases h457_459 : b<458
                  ·
                    have he : b=457 := by omega
                    subst b
                    change heavyFrame09Block0457.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0457_size_checked)
                  ·
                    have he : b=458 := by omega
                    subst b
                    change heavyFrame09Block0458.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0458_size_checked)
                ·
                  by_cases h459_461 : b<460
                  ·
                    have he : b=459 := by omega
                    subst b
                    change heavyFrame09Block0459.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0459_size_checked)
                  ·
                    have he : b=460 := by omega
                    subst b
                    change heavyFrame09Block0460.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0460_size_checked)
        ·
          by_cases h461_492 : b<476
          ·
            by_cases h461_476 : b<468
            ·
              by_cases h461_468 : b<464
              ·
                by_cases h461_464 : b<462
                ·
                  have he : b=461 := by omega
                  subst b
                  change heavyFrame09Block0461.size=256
                  exact (beq_iff_eq.mp heavyFrame09Block0461_size_checked)
                ·
                  by_cases h462_464 : b<463
                  ·
                    have he : b=462 := by omega
                    subst b
                    change heavyFrame09Block0462.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0462_size_checked)
                  ·
                    have he : b=463 := by omega
                    subst b
                    change heavyFrame09Block0463.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0463_size_checked)
              ·
                by_cases h464_468 : b<466
                ·
                  by_cases h464_466 : b<465
                  ·
                    have he : b=464 := by omega
                    subst b
                    change heavyFrame09Block0464.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0464_size_checked)
                  ·
                    have he : b=465 := by omega
                    subst b
                    change heavyFrame09Block0465.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0465_size_checked)
                ·
                  by_cases h466_468 : b<467
                  ·
                    have he : b=466 := by omega
                    subst b
                    change heavyFrame09Block0466.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0466_size_checked)
                  ·
                    have he : b=467 := by omega
                    subst b
                    change heavyFrame09Block0467.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0467_size_checked)
            ·
              by_cases h468_476 : b<472
              ·
                by_cases h468_472 : b<470
                ·
                  by_cases h468_470 : b<469
                  ·
                    have he : b=468 := by omega
                    subst b
                    change heavyFrame09Block0468.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0468_size_checked)
                  ·
                    have he : b=469 := by omega
                    subst b
                    change heavyFrame09Block0469.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0469_size_checked)
                ·
                  by_cases h470_472 : b<471
                  ·
                    have he : b=470 := by omega
                    subst b
                    change heavyFrame09Block0470.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0470_size_checked)
                  ·
                    have he : b=471 := by omega
                    subst b
                    change heavyFrame09Block0471.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0471_size_checked)
              ·
                by_cases h472_476 : b<474
                ·
                  by_cases h472_474 : b<473
                  ·
                    have he : b=472 := by omega
                    subst b
                    change heavyFrame09Block0472.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0472_size_checked)
                  ·
                    have he : b=473 := by omega
                    subst b
                    change heavyFrame09Block0473.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0473_size_checked)
                ·
                  by_cases h474_476 : b<475
                  ·
                    have he : b=474 := by omega
                    subst b
                    change heavyFrame09Block0474.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0474_size_checked)
                  ·
                    have he : b=475 := by omega
                    subst b
                    change heavyFrame09Block0475.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0475_size_checked)
          ·
            by_cases h476_492 : b<484
            ·
              by_cases h476_484 : b<480
              ·
                by_cases h476_480 : b<478
                ·
                  by_cases h476_478 : b<477
                  ·
                    have he : b=476 := by omega
                    subst b
                    change heavyFrame09Block0476.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0476_size_checked)
                  ·
                    have he : b=477 := by omega
                    subst b
                    change heavyFrame09Block0477.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0477_size_checked)
                ·
                  by_cases h478_480 : b<479
                  ·
                    have he : b=478 := by omega
                    subst b
                    change heavyFrame09Block0478.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0478_size_checked)
                  ·
                    have he : b=479 := by omega
                    subst b
                    change heavyFrame09Block0479.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0479_size_checked)
              ·
                by_cases h480_484 : b<482
                ·
                  by_cases h480_482 : b<481
                  ·
                    have he : b=480 := by omega
                    subst b
                    change heavyFrame09Block0480.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0480_size_checked)
                  ·
                    have he : b=481 := by omega
                    subst b
                    change heavyFrame09Block0481.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0481_size_checked)
                ·
                  by_cases h482_484 : b<483
                  ·
                    have he : b=482 := by omega
                    subst b
                    change heavyFrame09Block0482.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0482_size_checked)
                  ·
                    have he : b=483 := by omega
                    subst b
                    change heavyFrame09Block0483.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0483_size_checked)
            ·
              by_cases h484_492 : b<488
              ·
                by_cases h484_488 : b<486
                ·
                  by_cases h484_486 : b<485
                  ·
                    have he : b=484 := by omega
                    subst b
                    change heavyFrame09Block0484.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0484_size_checked)
                  ·
                    have he : b=485 := by omega
                    subst b
                    change heavyFrame09Block0485.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0485_size_checked)
                ·
                  by_cases h486_488 : b<487
                  ·
                    have he : b=486 := by omega
                    subst b
                    change heavyFrame09Block0486.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0486_size_checked)
                  ·
                    have he : b=487 := by omega
                    subst b
                    change heavyFrame09Block0487.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0487_size_checked)
              ·
                by_cases h488_492 : b<490
                ·
                  by_cases h488_490 : b<489
                  ·
                    have he : b=488 := by omega
                    subst b
                    change heavyFrame09Block0488.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0488_size_checked)
                  ·
                    have he : b=489 := by omega
                    subst b
                    change heavyFrame09Block0489.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0489_size_checked)
                ·
                  by_cases h490_492 : b<491
                  ·
                    have he : b=490 := by omega
                    subst b
                    change heavyFrame09Block0490.size=256
                    exact (beq_iff_eq.mp heavyFrame09Block0490_size_checked)
                  ·
                    have he : b=491 := by omega
                    subst b
                    change heavyFrame09Block0491.size=164
                    exact (beq_iff_eq.mp heavyFrame09Block0491_size_checked)

theorem frame09_blocks_boundary (b : Nat) (hb : 256*(b+1)<125860) :
    recordKey true (heavyFrame09Block b)[255]!<recordKey true (heavyFrame09Block (b+1))[0]! := by
  have bound : b<491 := by omega
  by_cases h0_491 : b<245
  ·
    by_cases h0_245 : b<122
    ·
      by_cases h0_122 : b<61
      ·
        by_cases h0_61 : b<30
        ·
          by_cases h0_30 : b<15
          ·
            by_cases h0_15 : b<7
            ·
              by_cases h0_7 : b<3
              ·
                by_cases h0_3 : b<1
                ·
                  have he : b=0 := by omega
                  subst b
                  change recordKey true heavyFrame09Block0000[255]!<recordKey true heavyFrame09Block0001[0]!
                  have h := of_decide_eq_true heavyFrame09Block0001_boundary_checked
                  rw [(beq_iff_eq.mp heavyFrame09Block0000_size_checked)] at h
                  exact h
                ·
                  by_cases h1_3 : b<2
                  ·
                    have he : b=1 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0001[255]!<recordKey true heavyFrame09Block0002[0]!
                    have h := of_decide_eq_true heavyFrame09Block0002_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0001_size_checked)] at h
                    exact h
                  ·
                    have he : b=2 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0002[255]!<recordKey true heavyFrame09Block0003[0]!
                    have h := of_decide_eq_true heavyFrame09Block0003_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0002_size_checked)] at h
                    exact h
              ·
                by_cases h3_7 : b<5
                ·
                  by_cases h3_5 : b<4
                  ·
                    have he : b=3 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0003[255]!<recordKey true heavyFrame09Block0004[0]!
                    have h := of_decide_eq_true heavyFrame09Block0004_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0003_size_checked)] at h
                    exact h
                  ·
                    have he : b=4 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0004[255]!<recordKey true heavyFrame09Block0005[0]!
                    have h := of_decide_eq_true heavyFrame09Block0005_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0004_size_checked)] at h
                    exact h
                ·
                  by_cases h5_7 : b<6
                  ·
                    have he : b=5 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0005[255]!<recordKey true heavyFrame09Block0006[0]!
                    have h := of_decide_eq_true heavyFrame09Block0006_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0005_size_checked)] at h
                    exact h
                  ·
                    have he : b=6 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0006[255]!<recordKey true heavyFrame09Block0007[0]!
                    have h := of_decide_eq_true heavyFrame09Block0007_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0006_size_checked)] at h
                    exact h
            ·
              by_cases h7_15 : b<11
              ·
                by_cases h7_11 : b<9
                ·
                  by_cases h7_9 : b<8
                  ·
                    have he : b=7 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0007[255]!<recordKey true heavyFrame09Block0008[0]!
                    have h := of_decide_eq_true heavyFrame09Block0008_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0007_size_checked)] at h
                    exact h
                  ·
                    have he : b=8 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0008[255]!<recordKey true heavyFrame09Block0009[0]!
                    have h := of_decide_eq_true heavyFrame09Block0009_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0008_size_checked)] at h
                    exact h
                ·
                  by_cases h9_11 : b<10
                  ·
                    have he : b=9 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0009[255]!<recordKey true heavyFrame09Block0010[0]!
                    have h := of_decide_eq_true heavyFrame09Block0010_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0009_size_checked)] at h
                    exact h
                  ·
                    have he : b=10 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0010[255]!<recordKey true heavyFrame09Block0011[0]!
                    have h := of_decide_eq_true heavyFrame09Block0011_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0010_size_checked)] at h
                    exact h
              ·
                by_cases h11_15 : b<13
                ·
                  by_cases h11_13 : b<12
                  ·
                    have he : b=11 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0011[255]!<recordKey true heavyFrame09Block0012[0]!
                    have h := of_decide_eq_true heavyFrame09Block0012_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0011_size_checked)] at h
                    exact h
                  ·
                    have he : b=12 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0012[255]!<recordKey true heavyFrame09Block0013[0]!
                    have h := of_decide_eq_true heavyFrame09Block0013_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0012_size_checked)] at h
                    exact h
                ·
                  by_cases h13_15 : b<14
                  ·
                    have he : b=13 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0013[255]!<recordKey true heavyFrame09Block0014[0]!
                    have h := of_decide_eq_true heavyFrame09Block0014_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0013_size_checked)] at h
                    exact h
                  ·
                    have he : b=14 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0014[255]!<recordKey true heavyFrame09Block0015[0]!
                    have h := of_decide_eq_true heavyFrame09Block0015_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0014_size_checked)] at h
                    exact h
          ·
            by_cases h15_30 : b<22
            ·
              by_cases h15_22 : b<18
              ·
                by_cases h15_18 : b<16
                ·
                  have he : b=15 := by omega
                  subst b
                  change recordKey true heavyFrame09Block0015[255]!<recordKey true heavyFrame09Block0016[0]!
                  have h := of_decide_eq_true heavyFrame09Block0016_boundary_checked
                  rw [(beq_iff_eq.mp heavyFrame09Block0015_size_checked)] at h
                  exact h
                ·
                  by_cases h16_18 : b<17
                  ·
                    have he : b=16 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0016[255]!<recordKey true heavyFrame09Block0017[0]!
                    have h := of_decide_eq_true heavyFrame09Block0017_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0016_size_checked)] at h
                    exact h
                  ·
                    have he : b=17 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0017[255]!<recordKey true heavyFrame09Block0018[0]!
                    have h := of_decide_eq_true heavyFrame09Block0018_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0017_size_checked)] at h
                    exact h
              ·
                by_cases h18_22 : b<20
                ·
                  by_cases h18_20 : b<19
                  ·
                    have he : b=18 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0018[255]!<recordKey true heavyFrame09Block0019[0]!
                    have h := of_decide_eq_true heavyFrame09Block0019_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0018_size_checked)] at h
                    exact h
                  ·
                    have he : b=19 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0019[255]!<recordKey true heavyFrame09Block0020[0]!
                    have h := of_decide_eq_true heavyFrame09Block0020_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0019_size_checked)] at h
                    exact h
                ·
                  by_cases h20_22 : b<21
                  ·
                    have he : b=20 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0020[255]!<recordKey true heavyFrame09Block0021[0]!
                    have h := of_decide_eq_true heavyFrame09Block0021_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0020_size_checked)] at h
                    exact h
                  ·
                    have he : b=21 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0021[255]!<recordKey true heavyFrame09Block0022[0]!
                    have h := of_decide_eq_true heavyFrame09Block0022_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0021_size_checked)] at h
                    exact h
            ·
              by_cases h22_30 : b<26
              ·
                by_cases h22_26 : b<24
                ·
                  by_cases h22_24 : b<23
                  ·
                    have he : b=22 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0022[255]!<recordKey true heavyFrame09Block0023[0]!
                    have h := of_decide_eq_true heavyFrame09Block0023_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0022_size_checked)] at h
                    exact h
                  ·
                    have he : b=23 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0023[255]!<recordKey true heavyFrame09Block0024[0]!
                    have h := of_decide_eq_true heavyFrame09Block0024_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0023_size_checked)] at h
                    exact h
                ·
                  by_cases h24_26 : b<25
                  ·
                    have he : b=24 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0024[255]!<recordKey true heavyFrame09Block0025[0]!
                    have h := of_decide_eq_true heavyFrame09Block0025_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0024_size_checked)] at h
                    exact h
                  ·
                    have he : b=25 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0025[255]!<recordKey true heavyFrame09Block0026[0]!
                    have h := of_decide_eq_true heavyFrame09Block0026_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0025_size_checked)] at h
                    exact h
              ·
                by_cases h26_30 : b<28
                ·
                  by_cases h26_28 : b<27
                  ·
                    have he : b=26 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0026[255]!<recordKey true heavyFrame09Block0027[0]!
                    have h := of_decide_eq_true heavyFrame09Block0027_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0026_size_checked)] at h
                    exact h
                  ·
                    have he : b=27 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0027[255]!<recordKey true heavyFrame09Block0028[0]!
                    have h := of_decide_eq_true heavyFrame09Block0028_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0027_size_checked)] at h
                    exact h
                ·
                  by_cases h28_30 : b<29
                  ·
                    have he : b=28 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0028[255]!<recordKey true heavyFrame09Block0029[0]!
                    have h := of_decide_eq_true heavyFrame09Block0029_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0028_size_checked)] at h
                    exact h
                  ·
                    have he : b=29 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0029[255]!<recordKey true heavyFrame09Block0030[0]!
                    have h := of_decide_eq_true heavyFrame09Block0030_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0029_size_checked)] at h
                    exact h
        ·
          by_cases h30_61 : b<45
          ·
            by_cases h30_45 : b<37
            ·
              by_cases h30_37 : b<33
              ·
                by_cases h30_33 : b<31
                ·
                  have he : b=30 := by omega
                  subst b
                  change recordKey true heavyFrame09Block0030[255]!<recordKey true heavyFrame09Block0031[0]!
                  have h := of_decide_eq_true heavyFrame09Block0031_boundary_checked
                  rw [(beq_iff_eq.mp heavyFrame09Block0030_size_checked)] at h
                  exact h
                ·
                  by_cases h31_33 : b<32
                  ·
                    have he : b=31 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0031[255]!<recordKey true heavyFrame09Block0032[0]!
                    have h := of_decide_eq_true heavyFrame09Block0032_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0031_size_checked)] at h
                    exact h
                  ·
                    have he : b=32 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0032[255]!<recordKey true heavyFrame09Block0033[0]!
                    have h := of_decide_eq_true heavyFrame09Block0033_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0032_size_checked)] at h
                    exact h
              ·
                by_cases h33_37 : b<35
                ·
                  by_cases h33_35 : b<34
                  ·
                    have he : b=33 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0033[255]!<recordKey true heavyFrame09Block0034[0]!
                    have h := of_decide_eq_true heavyFrame09Block0034_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0033_size_checked)] at h
                    exact h
                  ·
                    have he : b=34 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0034[255]!<recordKey true heavyFrame09Block0035[0]!
                    have h := of_decide_eq_true heavyFrame09Block0035_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0034_size_checked)] at h
                    exact h
                ·
                  by_cases h35_37 : b<36
                  ·
                    have he : b=35 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0035[255]!<recordKey true heavyFrame09Block0036[0]!
                    have h := of_decide_eq_true heavyFrame09Block0036_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0035_size_checked)] at h
                    exact h
                  ·
                    have he : b=36 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0036[255]!<recordKey true heavyFrame09Block0037[0]!
                    have h := of_decide_eq_true heavyFrame09Block0037_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0036_size_checked)] at h
                    exact h
            ·
              by_cases h37_45 : b<41
              ·
                by_cases h37_41 : b<39
                ·
                  by_cases h37_39 : b<38
                  ·
                    have he : b=37 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0037[255]!<recordKey true heavyFrame09Block0038[0]!
                    have h := of_decide_eq_true heavyFrame09Block0038_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0037_size_checked)] at h
                    exact h
                  ·
                    have he : b=38 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0038[255]!<recordKey true heavyFrame09Block0039[0]!
                    have h := of_decide_eq_true heavyFrame09Block0039_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0038_size_checked)] at h
                    exact h
                ·
                  by_cases h39_41 : b<40
                  ·
                    have he : b=39 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0039[255]!<recordKey true heavyFrame09Block0040[0]!
                    have h := of_decide_eq_true heavyFrame09Block0040_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0039_size_checked)] at h
                    exact h
                  ·
                    have he : b=40 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0040[255]!<recordKey true heavyFrame09Block0041[0]!
                    have h := of_decide_eq_true heavyFrame09Block0041_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0040_size_checked)] at h
                    exact h
              ·
                by_cases h41_45 : b<43
                ·
                  by_cases h41_43 : b<42
                  ·
                    have he : b=41 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0041[255]!<recordKey true heavyFrame09Block0042[0]!
                    have h := of_decide_eq_true heavyFrame09Block0042_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0041_size_checked)] at h
                    exact h
                  ·
                    have he : b=42 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0042[255]!<recordKey true heavyFrame09Block0043[0]!
                    have h := of_decide_eq_true heavyFrame09Block0043_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0042_size_checked)] at h
                    exact h
                ·
                  by_cases h43_45 : b<44
                  ·
                    have he : b=43 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0043[255]!<recordKey true heavyFrame09Block0044[0]!
                    have h := of_decide_eq_true heavyFrame09Block0044_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0043_size_checked)] at h
                    exact h
                  ·
                    have he : b=44 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0044[255]!<recordKey true heavyFrame09Block0045[0]!
                    have h := of_decide_eq_true heavyFrame09Block0045_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0044_size_checked)] at h
                    exact h
          ·
            by_cases h45_61 : b<53
            ·
              by_cases h45_53 : b<49
              ·
                by_cases h45_49 : b<47
                ·
                  by_cases h45_47 : b<46
                  ·
                    have he : b=45 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0045[255]!<recordKey true heavyFrame09Block0046[0]!
                    have h := of_decide_eq_true heavyFrame09Block0046_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0045_size_checked)] at h
                    exact h
                  ·
                    have he : b=46 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0046[255]!<recordKey true heavyFrame09Block0047[0]!
                    have h := of_decide_eq_true heavyFrame09Block0047_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0046_size_checked)] at h
                    exact h
                ·
                  by_cases h47_49 : b<48
                  ·
                    have he : b=47 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0047[255]!<recordKey true heavyFrame09Block0048[0]!
                    have h := of_decide_eq_true heavyFrame09Block0048_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0047_size_checked)] at h
                    exact h
                  ·
                    have he : b=48 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0048[255]!<recordKey true heavyFrame09Block0049[0]!
                    have h := of_decide_eq_true heavyFrame09Block0049_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0048_size_checked)] at h
                    exact h
              ·
                by_cases h49_53 : b<51
                ·
                  by_cases h49_51 : b<50
                  ·
                    have he : b=49 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0049[255]!<recordKey true heavyFrame09Block0050[0]!
                    have h := of_decide_eq_true heavyFrame09Block0050_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0049_size_checked)] at h
                    exact h
                  ·
                    have he : b=50 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0050[255]!<recordKey true heavyFrame09Block0051[0]!
                    have h := of_decide_eq_true heavyFrame09Block0051_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0050_size_checked)] at h
                    exact h
                ·
                  by_cases h51_53 : b<52
                  ·
                    have he : b=51 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0051[255]!<recordKey true heavyFrame09Block0052[0]!
                    have h := of_decide_eq_true heavyFrame09Block0052_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0051_size_checked)] at h
                    exact h
                  ·
                    have he : b=52 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0052[255]!<recordKey true heavyFrame09Block0053[0]!
                    have h := of_decide_eq_true heavyFrame09Block0053_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0052_size_checked)] at h
                    exact h
            ·
              by_cases h53_61 : b<57
              ·
                by_cases h53_57 : b<55
                ·
                  by_cases h53_55 : b<54
                  ·
                    have he : b=53 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0053[255]!<recordKey true heavyFrame09Block0054[0]!
                    have h := of_decide_eq_true heavyFrame09Block0054_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0053_size_checked)] at h
                    exact h
                  ·
                    have he : b=54 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0054[255]!<recordKey true heavyFrame09Block0055[0]!
                    have h := of_decide_eq_true heavyFrame09Block0055_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0054_size_checked)] at h
                    exact h
                ·
                  by_cases h55_57 : b<56
                  ·
                    have he : b=55 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0055[255]!<recordKey true heavyFrame09Block0056[0]!
                    have h := of_decide_eq_true heavyFrame09Block0056_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0055_size_checked)] at h
                    exact h
                  ·
                    have he : b=56 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0056[255]!<recordKey true heavyFrame09Block0057[0]!
                    have h := of_decide_eq_true heavyFrame09Block0057_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0056_size_checked)] at h
                    exact h
              ·
                by_cases h57_61 : b<59
                ·
                  by_cases h57_59 : b<58
                  ·
                    have he : b=57 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0057[255]!<recordKey true heavyFrame09Block0058[0]!
                    have h := of_decide_eq_true heavyFrame09Block0058_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0057_size_checked)] at h
                    exact h
                  ·
                    have he : b=58 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0058[255]!<recordKey true heavyFrame09Block0059[0]!
                    have h := of_decide_eq_true heavyFrame09Block0059_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0058_size_checked)] at h
                    exact h
                ·
                  by_cases h59_61 : b<60
                  ·
                    have he : b=59 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0059[255]!<recordKey true heavyFrame09Block0060[0]!
                    have h := of_decide_eq_true heavyFrame09Block0060_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0059_size_checked)] at h
                    exact h
                  ·
                    have he : b=60 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0060[255]!<recordKey true heavyFrame09Block0061[0]!
                    have h := of_decide_eq_true heavyFrame09Block0061_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0060_size_checked)] at h
                    exact h
      ·
        by_cases h61_122 : b<91
        ·
          by_cases h61_91 : b<76
          ·
            by_cases h61_76 : b<68
            ·
              by_cases h61_68 : b<64
              ·
                by_cases h61_64 : b<62
                ·
                  have he : b=61 := by omega
                  subst b
                  change recordKey true heavyFrame09Block0061[255]!<recordKey true heavyFrame09Block0062[0]!
                  have h := of_decide_eq_true heavyFrame09Block0062_boundary_checked
                  rw [(beq_iff_eq.mp heavyFrame09Block0061_size_checked)] at h
                  exact h
                ·
                  by_cases h62_64 : b<63
                  ·
                    have he : b=62 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0062[255]!<recordKey true heavyFrame09Block0063[0]!
                    have h := of_decide_eq_true heavyFrame09Block0063_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0062_size_checked)] at h
                    exact h
                  ·
                    have he : b=63 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0063[255]!<recordKey true heavyFrame09Block0064[0]!
                    have h := of_decide_eq_true heavyFrame09Block0064_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0063_size_checked)] at h
                    exact h
              ·
                by_cases h64_68 : b<66
                ·
                  by_cases h64_66 : b<65
                  ·
                    have he : b=64 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0064[255]!<recordKey true heavyFrame09Block0065[0]!
                    have h := of_decide_eq_true heavyFrame09Block0065_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0064_size_checked)] at h
                    exact h
                  ·
                    have he : b=65 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0065[255]!<recordKey true heavyFrame09Block0066[0]!
                    have h := of_decide_eq_true heavyFrame09Block0066_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0065_size_checked)] at h
                    exact h
                ·
                  by_cases h66_68 : b<67
                  ·
                    have he : b=66 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0066[255]!<recordKey true heavyFrame09Block0067[0]!
                    have h := of_decide_eq_true heavyFrame09Block0067_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0066_size_checked)] at h
                    exact h
                  ·
                    have he : b=67 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0067[255]!<recordKey true heavyFrame09Block0068[0]!
                    have h := of_decide_eq_true heavyFrame09Block0068_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0067_size_checked)] at h
                    exact h
            ·
              by_cases h68_76 : b<72
              ·
                by_cases h68_72 : b<70
                ·
                  by_cases h68_70 : b<69
                  ·
                    have he : b=68 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0068[255]!<recordKey true heavyFrame09Block0069[0]!
                    have h := of_decide_eq_true heavyFrame09Block0069_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0068_size_checked)] at h
                    exact h
                  ·
                    have he : b=69 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0069[255]!<recordKey true heavyFrame09Block0070[0]!
                    have h := of_decide_eq_true heavyFrame09Block0070_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0069_size_checked)] at h
                    exact h
                ·
                  by_cases h70_72 : b<71
                  ·
                    have he : b=70 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0070[255]!<recordKey true heavyFrame09Block0071[0]!
                    have h := of_decide_eq_true heavyFrame09Block0071_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0070_size_checked)] at h
                    exact h
                  ·
                    have he : b=71 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0071[255]!<recordKey true heavyFrame09Block0072[0]!
                    have h := of_decide_eq_true heavyFrame09Block0072_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0071_size_checked)] at h
                    exact h
              ·
                by_cases h72_76 : b<74
                ·
                  by_cases h72_74 : b<73
                  ·
                    have he : b=72 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0072[255]!<recordKey true heavyFrame09Block0073[0]!
                    have h := of_decide_eq_true heavyFrame09Block0073_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0072_size_checked)] at h
                    exact h
                  ·
                    have he : b=73 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0073[255]!<recordKey true heavyFrame09Block0074[0]!
                    have h := of_decide_eq_true heavyFrame09Block0074_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0073_size_checked)] at h
                    exact h
                ·
                  by_cases h74_76 : b<75
                  ·
                    have he : b=74 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0074[255]!<recordKey true heavyFrame09Block0075[0]!
                    have h := of_decide_eq_true heavyFrame09Block0075_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0074_size_checked)] at h
                    exact h
                  ·
                    have he : b=75 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0075[255]!<recordKey true heavyFrame09Block0076[0]!
                    have h := of_decide_eq_true heavyFrame09Block0076_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0075_size_checked)] at h
                    exact h
          ·
            by_cases h76_91 : b<83
            ·
              by_cases h76_83 : b<79
              ·
                by_cases h76_79 : b<77
                ·
                  have he : b=76 := by omega
                  subst b
                  change recordKey true heavyFrame09Block0076[255]!<recordKey true heavyFrame09Block0077[0]!
                  have h := of_decide_eq_true heavyFrame09Block0077_boundary_checked
                  rw [(beq_iff_eq.mp heavyFrame09Block0076_size_checked)] at h
                  exact h
                ·
                  by_cases h77_79 : b<78
                  ·
                    have he : b=77 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0077[255]!<recordKey true heavyFrame09Block0078[0]!
                    have h := of_decide_eq_true heavyFrame09Block0078_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0077_size_checked)] at h
                    exact h
                  ·
                    have he : b=78 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0078[255]!<recordKey true heavyFrame09Block0079[0]!
                    have h := of_decide_eq_true heavyFrame09Block0079_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0078_size_checked)] at h
                    exact h
              ·
                by_cases h79_83 : b<81
                ·
                  by_cases h79_81 : b<80
                  ·
                    have he : b=79 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0079[255]!<recordKey true heavyFrame09Block0080[0]!
                    have h := of_decide_eq_true heavyFrame09Block0080_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0079_size_checked)] at h
                    exact h
                  ·
                    have he : b=80 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0080[255]!<recordKey true heavyFrame09Block0081[0]!
                    have h := of_decide_eq_true heavyFrame09Block0081_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0080_size_checked)] at h
                    exact h
                ·
                  by_cases h81_83 : b<82
                  ·
                    have he : b=81 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0081[255]!<recordKey true heavyFrame09Block0082[0]!
                    have h := of_decide_eq_true heavyFrame09Block0082_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0081_size_checked)] at h
                    exact h
                  ·
                    have he : b=82 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0082[255]!<recordKey true heavyFrame09Block0083[0]!
                    have h := of_decide_eq_true heavyFrame09Block0083_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0082_size_checked)] at h
                    exact h
            ·
              by_cases h83_91 : b<87
              ·
                by_cases h83_87 : b<85
                ·
                  by_cases h83_85 : b<84
                  ·
                    have he : b=83 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0083[255]!<recordKey true heavyFrame09Block0084[0]!
                    have h := of_decide_eq_true heavyFrame09Block0084_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0083_size_checked)] at h
                    exact h
                  ·
                    have he : b=84 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0084[255]!<recordKey true heavyFrame09Block0085[0]!
                    have h := of_decide_eq_true heavyFrame09Block0085_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0084_size_checked)] at h
                    exact h
                ·
                  by_cases h85_87 : b<86
                  ·
                    have he : b=85 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0085[255]!<recordKey true heavyFrame09Block0086[0]!
                    have h := of_decide_eq_true heavyFrame09Block0086_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0085_size_checked)] at h
                    exact h
                  ·
                    have he : b=86 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0086[255]!<recordKey true heavyFrame09Block0087[0]!
                    have h := of_decide_eq_true heavyFrame09Block0087_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0086_size_checked)] at h
                    exact h
              ·
                by_cases h87_91 : b<89
                ·
                  by_cases h87_89 : b<88
                  ·
                    have he : b=87 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0087[255]!<recordKey true heavyFrame09Block0088[0]!
                    have h := of_decide_eq_true heavyFrame09Block0088_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0087_size_checked)] at h
                    exact h
                  ·
                    have he : b=88 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0088[255]!<recordKey true heavyFrame09Block0089[0]!
                    have h := of_decide_eq_true heavyFrame09Block0089_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0088_size_checked)] at h
                    exact h
                ·
                  by_cases h89_91 : b<90
                  ·
                    have he : b=89 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0089[255]!<recordKey true heavyFrame09Block0090[0]!
                    have h := of_decide_eq_true heavyFrame09Block0090_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0089_size_checked)] at h
                    exact h
                  ·
                    have he : b=90 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0090[255]!<recordKey true heavyFrame09Block0091[0]!
                    have h := of_decide_eq_true heavyFrame09Block0091_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0090_size_checked)] at h
                    exact h
        ·
          by_cases h91_122 : b<106
          ·
            by_cases h91_106 : b<98
            ·
              by_cases h91_98 : b<94
              ·
                by_cases h91_94 : b<92
                ·
                  have he : b=91 := by omega
                  subst b
                  change recordKey true heavyFrame09Block0091[255]!<recordKey true heavyFrame09Block0092[0]!
                  have h := of_decide_eq_true heavyFrame09Block0092_boundary_checked
                  rw [(beq_iff_eq.mp heavyFrame09Block0091_size_checked)] at h
                  exact h
                ·
                  by_cases h92_94 : b<93
                  ·
                    have he : b=92 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0092[255]!<recordKey true heavyFrame09Block0093[0]!
                    have h := of_decide_eq_true heavyFrame09Block0093_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0092_size_checked)] at h
                    exact h
                  ·
                    have he : b=93 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0093[255]!<recordKey true heavyFrame09Block0094[0]!
                    have h := of_decide_eq_true heavyFrame09Block0094_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0093_size_checked)] at h
                    exact h
              ·
                by_cases h94_98 : b<96
                ·
                  by_cases h94_96 : b<95
                  ·
                    have he : b=94 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0094[255]!<recordKey true heavyFrame09Block0095[0]!
                    have h := of_decide_eq_true heavyFrame09Block0095_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0094_size_checked)] at h
                    exact h
                  ·
                    have he : b=95 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0095[255]!<recordKey true heavyFrame09Block0096[0]!
                    have h := of_decide_eq_true heavyFrame09Block0096_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0095_size_checked)] at h
                    exact h
                ·
                  by_cases h96_98 : b<97
                  ·
                    have he : b=96 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0096[255]!<recordKey true heavyFrame09Block0097[0]!
                    have h := of_decide_eq_true heavyFrame09Block0097_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0096_size_checked)] at h
                    exact h
                  ·
                    have he : b=97 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0097[255]!<recordKey true heavyFrame09Block0098[0]!
                    have h := of_decide_eq_true heavyFrame09Block0098_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0097_size_checked)] at h
                    exact h
            ·
              by_cases h98_106 : b<102
              ·
                by_cases h98_102 : b<100
                ·
                  by_cases h98_100 : b<99
                  ·
                    have he : b=98 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0098[255]!<recordKey true heavyFrame09Block0099[0]!
                    have h := of_decide_eq_true heavyFrame09Block0099_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0098_size_checked)] at h
                    exact h
                  ·
                    have he : b=99 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0099[255]!<recordKey true heavyFrame09Block0100[0]!
                    have h := of_decide_eq_true heavyFrame09Block0100_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0099_size_checked)] at h
                    exact h
                ·
                  by_cases h100_102 : b<101
                  ·
                    have he : b=100 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0100[255]!<recordKey true heavyFrame09Block0101[0]!
                    have h := of_decide_eq_true heavyFrame09Block0101_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0100_size_checked)] at h
                    exact h
                  ·
                    have he : b=101 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0101[255]!<recordKey true heavyFrame09Block0102[0]!
                    have h := of_decide_eq_true heavyFrame09Block0102_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0101_size_checked)] at h
                    exact h
              ·
                by_cases h102_106 : b<104
                ·
                  by_cases h102_104 : b<103
                  ·
                    have he : b=102 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0102[255]!<recordKey true heavyFrame09Block0103[0]!
                    have h := of_decide_eq_true heavyFrame09Block0103_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0102_size_checked)] at h
                    exact h
                  ·
                    have he : b=103 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0103[255]!<recordKey true heavyFrame09Block0104[0]!
                    have h := of_decide_eq_true heavyFrame09Block0104_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0103_size_checked)] at h
                    exact h
                ·
                  by_cases h104_106 : b<105
                  ·
                    have he : b=104 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0104[255]!<recordKey true heavyFrame09Block0105[0]!
                    have h := of_decide_eq_true heavyFrame09Block0105_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0104_size_checked)] at h
                    exact h
                  ·
                    have he : b=105 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0105[255]!<recordKey true heavyFrame09Block0106[0]!
                    have h := of_decide_eq_true heavyFrame09Block0106_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0105_size_checked)] at h
                    exact h
          ·
            by_cases h106_122 : b<114
            ·
              by_cases h106_114 : b<110
              ·
                by_cases h106_110 : b<108
                ·
                  by_cases h106_108 : b<107
                  ·
                    have he : b=106 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0106[255]!<recordKey true heavyFrame09Block0107[0]!
                    have h := of_decide_eq_true heavyFrame09Block0107_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0106_size_checked)] at h
                    exact h
                  ·
                    have he : b=107 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0107[255]!<recordKey true heavyFrame09Block0108[0]!
                    have h := of_decide_eq_true heavyFrame09Block0108_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0107_size_checked)] at h
                    exact h
                ·
                  by_cases h108_110 : b<109
                  ·
                    have he : b=108 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0108[255]!<recordKey true heavyFrame09Block0109[0]!
                    have h := of_decide_eq_true heavyFrame09Block0109_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0108_size_checked)] at h
                    exact h
                  ·
                    have he : b=109 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0109[255]!<recordKey true heavyFrame09Block0110[0]!
                    have h := of_decide_eq_true heavyFrame09Block0110_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0109_size_checked)] at h
                    exact h
              ·
                by_cases h110_114 : b<112
                ·
                  by_cases h110_112 : b<111
                  ·
                    have he : b=110 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0110[255]!<recordKey true heavyFrame09Block0111[0]!
                    have h := of_decide_eq_true heavyFrame09Block0111_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0110_size_checked)] at h
                    exact h
                  ·
                    have he : b=111 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0111[255]!<recordKey true heavyFrame09Block0112[0]!
                    have h := of_decide_eq_true heavyFrame09Block0112_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0111_size_checked)] at h
                    exact h
                ·
                  by_cases h112_114 : b<113
                  ·
                    have he : b=112 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0112[255]!<recordKey true heavyFrame09Block0113[0]!
                    have h := of_decide_eq_true heavyFrame09Block0113_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0112_size_checked)] at h
                    exact h
                  ·
                    have he : b=113 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0113[255]!<recordKey true heavyFrame09Block0114[0]!
                    have h := of_decide_eq_true heavyFrame09Block0114_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0113_size_checked)] at h
                    exact h
            ·
              by_cases h114_122 : b<118
              ·
                by_cases h114_118 : b<116
                ·
                  by_cases h114_116 : b<115
                  ·
                    have he : b=114 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0114[255]!<recordKey true heavyFrame09Block0115[0]!
                    have h := of_decide_eq_true heavyFrame09Block0115_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0114_size_checked)] at h
                    exact h
                  ·
                    have he : b=115 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0115[255]!<recordKey true heavyFrame09Block0116[0]!
                    have h := of_decide_eq_true heavyFrame09Block0116_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0115_size_checked)] at h
                    exact h
                ·
                  by_cases h116_118 : b<117
                  ·
                    have he : b=116 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0116[255]!<recordKey true heavyFrame09Block0117[0]!
                    have h := of_decide_eq_true heavyFrame09Block0117_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0116_size_checked)] at h
                    exact h
                  ·
                    have he : b=117 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0117[255]!<recordKey true heavyFrame09Block0118[0]!
                    have h := of_decide_eq_true heavyFrame09Block0118_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0117_size_checked)] at h
                    exact h
              ·
                by_cases h118_122 : b<120
                ·
                  by_cases h118_120 : b<119
                  ·
                    have he : b=118 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0118[255]!<recordKey true heavyFrame09Block0119[0]!
                    have h := of_decide_eq_true heavyFrame09Block0119_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0118_size_checked)] at h
                    exact h
                  ·
                    have he : b=119 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0119[255]!<recordKey true heavyFrame09Block0120[0]!
                    have h := of_decide_eq_true heavyFrame09Block0120_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0119_size_checked)] at h
                    exact h
                ·
                  by_cases h120_122 : b<121
                  ·
                    have he : b=120 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0120[255]!<recordKey true heavyFrame09Block0121[0]!
                    have h := of_decide_eq_true heavyFrame09Block0121_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0120_size_checked)] at h
                    exact h
                  ·
                    have he : b=121 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0121[255]!<recordKey true heavyFrame09Block0122[0]!
                    have h := of_decide_eq_true heavyFrame09Block0122_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0121_size_checked)] at h
                    exact h
    ·
      by_cases h122_245 : b<183
      ·
        by_cases h122_183 : b<152
        ·
          by_cases h122_152 : b<137
          ·
            by_cases h122_137 : b<129
            ·
              by_cases h122_129 : b<125
              ·
                by_cases h122_125 : b<123
                ·
                  have he : b=122 := by omega
                  subst b
                  change recordKey true heavyFrame09Block0122[255]!<recordKey true heavyFrame09Block0123[0]!
                  have h := of_decide_eq_true heavyFrame09Block0123_boundary_checked
                  rw [(beq_iff_eq.mp heavyFrame09Block0122_size_checked)] at h
                  exact h
                ·
                  by_cases h123_125 : b<124
                  ·
                    have he : b=123 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0123[255]!<recordKey true heavyFrame09Block0124[0]!
                    have h := of_decide_eq_true heavyFrame09Block0124_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0123_size_checked)] at h
                    exact h
                  ·
                    have he : b=124 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0124[255]!<recordKey true heavyFrame09Block0125[0]!
                    have h := of_decide_eq_true heavyFrame09Block0125_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0124_size_checked)] at h
                    exact h
              ·
                by_cases h125_129 : b<127
                ·
                  by_cases h125_127 : b<126
                  ·
                    have he : b=125 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0125[255]!<recordKey true heavyFrame09Block0126[0]!
                    have h := of_decide_eq_true heavyFrame09Block0126_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0125_size_checked)] at h
                    exact h
                  ·
                    have he : b=126 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0126[255]!<recordKey true heavyFrame09Block0127[0]!
                    have h := of_decide_eq_true heavyFrame09Block0127_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0126_size_checked)] at h
                    exact h
                ·
                  by_cases h127_129 : b<128
                  ·
                    have he : b=127 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0127[255]!<recordKey true heavyFrame09Block0128[0]!
                    have h := of_decide_eq_true heavyFrame09Block0128_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0127_size_checked)] at h
                    exact h
                  ·
                    have he : b=128 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0128[255]!<recordKey true heavyFrame09Block0129[0]!
                    have h := of_decide_eq_true heavyFrame09Block0129_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0128_size_checked)] at h
                    exact h
            ·
              by_cases h129_137 : b<133
              ·
                by_cases h129_133 : b<131
                ·
                  by_cases h129_131 : b<130
                  ·
                    have he : b=129 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0129[255]!<recordKey true heavyFrame09Block0130[0]!
                    have h := of_decide_eq_true heavyFrame09Block0130_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0129_size_checked)] at h
                    exact h
                  ·
                    have he : b=130 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0130[255]!<recordKey true heavyFrame09Block0131[0]!
                    have h := of_decide_eq_true heavyFrame09Block0131_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0130_size_checked)] at h
                    exact h
                ·
                  by_cases h131_133 : b<132
                  ·
                    have he : b=131 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0131[255]!<recordKey true heavyFrame09Block0132[0]!
                    have h := of_decide_eq_true heavyFrame09Block0132_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0131_size_checked)] at h
                    exact h
                  ·
                    have he : b=132 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0132[255]!<recordKey true heavyFrame09Block0133[0]!
                    have h := of_decide_eq_true heavyFrame09Block0133_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0132_size_checked)] at h
                    exact h
              ·
                by_cases h133_137 : b<135
                ·
                  by_cases h133_135 : b<134
                  ·
                    have he : b=133 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0133[255]!<recordKey true heavyFrame09Block0134[0]!
                    have h := of_decide_eq_true heavyFrame09Block0134_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0133_size_checked)] at h
                    exact h
                  ·
                    have he : b=134 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0134[255]!<recordKey true heavyFrame09Block0135[0]!
                    have h := of_decide_eq_true heavyFrame09Block0135_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0134_size_checked)] at h
                    exact h
                ·
                  by_cases h135_137 : b<136
                  ·
                    have he : b=135 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0135[255]!<recordKey true heavyFrame09Block0136[0]!
                    have h := of_decide_eq_true heavyFrame09Block0136_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0135_size_checked)] at h
                    exact h
                  ·
                    have he : b=136 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0136[255]!<recordKey true heavyFrame09Block0137[0]!
                    have h := of_decide_eq_true heavyFrame09Block0137_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0136_size_checked)] at h
                    exact h
          ·
            by_cases h137_152 : b<144
            ·
              by_cases h137_144 : b<140
              ·
                by_cases h137_140 : b<138
                ·
                  have he : b=137 := by omega
                  subst b
                  change recordKey true heavyFrame09Block0137[255]!<recordKey true heavyFrame09Block0138[0]!
                  have h := of_decide_eq_true heavyFrame09Block0138_boundary_checked
                  rw [(beq_iff_eq.mp heavyFrame09Block0137_size_checked)] at h
                  exact h
                ·
                  by_cases h138_140 : b<139
                  ·
                    have he : b=138 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0138[255]!<recordKey true heavyFrame09Block0139[0]!
                    have h := of_decide_eq_true heavyFrame09Block0139_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0138_size_checked)] at h
                    exact h
                  ·
                    have he : b=139 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0139[255]!<recordKey true heavyFrame09Block0140[0]!
                    have h := of_decide_eq_true heavyFrame09Block0140_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0139_size_checked)] at h
                    exact h
              ·
                by_cases h140_144 : b<142
                ·
                  by_cases h140_142 : b<141
                  ·
                    have he : b=140 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0140[255]!<recordKey true heavyFrame09Block0141[0]!
                    have h := of_decide_eq_true heavyFrame09Block0141_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0140_size_checked)] at h
                    exact h
                  ·
                    have he : b=141 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0141[255]!<recordKey true heavyFrame09Block0142[0]!
                    have h := of_decide_eq_true heavyFrame09Block0142_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0141_size_checked)] at h
                    exact h
                ·
                  by_cases h142_144 : b<143
                  ·
                    have he : b=142 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0142[255]!<recordKey true heavyFrame09Block0143[0]!
                    have h := of_decide_eq_true heavyFrame09Block0143_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0142_size_checked)] at h
                    exact h
                  ·
                    have he : b=143 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0143[255]!<recordKey true heavyFrame09Block0144[0]!
                    have h := of_decide_eq_true heavyFrame09Block0144_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0143_size_checked)] at h
                    exact h
            ·
              by_cases h144_152 : b<148
              ·
                by_cases h144_148 : b<146
                ·
                  by_cases h144_146 : b<145
                  ·
                    have he : b=144 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0144[255]!<recordKey true heavyFrame09Block0145[0]!
                    have h := of_decide_eq_true heavyFrame09Block0145_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0144_size_checked)] at h
                    exact h
                  ·
                    have he : b=145 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0145[255]!<recordKey true heavyFrame09Block0146[0]!
                    have h := of_decide_eq_true heavyFrame09Block0146_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0145_size_checked)] at h
                    exact h
                ·
                  by_cases h146_148 : b<147
                  ·
                    have he : b=146 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0146[255]!<recordKey true heavyFrame09Block0147[0]!
                    have h := of_decide_eq_true heavyFrame09Block0147_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0146_size_checked)] at h
                    exact h
                  ·
                    have he : b=147 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0147[255]!<recordKey true heavyFrame09Block0148[0]!
                    have h := of_decide_eq_true heavyFrame09Block0148_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0147_size_checked)] at h
                    exact h
              ·
                by_cases h148_152 : b<150
                ·
                  by_cases h148_150 : b<149
                  ·
                    have he : b=148 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0148[255]!<recordKey true heavyFrame09Block0149[0]!
                    have h := of_decide_eq_true heavyFrame09Block0149_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0148_size_checked)] at h
                    exact h
                  ·
                    have he : b=149 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0149[255]!<recordKey true heavyFrame09Block0150[0]!
                    have h := of_decide_eq_true heavyFrame09Block0150_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0149_size_checked)] at h
                    exact h
                ·
                  by_cases h150_152 : b<151
                  ·
                    have he : b=150 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0150[255]!<recordKey true heavyFrame09Block0151[0]!
                    have h := of_decide_eq_true heavyFrame09Block0151_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0150_size_checked)] at h
                    exact h
                  ·
                    have he : b=151 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0151[255]!<recordKey true heavyFrame09Block0152[0]!
                    have h := of_decide_eq_true heavyFrame09Block0152_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0151_size_checked)] at h
                    exact h
        ·
          by_cases h152_183 : b<167
          ·
            by_cases h152_167 : b<159
            ·
              by_cases h152_159 : b<155
              ·
                by_cases h152_155 : b<153
                ·
                  have he : b=152 := by omega
                  subst b
                  change recordKey true heavyFrame09Block0152[255]!<recordKey true heavyFrame09Block0153[0]!
                  have h := of_decide_eq_true heavyFrame09Block0153_boundary_checked
                  rw [(beq_iff_eq.mp heavyFrame09Block0152_size_checked)] at h
                  exact h
                ·
                  by_cases h153_155 : b<154
                  ·
                    have he : b=153 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0153[255]!<recordKey true heavyFrame09Block0154[0]!
                    have h := of_decide_eq_true heavyFrame09Block0154_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0153_size_checked)] at h
                    exact h
                  ·
                    have he : b=154 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0154[255]!<recordKey true heavyFrame09Block0155[0]!
                    have h := of_decide_eq_true heavyFrame09Block0155_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0154_size_checked)] at h
                    exact h
              ·
                by_cases h155_159 : b<157
                ·
                  by_cases h155_157 : b<156
                  ·
                    have he : b=155 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0155[255]!<recordKey true heavyFrame09Block0156[0]!
                    have h := of_decide_eq_true heavyFrame09Block0156_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0155_size_checked)] at h
                    exact h
                  ·
                    have he : b=156 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0156[255]!<recordKey true heavyFrame09Block0157[0]!
                    have h := of_decide_eq_true heavyFrame09Block0157_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0156_size_checked)] at h
                    exact h
                ·
                  by_cases h157_159 : b<158
                  ·
                    have he : b=157 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0157[255]!<recordKey true heavyFrame09Block0158[0]!
                    have h := of_decide_eq_true heavyFrame09Block0158_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0157_size_checked)] at h
                    exact h
                  ·
                    have he : b=158 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0158[255]!<recordKey true heavyFrame09Block0159[0]!
                    have h := of_decide_eq_true heavyFrame09Block0159_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0158_size_checked)] at h
                    exact h
            ·
              by_cases h159_167 : b<163
              ·
                by_cases h159_163 : b<161
                ·
                  by_cases h159_161 : b<160
                  ·
                    have he : b=159 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0159[255]!<recordKey true heavyFrame09Block0160[0]!
                    have h := of_decide_eq_true heavyFrame09Block0160_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0159_size_checked)] at h
                    exact h
                  ·
                    have he : b=160 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0160[255]!<recordKey true heavyFrame09Block0161[0]!
                    have h := of_decide_eq_true heavyFrame09Block0161_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0160_size_checked)] at h
                    exact h
                ·
                  by_cases h161_163 : b<162
                  ·
                    have he : b=161 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0161[255]!<recordKey true heavyFrame09Block0162[0]!
                    have h := of_decide_eq_true heavyFrame09Block0162_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0161_size_checked)] at h
                    exact h
                  ·
                    have he : b=162 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0162[255]!<recordKey true heavyFrame09Block0163[0]!
                    have h := of_decide_eq_true heavyFrame09Block0163_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0162_size_checked)] at h
                    exact h
              ·
                by_cases h163_167 : b<165
                ·
                  by_cases h163_165 : b<164
                  ·
                    have he : b=163 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0163[255]!<recordKey true heavyFrame09Block0164[0]!
                    have h := of_decide_eq_true heavyFrame09Block0164_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0163_size_checked)] at h
                    exact h
                  ·
                    have he : b=164 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0164[255]!<recordKey true heavyFrame09Block0165[0]!
                    have h := of_decide_eq_true heavyFrame09Block0165_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0164_size_checked)] at h
                    exact h
                ·
                  by_cases h165_167 : b<166
                  ·
                    have he : b=165 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0165[255]!<recordKey true heavyFrame09Block0166[0]!
                    have h := of_decide_eq_true heavyFrame09Block0166_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0165_size_checked)] at h
                    exact h
                  ·
                    have he : b=166 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0166[255]!<recordKey true heavyFrame09Block0167[0]!
                    have h := of_decide_eq_true heavyFrame09Block0167_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0166_size_checked)] at h
                    exact h
          ·
            by_cases h167_183 : b<175
            ·
              by_cases h167_175 : b<171
              ·
                by_cases h167_171 : b<169
                ·
                  by_cases h167_169 : b<168
                  ·
                    have he : b=167 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0167[255]!<recordKey true heavyFrame09Block0168[0]!
                    have h := of_decide_eq_true heavyFrame09Block0168_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0167_size_checked)] at h
                    exact h
                  ·
                    have he : b=168 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0168[255]!<recordKey true heavyFrame09Block0169[0]!
                    have h := of_decide_eq_true heavyFrame09Block0169_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0168_size_checked)] at h
                    exact h
                ·
                  by_cases h169_171 : b<170
                  ·
                    have he : b=169 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0169[255]!<recordKey true heavyFrame09Block0170[0]!
                    have h := of_decide_eq_true heavyFrame09Block0170_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0169_size_checked)] at h
                    exact h
                  ·
                    have he : b=170 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0170[255]!<recordKey true heavyFrame09Block0171[0]!
                    have h := of_decide_eq_true heavyFrame09Block0171_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0170_size_checked)] at h
                    exact h
              ·
                by_cases h171_175 : b<173
                ·
                  by_cases h171_173 : b<172
                  ·
                    have he : b=171 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0171[255]!<recordKey true heavyFrame09Block0172[0]!
                    have h := of_decide_eq_true heavyFrame09Block0172_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0171_size_checked)] at h
                    exact h
                  ·
                    have he : b=172 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0172[255]!<recordKey true heavyFrame09Block0173[0]!
                    have h := of_decide_eq_true heavyFrame09Block0173_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0172_size_checked)] at h
                    exact h
                ·
                  by_cases h173_175 : b<174
                  ·
                    have he : b=173 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0173[255]!<recordKey true heavyFrame09Block0174[0]!
                    have h := of_decide_eq_true heavyFrame09Block0174_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0173_size_checked)] at h
                    exact h
                  ·
                    have he : b=174 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0174[255]!<recordKey true heavyFrame09Block0175[0]!
                    have h := of_decide_eq_true heavyFrame09Block0175_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0174_size_checked)] at h
                    exact h
            ·
              by_cases h175_183 : b<179
              ·
                by_cases h175_179 : b<177
                ·
                  by_cases h175_177 : b<176
                  ·
                    have he : b=175 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0175[255]!<recordKey true heavyFrame09Block0176[0]!
                    have h := of_decide_eq_true heavyFrame09Block0176_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0175_size_checked)] at h
                    exact h
                  ·
                    have he : b=176 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0176[255]!<recordKey true heavyFrame09Block0177[0]!
                    have h := of_decide_eq_true heavyFrame09Block0177_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0176_size_checked)] at h
                    exact h
                ·
                  by_cases h177_179 : b<178
                  ·
                    have he : b=177 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0177[255]!<recordKey true heavyFrame09Block0178[0]!
                    have h := of_decide_eq_true heavyFrame09Block0178_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0177_size_checked)] at h
                    exact h
                  ·
                    have he : b=178 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0178[255]!<recordKey true heavyFrame09Block0179[0]!
                    have h := of_decide_eq_true heavyFrame09Block0179_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0178_size_checked)] at h
                    exact h
              ·
                by_cases h179_183 : b<181
                ·
                  by_cases h179_181 : b<180
                  ·
                    have he : b=179 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0179[255]!<recordKey true heavyFrame09Block0180[0]!
                    have h := of_decide_eq_true heavyFrame09Block0180_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0179_size_checked)] at h
                    exact h
                  ·
                    have he : b=180 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0180[255]!<recordKey true heavyFrame09Block0181[0]!
                    have h := of_decide_eq_true heavyFrame09Block0181_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0180_size_checked)] at h
                    exact h
                ·
                  by_cases h181_183 : b<182
                  ·
                    have he : b=181 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0181[255]!<recordKey true heavyFrame09Block0182[0]!
                    have h := of_decide_eq_true heavyFrame09Block0182_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0181_size_checked)] at h
                    exact h
                  ·
                    have he : b=182 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0182[255]!<recordKey true heavyFrame09Block0183[0]!
                    have h := of_decide_eq_true heavyFrame09Block0183_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0182_size_checked)] at h
                    exact h
      ·
        by_cases h183_245 : b<214
        ·
          by_cases h183_214 : b<198
          ·
            by_cases h183_198 : b<190
            ·
              by_cases h183_190 : b<186
              ·
                by_cases h183_186 : b<184
                ·
                  have he : b=183 := by omega
                  subst b
                  change recordKey true heavyFrame09Block0183[255]!<recordKey true heavyFrame09Block0184[0]!
                  have h := of_decide_eq_true heavyFrame09Block0184_boundary_checked
                  rw [(beq_iff_eq.mp heavyFrame09Block0183_size_checked)] at h
                  exact h
                ·
                  by_cases h184_186 : b<185
                  ·
                    have he : b=184 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0184[255]!<recordKey true heavyFrame09Block0185[0]!
                    have h := of_decide_eq_true heavyFrame09Block0185_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0184_size_checked)] at h
                    exact h
                  ·
                    have he : b=185 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0185[255]!<recordKey true heavyFrame09Block0186[0]!
                    have h := of_decide_eq_true heavyFrame09Block0186_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0185_size_checked)] at h
                    exact h
              ·
                by_cases h186_190 : b<188
                ·
                  by_cases h186_188 : b<187
                  ·
                    have he : b=186 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0186[255]!<recordKey true heavyFrame09Block0187[0]!
                    have h := of_decide_eq_true heavyFrame09Block0187_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0186_size_checked)] at h
                    exact h
                  ·
                    have he : b=187 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0187[255]!<recordKey true heavyFrame09Block0188[0]!
                    have h := of_decide_eq_true heavyFrame09Block0188_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0187_size_checked)] at h
                    exact h
                ·
                  by_cases h188_190 : b<189
                  ·
                    have he : b=188 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0188[255]!<recordKey true heavyFrame09Block0189[0]!
                    have h := of_decide_eq_true heavyFrame09Block0189_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0188_size_checked)] at h
                    exact h
                  ·
                    have he : b=189 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0189[255]!<recordKey true heavyFrame09Block0190[0]!
                    have h := of_decide_eq_true heavyFrame09Block0190_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0189_size_checked)] at h
                    exact h
            ·
              by_cases h190_198 : b<194
              ·
                by_cases h190_194 : b<192
                ·
                  by_cases h190_192 : b<191
                  ·
                    have he : b=190 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0190[255]!<recordKey true heavyFrame09Block0191[0]!
                    have h := of_decide_eq_true heavyFrame09Block0191_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0190_size_checked)] at h
                    exact h
                  ·
                    have he : b=191 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0191[255]!<recordKey true heavyFrame09Block0192[0]!
                    have h := of_decide_eq_true heavyFrame09Block0192_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0191_size_checked)] at h
                    exact h
                ·
                  by_cases h192_194 : b<193
                  ·
                    have he : b=192 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0192[255]!<recordKey true heavyFrame09Block0193[0]!
                    have h := of_decide_eq_true heavyFrame09Block0193_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0192_size_checked)] at h
                    exact h
                  ·
                    have he : b=193 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0193[255]!<recordKey true heavyFrame09Block0194[0]!
                    have h := of_decide_eq_true heavyFrame09Block0194_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0193_size_checked)] at h
                    exact h
              ·
                by_cases h194_198 : b<196
                ·
                  by_cases h194_196 : b<195
                  ·
                    have he : b=194 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0194[255]!<recordKey true heavyFrame09Block0195[0]!
                    have h := of_decide_eq_true heavyFrame09Block0195_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0194_size_checked)] at h
                    exact h
                  ·
                    have he : b=195 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0195[255]!<recordKey true heavyFrame09Block0196[0]!
                    have h := of_decide_eq_true heavyFrame09Block0196_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0195_size_checked)] at h
                    exact h
                ·
                  by_cases h196_198 : b<197
                  ·
                    have he : b=196 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0196[255]!<recordKey true heavyFrame09Block0197[0]!
                    have h := of_decide_eq_true heavyFrame09Block0197_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0196_size_checked)] at h
                    exact h
                  ·
                    have he : b=197 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0197[255]!<recordKey true heavyFrame09Block0198[0]!
                    have h := of_decide_eq_true heavyFrame09Block0198_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0197_size_checked)] at h
                    exact h
          ·
            by_cases h198_214 : b<206
            ·
              by_cases h198_206 : b<202
              ·
                by_cases h198_202 : b<200
                ·
                  by_cases h198_200 : b<199
                  ·
                    have he : b=198 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0198[255]!<recordKey true heavyFrame09Block0199[0]!
                    have h := of_decide_eq_true heavyFrame09Block0199_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0198_size_checked)] at h
                    exact h
                  ·
                    have he : b=199 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0199[255]!<recordKey true heavyFrame09Block0200[0]!
                    have h := of_decide_eq_true heavyFrame09Block0200_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0199_size_checked)] at h
                    exact h
                ·
                  by_cases h200_202 : b<201
                  ·
                    have he : b=200 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0200[255]!<recordKey true heavyFrame09Block0201[0]!
                    have h := of_decide_eq_true heavyFrame09Block0201_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0200_size_checked)] at h
                    exact h
                  ·
                    have he : b=201 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0201[255]!<recordKey true heavyFrame09Block0202[0]!
                    have h := of_decide_eq_true heavyFrame09Block0202_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0201_size_checked)] at h
                    exact h
              ·
                by_cases h202_206 : b<204
                ·
                  by_cases h202_204 : b<203
                  ·
                    have he : b=202 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0202[255]!<recordKey true heavyFrame09Block0203[0]!
                    have h := of_decide_eq_true heavyFrame09Block0203_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0202_size_checked)] at h
                    exact h
                  ·
                    have he : b=203 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0203[255]!<recordKey true heavyFrame09Block0204[0]!
                    have h := of_decide_eq_true heavyFrame09Block0204_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0203_size_checked)] at h
                    exact h
                ·
                  by_cases h204_206 : b<205
                  ·
                    have he : b=204 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0204[255]!<recordKey true heavyFrame09Block0205[0]!
                    have h := of_decide_eq_true heavyFrame09Block0205_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0204_size_checked)] at h
                    exact h
                  ·
                    have he : b=205 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0205[255]!<recordKey true heavyFrame09Block0206[0]!
                    have h := of_decide_eq_true heavyFrame09Block0206_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0205_size_checked)] at h
                    exact h
            ·
              by_cases h206_214 : b<210
              ·
                by_cases h206_210 : b<208
                ·
                  by_cases h206_208 : b<207
                  ·
                    have he : b=206 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0206[255]!<recordKey true heavyFrame09Block0207[0]!
                    have h := of_decide_eq_true heavyFrame09Block0207_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0206_size_checked)] at h
                    exact h
                  ·
                    have he : b=207 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0207[255]!<recordKey true heavyFrame09Block0208[0]!
                    have h := of_decide_eq_true heavyFrame09Block0208_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0207_size_checked)] at h
                    exact h
                ·
                  by_cases h208_210 : b<209
                  ·
                    have he : b=208 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0208[255]!<recordKey true heavyFrame09Block0209[0]!
                    have h := of_decide_eq_true heavyFrame09Block0209_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0208_size_checked)] at h
                    exact h
                  ·
                    have he : b=209 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0209[255]!<recordKey true heavyFrame09Block0210[0]!
                    have h := of_decide_eq_true heavyFrame09Block0210_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0209_size_checked)] at h
                    exact h
              ·
                by_cases h210_214 : b<212
                ·
                  by_cases h210_212 : b<211
                  ·
                    have he : b=210 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0210[255]!<recordKey true heavyFrame09Block0211[0]!
                    have h := of_decide_eq_true heavyFrame09Block0211_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0210_size_checked)] at h
                    exact h
                  ·
                    have he : b=211 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0211[255]!<recordKey true heavyFrame09Block0212[0]!
                    have h := of_decide_eq_true heavyFrame09Block0212_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0211_size_checked)] at h
                    exact h
                ·
                  by_cases h212_214 : b<213
                  ·
                    have he : b=212 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0212[255]!<recordKey true heavyFrame09Block0213[0]!
                    have h := of_decide_eq_true heavyFrame09Block0213_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0212_size_checked)] at h
                    exact h
                  ·
                    have he : b=213 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0213[255]!<recordKey true heavyFrame09Block0214[0]!
                    have h := of_decide_eq_true heavyFrame09Block0214_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0213_size_checked)] at h
                    exact h
        ·
          by_cases h214_245 : b<229
          ·
            by_cases h214_229 : b<221
            ·
              by_cases h214_221 : b<217
              ·
                by_cases h214_217 : b<215
                ·
                  have he : b=214 := by omega
                  subst b
                  change recordKey true heavyFrame09Block0214[255]!<recordKey true heavyFrame09Block0215[0]!
                  have h := of_decide_eq_true heavyFrame09Block0215_boundary_checked
                  rw [(beq_iff_eq.mp heavyFrame09Block0214_size_checked)] at h
                  exact h
                ·
                  by_cases h215_217 : b<216
                  ·
                    have he : b=215 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0215[255]!<recordKey true heavyFrame09Block0216[0]!
                    have h := of_decide_eq_true heavyFrame09Block0216_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0215_size_checked)] at h
                    exact h
                  ·
                    have he : b=216 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0216[255]!<recordKey true heavyFrame09Block0217[0]!
                    have h := of_decide_eq_true heavyFrame09Block0217_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0216_size_checked)] at h
                    exact h
              ·
                by_cases h217_221 : b<219
                ·
                  by_cases h217_219 : b<218
                  ·
                    have he : b=217 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0217[255]!<recordKey true heavyFrame09Block0218[0]!
                    have h := of_decide_eq_true heavyFrame09Block0218_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0217_size_checked)] at h
                    exact h
                  ·
                    have he : b=218 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0218[255]!<recordKey true heavyFrame09Block0219[0]!
                    have h := of_decide_eq_true heavyFrame09Block0219_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0218_size_checked)] at h
                    exact h
                ·
                  by_cases h219_221 : b<220
                  ·
                    have he : b=219 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0219[255]!<recordKey true heavyFrame09Block0220[0]!
                    have h := of_decide_eq_true heavyFrame09Block0220_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0219_size_checked)] at h
                    exact h
                  ·
                    have he : b=220 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0220[255]!<recordKey true heavyFrame09Block0221[0]!
                    have h := of_decide_eq_true heavyFrame09Block0221_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0220_size_checked)] at h
                    exact h
            ·
              by_cases h221_229 : b<225
              ·
                by_cases h221_225 : b<223
                ·
                  by_cases h221_223 : b<222
                  ·
                    have he : b=221 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0221[255]!<recordKey true heavyFrame09Block0222[0]!
                    have h := of_decide_eq_true heavyFrame09Block0222_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0221_size_checked)] at h
                    exact h
                  ·
                    have he : b=222 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0222[255]!<recordKey true heavyFrame09Block0223[0]!
                    have h := of_decide_eq_true heavyFrame09Block0223_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0222_size_checked)] at h
                    exact h
                ·
                  by_cases h223_225 : b<224
                  ·
                    have he : b=223 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0223[255]!<recordKey true heavyFrame09Block0224[0]!
                    have h := of_decide_eq_true heavyFrame09Block0224_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0223_size_checked)] at h
                    exact h
                  ·
                    have he : b=224 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0224[255]!<recordKey true heavyFrame09Block0225[0]!
                    have h := of_decide_eq_true heavyFrame09Block0225_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0224_size_checked)] at h
                    exact h
              ·
                by_cases h225_229 : b<227
                ·
                  by_cases h225_227 : b<226
                  ·
                    have he : b=225 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0225[255]!<recordKey true heavyFrame09Block0226[0]!
                    have h := of_decide_eq_true heavyFrame09Block0226_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0225_size_checked)] at h
                    exact h
                  ·
                    have he : b=226 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0226[255]!<recordKey true heavyFrame09Block0227[0]!
                    have h := of_decide_eq_true heavyFrame09Block0227_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0226_size_checked)] at h
                    exact h
                ·
                  by_cases h227_229 : b<228
                  ·
                    have he : b=227 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0227[255]!<recordKey true heavyFrame09Block0228[0]!
                    have h := of_decide_eq_true heavyFrame09Block0228_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0227_size_checked)] at h
                    exact h
                  ·
                    have he : b=228 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0228[255]!<recordKey true heavyFrame09Block0229[0]!
                    have h := of_decide_eq_true heavyFrame09Block0229_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0228_size_checked)] at h
                    exact h
          ·
            by_cases h229_245 : b<237
            ·
              by_cases h229_237 : b<233
              ·
                by_cases h229_233 : b<231
                ·
                  by_cases h229_231 : b<230
                  ·
                    have he : b=229 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0229[255]!<recordKey true heavyFrame09Block0230[0]!
                    have h := of_decide_eq_true heavyFrame09Block0230_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0229_size_checked)] at h
                    exact h
                  ·
                    have he : b=230 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0230[255]!<recordKey true heavyFrame09Block0231[0]!
                    have h := of_decide_eq_true heavyFrame09Block0231_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0230_size_checked)] at h
                    exact h
                ·
                  by_cases h231_233 : b<232
                  ·
                    have he : b=231 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0231[255]!<recordKey true heavyFrame09Block0232[0]!
                    have h := of_decide_eq_true heavyFrame09Block0232_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0231_size_checked)] at h
                    exact h
                  ·
                    have he : b=232 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0232[255]!<recordKey true heavyFrame09Block0233[0]!
                    have h := of_decide_eq_true heavyFrame09Block0233_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0232_size_checked)] at h
                    exact h
              ·
                by_cases h233_237 : b<235
                ·
                  by_cases h233_235 : b<234
                  ·
                    have he : b=233 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0233[255]!<recordKey true heavyFrame09Block0234[0]!
                    have h := of_decide_eq_true heavyFrame09Block0234_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0233_size_checked)] at h
                    exact h
                  ·
                    have he : b=234 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0234[255]!<recordKey true heavyFrame09Block0235[0]!
                    have h := of_decide_eq_true heavyFrame09Block0235_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0234_size_checked)] at h
                    exact h
                ·
                  by_cases h235_237 : b<236
                  ·
                    have he : b=235 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0235[255]!<recordKey true heavyFrame09Block0236[0]!
                    have h := of_decide_eq_true heavyFrame09Block0236_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0235_size_checked)] at h
                    exact h
                  ·
                    have he : b=236 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0236[255]!<recordKey true heavyFrame09Block0237[0]!
                    have h := of_decide_eq_true heavyFrame09Block0237_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0236_size_checked)] at h
                    exact h
            ·
              by_cases h237_245 : b<241
              ·
                by_cases h237_241 : b<239
                ·
                  by_cases h237_239 : b<238
                  ·
                    have he : b=237 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0237[255]!<recordKey true heavyFrame09Block0238[0]!
                    have h := of_decide_eq_true heavyFrame09Block0238_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0237_size_checked)] at h
                    exact h
                  ·
                    have he : b=238 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0238[255]!<recordKey true heavyFrame09Block0239[0]!
                    have h := of_decide_eq_true heavyFrame09Block0239_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0238_size_checked)] at h
                    exact h
                ·
                  by_cases h239_241 : b<240
                  ·
                    have he : b=239 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0239[255]!<recordKey true heavyFrame09Block0240[0]!
                    have h := of_decide_eq_true heavyFrame09Block0240_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0239_size_checked)] at h
                    exact h
                  ·
                    have he : b=240 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0240[255]!<recordKey true heavyFrame09Block0241[0]!
                    have h := of_decide_eq_true heavyFrame09Block0241_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0240_size_checked)] at h
                    exact h
              ·
                by_cases h241_245 : b<243
                ·
                  by_cases h241_243 : b<242
                  ·
                    have he : b=241 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0241[255]!<recordKey true heavyFrame09Block0242[0]!
                    have h := of_decide_eq_true heavyFrame09Block0242_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0241_size_checked)] at h
                    exact h
                  ·
                    have he : b=242 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0242[255]!<recordKey true heavyFrame09Block0243[0]!
                    have h := of_decide_eq_true heavyFrame09Block0243_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0242_size_checked)] at h
                    exact h
                ·
                  by_cases h243_245 : b<244
                  ·
                    have he : b=243 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0243[255]!<recordKey true heavyFrame09Block0244[0]!
                    have h := of_decide_eq_true heavyFrame09Block0244_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0243_size_checked)] at h
                    exact h
                  ·
                    have he : b=244 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0244[255]!<recordKey true heavyFrame09Block0245[0]!
                    have h := of_decide_eq_true heavyFrame09Block0245_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0244_size_checked)] at h
                    exact h
  ·
    by_cases h245_491 : b<368
    ·
      by_cases h245_368 : b<306
      ·
        by_cases h245_306 : b<275
        ·
          by_cases h245_275 : b<260
          ·
            by_cases h245_260 : b<252
            ·
              by_cases h245_252 : b<248
              ·
                by_cases h245_248 : b<246
                ·
                  have he : b=245 := by omega
                  subst b
                  change recordKey true heavyFrame09Block0245[255]!<recordKey true heavyFrame09Block0246[0]!
                  have h := of_decide_eq_true heavyFrame09Block0246_boundary_checked
                  rw [(beq_iff_eq.mp heavyFrame09Block0245_size_checked)] at h
                  exact h
                ·
                  by_cases h246_248 : b<247
                  ·
                    have he : b=246 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0246[255]!<recordKey true heavyFrame09Block0247[0]!
                    have h := of_decide_eq_true heavyFrame09Block0247_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0246_size_checked)] at h
                    exact h
                  ·
                    have he : b=247 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0247[255]!<recordKey true heavyFrame09Block0248[0]!
                    have h := of_decide_eq_true heavyFrame09Block0248_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0247_size_checked)] at h
                    exact h
              ·
                by_cases h248_252 : b<250
                ·
                  by_cases h248_250 : b<249
                  ·
                    have he : b=248 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0248[255]!<recordKey true heavyFrame09Block0249[0]!
                    have h := of_decide_eq_true heavyFrame09Block0249_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0248_size_checked)] at h
                    exact h
                  ·
                    have he : b=249 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0249[255]!<recordKey true heavyFrame09Block0250[0]!
                    have h := of_decide_eq_true heavyFrame09Block0250_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0249_size_checked)] at h
                    exact h
                ·
                  by_cases h250_252 : b<251
                  ·
                    have he : b=250 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0250[255]!<recordKey true heavyFrame09Block0251[0]!
                    have h := of_decide_eq_true heavyFrame09Block0251_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0250_size_checked)] at h
                    exact h
                  ·
                    have he : b=251 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0251[255]!<recordKey true heavyFrame09Block0252[0]!
                    have h := of_decide_eq_true heavyFrame09Block0252_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0251_size_checked)] at h
                    exact h
            ·
              by_cases h252_260 : b<256
              ·
                by_cases h252_256 : b<254
                ·
                  by_cases h252_254 : b<253
                  ·
                    have he : b=252 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0252[255]!<recordKey true heavyFrame09Block0253[0]!
                    have h := of_decide_eq_true heavyFrame09Block0253_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0252_size_checked)] at h
                    exact h
                  ·
                    have he : b=253 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0253[255]!<recordKey true heavyFrame09Block0254[0]!
                    have h := of_decide_eq_true heavyFrame09Block0254_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0253_size_checked)] at h
                    exact h
                ·
                  by_cases h254_256 : b<255
                  ·
                    have he : b=254 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0254[255]!<recordKey true heavyFrame09Block0255[0]!
                    have h := of_decide_eq_true heavyFrame09Block0255_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0254_size_checked)] at h
                    exact h
                  ·
                    have he : b=255 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0255[255]!<recordKey true heavyFrame09Block0256[0]!
                    have h := of_decide_eq_true heavyFrame09Block0256_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0255_size_checked)] at h
                    exact h
              ·
                by_cases h256_260 : b<258
                ·
                  by_cases h256_258 : b<257
                  ·
                    have he : b=256 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0256[255]!<recordKey true heavyFrame09Block0257[0]!
                    have h := of_decide_eq_true heavyFrame09Block0257_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0256_size_checked)] at h
                    exact h
                  ·
                    have he : b=257 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0257[255]!<recordKey true heavyFrame09Block0258[0]!
                    have h := of_decide_eq_true heavyFrame09Block0258_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0257_size_checked)] at h
                    exact h
                ·
                  by_cases h258_260 : b<259
                  ·
                    have he : b=258 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0258[255]!<recordKey true heavyFrame09Block0259[0]!
                    have h := of_decide_eq_true heavyFrame09Block0259_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0258_size_checked)] at h
                    exact h
                  ·
                    have he : b=259 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0259[255]!<recordKey true heavyFrame09Block0260[0]!
                    have h := of_decide_eq_true heavyFrame09Block0260_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0259_size_checked)] at h
                    exact h
          ·
            by_cases h260_275 : b<267
            ·
              by_cases h260_267 : b<263
              ·
                by_cases h260_263 : b<261
                ·
                  have he : b=260 := by omega
                  subst b
                  change recordKey true heavyFrame09Block0260[255]!<recordKey true heavyFrame09Block0261[0]!
                  have h := of_decide_eq_true heavyFrame09Block0261_boundary_checked
                  rw [(beq_iff_eq.mp heavyFrame09Block0260_size_checked)] at h
                  exact h
                ·
                  by_cases h261_263 : b<262
                  ·
                    have he : b=261 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0261[255]!<recordKey true heavyFrame09Block0262[0]!
                    have h := of_decide_eq_true heavyFrame09Block0262_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0261_size_checked)] at h
                    exact h
                  ·
                    have he : b=262 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0262[255]!<recordKey true heavyFrame09Block0263[0]!
                    have h := of_decide_eq_true heavyFrame09Block0263_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0262_size_checked)] at h
                    exact h
              ·
                by_cases h263_267 : b<265
                ·
                  by_cases h263_265 : b<264
                  ·
                    have he : b=263 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0263[255]!<recordKey true heavyFrame09Block0264[0]!
                    have h := of_decide_eq_true heavyFrame09Block0264_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0263_size_checked)] at h
                    exact h
                  ·
                    have he : b=264 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0264[255]!<recordKey true heavyFrame09Block0265[0]!
                    have h := of_decide_eq_true heavyFrame09Block0265_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0264_size_checked)] at h
                    exact h
                ·
                  by_cases h265_267 : b<266
                  ·
                    have he : b=265 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0265[255]!<recordKey true heavyFrame09Block0266[0]!
                    have h := of_decide_eq_true heavyFrame09Block0266_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0265_size_checked)] at h
                    exact h
                  ·
                    have he : b=266 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0266[255]!<recordKey true heavyFrame09Block0267[0]!
                    have h := of_decide_eq_true heavyFrame09Block0267_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0266_size_checked)] at h
                    exact h
            ·
              by_cases h267_275 : b<271
              ·
                by_cases h267_271 : b<269
                ·
                  by_cases h267_269 : b<268
                  ·
                    have he : b=267 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0267[255]!<recordKey true heavyFrame09Block0268[0]!
                    have h := of_decide_eq_true heavyFrame09Block0268_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0267_size_checked)] at h
                    exact h
                  ·
                    have he : b=268 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0268[255]!<recordKey true heavyFrame09Block0269[0]!
                    have h := of_decide_eq_true heavyFrame09Block0269_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0268_size_checked)] at h
                    exact h
                ·
                  by_cases h269_271 : b<270
                  ·
                    have he : b=269 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0269[255]!<recordKey true heavyFrame09Block0270[0]!
                    have h := of_decide_eq_true heavyFrame09Block0270_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0269_size_checked)] at h
                    exact h
                  ·
                    have he : b=270 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0270[255]!<recordKey true heavyFrame09Block0271[0]!
                    have h := of_decide_eq_true heavyFrame09Block0271_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0270_size_checked)] at h
                    exact h
              ·
                by_cases h271_275 : b<273
                ·
                  by_cases h271_273 : b<272
                  ·
                    have he : b=271 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0271[255]!<recordKey true heavyFrame09Block0272[0]!
                    have h := of_decide_eq_true heavyFrame09Block0272_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0271_size_checked)] at h
                    exact h
                  ·
                    have he : b=272 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0272[255]!<recordKey true heavyFrame09Block0273[0]!
                    have h := of_decide_eq_true heavyFrame09Block0273_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0272_size_checked)] at h
                    exact h
                ·
                  by_cases h273_275 : b<274
                  ·
                    have he : b=273 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0273[255]!<recordKey true heavyFrame09Block0274[0]!
                    have h := of_decide_eq_true heavyFrame09Block0274_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0273_size_checked)] at h
                    exact h
                  ·
                    have he : b=274 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0274[255]!<recordKey true heavyFrame09Block0275[0]!
                    have h := of_decide_eq_true heavyFrame09Block0275_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0274_size_checked)] at h
                    exact h
        ·
          by_cases h275_306 : b<290
          ·
            by_cases h275_290 : b<282
            ·
              by_cases h275_282 : b<278
              ·
                by_cases h275_278 : b<276
                ·
                  have he : b=275 := by omega
                  subst b
                  change recordKey true heavyFrame09Block0275[255]!<recordKey true heavyFrame09Block0276[0]!
                  have h := of_decide_eq_true heavyFrame09Block0276_boundary_checked
                  rw [(beq_iff_eq.mp heavyFrame09Block0275_size_checked)] at h
                  exact h
                ·
                  by_cases h276_278 : b<277
                  ·
                    have he : b=276 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0276[255]!<recordKey true heavyFrame09Block0277[0]!
                    have h := of_decide_eq_true heavyFrame09Block0277_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0276_size_checked)] at h
                    exact h
                  ·
                    have he : b=277 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0277[255]!<recordKey true heavyFrame09Block0278[0]!
                    have h := of_decide_eq_true heavyFrame09Block0278_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0277_size_checked)] at h
                    exact h
              ·
                by_cases h278_282 : b<280
                ·
                  by_cases h278_280 : b<279
                  ·
                    have he : b=278 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0278[255]!<recordKey true heavyFrame09Block0279[0]!
                    have h := of_decide_eq_true heavyFrame09Block0279_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0278_size_checked)] at h
                    exact h
                  ·
                    have he : b=279 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0279[255]!<recordKey true heavyFrame09Block0280[0]!
                    have h := of_decide_eq_true heavyFrame09Block0280_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0279_size_checked)] at h
                    exact h
                ·
                  by_cases h280_282 : b<281
                  ·
                    have he : b=280 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0280[255]!<recordKey true heavyFrame09Block0281[0]!
                    have h := of_decide_eq_true heavyFrame09Block0281_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0280_size_checked)] at h
                    exact h
                  ·
                    have he : b=281 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0281[255]!<recordKey true heavyFrame09Block0282[0]!
                    have h := of_decide_eq_true heavyFrame09Block0282_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0281_size_checked)] at h
                    exact h
            ·
              by_cases h282_290 : b<286
              ·
                by_cases h282_286 : b<284
                ·
                  by_cases h282_284 : b<283
                  ·
                    have he : b=282 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0282[255]!<recordKey true heavyFrame09Block0283[0]!
                    have h := of_decide_eq_true heavyFrame09Block0283_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0282_size_checked)] at h
                    exact h
                  ·
                    have he : b=283 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0283[255]!<recordKey true heavyFrame09Block0284[0]!
                    have h := of_decide_eq_true heavyFrame09Block0284_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0283_size_checked)] at h
                    exact h
                ·
                  by_cases h284_286 : b<285
                  ·
                    have he : b=284 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0284[255]!<recordKey true heavyFrame09Block0285[0]!
                    have h := of_decide_eq_true heavyFrame09Block0285_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0284_size_checked)] at h
                    exact h
                  ·
                    have he : b=285 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0285[255]!<recordKey true heavyFrame09Block0286[0]!
                    have h := of_decide_eq_true heavyFrame09Block0286_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0285_size_checked)] at h
                    exact h
              ·
                by_cases h286_290 : b<288
                ·
                  by_cases h286_288 : b<287
                  ·
                    have he : b=286 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0286[255]!<recordKey true heavyFrame09Block0287[0]!
                    have h := of_decide_eq_true heavyFrame09Block0287_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0286_size_checked)] at h
                    exact h
                  ·
                    have he : b=287 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0287[255]!<recordKey true heavyFrame09Block0288[0]!
                    have h := of_decide_eq_true heavyFrame09Block0288_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0287_size_checked)] at h
                    exact h
                ·
                  by_cases h288_290 : b<289
                  ·
                    have he : b=288 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0288[255]!<recordKey true heavyFrame09Block0289[0]!
                    have h := of_decide_eq_true heavyFrame09Block0289_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0288_size_checked)] at h
                    exact h
                  ·
                    have he : b=289 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0289[255]!<recordKey true heavyFrame09Block0290[0]!
                    have h := of_decide_eq_true heavyFrame09Block0290_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0289_size_checked)] at h
                    exact h
          ·
            by_cases h290_306 : b<298
            ·
              by_cases h290_298 : b<294
              ·
                by_cases h290_294 : b<292
                ·
                  by_cases h290_292 : b<291
                  ·
                    have he : b=290 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0290[255]!<recordKey true heavyFrame09Block0291[0]!
                    have h := of_decide_eq_true heavyFrame09Block0291_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0290_size_checked)] at h
                    exact h
                  ·
                    have he : b=291 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0291[255]!<recordKey true heavyFrame09Block0292[0]!
                    have h := of_decide_eq_true heavyFrame09Block0292_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0291_size_checked)] at h
                    exact h
                ·
                  by_cases h292_294 : b<293
                  ·
                    have he : b=292 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0292[255]!<recordKey true heavyFrame09Block0293[0]!
                    have h := of_decide_eq_true heavyFrame09Block0293_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0292_size_checked)] at h
                    exact h
                  ·
                    have he : b=293 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0293[255]!<recordKey true heavyFrame09Block0294[0]!
                    have h := of_decide_eq_true heavyFrame09Block0294_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0293_size_checked)] at h
                    exact h
              ·
                by_cases h294_298 : b<296
                ·
                  by_cases h294_296 : b<295
                  ·
                    have he : b=294 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0294[255]!<recordKey true heavyFrame09Block0295[0]!
                    have h := of_decide_eq_true heavyFrame09Block0295_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0294_size_checked)] at h
                    exact h
                  ·
                    have he : b=295 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0295[255]!<recordKey true heavyFrame09Block0296[0]!
                    have h := of_decide_eq_true heavyFrame09Block0296_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0295_size_checked)] at h
                    exact h
                ·
                  by_cases h296_298 : b<297
                  ·
                    have he : b=296 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0296[255]!<recordKey true heavyFrame09Block0297[0]!
                    have h := of_decide_eq_true heavyFrame09Block0297_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0296_size_checked)] at h
                    exact h
                  ·
                    have he : b=297 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0297[255]!<recordKey true heavyFrame09Block0298[0]!
                    have h := of_decide_eq_true heavyFrame09Block0298_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0297_size_checked)] at h
                    exact h
            ·
              by_cases h298_306 : b<302
              ·
                by_cases h298_302 : b<300
                ·
                  by_cases h298_300 : b<299
                  ·
                    have he : b=298 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0298[255]!<recordKey true heavyFrame09Block0299[0]!
                    have h := of_decide_eq_true heavyFrame09Block0299_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0298_size_checked)] at h
                    exact h
                  ·
                    have he : b=299 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0299[255]!<recordKey true heavyFrame09Block0300[0]!
                    have h := of_decide_eq_true heavyFrame09Block0300_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0299_size_checked)] at h
                    exact h
                ·
                  by_cases h300_302 : b<301
                  ·
                    have he : b=300 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0300[255]!<recordKey true heavyFrame09Block0301[0]!
                    have h := of_decide_eq_true heavyFrame09Block0301_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0300_size_checked)] at h
                    exact h
                  ·
                    have he : b=301 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0301[255]!<recordKey true heavyFrame09Block0302[0]!
                    have h := of_decide_eq_true heavyFrame09Block0302_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0301_size_checked)] at h
                    exact h
              ·
                by_cases h302_306 : b<304
                ·
                  by_cases h302_304 : b<303
                  ·
                    have he : b=302 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0302[255]!<recordKey true heavyFrame09Block0303[0]!
                    have h := of_decide_eq_true heavyFrame09Block0303_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0302_size_checked)] at h
                    exact h
                  ·
                    have he : b=303 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0303[255]!<recordKey true heavyFrame09Block0304[0]!
                    have h := of_decide_eq_true heavyFrame09Block0304_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0303_size_checked)] at h
                    exact h
                ·
                  by_cases h304_306 : b<305
                  ·
                    have he : b=304 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0304[255]!<recordKey true heavyFrame09Block0305[0]!
                    have h := of_decide_eq_true heavyFrame09Block0305_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0304_size_checked)] at h
                    exact h
                  ·
                    have he : b=305 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0305[255]!<recordKey true heavyFrame09Block0306[0]!
                    have h := of_decide_eq_true heavyFrame09Block0306_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0305_size_checked)] at h
                    exact h
      ·
        by_cases h306_368 : b<337
        ·
          by_cases h306_337 : b<321
          ·
            by_cases h306_321 : b<313
            ·
              by_cases h306_313 : b<309
              ·
                by_cases h306_309 : b<307
                ·
                  have he : b=306 := by omega
                  subst b
                  change recordKey true heavyFrame09Block0306[255]!<recordKey true heavyFrame09Block0307[0]!
                  have h := of_decide_eq_true heavyFrame09Block0307_boundary_checked
                  rw [(beq_iff_eq.mp heavyFrame09Block0306_size_checked)] at h
                  exact h
                ·
                  by_cases h307_309 : b<308
                  ·
                    have he : b=307 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0307[255]!<recordKey true heavyFrame09Block0308[0]!
                    have h := of_decide_eq_true heavyFrame09Block0308_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0307_size_checked)] at h
                    exact h
                  ·
                    have he : b=308 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0308[255]!<recordKey true heavyFrame09Block0309[0]!
                    have h := of_decide_eq_true heavyFrame09Block0309_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0308_size_checked)] at h
                    exact h
              ·
                by_cases h309_313 : b<311
                ·
                  by_cases h309_311 : b<310
                  ·
                    have he : b=309 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0309[255]!<recordKey true heavyFrame09Block0310[0]!
                    have h := of_decide_eq_true heavyFrame09Block0310_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0309_size_checked)] at h
                    exact h
                  ·
                    have he : b=310 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0310[255]!<recordKey true heavyFrame09Block0311[0]!
                    have h := of_decide_eq_true heavyFrame09Block0311_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0310_size_checked)] at h
                    exact h
                ·
                  by_cases h311_313 : b<312
                  ·
                    have he : b=311 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0311[255]!<recordKey true heavyFrame09Block0312[0]!
                    have h := of_decide_eq_true heavyFrame09Block0312_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0311_size_checked)] at h
                    exact h
                  ·
                    have he : b=312 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0312[255]!<recordKey true heavyFrame09Block0313[0]!
                    have h := of_decide_eq_true heavyFrame09Block0313_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0312_size_checked)] at h
                    exact h
            ·
              by_cases h313_321 : b<317
              ·
                by_cases h313_317 : b<315
                ·
                  by_cases h313_315 : b<314
                  ·
                    have he : b=313 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0313[255]!<recordKey true heavyFrame09Block0314[0]!
                    have h := of_decide_eq_true heavyFrame09Block0314_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0313_size_checked)] at h
                    exact h
                  ·
                    have he : b=314 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0314[255]!<recordKey true heavyFrame09Block0315[0]!
                    have h := of_decide_eq_true heavyFrame09Block0315_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0314_size_checked)] at h
                    exact h
                ·
                  by_cases h315_317 : b<316
                  ·
                    have he : b=315 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0315[255]!<recordKey true heavyFrame09Block0316[0]!
                    have h := of_decide_eq_true heavyFrame09Block0316_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0315_size_checked)] at h
                    exact h
                  ·
                    have he : b=316 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0316[255]!<recordKey true heavyFrame09Block0317[0]!
                    have h := of_decide_eq_true heavyFrame09Block0317_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0316_size_checked)] at h
                    exact h
              ·
                by_cases h317_321 : b<319
                ·
                  by_cases h317_319 : b<318
                  ·
                    have he : b=317 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0317[255]!<recordKey true heavyFrame09Block0318[0]!
                    have h := of_decide_eq_true heavyFrame09Block0318_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0317_size_checked)] at h
                    exact h
                  ·
                    have he : b=318 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0318[255]!<recordKey true heavyFrame09Block0319[0]!
                    have h := of_decide_eq_true heavyFrame09Block0319_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0318_size_checked)] at h
                    exact h
                ·
                  by_cases h319_321 : b<320
                  ·
                    have he : b=319 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0319[255]!<recordKey true heavyFrame09Block0320[0]!
                    have h := of_decide_eq_true heavyFrame09Block0320_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0319_size_checked)] at h
                    exact h
                  ·
                    have he : b=320 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0320[255]!<recordKey true heavyFrame09Block0321[0]!
                    have h := of_decide_eq_true heavyFrame09Block0321_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0320_size_checked)] at h
                    exact h
          ·
            by_cases h321_337 : b<329
            ·
              by_cases h321_329 : b<325
              ·
                by_cases h321_325 : b<323
                ·
                  by_cases h321_323 : b<322
                  ·
                    have he : b=321 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0321[255]!<recordKey true heavyFrame09Block0322[0]!
                    have h := of_decide_eq_true heavyFrame09Block0322_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0321_size_checked)] at h
                    exact h
                  ·
                    have he : b=322 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0322[255]!<recordKey true heavyFrame09Block0323[0]!
                    have h := of_decide_eq_true heavyFrame09Block0323_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0322_size_checked)] at h
                    exact h
                ·
                  by_cases h323_325 : b<324
                  ·
                    have he : b=323 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0323[255]!<recordKey true heavyFrame09Block0324[0]!
                    have h := of_decide_eq_true heavyFrame09Block0324_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0323_size_checked)] at h
                    exact h
                  ·
                    have he : b=324 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0324[255]!<recordKey true heavyFrame09Block0325[0]!
                    have h := of_decide_eq_true heavyFrame09Block0325_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0324_size_checked)] at h
                    exact h
              ·
                by_cases h325_329 : b<327
                ·
                  by_cases h325_327 : b<326
                  ·
                    have he : b=325 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0325[255]!<recordKey true heavyFrame09Block0326[0]!
                    have h := of_decide_eq_true heavyFrame09Block0326_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0325_size_checked)] at h
                    exact h
                  ·
                    have he : b=326 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0326[255]!<recordKey true heavyFrame09Block0327[0]!
                    have h := of_decide_eq_true heavyFrame09Block0327_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0326_size_checked)] at h
                    exact h
                ·
                  by_cases h327_329 : b<328
                  ·
                    have he : b=327 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0327[255]!<recordKey true heavyFrame09Block0328[0]!
                    have h := of_decide_eq_true heavyFrame09Block0328_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0327_size_checked)] at h
                    exact h
                  ·
                    have he : b=328 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0328[255]!<recordKey true heavyFrame09Block0329[0]!
                    have h := of_decide_eq_true heavyFrame09Block0329_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0328_size_checked)] at h
                    exact h
            ·
              by_cases h329_337 : b<333
              ·
                by_cases h329_333 : b<331
                ·
                  by_cases h329_331 : b<330
                  ·
                    have he : b=329 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0329[255]!<recordKey true heavyFrame09Block0330[0]!
                    have h := of_decide_eq_true heavyFrame09Block0330_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0329_size_checked)] at h
                    exact h
                  ·
                    have he : b=330 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0330[255]!<recordKey true heavyFrame09Block0331[0]!
                    have h := of_decide_eq_true heavyFrame09Block0331_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0330_size_checked)] at h
                    exact h
                ·
                  by_cases h331_333 : b<332
                  ·
                    have he : b=331 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0331[255]!<recordKey true heavyFrame09Block0332[0]!
                    have h := of_decide_eq_true heavyFrame09Block0332_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0331_size_checked)] at h
                    exact h
                  ·
                    have he : b=332 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0332[255]!<recordKey true heavyFrame09Block0333[0]!
                    have h := of_decide_eq_true heavyFrame09Block0333_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0332_size_checked)] at h
                    exact h
              ·
                by_cases h333_337 : b<335
                ·
                  by_cases h333_335 : b<334
                  ·
                    have he : b=333 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0333[255]!<recordKey true heavyFrame09Block0334[0]!
                    have h := of_decide_eq_true heavyFrame09Block0334_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0333_size_checked)] at h
                    exact h
                  ·
                    have he : b=334 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0334[255]!<recordKey true heavyFrame09Block0335[0]!
                    have h := of_decide_eq_true heavyFrame09Block0335_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0334_size_checked)] at h
                    exact h
                ·
                  by_cases h335_337 : b<336
                  ·
                    have he : b=335 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0335[255]!<recordKey true heavyFrame09Block0336[0]!
                    have h := of_decide_eq_true heavyFrame09Block0336_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0335_size_checked)] at h
                    exact h
                  ·
                    have he : b=336 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0336[255]!<recordKey true heavyFrame09Block0337[0]!
                    have h := of_decide_eq_true heavyFrame09Block0337_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0336_size_checked)] at h
                    exact h
        ·
          by_cases h337_368 : b<352
          ·
            by_cases h337_352 : b<344
            ·
              by_cases h337_344 : b<340
              ·
                by_cases h337_340 : b<338
                ·
                  have he : b=337 := by omega
                  subst b
                  change recordKey true heavyFrame09Block0337[255]!<recordKey true heavyFrame09Block0338[0]!
                  have h := of_decide_eq_true heavyFrame09Block0338_boundary_checked
                  rw [(beq_iff_eq.mp heavyFrame09Block0337_size_checked)] at h
                  exact h
                ·
                  by_cases h338_340 : b<339
                  ·
                    have he : b=338 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0338[255]!<recordKey true heavyFrame09Block0339[0]!
                    have h := of_decide_eq_true heavyFrame09Block0339_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0338_size_checked)] at h
                    exact h
                  ·
                    have he : b=339 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0339[255]!<recordKey true heavyFrame09Block0340[0]!
                    have h := of_decide_eq_true heavyFrame09Block0340_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0339_size_checked)] at h
                    exact h
              ·
                by_cases h340_344 : b<342
                ·
                  by_cases h340_342 : b<341
                  ·
                    have he : b=340 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0340[255]!<recordKey true heavyFrame09Block0341[0]!
                    have h := of_decide_eq_true heavyFrame09Block0341_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0340_size_checked)] at h
                    exact h
                  ·
                    have he : b=341 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0341[255]!<recordKey true heavyFrame09Block0342[0]!
                    have h := of_decide_eq_true heavyFrame09Block0342_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0341_size_checked)] at h
                    exact h
                ·
                  by_cases h342_344 : b<343
                  ·
                    have he : b=342 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0342[255]!<recordKey true heavyFrame09Block0343[0]!
                    have h := of_decide_eq_true heavyFrame09Block0343_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0342_size_checked)] at h
                    exact h
                  ·
                    have he : b=343 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0343[255]!<recordKey true heavyFrame09Block0344[0]!
                    have h := of_decide_eq_true heavyFrame09Block0344_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0343_size_checked)] at h
                    exact h
            ·
              by_cases h344_352 : b<348
              ·
                by_cases h344_348 : b<346
                ·
                  by_cases h344_346 : b<345
                  ·
                    have he : b=344 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0344[255]!<recordKey true heavyFrame09Block0345[0]!
                    have h := of_decide_eq_true heavyFrame09Block0345_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0344_size_checked)] at h
                    exact h
                  ·
                    have he : b=345 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0345[255]!<recordKey true heavyFrame09Block0346[0]!
                    have h := of_decide_eq_true heavyFrame09Block0346_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0345_size_checked)] at h
                    exact h
                ·
                  by_cases h346_348 : b<347
                  ·
                    have he : b=346 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0346[255]!<recordKey true heavyFrame09Block0347[0]!
                    have h := of_decide_eq_true heavyFrame09Block0347_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0346_size_checked)] at h
                    exact h
                  ·
                    have he : b=347 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0347[255]!<recordKey true heavyFrame09Block0348[0]!
                    have h := of_decide_eq_true heavyFrame09Block0348_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0347_size_checked)] at h
                    exact h
              ·
                by_cases h348_352 : b<350
                ·
                  by_cases h348_350 : b<349
                  ·
                    have he : b=348 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0348[255]!<recordKey true heavyFrame09Block0349[0]!
                    have h := of_decide_eq_true heavyFrame09Block0349_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0348_size_checked)] at h
                    exact h
                  ·
                    have he : b=349 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0349[255]!<recordKey true heavyFrame09Block0350[0]!
                    have h := of_decide_eq_true heavyFrame09Block0350_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0349_size_checked)] at h
                    exact h
                ·
                  by_cases h350_352 : b<351
                  ·
                    have he : b=350 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0350[255]!<recordKey true heavyFrame09Block0351[0]!
                    have h := of_decide_eq_true heavyFrame09Block0351_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0350_size_checked)] at h
                    exact h
                  ·
                    have he : b=351 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0351[255]!<recordKey true heavyFrame09Block0352[0]!
                    have h := of_decide_eq_true heavyFrame09Block0352_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0351_size_checked)] at h
                    exact h
          ·
            by_cases h352_368 : b<360
            ·
              by_cases h352_360 : b<356
              ·
                by_cases h352_356 : b<354
                ·
                  by_cases h352_354 : b<353
                  ·
                    have he : b=352 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0352[255]!<recordKey true heavyFrame09Block0353[0]!
                    have h := of_decide_eq_true heavyFrame09Block0353_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0352_size_checked)] at h
                    exact h
                  ·
                    have he : b=353 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0353[255]!<recordKey true heavyFrame09Block0354[0]!
                    have h := of_decide_eq_true heavyFrame09Block0354_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0353_size_checked)] at h
                    exact h
                ·
                  by_cases h354_356 : b<355
                  ·
                    have he : b=354 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0354[255]!<recordKey true heavyFrame09Block0355[0]!
                    have h := of_decide_eq_true heavyFrame09Block0355_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0354_size_checked)] at h
                    exact h
                  ·
                    have he : b=355 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0355[255]!<recordKey true heavyFrame09Block0356[0]!
                    have h := of_decide_eq_true heavyFrame09Block0356_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0355_size_checked)] at h
                    exact h
              ·
                by_cases h356_360 : b<358
                ·
                  by_cases h356_358 : b<357
                  ·
                    have he : b=356 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0356[255]!<recordKey true heavyFrame09Block0357[0]!
                    have h := of_decide_eq_true heavyFrame09Block0357_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0356_size_checked)] at h
                    exact h
                  ·
                    have he : b=357 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0357[255]!<recordKey true heavyFrame09Block0358[0]!
                    have h := of_decide_eq_true heavyFrame09Block0358_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0357_size_checked)] at h
                    exact h
                ·
                  by_cases h358_360 : b<359
                  ·
                    have he : b=358 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0358[255]!<recordKey true heavyFrame09Block0359[0]!
                    have h := of_decide_eq_true heavyFrame09Block0359_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0358_size_checked)] at h
                    exact h
                  ·
                    have he : b=359 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0359[255]!<recordKey true heavyFrame09Block0360[0]!
                    have h := of_decide_eq_true heavyFrame09Block0360_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0359_size_checked)] at h
                    exact h
            ·
              by_cases h360_368 : b<364
              ·
                by_cases h360_364 : b<362
                ·
                  by_cases h360_362 : b<361
                  ·
                    have he : b=360 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0360[255]!<recordKey true heavyFrame09Block0361[0]!
                    have h := of_decide_eq_true heavyFrame09Block0361_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0360_size_checked)] at h
                    exact h
                  ·
                    have he : b=361 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0361[255]!<recordKey true heavyFrame09Block0362[0]!
                    have h := of_decide_eq_true heavyFrame09Block0362_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0361_size_checked)] at h
                    exact h
                ·
                  by_cases h362_364 : b<363
                  ·
                    have he : b=362 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0362[255]!<recordKey true heavyFrame09Block0363[0]!
                    have h := of_decide_eq_true heavyFrame09Block0363_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0362_size_checked)] at h
                    exact h
                  ·
                    have he : b=363 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0363[255]!<recordKey true heavyFrame09Block0364[0]!
                    have h := of_decide_eq_true heavyFrame09Block0364_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0363_size_checked)] at h
                    exact h
              ·
                by_cases h364_368 : b<366
                ·
                  by_cases h364_366 : b<365
                  ·
                    have he : b=364 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0364[255]!<recordKey true heavyFrame09Block0365[0]!
                    have h := of_decide_eq_true heavyFrame09Block0365_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0364_size_checked)] at h
                    exact h
                  ·
                    have he : b=365 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0365[255]!<recordKey true heavyFrame09Block0366[0]!
                    have h := of_decide_eq_true heavyFrame09Block0366_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0365_size_checked)] at h
                    exact h
                ·
                  by_cases h366_368 : b<367
                  ·
                    have he : b=366 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0366[255]!<recordKey true heavyFrame09Block0367[0]!
                    have h := of_decide_eq_true heavyFrame09Block0367_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0366_size_checked)] at h
                    exact h
                  ·
                    have he : b=367 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0367[255]!<recordKey true heavyFrame09Block0368[0]!
                    have h := of_decide_eq_true heavyFrame09Block0368_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0367_size_checked)] at h
                    exact h
    ·
      by_cases h368_491 : b<429
      ·
        by_cases h368_429 : b<398
        ·
          by_cases h368_398 : b<383
          ·
            by_cases h368_383 : b<375
            ·
              by_cases h368_375 : b<371
              ·
                by_cases h368_371 : b<369
                ·
                  have he : b=368 := by omega
                  subst b
                  change recordKey true heavyFrame09Block0368[255]!<recordKey true heavyFrame09Block0369[0]!
                  have h := of_decide_eq_true heavyFrame09Block0369_boundary_checked
                  rw [(beq_iff_eq.mp heavyFrame09Block0368_size_checked)] at h
                  exact h
                ·
                  by_cases h369_371 : b<370
                  ·
                    have he : b=369 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0369[255]!<recordKey true heavyFrame09Block0370[0]!
                    have h := of_decide_eq_true heavyFrame09Block0370_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0369_size_checked)] at h
                    exact h
                  ·
                    have he : b=370 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0370[255]!<recordKey true heavyFrame09Block0371[0]!
                    have h := of_decide_eq_true heavyFrame09Block0371_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0370_size_checked)] at h
                    exact h
              ·
                by_cases h371_375 : b<373
                ·
                  by_cases h371_373 : b<372
                  ·
                    have he : b=371 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0371[255]!<recordKey true heavyFrame09Block0372[0]!
                    have h := of_decide_eq_true heavyFrame09Block0372_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0371_size_checked)] at h
                    exact h
                  ·
                    have he : b=372 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0372[255]!<recordKey true heavyFrame09Block0373[0]!
                    have h := of_decide_eq_true heavyFrame09Block0373_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0372_size_checked)] at h
                    exact h
                ·
                  by_cases h373_375 : b<374
                  ·
                    have he : b=373 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0373[255]!<recordKey true heavyFrame09Block0374[0]!
                    have h := of_decide_eq_true heavyFrame09Block0374_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0373_size_checked)] at h
                    exact h
                  ·
                    have he : b=374 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0374[255]!<recordKey true heavyFrame09Block0375[0]!
                    have h := of_decide_eq_true heavyFrame09Block0375_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0374_size_checked)] at h
                    exact h
            ·
              by_cases h375_383 : b<379
              ·
                by_cases h375_379 : b<377
                ·
                  by_cases h375_377 : b<376
                  ·
                    have he : b=375 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0375[255]!<recordKey true heavyFrame09Block0376[0]!
                    have h := of_decide_eq_true heavyFrame09Block0376_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0375_size_checked)] at h
                    exact h
                  ·
                    have he : b=376 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0376[255]!<recordKey true heavyFrame09Block0377[0]!
                    have h := of_decide_eq_true heavyFrame09Block0377_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0376_size_checked)] at h
                    exact h
                ·
                  by_cases h377_379 : b<378
                  ·
                    have he : b=377 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0377[255]!<recordKey true heavyFrame09Block0378[0]!
                    have h := of_decide_eq_true heavyFrame09Block0378_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0377_size_checked)] at h
                    exact h
                  ·
                    have he : b=378 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0378[255]!<recordKey true heavyFrame09Block0379[0]!
                    have h := of_decide_eq_true heavyFrame09Block0379_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0378_size_checked)] at h
                    exact h
              ·
                by_cases h379_383 : b<381
                ·
                  by_cases h379_381 : b<380
                  ·
                    have he : b=379 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0379[255]!<recordKey true heavyFrame09Block0380[0]!
                    have h := of_decide_eq_true heavyFrame09Block0380_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0379_size_checked)] at h
                    exact h
                  ·
                    have he : b=380 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0380[255]!<recordKey true heavyFrame09Block0381[0]!
                    have h := of_decide_eq_true heavyFrame09Block0381_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0380_size_checked)] at h
                    exact h
                ·
                  by_cases h381_383 : b<382
                  ·
                    have he : b=381 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0381[255]!<recordKey true heavyFrame09Block0382[0]!
                    have h := of_decide_eq_true heavyFrame09Block0382_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0381_size_checked)] at h
                    exact h
                  ·
                    have he : b=382 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0382[255]!<recordKey true heavyFrame09Block0383[0]!
                    have h := of_decide_eq_true heavyFrame09Block0383_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0382_size_checked)] at h
                    exact h
          ·
            by_cases h383_398 : b<390
            ·
              by_cases h383_390 : b<386
              ·
                by_cases h383_386 : b<384
                ·
                  have he : b=383 := by omega
                  subst b
                  change recordKey true heavyFrame09Block0383[255]!<recordKey true heavyFrame09Block0384[0]!
                  have h := of_decide_eq_true heavyFrame09Block0384_boundary_checked
                  rw [(beq_iff_eq.mp heavyFrame09Block0383_size_checked)] at h
                  exact h
                ·
                  by_cases h384_386 : b<385
                  ·
                    have he : b=384 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0384[255]!<recordKey true heavyFrame09Block0385[0]!
                    have h := of_decide_eq_true heavyFrame09Block0385_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0384_size_checked)] at h
                    exact h
                  ·
                    have he : b=385 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0385[255]!<recordKey true heavyFrame09Block0386[0]!
                    have h := of_decide_eq_true heavyFrame09Block0386_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0385_size_checked)] at h
                    exact h
              ·
                by_cases h386_390 : b<388
                ·
                  by_cases h386_388 : b<387
                  ·
                    have he : b=386 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0386[255]!<recordKey true heavyFrame09Block0387[0]!
                    have h := of_decide_eq_true heavyFrame09Block0387_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0386_size_checked)] at h
                    exact h
                  ·
                    have he : b=387 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0387[255]!<recordKey true heavyFrame09Block0388[0]!
                    have h := of_decide_eq_true heavyFrame09Block0388_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0387_size_checked)] at h
                    exact h
                ·
                  by_cases h388_390 : b<389
                  ·
                    have he : b=388 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0388[255]!<recordKey true heavyFrame09Block0389[0]!
                    have h := of_decide_eq_true heavyFrame09Block0389_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0388_size_checked)] at h
                    exact h
                  ·
                    have he : b=389 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0389[255]!<recordKey true heavyFrame09Block0390[0]!
                    have h := of_decide_eq_true heavyFrame09Block0390_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0389_size_checked)] at h
                    exact h
            ·
              by_cases h390_398 : b<394
              ·
                by_cases h390_394 : b<392
                ·
                  by_cases h390_392 : b<391
                  ·
                    have he : b=390 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0390[255]!<recordKey true heavyFrame09Block0391[0]!
                    have h := of_decide_eq_true heavyFrame09Block0391_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0390_size_checked)] at h
                    exact h
                  ·
                    have he : b=391 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0391[255]!<recordKey true heavyFrame09Block0392[0]!
                    have h := of_decide_eq_true heavyFrame09Block0392_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0391_size_checked)] at h
                    exact h
                ·
                  by_cases h392_394 : b<393
                  ·
                    have he : b=392 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0392[255]!<recordKey true heavyFrame09Block0393[0]!
                    have h := of_decide_eq_true heavyFrame09Block0393_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0392_size_checked)] at h
                    exact h
                  ·
                    have he : b=393 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0393[255]!<recordKey true heavyFrame09Block0394[0]!
                    have h := of_decide_eq_true heavyFrame09Block0394_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0393_size_checked)] at h
                    exact h
              ·
                by_cases h394_398 : b<396
                ·
                  by_cases h394_396 : b<395
                  ·
                    have he : b=394 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0394[255]!<recordKey true heavyFrame09Block0395[0]!
                    have h := of_decide_eq_true heavyFrame09Block0395_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0394_size_checked)] at h
                    exact h
                  ·
                    have he : b=395 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0395[255]!<recordKey true heavyFrame09Block0396[0]!
                    have h := of_decide_eq_true heavyFrame09Block0396_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0395_size_checked)] at h
                    exact h
                ·
                  by_cases h396_398 : b<397
                  ·
                    have he : b=396 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0396[255]!<recordKey true heavyFrame09Block0397[0]!
                    have h := of_decide_eq_true heavyFrame09Block0397_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0396_size_checked)] at h
                    exact h
                  ·
                    have he : b=397 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0397[255]!<recordKey true heavyFrame09Block0398[0]!
                    have h := of_decide_eq_true heavyFrame09Block0398_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0397_size_checked)] at h
                    exact h
        ·
          by_cases h398_429 : b<413
          ·
            by_cases h398_413 : b<405
            ·
              by_cases h398_405 : b<401
              ·
                by_cases h398_401 : b<399
                ·
                  have he : b=398 := by omega
                  subst b
                  change recordKey true heavyFrame09Block0398[255]!<recordKey true heavyFrame09Block0399[0]!
                  have h := of_decide_eq_true heavyFrame09Block0399_boundary_checked
                  rw [(beq_iff_eq.mp heavyFrame09Block0398_size_checked)] at h
                  exact h
                ·
                  by_cases h399_401 : b<400
                  ·
                    have he : b=399 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0399[255]!<recordKey true heavyFrame09Block0400[0]!
                    have h := of_decide_eq_true heavyFrame09Block0400_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0399_size_checked)] at h
                    exact h
                  ·
                    have he : b=400 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0400[255]!<recordKey true heavyFrame09Block0401[0]!
                    have h := of_decide_eq_true heavyFrame09Block0401_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0400_size_checked)] at h
                    exact h
              ·
                by_cases h401_405 : b<403
                ·
                  by_cases h401_403 : b<402
                  ·
                    have he : b=401 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0401[255]!<recordKey true heavyFrame09Block0402[0]!
                    have h := of_decide_eq_true heavyFrame09Block0402_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0401_size_checked)] at h
                    exact h
                  ·
                    have he : b=402 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0402[255]!<recordKey true heavyFrame09Block0403[0]!
                    have h := of_decide_eq_true heavyFrame09Block0403_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0402_size_checked)] at h
                    exact h
                ·
                  by_cases h403_405 : b<404
                  ·
                    have he : b=403 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0403[255]!<recordKey true heavyFrame09Block0404[0]!
                    have h := of_decide_eq_true heavyFrame09Block0404_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0403_size_checked)] at h
                    exact h
                  ·
                    have he : b=404 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0404[255]!<recordKey true heavyFrame09Block0405[0]!
                    have h := of_decide_eq_true heavyFrame09Block0405_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0404_size_checked)] at h
                    exact h
            ·
              by_cases h405_413 : b<409
              ·
                by_cases h405_409 : b<407
                ·
                  by_cases h405_407 : b<406
                  ·
                    have he : b=405 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0405[255]!<recordKey true heavyFrame09Block0406[0]!
                    have h := of_decide_eq_true heavyFrame09Block0406_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0405_size_checked)] at h
                    exact h
                  ·
                    have he : b=406 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0406[255]!<recordKey true heavyFrame09Block0407[0]!
                    have h := of_decide_eq_true heavyFrame09Block0407_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0406_size_checked)] at h
                    exact h
                ·
                  by_cases h407_409 : b<408
                  ·
                    have he : b=407 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0407[255]!<recordKey true heavyFrame09Block0408[0]!
                    have h := of_decide_eq_true heavyFrame09Block0408_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0407_size_checked)] at h
                    exact h
                  ·
                    have he : b=408 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0408[255]!<recordKey true heavyFrame09Block0409[0]!
                    have h := of_decide_eq_true heavyFrame09Block0409_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0408_size_checked)] at h
                    exact h
              ·
                by_cases h409_413 : b<411
                ·
                  by_cases h409_411 : b<410
                  ·
                    have he : b=409 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0409[255]!<recordKey true heavyFrame09Block0410[0]!
                    have h := of_decide_eq_true heavyFrame09Block0410_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0409_size_checked)] at h
                    exact h
                  ·
                    have he : b=410 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0410[255]!<recordKey true heavyFrame09Block0411[0]!
                    have h := of_decide_eq_true heavyFrame09Block0411_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0410_size_checked)] at h
                    exact h
                ·
                  by_cases h411_413 : b<412
                  ·
                    have he : b=411 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0411[255]!<recordKey true heavyFrame09Block0412[0]!
                    have h := of_decide_eq_true heavyFrame09Block0412_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0411_size_checked)] at h
                    exact h
                  ·
                    have he : b=412 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0412[255]!<recordKey true heavyFrame09Block0413[0]!
                    have h := of_decide_eq_true heavyFrame09Block0413_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0412_size_checked)] at h
                    exact h
          ·
            by_cases h413_429 : b<421
            ·
              by_cases h413_421 : b<417
              ·
                by_cases h413_417 : b<415
                ·
                  by_cases h413_415 : b<414
                  ·
                    have he : b=413 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0413[255]!<recordKey true heavyFrame09Block0414[0]!
                    have h := of_decide_eq_true heavyFrame09Block0414_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0413_size_checked)] at h
                    exact h
                  ·
                    have he : b=414 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0414[255]!<recordKey true heavyFrame09Block0415[0]!
                    have h := of_decide_eq_true heavyFrame09Block0415_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0414_size_checked)] at h
                    exact h
                ·
                  by_cases h415_417 : b<416
                  ·
                    have he : b=415 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0415[255]!<recordKey true heavyFrame09Block0416[0]!
                    have h := of_decide_eq_true heavyFrame09Block0416_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0415_size_checked)] at h
                    exact h
                  ·
                    have he : b=416 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0416[255]!<recordKey true heavyFrame09Block0417[0]!
                    have h := of_decide_eq_true heavyFrame09Block0417_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0416_size_checked)] at h
                    exact h
              ·
                by_cases h417_421 : b<419
                ·
                  by_cases h417_419 : b<418
                  ·
                    have he : b=417 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0417[255]!<recordKey true heavyFrame09Block0418[0]!
                    have h := of_decide_eq_true heavyFrame09Block0418_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0417_size_checked)] at h
                    exact h
                  ·
                    have he : b=418 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0418[255]!<recordKey true heavyFrame09Block0419[0]!
                    have h := of_decide_eq_true heavyFrame09Block0419_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0418_size_checked)] at h
                    exact h
                ·
                  by_cases h419_421 : b<420
                  ·
                    have he : b=419 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0419[255]!<recordKey true heavyFrame09Block0420[0]!
                    have h := of_decide_eq_true heavyFrame09Block0420_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0419_size_checked)] at h
                    exact h
                  ·
                    have he : b=420 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0420[255]!<recordKey true heavyFrame09Block0421[0]!
                    have h := of_decide_eq_true heavyFrame09Block0421_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0420_size_checked)] at h
                    exact h
            ·
              by_cases h421_429 : b<425
              ·
                by_cases h421_425 : b<423
                ·
                  by_cases h421_423 : b<422
                  ·
                    have he : b=421 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0421[255]!<recordKey true heavyFrame09Block0422[0]!
                    have h := of_decide_eq_true heavyFrame09Block0422_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0421_size_checked)] at h
                    exact h
                  ·
                    have he : b=422 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0422[255]!<recordKey true heavyFrame09Block0423[0]!
                    have h := of_decide_eq_true heavyFrame09Block0423_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0422_size_checked)] at h
                    exact h
                ·
                  by_cases h423_425 : b<424
                  ·
                    have he : b=423 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0423[255]!<recordKey true heavyFrame09Block0424[0]!
                    have h := of_decide_eq_true heavyFrame09Block0424_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0423_size_checked)] at h
                    exact h
                  ·
                    have he : b=424 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0424[255]!<recordKey true heavyFrame09Block0425[0]!
                    have h := of_decide_eq_true heavyFrame09Block0425_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0424_size_checked)] at h
                    exact h
              ·
                by_cases h425_429 : b<427
                ·
                  by_cases h425_427 : b<426
                  ·
                    have he : b=425 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0425[255]!<recordKey true heavyFrame09Block0426[0]!
                    have h := of_decide_eq_true heavyFrame09Block0426_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0425_size_checked)] at h
                    exact h
                  ·
                    have he : b=426 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0426[255]!<recordKey true heavyFrame09Block0427[0]!
                    have h := of_decide_eq_true heavyFrame09Block0427_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0426_size_checked)] at h
                    exact h
                ·
                  by_cases h427_429 : b<428
                  ·
                    have he : b=427 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0427[255]!<recordKey true heavyFrame09Block0428[0]!
                    have h := of_decide_eq_true heavyFrame09Block0428_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0427_size_checked)] at h
                    exact h
                  ·
                    have he : b=428 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0428[255]!<recordKey true heavyFrame09Block0429[0]!
                    have h := of_decide_eq_true heavyFrame09Block0429_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0428_size_checked)] at h
                    exact h
      ·
        by_cases h429_491 : b<460
        ·
          by_cases h429_460 : b<444
          ·
            by_cases h429_444 : b<436
            ·
              by_cases h429_436 : b<432
              ·
                by_cases h429_432 : b<430
                ·
                  have he : b=429 := by omega
                  subst b
                  change recordKey true heavyFrame09Block0429[255]!<recordKey true heavyFrame09Block0430[0]!
                  have h := of_decide_eq_true heavyFrame09Block0430_boundary_checked
                  rw [(beq_iff_eq.mp heavyFrame09Block0429_size_checked)] at h
                  exact h
                ·
                  by_cases h430_432 : b<431
                  ·
                    have he : b=430 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0430[255]!<recordKey true heavyFrame09Block0431[0]!
                    have h := of_decide_eq_true heavyFrame09Block0431_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0430_size_checked)] at h
                    exact h
                  ·
                    have he : b=431 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0431[255]!<recordKey true heavyFrame09Block0432[0]!
                    have h := of_decide_eq_true heavyFrame09Block0432_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0431_size_checked)] at h
                    exact h
              ·
                by_cases h432_436 : b<434
                ·
                  by_cases h432_434 : b<433
                  ·
                    have he : b=432 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0432[255]!<recordKey true heavyFrame09Block0433[0]!
                    have h := of_decide_eq_true heavyFrame09Block0433_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0432_size_checked)] at h
                    exact h
                  ·
                    have he : b=433 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0433[255]!<recordKey true heavyFrame09Block0434[0]!
                    have h := of_decide_eq_true heavyFrame09Block0434_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0433_size_checked)] at h
                    exact h
                ·
                  by_cases h434_436 : b<435
                  ·
                    have he : b=434 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0434[255]!<recordKey true heavyFrame09Block0435[0]!
                    have h := of_decide_eq_true heavyFrame09Block0435_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0434_size_checked)] at h
                    exact h
                  ·
                    have he : b=435 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0435[255]!<recordKey true heavyFrame09Block0436[0]!
                    have h := of_decide_eq_true heavyFrame09Block0436_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0435_size_checked)] at h
                    exact h
            ·
              by_cases h436_444 : b<440
              ·
                by_cases h436_440 : b<438
                ·
                  by_cases h436_438 : b<437
                  ·
                    have he : b=436 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0436[255]!<recordKey true heavyFrame09Block0437[0]!
                    have h := of_decide_eq_true heavyFrame09Block0437_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0436_size_checked)] at h
                    exact h
                  ·
                    have he : b=437 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0437[255]!<recordKey true heavyFrame09Block0438[0]!
                    have h := of_decide_eq_true heavyFrame09Block0438_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0437_size_checked)] at h
                    exact h
                ·
                  by_cases h438_440 : b<439
                  ·
                    have he : b=438 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0438[255]!<recordKey true heavyFrame09Block0439[0]!
                    have h := of_decide_eq_true heavyFrame09Block0439_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0438_size_checked)] at h
                    exact h
                  ·
                    have he : b=439 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0439[255]!<recordKey true heavyFrame09Block0440[0]!
                    have h := of_decide_eq_true heavyFrame09Block0440_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0439_size_checked)] at h
                    exact h
              ·
                by_cases h440_444 : b<442
                ·
                  by_cases h440_442 : b<441
                  ·
                    have he : b=440 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0440[255]!<recordKey true heavyFrame09Block0441[0]!
                    have h := of_decide_eq_true heavyFrame09Block0441_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0440_size_checked)] at h
                    exact h
                  ·
                    have he : b=441 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0441[255]!<recordKey true heavyFrame09Block0442[0]!
                    have h := of_decide_eq_true heavyFrame09Block0442_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0441_size_checked)] at h
                    exact h
                ·
                  by_cases h442_444 : b<443
                  ·
                    have he : b=442 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0442[255]!<recordKey true heavyFrame09Block0443[0]!
                    have h := of_decide_eq_true heavyFrame09Block0443_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0442_size_checked)] at h
                    exact h
                  ·
                    have he : b=443 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0443[255]!<recordKey true heavyFrame09Block0444[0]!
                    have h := of_decide_eq_true heavyFrame09Block0444_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0443_size_checked)] at h
                    exact h
          ·
            by_cases h444_460 : b<452
            ·
              by_cases h444_452 : b<448
              ·
                by_cases h444_448 : b<446
                ·
                  by_cases h444_446 : b<445
                  ·
                    have he : b=444 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0444[255]!<recordKey true heavyFrame09Block0445[0]!
                    have h := of_decide_eq_true heavyFrame09Block0445_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0444_size_checked)] at h
                    exact h
                  ·
                    have he : b=445 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0445[255]!<recordKey true heavyFrame09Block0446[0]!
                    have h := of_decide_eq_true heavyFrame09Block0446_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0445_size_checked)] at h
                    exact h
                ·
                  by_cases h446_448 : b<447
                  ·
                    have he : b=446 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0446[255]!<recordKey true heavyFrame09Block0447[0]!
                    have h := of_decide_eq_true heavyFrame09Block0447_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0446_size_checked)] at h
                    exact h
                  ·
                    have he : b=447 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0447[255]!<recordKey true heavyFrame09Block0448[0]!
                    have h := of_decide_eq_true heavyFrame09Block0448_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0447_size_checked)] at h
                    exact h
              ·
                by_cases h448_452 : b<450
                ·
                  by_cases h448_450 : b<449
                  ·
                    have he : b=448 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0448[255]!<recordKey true heavyFrame09Block0449[0]!
                    have h := of_decide_eq_true heavyFrame09Block0449_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0448_size_checked)] at h
                    exact h
                  ·
                    have he : b=449 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0449[255]!<recordKey true heavyFrame09Block0450[0]!
                    have h := of_decide_eq_true heavyFrame09Block0450_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0449_size_checked)] at h
                    exact h
                ·
                  by_cases h450_452 : b<451
                  ·
                    have he : b=450 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0450[255]!<recordKey true heavyFrame09Block0451[0]!
                    have h := of_decide_eq_true heavyFrame09Block0451_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0450_size_checked)] at h
                    exact h
                  ·
                    have he : b=451 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0451[255]!<recordKey true heavyFrame09Block0452[0]!
                    have h := of_decide_eq_true heavyFrame09Block0452_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0451_size_checked)] at h
                    exact h
            ·
              by_cases h452_460 : b<456
              ·
                by_cases h452_456 : b<454
                ·
                  by_cases h452_454 : b<453
                  ·
                    have he : b=452 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0452[255]!<recordKey true heavyFrame09Block0453[0]!
                    have h := of_decide_eq_true heavyFrame09Block0453_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0452_size_checked)] at h
                    exact h
                  ·
                    have he : b=453 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0453[255]!<recordKey true heavyFrame09Block0454[0]!
                    have h := of_decide_eq_true heavyFrame09Block0454_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0453_size_checked)] at h
                    exact h
                ·
                  by_cases h454_456 : b<455
                  ·
                    have he : b=454 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0454[255]!<recordKey true heavyFrame09Block0455[0]!
                    have h := of_decide_eq_true heavyFrame09Block0455_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0454_size_checked)] at h
                    exact h
                  ·
                    have he : b=455 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0455[255]!<recordKey true heavyFrame09Block0456[0]!
                    have h := of_decide_eq_true heavyFrame09Block0456_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0455_size_checked)] at h
                    exact h
              ·
                by_cases h456_460 : b<458
                ·
                  by_cases h456_458 : b<457
                  ·
                    have he : b=456 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0456[255]!<recordKey true heavyFrame09Block0457[0]!
                    have h := of_decide_eq_true heavyFrame09Block0457_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0456_size_checked)] at h
                    exact h
                  ·
                    have he : b=457 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0457[255]!<recordKey true heavyFrame09Block0458[0]!
                    have h := of_decide_eq_true heavyFrame09Block0458_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0457_size_checked)] at h
                    exact h
                ·
                  by_cases h458_460 : b<459
                  ·
                    have he : b=458 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0458[255]!<recordKey true heavyFrame09Block0459[0]!
                    have h := of_decide_eq_true heavyFrame09Block0459_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0458_size_checked)] at h
                    exact h
                  ·
                    have he : b=459 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0459[255]!<recordKey true heavyFrame09Block0460[0]!
                    have h := of_decide_eq_true heavyFrame09Block0460_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0459_size_checked)] at h
                    exact h
        ·
          by_cases h460_491 : b<475
          ·
            by_cases h460_475 : b<467
            ·
              by_cases h460_467 : b<463
              ·
                by_cases h460_463 : b<461
                ·
                  have he : b=460 := by omega
                  subst b
                  change recordKey true heavyFrame09Block0460[255]!<recordKey true heavyFrame09Block0461[0]!
                  have h := of_decide_eq_true heavyFrame09Block0461_boundary_checked
                  rw [(beq_iff_eq.mp heavyFrame09Block0460_size_checked)] at h
                  exact h
                ·
                  by_cases h461_463 : b<462
                  ·
                    have he : b=461 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0461[255]!<recordKey true heavyFrame09Block0462[0]!
                    have h := of_decide_eq_true heavyFrame09Block0462_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0461_size_checked)] at h
                    exact h
                  ·
                    have he : b=462 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0462[255]!<recordKey true heavyFrame09Block0463[0]!
                    have h := of_decide_eq_true heavyFrame09Block0463_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0462_size_checked)] at h
                    exact h
              ·
                by_cases h463_467 : b<465
                ·
                  by_cases h463_465 : b<464
                  ·
                    have he : b=463 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0463[255]!<recordKey true heavyFrame09Block0464[0]!
                    have h := of_decide_eq_true heavyFrame09Block0464_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0463_size_checked)] at h
                    exact h
                  ·
                    have he : b=464 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0464[255]!<recordKey true heavyFrame09Block0465[0]!
                    have h := of_decide_eq_true heavyFrame09Block0465_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0464_size_checked)] at h
                    exact h
                ·
                  by_cases h465_467 : b<466
                  ·
                    have he : b=465 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0465[255]!<recordKey true heavyFrame09Block0466[0]!
                    have h := of_decide_eq_true heavyFrame09Block0466_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0465_size_checked)] at h
                    exact h
                  ·
                    have he : b=466 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0466[255]!<recordKey true heavyFrame09Block0467[0]!
                    have h := of_decide_eq_true heavyFrame09Block0467_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0466_size_checked)] at h
                    exact h
            ·
              by_cases h467_475 : b<471
              ·
                by_cases h467_471 : b<469
                ·
                  by_cases h467_469 : b<468
                  ·
                    have he : b=467 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0467[255]!<recordKey true heavyFrame09Block0468[0]!
                    have h := of_decide_eq_true heavyFrame09Block0468_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0467_size_checked)] at h
                    exact h
                  ·
                    have he : b=468 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0468[255]!<recordKey true heavyFrame09Block0469[0]!
                    have h := of_decide_eq_true heavyFrame09Block0469_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0468_size_checked)] at h
                    exact h
                ·
                  by_cases h469_471 : b<470
                  ·
                    have he : b=469 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0469[255]!<recordKey true heavyFrame09Block0470[0]!
                    have h := of_decide_eq_true heavyFrame09Block0470_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0469_size_checked)] at h
                    exact h
                  ·
                    have he : b=470 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0470[255]!<recordKey true heavyFrame09Block0471[0]!
                    have h := of_decide_eq_true heavyFrame09Block0471_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0470_size_checked)] at h
                    exact h
              ·
                by_cases h471_475 : b<473
                ·
                  by_cases h471_473 : b<472
                  ·
                    have he : b=471 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0471[255]!<recordKey true heavyFrame09Block0472[0]!
                    have h := of_decide_eq_true heavyFrame09Block0472_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0471_size_checked)] at h
                    exact h
                  ·
                    have he : b=472 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0472[255]!<recordKey true heavyFrame09Block0473[0]!
                    have h := of_decide_eq_true heavyFrame09Block0473_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0472_size_checked)] at h
                    exact h
                ·
                  by_cases h473_475 : b<474
                  ·
                    have he : b=473 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0473[255]!<recordKey true heavyFrame09Block0474[0]!
                    have h := of_decide_eq_true heavyFrame09Block0474_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0473_size_checked)] at h
                    exact h
                  ·
                    have he : b=474 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0474[255]!<recordKey true heavyFrame09Block0475[0]!
                    have h := of_decide_eq_true heavyFrame09Block0475_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0474_size_checked)] at h
                    exact h
          ·
            by_cases h475_491 : b<483
            ·
              by_cases h475_483 : b<479
              ·
                by_cases h475_479 : b<477
                ·
                  by_cases h475_477 : b<476
                  ·
                    have he : b=475 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0475[255]!<recordKey true heavyFrame09Block0476[0]!
                    have h := of_decide_eq_true heavyFrame09Block0476_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0475_size_checked)] at h
                    exact h
                  ·
                    have he : b=476 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0476[255]!<recordKey true heavyFrame09Block0477[0]!
                    have h := of_decide_eq_true heavyFrame09Block0477_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0476_size_checked)] at h
                    exact h
                ·
                  by_cases h477_479 : b<478
                  ·
                    have he : b=477 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0477[255]!<recordKey true heavyFrame09Block0478[0]!
                    have h := of_decide_eq_true heavyFrame09Block0478_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0477_size_checked)] at h
                    exact h
                  ·
                    have he : b=478 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0478[255]!<recordKey true heavyFrame09Block0479[0]!
                    have h := of_decide_eq_true heavyFrame09Block0479_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0478_size_checked)] at h
                    exact h
              ·
                by_cases h479_483 : b<481
                ·
                  by_cases h479_481 : b<480
                  ·
                    have he : b=479 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0479[255]!<recordKey true heavyFrame09Block0480[0]!
                    have h := of_decide_eq_true heavyFrame09Block0480_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0479_size_checked)] at h
                    exact h
                  ·
                    have he : b=480 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0480[255]!<recordKey true heavyFrame09Block0481[0]!
                    have h := of_decide_eq_true heavyFrame09Block0481_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0480_size_checked)] at h
                    exact h
                ·
                  by_cases h481_483 : b<482
                  ·
                    have he : b=481 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0481[255]!<recordKey true heavyFrame09Block0482[0]!
                    have h := of_decide_eq_true heavyFrame09Block0482_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0481_size_checked)] at h
                    exact h
                  ·
                    have he : b=482 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0482[255]!<recordKey true heavyFrame09Block0483[0]!
                    have h := of_decide_eq_true heavyFrame09Block0483_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0482_size_checked)] at h
                    exact h
            ·
              by_cases h483_491 : b<487
              ·
                by_cases h483_487 : b<485
                ·
                  by_cases h483_485 : b<484
                  ·
                    have he : b=483 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0483[255]!<recordKey true heavyFrame09Block0484[0]!
                    have h := of_decide_eq_true heavyFrame09Block0484_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0483_size_checked)] at h
                    exact h
                  ·
                    have he : b=484 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0484[255]!<recordKey true heavyFrame09Block0485[0]!
                    have h := of_decide_eq_true heavyFrame09Block0485_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0484_size_checked)] at h
                    exact h
                ·
                  by_cases h485_487 : b<486
                  ·
                    have he : b=485 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0485[255]!<recordKey true heavyFrame09Block0486[0]!
                    have h := of_decide_eq_true heavyFrame09Block0486_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0485_size_checked)] at h
                    exact h
                  ·
                    have he : b=486 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0486[255]!<recordKey true heavyFrame09Block0487[0]!
                    have h := of_decide_eq_true heavyFrame09Block0487_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0486_size_checked)] at h
                    exact h
              ·
                by_cases h487_491 : b<489
                ·
                  by_cases h487_489 : b<488
                  ·
                    have he : b=487 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0487[255]!<recordKey true heavyFrame09Block0488[0]!
                    have h := of_decide_eq_true heavyFrame09Block0488_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0487_size_checked)] at h
                    exact h
                  ·
                    have he : b=488 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0488[255]!<recordKey true heavyFrame09Block0489[0]!
                    have h := of_decide_eq_true heavyFrame09Block0489_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0488_size_checked)] at h
                    exact h
                ·
                  by_cases h489_491 : b<490
                  ·
                    have he : b=489 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0489[255]!<recordKey true heavyFrame09Block0490[0]!
                    have h := of_decide_eq_true heavyFrame09Block0490_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0489_size_checked)] at h
                    exact h
                  ·
                    have he : b=490 := by omega
                    subst b
                    change recordKey true heavyFrame09Block0490[255]!<recordKey true heavyFrame09Block0491[0]!
                    have h := of_decide_eq_true heavyFrame09Block0491_boundary_checked
                    rw [(beq_iff_eq.mp heavyFrame09Block0490_size_checked)] at h
                    exact h

theorem frame09_stream : FiniteCertificateBlocks.CheckedStream 125860 heavyFrame09Block (recordCheck true 4) (recordKey true) := by
  refine ⟨frame09_blocks_size,?_,?_,frame09_blocks_boundary⟩
  · intro b i hi
    exact block_records_sound _ _ _ (frame09_blocks_checked b) i hi
  · intro b i hi
    exact block_adjacent_sound _ _ _ (frame09_blocks_checked b) i hi

theorem frame09_accepted : AcceptedFrame true 4 125860 (fun i => FiniteCertificateBlocks.get heavyFrame09Block i.val) := by
  apply accepted_frame_of_stream _ _ _ _ frame09_stream
  decide +kernel

#print axioms frame09_stream
#print axioms frame09_accepted

end TanukiP62.HeavyShapeCover.CertificateData
