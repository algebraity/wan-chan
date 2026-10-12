import P_6_2.heavy_syndrome_shape_cover.StreamChecks
import P_6_2.heavy_syndrome_shape_cover.Frame04
import P_6_2.heavy_syndrome_shape_cover.Frame04Part000Acceptance
import P_6_2.heavy_syndrome_shape_cover.Frame04Part001Acceptance
import P_6_2.heavy_syndrome_shape_cover.Frame04Part002Acceptance
import P_6_2.heavy_syndrome_shape_cover.Frame04Part003Acceptance

namespace TanukiP62.HeavyShapeCover.CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem frame04_blocks_checked (b : Nat) : blockCheck false 4 (heavyFrame04Block b)=true := by
  by_cases hb : b<123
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
                change blockCheck false 4 heavyFrame04Block0000=true
                exact heavyFrame04Block0000_checked
              ·
                by_cases h1_3 : b<2
                ·
                  have he : b=1 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0001=true
                  exact heavyFrame04Block0001_checked
                ·
                  have he : b=2 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0002=true
                  exact heavyFrame04Block0002_checked
            ·
              by_cases h3_7 : b<5
              ·
                by_cases h3_5 : b<4
                ·
                  have he : b=3 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0003=true
                  exact heavyFrame04Block0003_checked
                ·
                  have he : b=4 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0004=true
                  exact heavyFrame04Block0004_checked
              ·
                by_cases h5_7 : b<6
                ·
                  have he : b=5 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0005=true
                  exact heavyFrame04Block0005_checked
                ·
                  have he : b=6 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0006=true
                  exact heavyFrame04Block0006_checked
          ·
            by_cases h7_15 : b<11
            ·
              by_cases h7_11 : b<9
              ·
                by_cases h7_9 : b<8
                ·
                  have he : b=7 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0007=true
                  exact heavyFrame04Block0007_checked
                ·
                  have he : b=8 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0008=true
                  exact heavyFrame04Block0008_checked
              ·
                by_cases h9_11 : b<10
                ·
                  have he : b=9 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0009=true
                  exact heavyFrame04Block0009_checked
                ·
                  have he : b=10 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0010=true
                  exact heavyFrame04Block0010_checked
            ·
              by_cases h11_15 : b<13
              ·
                by_cases h11_13 : b<12
                ·
                  have he : b=11 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0011=true
                  exact heavyFrame04Block0011_checked
                ·
                  have he : b=12 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0012=true
                  exact heavyFrame04Block0012_checked
              ·
                by_cases h13_15 : b<14
                ·
                  have he : b=13 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0013=true
                  exact heavyFrame04Block0013_checked
                ·
                  have he : b=14 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0014=true
                  exact heavyFrame04Block0014_checked
        ·
          by_cases h15_30 : b<22
          ·
            by_cases h15_22 : b<18
            ·
              by_cases h15_18 : b<16
              ·
                have he : b=15 := by omega
                subst b
                change blockCheck false 4 heavyFrame04Block0015=true
                exact heavyFrame04Block0015_checked
              ·
                by_cases h16_18 : b<17
                ·
                  have he : b=16 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0016=true
                  exact heavyFrame04Block0016_checked
                ·
                  have he : b=17 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0017=true
                  exact heavyFrame04Block0017_checked
            ·
              by_cases h18_22 : b<20
              ·
                by_cases h18_20 : b<19
                ·
                  have he : b=18 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0018=true
                  exact heavyFrame04Block0018_checked
                ·
                  have he : b=19 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0019=true
                  exact heavyFrame04Block0019_checked
              ·
                by_cases h20_22 : b<21
                ·
                  have he : b=20 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0020=true
                  exact heavyFrame04Block0020_checked
                ·
                  have he : b=21 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0021=true
                  exact heavyFrame04Block0021_checked
          ·
            by_cases h22_30 : b<26
            ·
              by_cases h22_26 : b<24
              ·
                by_cases h22_24 : b<23
                ·
                  have he : b=22 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0022=true
                  exact heavyFrame04Block0022_checked
                ·
                  have he : b=23 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0023=true
                  exact heavyFrame04Block0023_checked
              ·
                by_cases h24_26 : b<25
                ·
                  have he : b=24 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0024=true
                  exact heavyFrame04Block0024_checked
                ·
                  have he : b=25 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0025=true
                  exact heavyFrame04Block0025_checked
            ·
              by_cases h26_30 : b<28
              ·
                by_cases h26_28 : b<27
                ·
                  have he : b=26 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0026=true
                  exact heavyFrame04Block0026_checked
                ·
                  have he : b=27 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0027=true
                  exact heavyFrame04Block0027_checked
              ·
                by_cases h28_30 : b<29
                ·
                  have he : b=28 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0028=true
                  exact heavyFrame04Block0028_checked
                ·
                  have he : b=29 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0029=true
                  exact heavyFrame04Block0029_checked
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
                change blockCheck false 4 heavyFrame04Block0030=true
                exact heavyFrame04Block0030_checked
              ·
                by_cases h31_33 : b<32
                ·
                  have he : b=31 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0031=true
                  exact heavyFrame04Block0031_checked
                ·
                  have he : b=32 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0032=true
                  exact heavyFrame04Block0032_checked
            ·
              by_cases h33_37 : b<35
              ·
                by_cases h33_35 : b<34
                ·
                  have he : b=33 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0033=true
                  exact heavyFrame04Block0033_checked
                ·
                  have he : b=34 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0034=true
                  exact heavyFrame04Block0034_checked
              ·
                by_cases h35_37 : b<36
                ·
                  have he : b=35 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0035=true
                  exact heavyFrame04Block0035_checked
                ·
                  have he : b=36 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0036=true
                  exact heavyFrame04Block0036_checked
          ·
            by_cases h37_45 : b<41
            ·
              by_cases h37_41 : b<39
              ·
                by_cases h37_39 : b<38
                ·
                  have he : b=37 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0037=true
                  exact heavyFrame04Block0037_checked
                ·
                  have he : b=38 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0038=true
                  exact heavyFrame04Block0038_checked
              ·
                by_cases h39_41 : b<40
                ·
                  have he : b=39 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0039=true
                  exact heavyFrame04Block0039_checked
                ·
                  have he : b=40 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0040=true
                  exact heavyFrame04Block0040_checked
            ·
              by_cases h41_45 : b<43
              ·
                by_cases h41_43 : b<42
                ·
                  have he : b=41 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0041=true
                  exact heavyFrame04Block0041_checked
                ·
                  have he : b=42 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0042=true
                  exact heavyFrame04Block0042_checked
              ·
                by_cases h43_45 : b<44
                ·
                  have he : b=43 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0043=true
                  exact heavyFrame04Block0043_checked
                ·
                  have he : b=44 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0044=true
                  exact heavyFrame04Block0044_checked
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
                  change blockCheck false 4 heavyFrame04Block0045=true
                  exact heavyFrame04Block0045_checked
                ·
                  have he : b=46 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0046=true
                  exact heavyFrame04Block0046_checked
              ·
                by_cases h47_49 : b<48
                ·
                  have he : b=47 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0047=true
                  exact heavyFrame04Block0047_checked
                ·
                  have he : b=48 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0048=true
                  exact heavyFrame04Block0048_checked
            ·
              by_cases h49_53 : b<51
              ·
                by_cases h49_51 : b<50
                ·
                  have he : b=49 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0049=true
                  exact heavyFrame04Block0049_checked
                ·
                  have he : b=50 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0050=true
                  exact heavyFrame04Block0050_checked
              ·
                by_cases h51_53 : b<52
                ·
                  have he : b=51 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0051=true
                  exact heavyFrame04Block0051_checked
                ·
                  have he : b=52 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0052=true
                  exact heavyFrame04Block0052_checked
          ·
            by_cases h53_61 : b<57
            ·
              by_cases h53_57 : b<55
              ·
                by_cases h53_55 : b<54
                ·
                  have he : b=53 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0053=true
                  exact heavyFrame04Block0053_checked
                ·
                  have he : b=54 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0054=true
                  exact heavyFrame04Block0054_checked
              ·
                by_cases h55_57 : b<56
                ·
                  have he : b=55 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0055=true
                  exact heavyFrame04Block0055_checked
                ·
                  have he : b=56 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0056=true
                  exact heavyFrame04Block0056_checked
            ·
              by_cases h57_61 : b<59
              ·
                by_cases h57_59 : b<58
                ·
                  have he : b=57 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0057=true
                  exact heavyFrame04Block0057_checked
                ·
                  have he : b=58 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0058=true
                  exact heavyFrame04Block0058_checked
              ·
                by_cases h59_61 : b<60
                ·
                  have he : b=59 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0059=true
                  exact heavyFrame04Block0059_checked
                ·
                  have he : b=60 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0060=true
                  exact heavyFrame04Block0060_checked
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
                change blockCheck false 4 heavyFrame04Block0061=true
                exact heavyFrame04Block0061_checked
              ·
                by_cases h62_64 : b<63
                ·
                  have he : b=62 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0062=true
                  exact heavyFrame04Block0062_checked
                ·
                  have he : b=63 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0063=true
                  exact heavyFrame04Block0063_checked
            ·
              by_cases h64_68 : b<66
              ·
                by_cases h64_66 : b<65
                ·
                  have he : b=64 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0064=true
                  exact heavyFrame04Block0064_checked
                ·
                  have he : b=65 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0065=true
                  exact heavyFrame04Block0065_checked
              ·
                by_cases h66_68 : b<67
                ·
                  have he : b=66 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0066=true
                  exact heavyFrame04Block0066_checked
                ·
                  have he : b=67 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0067=true
                  exact heavyFrame04Block0067_checked
          ·
            by_cases h68_76 : b<72
            ·
              by_cases h68_72 : b<70
              ·
                by_cases h68_70 : b<69
                ·
                  have he : b=68 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0068=true
                  exact heavyFrame04Block0068_checked
                ·
                  have he : b=69 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0069=true
                  exact heavyFrame04Block0069_checked
              ·
                by_cases h70_72 : b<71
                ·
                  have he : b=70 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0070=true
                  exact heavyFrame04Block0070_checked
                ·
                  have he : b=71 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0071=true
                  exact heavyFrame04Block0071_checked
            ·
              by_cases h72_76 : b<74
              ·
                by_cases h72_74 : b<73
                ·
                  have he : b=72 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0072=true
                  exact heavyFrame04Block0072_checked
                ·
                  have he : b=73 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0073=true
                  exact heavyFrame04Block0073_checked
              ·
                by_cases h74_76 : b<75
                ·
                  have he : b=74 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0074=true
                  exact heavyFrame04Block0074_checked
                ·
                  have he : b=75 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0075=true
                  exact heavyFrame04Block0075_checked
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
                  change blockCheck false 4 heavyFrame04Block0076=true
                  exact heavyFrame04Block0076_checked
                ·
                  have he : b=77 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0077=true
                  exact heavyFrame04Block0077_checked
              ·
                by_cases h78_80 : b<79
                ·
                  have he : b=78 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0078=true
                  exact heavyFrame04Block0078_checked
                ·
                  have he : b=79 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0079=true
                  exact heavyFrame04Block0079_checked
            ·
              by_cases h80_84 : b<82
              ·
                by_cases h80_82 : b<81
                ·
                  have he : b=80 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0080=true
                  exact heavyFrame04Block0080_checked
                ·
                  have he : b=81 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0081=true
                  exact heavyFrame04Block0081_checked
              ·
                by_cases h82_84 : b<83
                ·
                  have he : b=82 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0082=true
                  exact heavyFrame04Block0082_checked
                ·
                  have he : b=83 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0083=true
                  exact heavyFrame04Block0083_checked
          ·
            by_cases h84_92 : b<88
            ·
              by_cases h84_88 : b<86
              ·
                by_cases h84_86 : b<85
                ·
                  have he : b=84 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0084=true
                  exact heavyFrame04Block0084_checked
                ·
                  have he : b=85 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0085=true
                  exact heavyFrame04Block0085_checked
              ·
                by_cases h86_88 : b<87
                ·
                  have he : b=86 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0086=true
                  exact heavyFrame04Block0086_checked
                ·
                  have he : b=87 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0087=true
                  exact heavyFrame04Block0087_checked
            ·
              by_cases h88_92 : b<90
              ·
                by_cases h88_90 : b<89
                ·
                  have he : b=88 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0088=true
                  exact heavyFrame04Block0088_checked
                ·
                  have he : b=89 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0089=true
                  exact heavyFrame04Block0089_checked
              ·
                by_cases h90_92 : b<91
                ·
                  have he : b=90 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0090=true
                  exact heavyFrame04Block0090_checked
                ·
                  have he : b=91 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0091=true
                  exact heavyFrame04Block0091_checked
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
                change blockCheck false 4 heavyFrame04Block0092=true
                exact heavyFrame04Block0092_checked
              ·
                by_cases h93_95 : b<94
                ·
                  have he : b=93 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0093=true
                  exact heavyFrame04Block0093_checked
                ·
                  have he : b=94 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0094=true
                  exact heavyFrame04Block0094_checked
            ·
              by_cases h95_99 : b<97
              ·
                by_cases h95_97 : b<96
                ·
                  have he : b=95 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0095=true
                  exact heavyFrame04Block0095_checked
                ·
                  have he : b=96 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0096=true
                  exact heavyFrame04Block0096_checked
              ·
                by_cases h97_99 : b<98
                ·
                  have he : b=97 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0097=true
                  exact heavyFrame04Block0097_checked
                ·
                  have he : b=98 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0098=true
                  exact heavyFrame04Block0098_checked
          ·
            by_cases h99_107 : b<103
            ·
              by_cases h99_103 : b<101
              ·
                by_cases h99_101 : b<100
                ·
                  have he : b=99 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0099=true
                  exact heavyFrame04Block0099_checked
                ·
                  have he : b=100 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0100=true
                  exact heavyFrame04Block0100_checked
              ·
                by_cases h101_103 : b<102
                ·
                  have he : b=101 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0101=true
                  exact heavyFrame04Block0101_checked
                ·
                  have he : b=102 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0102=true
                  exact heavyFrame04Block0102_checked
            ·
              by_cases h103_107 : b<105
              ·
                by_cases h103_105 : b<104
                ·
                  have he : b=103 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0103=true
                  exact heavyFrame04Block0103_checked
                ·
                  have he : b=104 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0104=true
                  exact heavyFrame04Block0104_checked
              ·
                by_cases h105_107 : b<106
                ·
                  have he : b=105 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0105=true
                  exact heavyFrame04Block0105_checked
                ·
                  have he : b=106 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0106=true
                  exact heavyFrame04Block0106_checked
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
                  change blockCheck false 4 heavyFrame04Block0107=true
                  exact heavyFrame04Block0107_checked
                ·
                  have he : b=108 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0108=true
                  exact heavyFrame04Block0108_checked
              ·
                by_cases h109_111 : b<110
                ·
                  have he : b=109 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0109=true
                  exact heavyFrame04Block0109_checked
                ·
                  have he : b=110 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0110=true
                  exact heavyFrame04Block0110_checked
            ·
              by_cases h111_115 : b<113
              ·
                by_cases h111_113 : b<112
                ·
                  have he : b=111 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0111=true
                  exact heavyFrame04Block0111_checked
                ·
                  have he : b=112 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0112=true
                  exact heavyFrame04Block0112_checked
              ·
                by_cases h113_115 : b<114
                ·
                  have he : b=113 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0113=true
                  exact heavyFrame04Block0113_checked
                ·
                  have he : b=114 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0114=true
                  exact heavyFrame04Block0114_checked
          ·
            by_cases h115_123 : b<119
            ·
              by_cases h115_119 : b<117
              ·
                by_cases h115_117 : b<116
                ·
                  have he : b=115 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0115=true
                  exact heavyFrame04Block0115_checked
                ·
                  have he : b=116 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0116=true
                  exact heavyFrame04Block0116_checked
              ·
                by_cases h117_119 : b<118
                ·
                  have he : b=117 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0117=true
                  exact heavyFrame04Block0117_checked
                ·
                  have he : b=118 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0118=true
                  exact heavyFrame04Block0118_checked
            ·
              by_cases h119_123 : b<121
              ·
                by_cases h119_121 : b<120
                ·
                  have he : b=119 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0119=true
                  exact heavyFrame04Block0119_checked
                ·
                  have he : b=120 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0120=true
                  exact heavyFrame04Block0120_checked
              ·
                by_cases h121_123 : b<122
                ·
                  have he : b=121 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0121=true
                  exact heavyFrame04Block0121_checked
                ·
                  have he : b=122 := by omega
                  subst b
                  change blockCheck false 4 heavyFrame04Block0122=true
                  exact heavyFrame04Block0122_checked
  ·
    rw [heavyFrame04Block,if_neg hb]
    rfl

theorem frame04_blocks_size (b : Nat) (hb : 256*b<31465) : (heavyFrame04Block b).size=min 256 (31465-256*b) := by
  have bound : b<123 := by omega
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
              change heavyFrame04Block0000.size=256
              exact (beq_iff_eq.mp heavyFrame04Block0000_size_checked)
            ·
              by_cases h1_3 : b<2
              ·
                have he : b=1 := by omega
                subst b
                change heavyFrame04Block0001.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0001_size_checked)
              ·
                have he : b=2 := by omega
                subst b
                change heavyFrame04Block0002.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0002_size_checked)
          ·
            by_cases h3_7 : b<5
            ·
              by_cases h3_5 : b<4
              ·
                have he : b=3 := by omega
                subst b
                change heavyFrame04Block0003.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0003_size_checked)
              ·
                have he : b=4 := by omega
                subst b
                change heavyFrame04Block0004.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0004_size_checked)
            ·
              by_cases h5_7 : b<6
              ·
                have he : b=5 := by omega
                subst b
                change heavyFrame04Block0005.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0005_size_checked)
              ·
                have he : b=6 := by omega
                subst b
                change heavyFrame04Block0006.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0006_size_checked)
        ·
          by_cases h7_15 : b<11
          ·
            by_cases h7_11 : b<9
            ·
              by_cases h7_9 : b<8
              ·
                have he : b=7 := by omega
                subst b
                change heavyFrame04Block0007.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0007_size_checked)
              ·
                have he : b=8 := by omega
                subst b
                change heavyFrame04Block0008.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0008_size_checked)
            ·
              by_cases h9_11 : b<10
              ·
                have he : b=9 := by omega
                subst b
                change heavyFrame04Block0009.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0009_size_checked)
              ·
                have he : b=10 := by omega
                subst b
                change heavyFrame04Block0010.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0010_size_checked)
          ·
            by_cases h11_15 : b<13
            ·
              by_cases h11_13 : b<12
              ·
                have he : b=11 := by omega
                subst b
                change heavyFrame04Block0011.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0011_size_checked)
              ·
                have he : b=12 := by omega
                subst b
                change heavyFrame04Block0012.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0012_size_checked)
            ·
              by_cases h13_15 : b<14
              ·
                have he : b=13 := by omega
                subst b
                change heavyFrame04Block0013.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0013_size_checked)
              ·
                have he : b=14 := by omega
                subst b
                change heavyFrame04Block0014.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0014_size_checked)
      ·
        by_cases h15_30 : b<22
        ·
          by_cases h15_22 : b<18
          ·
            by_cases h15_18 : b<16
            ·
              have he : b=15 := by omega
              subst b
              change heavyFrame04Block0015.size=256
              exact (beq_iff_eq.mp heavyFrame04Block0015_size_checked)
            ·
              by_cases h16_18 : b<17
              ·
                have he : b=16 := by omega
                subst b
                change heavyFrame04Block0016.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0016_size_checked)
              ·
                have he : b=17 := by omega
                subst b
                change heavyFrame04Block0017.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0017_size_checked)
          ·
            by_cases h18_22 : b<20
            ·
              by_cases h18_20 : b<19
              ·
                have he : b=18 := by omega
                subst b
                change heavyFrame04Block0018.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0018_size_checked)
              ·
                have he : b=19 := by omega
                subst b
                change heavyFrame04Block0019.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0019_size_checked)
            ·
              by_cases h20_22 : b<21
              ·
                have he : b=20 := by omega
                subst b
                change heavyFrame04Block0020.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0020_size_checked)
              ·
                have he : b=21 := by omega
                subst b
                change heavyFrame04Block0021.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0021_size_checked)
        ·
          by_cases h22_30 : b<26
          ·
            by_cases h22_26 : b<24
            ·
              by_cases h22_24 : b<23
              ·
                have he : b=22 := by omega
                subst b
                change heavyFrame04Block0022.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0022_size_checked)
              ·
                have he : b=23 := by omega
                subst b
                change heavyFrame04Block0023.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0023_size_checked)
            ·
              by_cases h24_26 : b<25
              ·
                have he : b=24 := by omega
                subst b
                change heavyFrame04Block0024.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0024_size_checked)
              ·
                have he : b=25 := by omega
                subst b
                change heavyFrame04Block0025.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0025_size_checked)
          ·
            by_cases h26_30 : b<28
            ·
              by_cases h26_28 : b<27
              ·
                have he : b=26 := by omega
                subst b
                change heavyFrame04Block0026.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0026_size_checked)
              ·
                have he : b=27 := by omega
                subst b
                change heavyFrame04Block0027.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0027_size_checked)
            ·
              by_cases h28_30 : b<29
              ·
                have he : b=28 := by omega
                subst b
                change heavyFrame04Block0028.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0028_size_checked)
              ·
                have he : b=29 := by omega
                subst b
                change heavyFrame04Block0029.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0029_size_checked)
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
              change heavyFrame04Block0030.size=256
              exact (beq_iff_eq.mp heavyFrame04Block0030_size_checked)
            ·
              by_cases h31_33 : b<32
              ·
                have he : b=31 := by omega
                subst b
                change heavyFrame04Block0031.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0031_size_checked)
              ·
                have he : b=32 := by omega
                subst b
                change heavyFrame04Block0032.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0032_size_checked)
          ·
            by_cases h33_37 : b<35
            ·
              by_cases h33_35 : b<34
              ·
                have he : b=33 := by omega
                subst b
                change heavyFrame04Block0033.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0033_size_checked)
              ·
                have he : b=34 := by omega
                subst b
                change heavyFrame04Block0034.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0034_size_checked)
            ·
              by_cases h35_37 : b<36
              ·
                have he : b=35 := by omega
                subst b
                change heavyFrame04Block0035.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0035_size_checked)
              ·
                have he : b=36 := by omega
                subst b
                change heavyFrame04Block0036.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0036_size_checked)
        ·
          by_cases h37_45 : b<41
          ·
            by_cases h37_41 : b<39
            ·
              by_cases h37_39 : b<38
              ·
                have he : b=37 := by omega
                subst b
                change heavyFrame04Block0037.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0037_size_checked)
              ·
                have he : b=38 := by omega
                subst b
                change heavyFrame04Block0038.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0038_size_checked)
            ·
              by_cases h39_41 : b<40
              ·
                have he : b=39 := by omega
                subst b
                change heavyFrame04Block0039.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0039_size_checked)
              ·
                have he : b=40 := by omega
                subst b
                change heavyFrame04Block0040.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0040_size_checked)
          ·
            by_cases h41_45 : b<43
            ·
              by_cases h41_43 : b<42
              ·
                have he : b=41 := by omega
                subst b
                change heavyFrame04Block0041.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0041_size_checked)
              ·
                have he : b=42 := by omega
                subst b
                change heavyFrame04Block0042.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0042_size_checked)
            ·
              by_cases h43_45 : b<44
              ·
                have he : b=43 := by omega
                subst b
                change heavyFrame04Block0043.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0043_size_checked)
              ·
                have he : b=44 := by omega
                subst b
                change heavyFrame04Block0044.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0044_size_checked)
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
                change heavyFrame04Block0045.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0045_size_checked)
              ·
                have he : b=46 := by omega
                subst b
                change heavyFrame04Block0046.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0046_size_checked)
            ·
              by_cases h47_49 : b<48
              ·
                have he : b=47 := by omega
                subst b
                change heavyFrame04Block0047.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0047_size_checked)
              ·
                have he : b=48 := by omega
                subst b
                change heavyFrame04Block0048.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0048_size_checked)
          ·
            by_cases h49_53 : b<51
            ·
              by_cases h49_51 : b<50
              ·
                have he : b=49 := by omega
                subst b
                change heavyFrame04Block0049.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0049_size_checked)
              ·
                have he : b=50 := by omega
                subst b
                change heavyFrame04Block0050.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0050_size_checked)
            ·
              by_cases h51_53 : b<52
              ·
                have he : b=51 := by omega
                subst b
                change heavyFrame04Block0051.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0051_size_checked)
              ·
                have he : b=52 := by omega
                subst b
                change heavyFrame04Block0052.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0052_size_checked)
        ·
          by_cases h53_61 : b<57
          ·
            by_cases h53_57 : b<55
            ·
              by_cases h53_55 : b<54
              ·
                have he : b=53 := by omega
                subst b
                change heavyFrame04Block0053.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0053_size_checked)
              ·
                have he : b=54 := by omega
                subst b
                change heavyFrame04Block0054.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0054_size_checked)
            ·
              by_cases h55_57 : b<56
              ·
                have he : b=55 := by omega
                subst b
                change heavyFrame04Block0055.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0055_size_checked)
              ·
                have he : b=56 := by omega
                subst b
                change heavyFrame04Block0056.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0056_size_checked)
          ·
            by_cases h57_61 : b<59
            ·
              by_cases h57_59 : b<58
              ·
                have he : b=57 := by omega
                subst b
                change heavyFrame04Block0057.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0057_size_checked)
              ·
                have he : b=58 := by omega
                subst b
                change heavyFrame04Block0058.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0058_size_checked)
            ·
              by_cases h59_61 : b<60
              ·
                have he : b=59 := by omega
                subst b
                change heavyFrame04Block0059.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0059_size_checked)
              ·
                have he : b=60 := by omega
                subst b
                change heavyFrame04Block0060.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0060_size_checked)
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
              change heavyFrame04Block0061.size=256
              exact (beq_iff_eq.mp heavyFrame04Block0061_size_checked)
            ·
              by_cases h62_64 : b<63
              ·
                have he : b=62 := by omega
                subst b
                change heavyFrame04Block0062.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0062_size_checked)
              ·
                have he : b=63 := by omega
                subst b
                change heavyFrame04Block0063.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0063_size_checked)
          ·
            by_cases h64_68 : b<66
            ·
              by_cases h64_66 : b<65
              ·
                have he : b=64 := by omega
                subst b
                change heavyFrame04Block0064.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0064_size_checked)
              ·
                have he : b=65 := by omega
                subst b
                change heavyFrame04Block0065.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0065_size_checked)
            ·
              by_cases h66_68 : b<67
              ·
                have he : b=66 := by omega
                subst b
                change heavyFrame04Block0066.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0066_size_checked)
              ·
                have he : b=67 := by omega
                subst b
                change heavyFrame04Block0067.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0067_size_checked)
        ·
          by_cases h68_76 : b<72
          ·
            by_cases h68_72 : b<70
            ·
              by_cases h68_70 : b<69
              ·
                have he : b=68 := by omega
                subst b
                change heavyFrame04Block0068.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0068_size_checked)
              ·
                have he : b=69 := by omega
                subst b
                change heavyFrame04Block0069.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0069_size_checked)
            ·
              by_cases h70_72 : b<71
              ·
                have he : b=70 := by omega
                subst b
                change heavyFrame04Block0070.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0070_size_checked)
              ·
                have he : b=71 := by omega
                subst b
                change heavyFrame04Block0071.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0071_size_checked)
          ·
            by_cases h72_76 : b<74
            ·
              by_cases h72_74 : b<73
              ·
                have he : b=72 := by omega
                subst b
                change heavyFrame04Block0072.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0072_size_checked)
              ·
                have he : b=73 := by omega
                subst b
                change heavyFrame04Block0073.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0073_size_checked)
            ·
              by_cases h74_76 : b<75
              ·
                have he : b=74 := by omega
                subst b
                change heavyFrame04Block0074.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0074_size_checked)
              ·
                have he : b=75 := by omega
                subst b
                change heavyFrame04Block0075.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0075_size_checked)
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
                change heavyFrame04Block0076.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0076_size_checked)
              ·
                have he : b=77 := by omega
                subst b
                change heavyFrame04Block0077.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0077_size_checked)
            ·
              by_cases h78_80 : b<79
              ·
                have he : b=78 := by omega
                subst b
                change heavyFrame04Block0078.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0078_size_checked)
              ·
                have he : b=79 := by omega
                subst b
                change heavyFrame04Block0079.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0079_size_checked)
          ·
            by_cases h80_84 : b<82
            ·
              by_cases h80_82 : b<81
              ·
                have he : b=80 := by omega
                subst b
                change heavyFrame04Block0080.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0080_size_checked)
              ·
                have he : b=81 := by omega
                subst b
                change heavyFrame04Block0081.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0081_size_checked)
            ·
              by_cases h82_84 : b<83
              ·
                have he : b=82 := by omega
                subst b
                change heavyFrame04Block0082.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0082_size_checked)
              ·
                have he : b=83 := by omega
                subst b
                change heavyFrame04Block0083.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0083_size_checked)
        ·
          by_cases h84_92 : b<88
          ·
            by_cases h84_88 : b<86
            ·
              by_cases h84_86 : b<85
              ·
                have he : b=84 := by omega
                subst b
                change heavyFrame04Block0084.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0084_size_checked)
              ·
                have he : b=85 := by omega
                subst b
                change heavyFrame04Block0085.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0085_size_checked)
            ·
              by_cases h86_88 : b<87
              ·
                have he : b=86 := by omega
                subst b
                change heavyFrame04Block0086.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0086_size_checked)
              ·
                have he : b=87 := by omega
                subst b
                change heavyFrame04Block0087.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0087_size_checked)
          ·
            by_cases h88_92 : b<90
            ·
              by_cases h88_90 : b<89
              ·
                have he : b=88 := by omega
                subst b
                change heavyFrame04Block0088.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0088_size_checked)
              ·
                have he : b=89 := by omega
                subst b
                change heavyFrame04Block0089.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0089_size_checked)
            ·
              by_cases h90_92 : b<91
              ·
                have he : b=90 := by omega
                subst b
                change heavyFrame04Block0090.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0090_size_checked)
              ·
                have he : b=91 := by omega
                subst b
                change heavyFrame04Block0091.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0091_size_checked)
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
              change heavyFrame04Block0092.size=256
              exact (beq_iff_eq.mp heavyFrame04Block0092_size_checked)
            ·
              by_cases h93_95 : b<94
              ·
                have he : b=93 := by omega
                subst b
                change heavyFrame04Block0093.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0093_size_checked)
              ·
                have he : b=94 := by omega
                subst b
                change heavyFrame04Block0094.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0094_size_checked)
          ·
            by_cases h95_99 : b<97
            ·
              by_cases h95_97 : b<96
              ·
                have he : b=95 := by omega
                subst b
                change heavyFrame04Block0095.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0095_size_checked)
              ·
                have he : b=96 := by omega
                subst b
                change heavyFrame04Block0096.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0096_size_checked)
            ·
              by_cases h97_99 : b<98
              ·
                have he : b=97 := by omega
                subst b
                change heavyFrame04Block0097.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0097_size_checked)
              ·
                have he : b=98 := by omega
                subst b
                change heavyFrame04Block0098.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0098_size_checked)
        ·
          by_cases h99_107 : b<103
          ·
            by_cases h99_103 : b<101
            ·
              by_cases h99_101 : b<100
              ·
                have he : b=99 := by omega
                subst b
                change heavyFrame04Block0099.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0099_size_checked)
              ·
                have he : b=100 := by omega
                subst b
                change heavyFrame04Block0100.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0100_size_checked)
            ·
              by_cases h101_103 : b<102
              ·
                have he : b=101 := by omega
                subst b
                change heavyFrame04Block0101.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0101_size_checked)
              ·
                have he : b=102 := by omega
                subst b
                change heavyFrame04Block0102.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0102_size_checked)
          ·
            by_cases h103_107 : b<105
            ·
              by_cases h103_105 : b<104
              ·
                have he : b=103 := by omega
                subst b
                change heavyFrame04Block0103.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0103_size_checked)
              ·
                have he : b=104 := by omega
                subst b
                change heavyFrame04Block0104.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0104_size_checked)
            ·
              by_cases h105_107 : b<106
              ·
                have he : b=105 := by omega
                subst b
                change heavyFrame04Block0105.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0105_size_checked)
              ·
                have he : b=106 := by omega
                subst b
                change heavyFrame04Block0106.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0106_size_checked)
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
                change heavyFrame04Block0107.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0107_size_checked)
              ·
                have he : b=108 := by omega
                subst b
                change heavyFrame04Block0108.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0108_size_checked)
            ·
              by_cases h109_111 : b<110
              ·
                have he : b=109 := by omega
                subst b
                change heavyFrame04Block0109.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0109_size_checked)
              ·
                have he : b=110 := by omega
                subst b
                change heavyFrame04Block0110.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0110_size_checked)
          ·
            by_cases h111_115 : b<113
            ·
              by_cases h111_113 : b<112
              ·
                have he : b=111 := by omega
                subst b
                change heavyFrame04Block0111.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0111_size_checked)
              ·
                have he : b=112 := by omega
                subst b
                change heavyFrame04Block0112.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0112_size_checked)
            ·
              by_cases h113_115 : b<114
              ·
                have he : b=113 := by omega
                subst b
                change heavyFrame04Block0113.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0113_size_checked)
              ·
                have he : b=114 := by omega
                subst b
                change heavyFrame04Block0114.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0114_size_checked)
        ·
          by_cases h115_123 : b<119
          ·
            by_cases h115_119 : b<117
            ·
              by_cases h115_117 : b<116
              ·
                have he : b=115 := by omega
                subst b
                change heavyFrame04Block0115.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0115_size_checked)
              ·
                have he : b=116 := by omega
                subst b
                change heavyFrame04Block0116.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0116_size_checked)
            ·
              by_cases h117_119 : b<118
              ·
                have he : b=117 := by omega
                subst b
                change heavyFrame04Block0117.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0117_size_checked)
              ·
                have he : b=118 := by omega
                subst b
                change heavyFrame04Block0118.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0118_size_checked)
          ·
            by_cases h119_123 : b<121
            ·
              by_cases h119_121 : b<120
              ·
                have he : b=119 := by omega
                subst b
                change heavyFrame04Block0119.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0119_size_checked)
              ·
                have he : b=120 := by omega
                subst b
                change heavyFrame04Block0120.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0120_size_checked)
            ·
              by_cases h121_123 : b<122
              ·
                have he : b=121 := by omega
                subst b
                change heavyFrame04Block0121.size=256
                exact (beq_iff_eq.mp heavyFrame04Block0121_size_checked)
              ·
                have he : b=122 := by omega
                subst b
                change heavyFrame04Block0122.size=233
                exact (beq_iff_eq.mp heavyFrame04Block0122_size_checked)

theorem frame04_blocks_boundary (b : Nat) (hb : 256*(b+1)<31465) :
    recordKey false (heavyFrame04Block b)[255]!<recordKey false (heavyFrame04Block (b+1))[0]! := by
  have bound : b<122 := by omega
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
              change recordKey false heavyFrame04Block0000[255]!<recordKey false heavyFrame04Block0001[0]!
              have h := of_decide_eq_true heavyFrame04Block0001_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame04Block0000_size_checked)] at h
              exact h
            ·
              by_cases h1_3 : b<2
              ·
                have he : b=1 := by omega
                subst b
                change recordKey false heavyFrame04Block0001[255]!<recordKey false heavyFrame04Block0002[0]!
                have h := of_decide_eq_true heavyFrame04Block0002_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0001_size_checked)] at h
                exact h
              ·
                have he : b=2 := by omega
                subst b
                change recordKey false heavyFrame04Block0002[255]!<recordKey false heavyFrame04Block0003[0]!
                have h := of_decide_eq_true heavyFrame04Block0003_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0002_size_checked)] at h
                exact h
          ·
            by_cases h3_7 : b<5
            ·
              by_cases h3_5 : b<4
              ·
                have he : b=3 := by omega
                subst b
                change recordKey false heavyFrame04Block0003[255]!<recordKey false heavyFrame04Block0004[0]!
                have h := of_decide_eq_true heavyFrame04Block0004_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0003_size_checked)] at h
                exact h
              ·
                have he : b=4 := by omega
                subst b
                change recordKey false heavyFrame04Block0004[255]!<recordKey false heavyFrame04Block0005[0]!
                have h := of_decide_eq_true heavyFrame04Block0005_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0004_size_checked)] at h
                exact h
            ·
              by_cases h5_7 : b<6
              ·
                have he : b=5 := by omega
                subst b
                change recordKey false heavyFrame04Block0005[255]!<recordKey false heavyFrame04Block0006[0]!
                have h := of_decide_eq_true heavyFrame04Block0006_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0005_size_checked)] at h
                exact h
              ·
                have he : b=6 := by omega
                subst b
                change recordKey false heavyFrame04Block0006[255]!<recordKey false heavyFrame04Block0007[0]!
                have h := of_decide_eq_true heavyFrame04Block0007_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0006_size_checked)] at h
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
                change recordKey false heavyFrame04Block0007[255]!<recordKey false heavyFrame04Block0008[0]!
                have h := of_decide_eq_true heavyFrame04Block0008_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0007_size_checked)] at h
                exact h
              ·
                have he : b=8 := by omega
                subst b
                change recordKey false heavyFrame04Block0008[255]!<recordKey false heavyFrame04Block0009[0]!
                have h := of_decide_eq_true heavyFrame04Block0009_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0008_size_checked)] at h
                exact h
            ·
              by_cases h9_11 : b<10
              ·
                have he : b=9 := by omega
                subst b
                change recordKey false heavyFrame04Block0009[255]!<recordKey false heavyFrame04Block0010[0]!
                have h := of_decide_eq_true heavyFrame04Block0010_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0009_size_checked)] at h
                exact h
              ·
                have he : b=10 := by omega
                subst b
                change recordKey false heavyFrame04Block0010[255]!<recordKey false heavyFrame04Block0011[0]!
                have h := of_decide_eq_true heavyFrame04Block0011_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0010_size_checked)] at h
                exact h
          ·
            by_cases h11_15 : b<13
            ·
              by_cases h11_13 : b<12
              ·
                have he : b=11 := by omega
                subst b
                change recordKey false heavyFrame04Block0011[255]!<recordKey false heavyFrame04Block0012[0]!
                have h := of_decide_eq_true heavyFrame04Block0012_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0011_size_checked)] at h
                exact h
              ·
                have he : b=12 := by omega
                subst b
                change recordKey false heavyFrame04Block0012[255]!<recordKey false heavyFrame04Block0013[0]!
                have h := of_decide_eq_true heavyFrame04Block0013_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0012_size_checked)] at h
                exact h
            ·
              by_cases h13_15 : b<14
              ·
                have he : b=13 := by omega
                subst b
                change recordKey false heavyFrame04Block0013[255]!<recordKey false heavyFrame04Block0014[0]!
                have h := of_decide_eq_true heavyFrame04Block0014_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0013_size_checked)] at h
                exact h
              ·
                have he : b=14 := by omega
                subst b
                change recordKey false heavyFrame04Block0014[255]!<recordKey false heavyFrame04Block0015[0]!
                have h := of_decide_eq_true heavyFrame04Block0015_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0014_size_checked)] at h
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
              change recordKey false heavyFrame04Block0015[255]!<recordKey false heavyFrame04Block0016[0]!
              have h := of_decide_eq_true heavyFrame04Block0016_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame04Block0015_size_checked)] at h
              exact h
            ·
              by_cases h16_18 : b<17
              ·
                have he : b=16 := by omega
                subst b
                change recordKey false heavyFrame04Block0016[255]!<recordKey false heavyFrame04Block0017[0]!
                have h := of_decide_eq_true heavyFrame04Block0017_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0016_size_checked)] at h
                exact h
              ·
                have he : b=17 := by omega
                subst b
                change recordKey false heavyFrame04Block0017[255]!<recordKey false heavyFrame04Block0018[0]!
                have h := of_decide_eq_true heavyFrame04Block0018_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0017_size_checked)] at h
                exact h
          ·
            by_cases h18_22 : b<20
            ·
              by_cases h18_20 : b<19
              ·
                have he : b=18 := by omega
                subst b
                change recordKey false heavyFrame04Block0018[255]!<recordKey false heavyFrame04Block0019[0]!
                have h := of_decide_eq_true heavyFrame04Block0019_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0018_size_checked)] at h
                exact h
              ·
                have he : b=19 := by omega
                subst b
                change recordKey false heavyFrame04Block0019[255]!<recordKey false heavyFrame04Block0020[0]!
                have h := of_decide_eq_true heavyFrame04Block0020_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0019_size_checked)] at h
                exact h
            ·
              by_cases h20_22 : b<21
              ·
                have he : b=20 := by omega
                subst b
                change recordKey false heavyFrame04Block0020[255]!<recordKey false heavyFrame04Block0021[0]!
                have h := of_decide_eq_true heavyFrame04Block0021_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0020_size_checked)] at h
                exact h
              ·
                have he : b=21 := by omega
                subst b
                change recordKey false heavyFrame04Block0021[255]!<recordKey false heavyFrame04Block0022[0]!
                have h := of_decide_eq_true heavyFrame04Block0022_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0021_size_checked)] at h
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
                change recordKey false heavyFrame04Block0022[255]!<recordKey false heavyFrame04Block0023[0]!
                have h := of_decide_eq_true heavyFrame04Block0023_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0022_size_checked)] at h
                exact h
              ·
                have he : b=23 := by omega
                subst b
                change recordKey false heavyFrame04Block0023[255]!<recordKey false heavyFrame04Block0024[0]!
                have h := of_decide_eq_true heavyFrame04Block0024_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0023_size_checked)] at h
                exact h
            ·
              by_cases h24_26 : b<25
              ·
                have he : b=24 := by omega
                subst b
                change recordKey false heavyFrame04Block0024[255]!<recordKey false heavyFrame04Block0025[0]!
                have h := of_decide_eq_true heavyFrame04Block0025_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0024_size_checked)] at h
                exact h
              ·
                have he : b=25 := by omega
                subst b
                change recordKey false heavyFrame04Block0025[255]!<recordKey false heavyFrame04Block0026[0]!
                have h := of_decide_eq_true heavyFrame04Block0026_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0025_size_checked)] at h
                exact h
          ·
            by_cases h26_30 : b<28
            ·
              by_cases h26_28 : b<27
              ·
                have he : b=26 := by omega
                subst b
                change recordKey false heavyFrame04Block0026[255]!<recordKey false heavyFrame04Block0027[0]!
                have h := of_decide_eq_true heavyFrame04Block0027_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0026_size_checked)] at h
                exact h
              ·
                have he : b=27 := by omega
                subst b
                change recordKey false heavyFrame04Block0027[255]!<recordKey false heavyFrame04Block0028[0]!
                have h := of_decide_eq_true heavyFrame04Block0028_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0027_size_checked)] at h
                exact h
            ·
              by_cases h28_30 : b<29
              ·
                have he : b=28 := by omega
                subst b
                change recordKey false heavyFrame04Block0028[255]!<recordKey false heavyFrame04Block0029[0]!
                have h := of_decide_eq_true heavyFrame04Block0029_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0028_size_checked)] at h
                exact h
              ·
                have he : b=29 := by omega
                subst b
                change recordKey false heavyFrame04Block0029[255]!<recordKey false heavyFrame04Block0030[0]!
                have h := of_decide_eq_true heavyFrame04Block0030_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0029_size_checked)] at h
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
              change recordKey false heavyFrame04Block0030[255]!<recordKey false heavyFrame04Block0031[0]!
              have h := of_decide_eq_true heavyFrame04Block0031_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame04Block0030_size_checked)] at h
              exact h
            ·
              by_cases h31_33 : b<32
              ·
                have he : b=31 := by omega
                subst b
                change recordKey false heavyFrame04Block0031[255]!<recordKey false heavyFrame04Block0032[0]!
                have h := of_decide_eq_true heavyFrame04Block0032_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0031_size_checked)] at h
                exact h
              ·
                have he : b=32 := by omega
                subst b
                change recordKey false heavyFrame04Block0032[255]!<recordKey false heavyFrame04Block0033[0]!
                have h := of_decide_eq_true heavyFrame04Block0033_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0032_size_checked)] at h
                exact h
          ·
            by_cases h33_37 : b<35
            ·
              by_cases h33_35 : b<34
              ·
                have he : b=33 := by omega
                subst b
                change recordKey false heavyFrame04Block0033[255]!<recordKey false heavyFrame04Block0034[0]!
                have h := of_decide_eq_true heavyFrame04Block0034_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0033_size_checked)] at h
                exact h
              ·
                have he : b=34 := by omega
                subst b
                change recordKey false heavyFrame04Block0034[255]!<recordKey false heavyFrame04Block0035[0]!
                have h := of_decide_eq_true heavyFrame04Block0035_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0034_size_checked)] at h
                exact h
            ·
              by_cases h35_37 : b<36
              ·
                have he : b=35 := by omega
                subst b
                change recordKey false heavyFrame04Block0035[255]!<recordKey false heavyFrame04Block0036[0]!
                have h := of_decide_eq_true heavyFrame04Block0036_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0035_size_checked)] at h
                exact h
              ·
                have he : b=36 := by omega
                subst b
                change recordKey false heavyFrame04Block0036[255]!<recordKey false heavyFrame04Block0037[0]!
                have h := of_decide_eq_true heavyFrame04Block0037_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0036_size_checked)] at h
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
                change recordKey false heavyFrame04Block0037[255]!<recordKey false heavyFrame04Block0038[0]!
                have h := of_decide_eq_true heavyFrame04Block0038_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0037_size_checked)] at h
                exact h
              ·
                have he : b=38 := by omega
                subst b
                change recordKey false heavyFrame04Block0038[255]!<recordKey false heavyFrame04Block0039[0]!
                have h := of_decide_eq_true heavyFrame04Block0039_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0038_size_checked)] at h
                exact h
            ·
              by_cases h39_41 : b<40
              ·
                have he : b=39 := by omega
                subst b
                change recordKey false heavyFrame04Block0039[255]!<recordKey false heavyFrame04Block0040[0]!
                have h := of_decide_eq_true heavyFrame04Block0040_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0039_size_checked)] at h
                exact h
              ·
                have he : b=40 := by omega
                subst b
                change recordKey false heavyFrame04Block0040[255]!<recordKey false heavyFrame04Block0041[0]!
                have h := of_decide_eq_true heavyFrame04Block0041_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0040_size_checked)] at h
                exact h
          ·
            by_cases h41_45 : b<43
            ·
              by_cases h41_43 : b<42
              ·
                have he : b=41 := by omega
                subst b
                change recordKey false heavyFrame04Block0041[255]!<recordKey false heavyFrame04Block0042[0]!
                have h := of_decide_eq_true heavyFrame04Block0042_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0041_size_checked)] at h
                exact h
              ·
                have he : b=42 := by omega
                subst b
                change recordKey false heavyFrame04Block0042[255]!<recordKey false heavyFrame04Block0043[0]!
                have h := of_decide_eq_true heavyFrame04Block0043_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0042_size_checked)] at h
                exact h
            ·
              by_cases h43_45 : b<44
              ·
                have he : b=43 := by omega
                subst b
                change recordKey false heavyFrame04Block0043[255]!<recordKey false heavyFrame04Block0044[0]!
                have h := of_decide_eq_true heavyFrame04Block0044_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0043_size_checked)] at h
                exact h
              ·
                have he : b=44 := by omega
                subst b
                change recordKey false heavyFrame04Block0044[255]!<recordKey false heavyFrame04Block0045[0]!
                have h := of_decide_eq_true heavyFrame04Block0045_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0044_size_checked)] at h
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
                change recordKey false heavyFrame04Block0045[255]!<recordKey false heavyFrame04Block0046[0]!
                have h := of_decide_eq_true heavyFrame04Block0046_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0045_size_checked)] at h
                exact h
              ·
                have he : b=46 := by omega
                subst b
                change recordKey false heavyFrame04Block0046[255]!<recordKey false heavyFrame04Block0047[0]!
                have h := of_decide_eq_true heavyFrame04Block0047_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0046_size_checked)] at h
                exact h
            ·
              by_cases h47_49 : b<48
              ·
                have he : b=47 := by omega
                subst b
                change recordKey false heavyFrame04Block0047[255]!<recordKey false heavyFrame04Block0048[0]!
                have h := of_decide_eq_true heavyFrame04Block0048_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0047_size_checked)] at h
                exact h
              ·
                have he : b=48 := by omega
                subst b
                change recordKey false heavyFrame04Block0048[255]!<recordKey false heavyFrame04Block0049[0]!
                have h := of_decide_eq_true heavyFrame04Block0049_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0048_size_checked)] at h
                exact h
          ·
            by_cases h49_53 : b<51
            ·
              by_cases h49_51 : b<50
              ·
                have he : b=49 := by omega
                subst b
                change recordKey false heavyFrame04Block0049[255]!<recordKey false heavyFrame04Block0050[0]!
                have h := of_decide_eq_true heavyFrame04Block0050_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0049_size_checked)] at h
                exact h
              ·
                have he : b=50 := by omega
                subst b
                change recordKey false heavyFrame04Block0050[255]!<recordKey false heavyFrame04Block0051[0]!
                have h := of_decide_eq_true heavyFrame04Block0051_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0050_size_checked)] at h
                exact h
            ·
              by_cases h51_53 : b<52
              ·
                have he : b=51 := by omega
                subst b
                change recordKey false heavyFrame04Block0051[255]!<recordKey false heavyFrame04Block0052[0]!
                have h := of_decide_eq_true heavyFrame04Block0052_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0051_size_checked)] at h
                exact h
              ·
                have he : b=52 := by omega
                subst b
                change recordKey false heavyFrame04Block0052[255]!<recordKey false heavyFrame04Block0053[0]!
                have h := of_decide_eq_true heavyFrame04Block0053_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0052_size_checked)] at h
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
                change recordKey false heavyFrame04Block0053[255]!<recordKey false heavyFrame04Block0054[0]!
                have h := of_decide_eq_true heavyFrame04Block0054_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0053_size_checked)] at h
                exact h
              ·
                have he : b=54 := by omega
                subst b
                change recordKey false heavyFrame04Block0054[255]!<recordKey false heavyFrame04Block0055[0]!
                have h := of_decide_eq_true heavyFrame04Block0055_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0054_size_checked)] at h
                exact h
            ·
              by_cases h55_57 : b<56
              ·
                have he : b=55 := by omega
                subst b
                change recordKey false heavyFrame04Block0055[255]!<recordKey false heavyFrame04Block0056[0]!
                have h := of_decide_eq_true heavyFrame04Block0056_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0055_size_checked)] at h
                exact h
              ·
                have he : b=56 := by omega
                subst b
                change recordKey false heavyFrame04Block0056[255]!<recordKey false heavyFrame04Block0057[0]!
                have h := of_decide_eq_true heavyFrame04Block0057_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0056_size_checked)] at h
                exact h
          ·
            by_cases h57_61 : b<59
            ·
              by_cases h57_59 : b<58
              ·
                have he : b=57 := by omega
                subst b
                change recordKey false heavyFrame04Block0057[255]!<recordKey false heavyFrame04Block0058[0]!
                have h := of_decide_eq_true heavyFrame04Block0058_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0057_size_checked)] at h
                exact h
              ·
                have he : b=58 := by omega
                subst b
                change recordKey false heavyFrame04Block0058[255]!<recordKey false heavyFrame04Block0059[0]!
                have h := of_decide_eq_true heavyFrame04Block0059_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0058_size_checked)] at h
                exact h
            ·
              by_cases h59_61 : b<60
              ·
                have he : b=59 := by omega
                subst b
                change recordKey false heavyFrame04Block0059[255]!<recordKey false heavyFrame04Block0060[0]!
                have h := of_decide_eq_true heavyFrame04Block0060_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0059_size_checked)] at h
                exact h
              ·
                have he : b=60 := by omega
                subst b
                change recordKey false heavyFrame04Block0060[255]!<recordKey false heavyFrame04Block0061[0]!
                have h := of_decide_eq_true heavyFrame04Block0061_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0060_size_checked)] at h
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
              change recordKey false heavyFrame04Block0061[255]!<recordKey false heavyFrame04Block0062[0]!
              have h := of_decide_eq_true heavyFrame04Block0062_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame04Block0061_size_checked)] at h
              exact h
            ·
              by_cases h62_64 : b<63
              ·
                have he : b=62 := by omega
                subst b
                change recordKey false heavyFrame04Block0062[255]!<recordKey false heavyFrame04Block0063[0]!
                have h := of_decide_eq_true heavyFrame04Block0063_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0062_size_checked)] at h
                exact h
              ·
                have he : b=63 := by omega
                subst b
                change recordKey false heavyFrame04Block0063[255]!<recordKey false heavyFrame04Block0064[0]!
                have h := of_decide_eq_true heavyFrame04Block0064_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0063_size_checked)] at h
                exact h
          ·
            by_cases h64_68 : b<66
            ·
              by_cases h64_66 : b<65
              ·
                have he : b=64 := by omega
                subst b
                change recordKey false heavyFrame04Block0064[255]!<recordKey false heavyFrame04Block0065[0]!
                have h := of_decide_eq_true heavyFrame04Block0065_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0064_size_checked)] at h
                exact h
              ·
                have he : b=65 := by omega
                subst b
                change recordKey false heavyFrame04Block0065[255]!<recordKey false heavyFrame04Block0066[0]!
                have h := of_decide_eq_true heavyFrame04Block0066_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0065_size_checked)] at h
                exact h
            ·
              by_cases h66_68 : b<67
              ·
                have he : b=66 := by omega
                subst b
                change recordKey false heavyFrame04Block0066[255]!<recordKey false heavyFrame04Block0067[0]!
                have h := of_decide_eq_true heavyFrame04Block0067_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0066_size_checked)] at h
                exact h
              ·
                have he : b=67 := by omega
                subst b
                change recordKey false heavyFrame04Block0067[255]!<recordKey false heavyFrame04Block0068[0]!
                have h := of_decide_eq_true heavyFrame04Block0068_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0067_size_checked)] at h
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
                change recordKey false heavyFrame04Block0068[255]!<recordKey false heavyFrame04Block0069[0]!
                have h := of_decide_eq_true heavyFrame04Block0069_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0068_size_checked)] at h
                exact h
              ·
                have he : b=69 := by omega
                subst b
                change recordKey false heavyFrame04Block0069[255]!<recordKey false heavyFrame04Block0070[0]!
                have h := of_decide_eq_true heavyFrame04Block0070_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0069_size_checked)] at h
                exact h
            ·
              by_cases h70_72 : b<71
              ·
                have he : b=70 := by omega
                subst b
                change recordKey false heavyFrame04Block0070[255]!<recordKey false heavyFrame04Block0071[0]!
                have h := of_decide_eq_true heavyFrame04Block0071_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0070_size_checked)] at h
                exact h
              ·
                have he : b=71 := by omega
                subst b
                change recordKey false heavyFrame04Block0071[255]!<recordKey false heavyFrame04Block0072[0]!
                have h := of_decide_eq_true heavyFrame04Block0072_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0071_size_checked)] at h
                exact h
          ·
            by_cases h72_76 : b<74
            ·
              by_cases h72_74 : b<73
              ·
                have he : b=72 := by omega
                subst b
                change recordKey false heavyFrame04Block0072[255]!<recordKey false heavyFrame04Block0073[0]!
                have h := of_decide_eq_true heavyFrame04Block0073_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0072_size_checked)] at h
                exact h
              ·
                have he : b=73 := by omega
                subst b
                change recordKey false heavyFrame04Block0073[255]!<recordKey false heavyFrame04Block0074[0]!
                have h := of_decide_eq_true heavyFrame04Block0074_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0073_size_checked)] at h
                exact h
            ·
              by_cases h74_76 : b<75
              ·
                have he : b=74 := by omega
                subst b
                change recordKey false heavyFrame04Block0074[255]!<recordKey false heavyFrame04Block0075[0]!
                have h := of_decide_eq_true heavyFrame04Block0075_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0074_size_checked)] at h
                exact h
              ·
                have he : b=75 := by omega
                subst b
                change recordKey false heavyFrame04Block0075[255]!<recordKey false heavyFrame04Block0076[0]!
                have h := of_decide_eq_true heavyFrame04Block0076_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0075_size_checked)] at h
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
              change recordKey false heavyFrame04Block0076[255]!<recordKey false heavyFrame04Block0077[0]!
              have h := of_decide_eq_true heavyFrame04Block0077_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame04Block0076_size_checked)] at h
              exact h
            ·
              by_cases h77_79 : b<78
              ·
                have he : b=77 := by omega
                subst b
                change recordKey false heavyFrame04Block0077[255]!<recordKey false heavyFrame04Block0078[0]!
                have h := of_decide_eq_true heavyFrame04Block0078_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0077_size_checked)] at h
                exact h
              ·
                have he : b=78 := by omega
                subst b
                change recordKey false heavyFrame04Block0078[255]!<recordKey false heavyFrame04Block0079[0]!
                have h := of_decide_eq_true heavyFrame04Block0079_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0078_size_checked)] at h
                exact h
          ·
            by_cases h79_83 : b<81
            ·
              by_cases h79_81 : b<80
              ·
                have he : b=79 := by omega
                subst b
                change recordKey false heavyFrame04Block0079[255]!<recordKey false heavyFrame04Block0080[0]!
                have h := of_decide_eq_true heavyFrame04Block0080_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0079_size_checked)] at h
                exact h
              ·
                have he : b=80 := by omega
                subst b
                change recordKey false heavyFrame04Block0080[255]!<recordKey false heavyFrame04Block0081[0]!
                have h := of_decide_eq_true heavyFrame04Block0081_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0080_size_checked)] at h
                exact h
            ·
              by_cases h81_83 : b<82
              ·
                have he : b=81 := by omega
                subst b
                change recordKey false heavyFrame04Block0081[255]!<recordKey false heavyFrame04Block0082[0]!
                have h := of_decide_eq_true heavyFrame04Block0082_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0081_size_checked)] at h
                exact h
              ·
                have he : b=82 := by omega
                subst b
                change recordKey false heavyFrame04Block0082[255]!<recordKey false heavyFrame04Block0083[0]!
                have h := of_decide_eq_true heavyFrame04Block0083_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0082_size_checked)] at h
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
                change recordKey false heavyFrame04Block0083[255]!<recordKey false heavyFrame04Block0084[0]!
                have h := of_decide_eq_true heavyFrame04Block0084_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0083_size_checked)] at h
                exact h
              ·
                have he : b=84 := by omega
                subst b
                change recordKey false heavyFrame04Block0084[255]!<recordKey false heavyFrame04Block0085[0]!
                have h := of_decide_eq_true heavyFrame04Block0085_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0084_size_checked)] at h
                exact h
            ·
              by_cases h85_87 : b<86
              ·
                have he : b=85 := by omega
                subst b
                change recordKey false heavyFrame04Block0085[255]!<recordKey false heavyFrame04Block0086[0]!
                have h := of_decide_eq_true heavyFrame04Block0086_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0085_size_checked)] at h
                exact h
              ·
                have he : b=86 := by omega
                subst b
                change recordKey false heavyFrame04Block0086[255]!<recordKey false heavyFrame04Block0087[0]!
                have h := of_decide_eq_true heavyFrame04Block0087_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0086_size_checked)] at h
                exact h
          ·
            by_cases h87_91 : b<89
            ·
              by_cases h87_89 : b<88
              ·
                have he : b=87 := by omega
                subst b
                change recordKey false heavyFrame04Block0087[255]!<recordKey false heavyFrame04Block0088[0]!
                have h := of_decide_eq_true heavyFrame04Block0088_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0087_size_checked)] at h
                exact h
              ·
                have he : b=88 := by omega
                subst b
                change recordKey false heavyFrame04Block0088[255]!<recordKey false heavyFrame04Block0089[0]!
                have h := of_decide_eq_true heavyFrame04Block0089_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0088_size_checked)] at h
                exact h
            ·
              by_cases h89_91 : b<90
              ·
                have he : b=89 := by omega
                subst b
                change recordKey false heavyFrame04Block0089[255]!<recordKey false heavyFrame04Block0090[0]!
                have h := of_decide_eq_true heavyFrame04Block0090_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0089_size_checked)] at h
                exact h
              ·
                have he : b=90 := by omega
                subst b
                change recordKey false heavyFrame04Block0090[255]!<recordKey false heavyFrame04Block0091[0]!
                have h := of_decide_eq_true heavyFrame04Block0091_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0090_size_checked)] at h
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
              change recordKey false heavyFrame04Block0091[255]!<recordKey false heavyFrame04Block0092[0]!
              have h := of_decide_eq_true heavyFrame04Block0092_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame04Block0091_size_checked)] at h
              exact h
            ·
              by_cases h92_94 : b<93
              ·
                have he : b=92 := by omega
                subst b
                change recordKey false heavyFrame04Block0092[255]!<recordKey false heavyFrame04Block0093[0]!
                have h := of_decide_eq_true heavyFrame04Block0093_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0092_size_checked)] at h
                exact h
              ·
                have he : b=93 := by omega
                subst b
                change recordKey false heavyFrame04Block0093[255]!<recordKey false heavyFrame04Block0094[0]!
                have h := of_decide_eq_true heavyFrame04Block0094_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0093_size_checked)] at h
                exact h
          ·
            by_cases h94_98 : b<96
            ·
              by_cases h94_96 : b<95
              ·
                have he : b=94 := by omega
                subst b
                change recordKey false heavyFrame04Block0094[255]!<recordKey false heavyFrame04Block0095[0]!
                have h := of_decide_eq_true heavyFrame04Block0095_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0094_size_checked)] at h
                exact h
              ·
                have he : b=95 := by omega
                subst b
                change recordKey false heavyFrame04Block0095[255]!<recordKey false heavyFrame04Block0096[0]!
                have h := of_decide_eq_true heavyFrame04Block0096_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0095_size_checked)] at h
                exact h
            ·
              by_cases h96_98 : b<97
              ·
                have he : b=96 := by omega
                subst b
                change recordKey false heavyFrame04Block0096[255]!<recordKey false heavyFrame04Block0097[0]!
                have h := of_decide_eq_true heavyFrame04Block0097_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0096_size_checked)] at h
                exact h
              ·
                have he : b=97 := by omega
                subst b
                change recordKey false heavyFrame04Block0097[255]!<recordKey false heavyFrame04Block0098[0]!
                have h := of_decide_eq_true heavyFrame04Block0098_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0097_size_checked)] at h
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
                change recordKey false heavyFrame04Block0098[255]!<recordKey false heavyFrame04Block0099[0]!
                have h := of_decide_eq_true heavyFrame04Block0099_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0098_size_checked)] at h
                exact h
              ·
                have he : b=99 := by omega
                subst b
                change recordKey false heavyFrame04Block0099[255]!<recordKey false heavyFrame04Block0100[0]!
                have h := of_decide_eq_true heavyFrame04Block0100_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0099_size_checked)] at h
                exact h
            ·
              by_cases h100_102 : b<101
              ·
                have he : b=100 := by omega
                subst b
                change recordKey false heavyFrame04Block0100[255]!<recordKey false heavyFrame04Block0101[0]!
                have h := of_decide_eq_true heavyFrame04Block0101_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0100_size_checked)] at h
                exact h
              ·
                have he : b=101 := by omega
                subst b
                change recordKey false heavyFrame04Block0101[255]!<recordKey false heavyFrame04Block0102[0]!
                have h := of_decide_eq_true heavyFrame04Block0102_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0101_size_checked)] at h
                exact h
          ·
            by_cases h102_106 : b<104
            ·
              by_cases h102_104 : b<103
              ·
                have he : b=102 := by omega
                subst b
                change recordKey false heavyFrame04Block0102[255]!<recordKey false heavyFrame04Block0103[0]!
                have h := of_decide_eq_true heavyFrame04Block0103_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0102_size_checked)] at h
                exact h
              ·
                have he : b=103 := by omega
                subst b
                change recordKey false heavyFrame04Block0103[255]!<recordKey false heavyFrame04Block0104[0]!
                have h := of_decide_eq_true heavyFrame04Block0104_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0103_size_checked)] at h
                exact h
            ·
              by_cases h104_106 : b<105
              ·
                have he : b=104 := by omega
                subst b
                change recordKey false heavyFrame04Block0104[255]!<recordKey false heavyFrame04Block0105[0]!
                have h := of_decide_eq_true heavyFrame04Block0105_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0104_size_checked)] at h
                exact h
              ·
                have he : b=105 := by omega
                subst b
                change recordKey false heavyFrame04Block0105[255]!<recordKey false heavyFrame04Block0106[0]!
                have h := of_decide_eq_true heavyFrame04Block0106_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0105_size_checked)] at h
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
                change recordKey false heavyFrame04Block0106[255]!<recordKey false heavyFrame04Block0107[0]!
                have h := of_decide_eq_true heavyFrame04Block0107_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0106_size_checked)] at h
                exact h
              ·
                have he : b=107 := by omega
                subst b
                change recordKey false heavyFrame04Block0107[255]!<recordKey false heavyFrame04Block0108[0]!
                have h := of_decide_eq_true heavyFrame04Block0108_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0107_size_checked)] at h
                exact h
            ·
              by_cases h108_110 : b<109
              ·
                have he : b=108 := by omega
                subst b
                change recordKey false heavyFrame04Block0108[255]!<recordKey false heavyFrame04Block0109[0]!
                have h := of_decide_eq_true heavyFrame04Block0109_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0108_size_checked)] at h
                exact h
              ·
                have he : b=109 := by omega
                subst b
                change recordKey false heavyFrame04Block0109[255]!<recordKey false heavyFrame04Block0110[0]!
                have h := of_decide_eq_true heavyFrame04Block0110_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0109_size_checked)] at h
                exact h
          ·
            by_cases h110_114 : b<112
            ·
              by_cases h110_112 : b<111
              ·
                have he : b=110 := by omega
                subst b
                change recordKey false heavyFrame04Block0110[255]!<recordKey false heavyFrame04Block0111[0]!
                have h := of_decide_eq_true heavyFrame04Block0111_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0110_size_checked)] at h
                exact h
              ·
                have he : b=111 := by omega
                subst b
                change recordKey false heavyFrame04Block0111[255]!<recordKey false heavyFrame04Block0112[0]!
                have h := of_decide_eq_true heavyFrame04Block0112_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0111_size_checked)] at h
                exact h
            ·
              by_cases h112_114 : b<113
              ·
                have he : b=112 := by omega
                subst b
                change recordKey false heavyFrame04Block0112[255]!<recordKey false heavyFrame04Block0113[0]!
                have h := of_decide_eq_true heavyFrame04Block0113_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0112_size_checked)] at h
                exact h
              ·
                have he : b=113 := by omega
                subst b
                change recordKey false heavyFrame04Block0113[255]!<recordKey false heavyFrame04Block0114[0]!
                have h := of_decide_eq_true heavyFrame04Block0114_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0113_size_checked)] at h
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
                change recordKey false heavyFrame04Block0114[255]!<recordKey false heavyFrame04Block0115[0]!
                have h := of_decide_eq_true heavyFrame04Block0115_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0114_size_checked)] at h
                exact h
              ·
                have he : b=115 := by omega
                subst b
                change recordKey false heavyFrame04Block0115[255]!<recordKey false heavyFrame04Block0116[0]!
                have h := of_decide_eq_true heavyFrame04Block0116_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0115_size_checked)] at h
                exact h
            ·
              by_cases h116_118 : b<117
              ·
                have he : b=116 := by omega
                subst b
                change recordKey false heavyFrame04Block0116[255]!<recordKey false heavyFrame04Block0117[0]!
                have h := of_decide_eq_true heavyFrame04Block0117_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0116_size_checked)] at h
                exact h
              ·
                have he : b=117 := by omega
                subst b
                change recordKey false heavyFrame04Block0117[255]!<recordKey false heavyFrame04Block0118[0]!
                have h := of_decide_eq_true heavyFrame04Block0118_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0117_size_checked)] at h
                exact h
          ·
            by_cases h118_122 : b<120
            ·
              by_cases h118_120 : b<119
              ·
                have he : b=118 := by omega
                subst b
                change recordKey false heavyFrame04Block0118[255]!<recordKey false heavyFrame04Block0119[0]!
                have h := of_decide_eq_true heavyFrame04Block0119_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0118_size_checked)] at h
                exact h
              ·
                have he : b=119 := by omega
                subst b
                change recordKey false heavyFrame04Block0119[255]!<recordKey false heavyFrame04Block0120[0]!
                have h := of_decide_eq_true heavyFrame04Block0120_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0119_size_checked)] at h
                exact h
            ·
              by_cases h120_122 : b<121
              ·
                have he : b=120 := by omega
                subst b
                change recordKey false heavyFrame04Block0120[255]!<recordKey false heavyFrame04Block0121[0]!
                have h := of_decide_eq_true heavyFrame04Block0121_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0120_size_checked)] at h
                exact h
              ·
                have he : b=121 := by omega
                subst b
                change recordKey false heavyFrame04Block0121[255]!<recordKey false heavyFrame04Block0122[0]!
                have h := of_decide_eq_true heavyFrame04Block0122_boundary_checked
                rw [(beq_iff_eq.mp heavyFrame04Block0121_size_checked)] at h
                exact h

theorem frame04_stream : FiniteCertificateBlocks.CheckedStream 31465 heavyFrame04Block (recordCheck false 4) (recordKey false) := by
  refine ⟨frame04_blocks_size,?_,?_,frame04_blocks_boundary⟩
  · intro b i hi
    exact block_records_sound _ _ _ (frame04_blocks_checked b) i hi
  · intro b i hi
    exact block_adjacent_sound _ _ _ (frame04_blocks_checked b) i hi

theorem frame04_accepted : AcceptedFrame false 4 31465 (fun i => FiniteCertificateBlocks.get heavyFrame04Block i.val) := by
  apply accepted_frame_of_stream _ _ _ _ frame04_stream
  decide +kernel

#print axioms frame04_stream
#print axioms frame04_accepted

end TanukiP62.HeavyShapeCover.CertificateData
