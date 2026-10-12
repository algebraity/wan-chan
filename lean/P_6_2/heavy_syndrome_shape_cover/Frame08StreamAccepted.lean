import P_6_2.heavy_syndrome_shape_cover.StreamChecks
import P_6_2.heavy_syndrome_shape_cover.Frame08
import P_6_2.heavy_syndrome_shape_cover.Frame08Part000Acceptance
import P_6_2.heavy_syndrome_shape_cover.Frame08Part001Acceptance

namespace TanukiP62.HeavyShapeCover.CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem frame08_blocks_checked (b : Nat) : blockCheck true 3 (heavyFrame08Block b)=true := by
  by_cases hb : b<53
  ·
    by_cases h0_53 : b<26
    ·
      by_cases h0_26 : b<13
      ·
        by_cases h0_13 : b<6
        ·
          by_cases h0_6 : b<3
          ·
            by_cases h0_3 : b<1
            ·
              have he : b=0 := by omega
              subst b
              change blockCheck true 3 heavyFrame08Block0000=true
              exact heavyFrame08Block0000_checked
            ·
              by_cases h1_3 : b<2
              ·
                have he : b=1 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0001=true
                exact heavyFrame08Block0001_checked
              ·
                have he : b=2 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0002=true
                exact heavyFrame08Block0002_checked
          ·
            by_cases h3_6 : b<4
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck true 3 heavyFrame08Block0003=true
              exact heavyFrame08Block0003_checked
            ·
              by_cases h4_6 : b<5
              ·
                have he : b=4 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0004=true
                exact heavyFrame08Block0004_checked
              ·
                have he : b=5 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0005=true
                exact heavyFrame08Block0005_checked
        ·
          by_cases h6_13 : b<9
          ·
            by_cases h6_9 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck true 3 heavyFrame08Block0006=true
              exact heavyFrame08Block0006_checked
            ·
              by_cases h7_9 : b<8
              ·
                have he : b=7 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0007=true
                exact heavyFrame08Block0007_checked
              ·
                have he : b=8 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0008=true
                exact heavyFrame08Block0008_checked
          ·
            by_cases h9_13 : b<11
            ·
              by_cases h9_11 : b<10
              ·
                have he : b=9 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0009=true
                exact heavyFrame08Block0009_checked
              ·
                have he : b=10 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0010=true
                exact heavyFrame08Block0010_checked
            ·
              by_cases h11_13 : b<12
              ·
                have he : b=11 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0011=true
                exact heavyFrame08Block0011_checked
              ·
                have he : b=12 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0012=true
                exact heavyFrame08Block0012_checked
      ·
        by_cases h13_26 : b<19
        ·
          by_cases h13_19 : b<16
          ·
            by_cases h13_16 : b<14
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck true 3 heavyFrame08Block0013=true
              exact heavyFrame08Block0013_checked
            ·
              by_cases h14_16 : b<15
              ·
                have he : b=14 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0014=true
                exact heavyFrame08Block0014_checked
              ·
                have he : b=15 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0015=true
                exact heavyFrame08Block0015_checked
          ·
            by_cases h16_19 : b<17
            ·
              have he : b=16 := by omega
              subst b
              change blockCheck true 3 heavyFrame08Block0016=true
              exact heavyFrame08Block0016_checked
            ·
              by_cases h17_19 : b<18
              ·
                have he : b=17 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0017=true
                exact heavyFrame08Block0017_checked
              ·
                have he : b=18 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0018=true
                exact heavyFrame08Block0018_checked
        ·
          by_cases h19_26 : b<22
          ·
            by_cases h19_22 : b<20
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck true 3 heavyFrame08Block0019=true
              exact heavyFrame08Block0019_checked
            ·
              by_cases h20_22 : b<21
              ·
                have he : b=20 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0020=true
                exact heavyFrame08Block0020_checked
              ·
                have he : b=21 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0021=true
                exact heavyFrame08Block0021_checked
          ·
            by_cases h22_26 : b<24
            ·
              by_cases h22_24 : b<23
              ·
                have he : b=22 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0022=true
                exact heavyFrame08Block0022_checked
              ·
                have he : b=23 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0023=true
                exact heavyFrame08Block0023_checked
            ·
              by_cases h24_26 : b<25
              ·
                have he : b=24 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0024=true
                exact heavyFrame08Block0024_checked
              ·
                have he : b=25 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0025=true
                exact heavyFrame08Block0025_checked
    ·
      by_cases h26_53 : b<39
      ·
        by_cases h26_39 : b<32
        ·
          by_cases h26_32 : b<29
          ·
            by_cases h26_29 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck true 3 heavyFrame08Block0026=true
              exact heavyFrame08Block0026_checked
            ·
              by_cases h27_29 : b<28
              ·
                have he : b=27 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0027=true
                exact heavyFrame08Block0027_checked
              ·
                have he : b=28 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0028=true
                exact heavyFrame08Block0028_checked
          ·
            by_cases h29_32 : b<30
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck true 3 heavyFrame08Block0029=true
              exact heavyFrame08Block0029_checked
            ·
              by_cases h30_32 : b<31
              ·
                have he : b=30 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0030=true
                exact heavyFrame08Block0030_checked
              ·
                have he : b=31 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0031=true
                exact heavyFrame08Block0031_checked
        ·
          by_cases h32_39 : b<35
          ·
            by_cases h32_35 : b<33
            ·
              have he : b=32 := by omega
              subst b
              change blockCheck true 3 heavyFrame08Block0032=true
              exact heavyFrame08Block0032_checked
            ·
              by_cases h33_35 : b<34
              ·
                have he : b=33 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0033=true
                exact heavyFrame08Block0033_checked
              ·
                have he : b=34 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0034=true
                exact heavyFrame08Block0034_checked
          ·
            by_cases h35_39 : b<37
            ·
              by_cases h35_37 : b<36
              ·
                have he : b=35 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0035=true
                exact heavyFrame08Block0035_checked
              ·
                have he : b=36 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0036=true
                exact heavyFrame08Block0036_checked
            ·
              by_cases h37_39 : b<38
              ·
                have he : b=37 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0037=true
                exact heavyFrame08Block0037_checked
              ·
                have he : b=38 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0038=true
                exact heavyFrame08Block0038_checked
      ·
        by_cases h39_53 : b<46
        ·
          by_cases h39_46 : b<42
          ·
            by_cases h39_42 : b<40
            ·
              have he : b=39 := by omega
              subst b
              change blockCheck true 3 heavyFrame08Block0039=true
              exact heavyFrame08Block0039_checked
            ·
              by_cases h40_42 : b<41
              ·
                have he : b=40 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0040=true
                exact heavyFrame08Block0040_checked
              ·
                have he : b=41 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0041=true
                exact heavyFrame08Block0041_checked
          ·
            by_cases h42_46 : b<44
            ·
              by_cases h42_44 : b<43
              ·
                have he : b=42 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0042=true
                exact heavyFrame08Block0042_checked
              ·
                have he : b=43 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0043=true
                exact heavyFrame08Block0043_checked
            ·
              by_cases h44_46 : b<45
              ·
                have he : b=44 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0044=true
                exact heavyFrame08Block0044_checked
              ·
                have he : b=45 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0045=true
                exact heavyFrame08Block0045_checked
        ·
          by_cases h46_53 : b<49
          ·
            by_cases h46_49 : b<47
            ·
              have he : b=46 := by omega
              subst b
              change blockCheck true 3 heavyFrame08Block0046=true
              exact heavyFrame08Block0046_checked
            ·
              by_cases h47_49 : b<48
              ·
                have he : b=47 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0047=true
                exact heavyFrame08Block0047_checked
              ·
                have he : b=48 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0048=true
                exact heavyFrame08Block0048_checked
          ·
            by_cases h49_53 : b<51
            ·
              by_cases h49_51 : b<50
              ·
                have he : b=49 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0049=true
                exact heavyFrame08Block0049_checked
              ·
                have he : b=50 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0050=true
                exact heavyFrame08Block0050_checked
            ·
              by_cases h51_53 : b<52
              ·
                have he : b=51 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0051=true
                exact heavyFrame08Block0051_checked
              ·
                have he : b=52 := by omega
                subst b
                change blockCheck true 3 heavyFrame08Block0052=true
                exact heavyFrame08Block0052_checked
  ·
    rw [heavyFrame08Block,if_neg hb]
    rfl

theorem frame08_blocks_size (b : Nat) (hb : 256*b<13485) : (heavyFrame08Block b).size=min 256 (13485-256*b) := by
  have bound : b<53 := by omega
  by_cases h0_53 : b<26
  ·
    by_cases h0_26 : b<13
    ·
      by_cases h0_13 : b<6
      ·
        by_cases h0_6 : b<3
        ·
          by_cases h0_3 : b<1
          ·
            have he : b=0 := by omega
            subst b
            change heavyFrame08Block0000.size=256
            exact (beq_iff_eq.mp heavyFrame08Block0000_size_checked)
          ·
            by_cases h1_3 : b<2
            ·
              have he : b=1 := by omega
              subst b
              change heavyFrame08Block0001.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0001_size_checked)
            ·
              have he : b=2 := by omega
              subst b
              change heavyFrame08Block0002.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0002_size_checked)
        ·
          by_cases h3_6 : b<4
          ·
            have he : b=3 := by omega
            subst b
            change heavyFrame08Block0003.size=256
            exact (beq_iff_eq.mp heavyFrame08Block0003_size_checked)
          ·
            by_cases h4_6 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change heavyFrame08Block0004.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0004_size_checked)
            ·
              have he : b=5 := by omega
              subst b
              change heavyFrame08Block0005.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0005_size_checked)
      ·
        by_cases h6_13 : b<9
        ·
          by_cases h6_9 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change heavyFrame08Block0006.size=256
            exact (beq_iff_eq.mp heavyFrame08Block0006_size_checked)
          ·
            by_cases h7_9 : b<8
            ·
              have he : b=7 := by omega
              subst b
              change heavyFrame08Block0007.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0007_size_checked)
            ·
              have he : b=8 := by omega
              subst b
              change heavyFrame08Block0008.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0008_size_checked)
        ·
          by_cases h9_13 : b<11
          ·
            by_cases h9_11 : b<10
            ·
              have he : b=9 := by omega
              subst b
              change heavyFrame08Block0009.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0009_size_checked)
            ·
              have he : b=10 := by omega
              subst b
              change heavyFrame08Block0010.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0010_size_checked)
          ·
            by_cases h11_13 : b<12
            ·
              have he : b=11 := by omega
              subst b
              change heavyFrame08Block0011.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0011_size_checked)
            ·
              have he : b=12 := by omega
              subst b
              change heavyFrame08Block0012.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0012_size_checked)
    ·
      by_cases h13_26 : b<19
      ·
        by_cases h13_19 : b<16
        ·
          by_cases h13_16 : b<14
          ·
            have he : b=13 := by omega
            subst b
            change heavyFrame08Block0013.size=256
            exact (beq_iff_eq.mp heavyFrame08Block0013_size_checked)
          ·
            by_cases h14_16 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change heavyFrame08Block0014.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0014_size_checked)
            ·
              have he : b=15 := by omega
              subst b
              change heavyFrame08Block0015.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0015_size_checked)
        ·
          by_cases h16_19 : b<17
          ·
            have he : b=16 := by omega
            subst b
            change heavyFrame08Block0016.size=256
            exact (beq_iff_eq.mp heavyFrame08Block0016_size_checked)
          ·
            by_cases h17_19 : b<18
            ·
              have he : b=17 := by omega
              subst b
              change heavyFrame08Block0017.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0017_size_checked)
            ·
              have he : b=18 := by omega
              subst b
              change heavyFrame08Block0018.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0018_size_checked)
      ·
        by_cases h19_26 : b<22
        ·
          by_cases h19_22 : b<20
          ·
            have he : b=19 := by omega
            subst b
            change heavyFrame08Block0019.size=256
            exact (beq_iff_eq.mp heavyFrame08Block0019_size_checked)
          ·
            by_cases h20_22 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change heavyFrame08Block0020.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0020_size_checked)
            ·
              have he : b=21 := by omega
              subst b
              change heavyFrame08Block0021.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0021_size_checked)
        ·
          by_cases h22_26 : b<24
          ·
            by_cases h22_24 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change heavyFrame08Block0022.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0022_size_checked)
            ·
              have he : b=23 := by omega
              subst b
              change heavyFrame08Block0023.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0023_size_checked)
          ·
            by_cases h24_26 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change heavyFrame08Block0024.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0024_size_checked)
            ·
              have he : b=25 := by omega
              subst b
              change heavyFrame08Block0025.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0025_size_checked)
  ·
    by_cases h26_53 : b<39
    ·
      by_cases h26_39 : b<32
      ·
        by_cases h26_32 : b<29
        ·
          by_cases h26_29 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change heavyFrame08Block0026.size=256
            exact (beq_iff_eq.mp heavyFrame08Block0026_size_checked)
          ·
            by_cases h27_29 : b<28
            ·
              have he : b=27 := by omega
              subst b
              change heavyFrame08Block0027.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0027_size_checked)
            ·
              have he : b=28 := by omega
              subst b
              change heavyFrame08Block0028.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0028_size_checked)
        ·
          by_cases h29_32 : b<30
          ·
            have he : b=29 := by omega
            subst b
            change heavyFrame08Block0029.size=256
            exact (beq_iff_eq.mp heavyFrame08Block0029_size_checked)
          ·
            by_cases h30_32 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change heavyFrame08Block0030.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0030_size_checked)
            ·
              have he : b=31 := by omega
              subst b
              change heavyFrame08Block0031.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0031_size_checked)
      ·
        by_cases h32_39 : b<35
        ·
          by_cases h32_35 : b<33
          ·
            have he : b=32 := by omega
            subst b
            change heavyFrame08Block0032.size=256
            exact (beq_iff_eq.mp heavyFrame08Block0032_size_checked)
          ·
            by_cases h33_35 : b<34
            ·
              have he : b=33 := by omega
              subst b
              change heavyFrame08Block0033.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0033_size_checked)
            ·
              have he : b=34 := by omega
              subst b
              change heavyFrame08Block0034.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0034_size_checked)
        ·
          by_cases h35_39 : b<37
          ·
            by_cases h35_37 : b<36
            ·
              have he : b=35 := by omega
              subst b
              change heavyFrame08Block0035.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0035_size_checked)
            ·
              have he : b=36 := by omega
              subst b
              change heavyFrame08Block0036.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0036_size_checked)
          ·
            by_cases h37_39 : b<38
            ·
              have he : b=37 := by omega
              subst b
              change heavyFrame08Block0037.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0037_size_checked)
            ·
              have he : b=38 := by omega
              subst b
              change heavyFrame08Block0038.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0038_size_checked)
    ·
      by_cases h39_53 : b<46
      ·
        by_cases h39_46 : b<42
        ·
          by_cases h39_42 : b<40
          ·
            have he : b=39 := by omega
            subst b
            change heavyFrame08Block0039.size=256
            exact (beq_iff_eq.mp heavyFrame08Block0039_size_checked)
          ·
            by_cases h40_42 : b<41
            ·
              have he : b=40 := by omega
              subst b
              change heavyFrame08Block0040.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0040_size_checked)
            ·
              have he : b=41 := by omega
              subst b
              change heavyFrame08Block0041.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0041_size_checked)
        ·
          by_cases h42_46 : b<44
          ·
            by_cases h42_44 : b<43
            ·
              have he : b=42 := by omega
              subst b
              change heavyFrame08Block0042.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0042_size_checked)
            ·
              have he : b=43 := by omega
              subst b
              change heavyFrame08Block0043.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0043_size_checked)
          ·
            by_cases h44_46 : b<45
            ·
              have he : b=44 := by omega
              subst b
              change heavyFrame08Block0044.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0044_size_checked)
            ·
              have he : b=45 := by omega
              subst b
              change heavyFrame08Block0045.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0045_size_checked)
      ·
        by_cases h46_53 : b<49
        ·
          by_cases h46_49 : b<47
          ·
            have he : b=46 := by omega
            subst b
            change heavyFrame08Block0046.size=256
            exact (beq_iff_eq.mp heavyFrame08Block0046_size_checked)
          ·
            by_cases h47_49 : b<48
            ·
              have he : b=47 := by omega
              subst b
              change heavyFrame08Block0047.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0047_size_checked)
            ·
              have he : b=48 := by omega
              subst b
              change heavyFrame08Block0048.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0048_size_checked)
        ·
          by_cases h49_53 : b<51
          ·
            by_cases h49_51 : b<50
            ·
              have he : b=49 := by omega
              subst b
              change heavyFrame08Block0049.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0049_size_checked)
            ·
              have he : b=50 := by omega
              subst b
              change heavyFrame08Block0050.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0050_size_checked)
          ·
            by_cases h51_53 : b<52
            ·
              have he : b=51 := by omega
              subst b
              change heavyFrame08Block0051.size=256
              exact (beq_iff_eq.mp heavyFrame08Block0051_size_checked)
            ·
              have he : b=52 := by omega
              subst b
              change heavyFrame08Block0052.size=173
              exact (beq_iff_eq.mp heavyFrame08Block0052_size_checked)

theorem frame08_blocks_boundary (b : Nat) (hb : 256*(b+1)<13485) :
    recordKey true (heavyFrame08Block b)[255]!<recordKey true (heavyFrame08Block (b+1))[0]! := by
  have bound : b<52 := by omega
  by_cases h0_52 : b<26
  ·
    by_cases h0_26 : b<13
    ·
      by_cases h0_13 : b<6
      ·
        by_cases h0_6 : b<3
        ·
          by_cases h0_3 : b<1
          ·
            have he : b=0 := by omega
            subst b
            change recordKey true heavyFrame08Block0000[255]!<recordKey true heavyFrame08Block0001[0]!
            have h := of_decide_eq_true heavyFrame08Block0001_boundary_checked
            rw [(beq_iff_eq.mp heavyFrame08Block0000_size_checked)] at h
            exact h
          ·
            by_cases h1_3 : b<2
            ·
              have he : b=1 := by omega
              subst b
              change recordKey true heavyFrame08Block0001[255]!<recordKey true heavyFrame08Block0002[0]!
              have h := of_decide_eq_true heavyFrame08Block0002_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame08Block0001_size_checked)] at h
              exact h
            ·
              have he : b=2 := by omega
              subst b
              change recordKey true heavyFrame08Block0002[255]!<recordKey true heavyFrame08Block0003[0]!
              have h := of_decide_eq_true heavyFrame08Block0003_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame08Block0002_size_checked)] at h
              exact h
        ·
          by_cases h3_6 : b<4
          ·
            have he : b=3 := by omega
            subst b
            change recordKey true heavyFrame08Block0003[255]!<recordKey true heavyFrame08Block0004[0]!
            have h := of_decide_eq_true heavyFrame08Block0004_boundary_checked
            rw [(beq_iff_eq.mp heavyFrame08Block0003_size_checked)] at h
            exact h
          ·
            by_cases h4_6 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change recordKey true heavyFrame08Block0004[255]!<recordKey true heavyFrame08Block0005[0]!
              have h := of_decide_eq_true heavyFrame08Block0005_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame08Block0004_size_checked)] at h
              exact h
            ·
              have he : b=5 := by omega
              subst b
              change recordKey true heavyFrame08Block0005[255]!<recordKey true heavyFrame08Block0006[0]!
              have h := of_decide_eq_true heavyFrame08Block0006_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame08Block0005_size_checked)] at h
              exact h
      ·
        by_cases h6_13 : b<9
        ·
          by_cases h6_9 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change recordKey true heavyFrame08Block0006[255]!<recordKey true heavyFrame08Block0007[0]!
            have h := of_decide_eq_true heavyFrame08Block0007_boundary_checked
            rw [(beq_iff_eq.mp heavyFrame08Block0006_size_checked)] at h
            exact h
          ·
            by_cases h7_9 : b<8
            ·
              have he : b=7 := by omega
              subst b
              change recordKey true heavyFrame08Block0007[255]!<recordKey true heavyFrame08Block0008[0]!
              have h := of_decide_eq_true heavyFrame08Block0008_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame08Block0007_size_checked)] at h
              exact h
            ·
              have he : b=8 := by omega
              subst b
              change recordKey true heavyFrame08Block0008[255]!<recordKey true heavyFrame08Block0009[0]!
              have h := of_decide_eq_true heavyFrame08Block0009_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame08Block0008_size_checked)] at h
              exact h
        ·
          by_cases h9_13 : b<11
          ·
            by_cases h9_11 : b<10
            ·
              have he : b=9 := by omega
              subst b
              change recordKey true heavyFrame08Block0009[255]!<recordKey true heavyFrame08Block0010[0]!
              have h := of_decide_eq_true heavyFrame08Block0010_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame08Block0009_size_checked)] at h
              exact h
            ·
              have he : b=10 := by omega
              subst b
              change recordKey true heavyFrame08Block0010[255]!<recordKey true heavyFrame08Block0011[0]!
              have h := of_decide_eq_true heavyFrame08Block0011_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame08Block0010_size_checked)] at h
              exact h
          ·
            by_cases h11_13 : b<12
            ·
              have he : b=11 := by omega
              subst b
              change recordKey true heavyFrame08Block0011[255]!<recordKey true heavyFrame08Block0012[0]!
              have h := of_decide_eq_true heavyFrame08Block0012_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame08Block0011_size_checked)] at h
              exact h
            ·
              have he : b=12 := by omega
              subst b
              change recordKey true heavyFrame08Block0012[255]!<recordKey true heavyFrame08Block0013[0]!
              have h := of_decide_eq_true heavyFrame08Block0013_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame08Block0012_size_checked)] at h
              exact h
    ·
      by_cases h13_26 : b<19
      ·
        by_cases h13_19 : b<16
        ·
          by_cases h13_16 : b<14
          ·
            have he : b=13 := by omega
            subst b
            change recordKey true heavyFrame08Block0013[255]!<recordKey true heavyFrame08Block0014[0]!
            have h := of_decide_eq_true heavyFrame08Block0014_boundary_checked
            rw [(beq_iff_eq.mp heavyFrame08Block0013_size_checked)] at h
            exact h
          ·
            by_cases h14_16 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change recordKey true heavyFrame08Block0014[255]!<recordKey true heavyFrame08Block0015[0]!
              have h := of_decide_eq_true heavyFrame08Block0015_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame08Block0014_size_checked)] at h
              exact h
            ·
              have he : b=15 := by omega
              subst b
              change recordKey true heavyFrame08Block0015[255]!<recordKey true heavyFrame08Block0016[0]!
              have h := of_decide_eq_true heavyFrame08Block0016_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame08Block0015_size_checked)] at h
              exact h
        ·
          by_cases h16_19 : b<17
          ·
            have he : b=16 := by omega
            subst b
            change recordKey true heavyFrame08Block0016[255]!<recordKey true heavyFrame08Block0017[0]!
            have h := of_decide_eq_true heavyFrame08Block0017_boundary_checked
            rw [(beq_iff_eq.mp heavyFrame08Block0016_size_checked)] at h
            exact h
          ·
            by_cases h17_19 : b<18
            ·
              have he : b=17 := by omega
              subst b
              change recordKey true heavyFrame08Block0017[255]!<recordKey true heavyFrame08Block0018[0]!
              have h := of_decide_eq_true heavyFrame08Block0018_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame08Block0017_size_checked)] at h
              exact h
            ·
              have he : b=18 := by omega
              subst b
              change recordKey true heavyFrame08Block0018[255]!<recordKey true heavyFrame08Block0019[0]!
              have h := of_decide_eq_true heavyFrame08Block0019_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame08Block0018_size_checked)] at h
              exact h
      ·
        by_cases h19_26 : b<22
        ·
          by_cases h19_22 : b<20
          ·
            have he : b=19 := by omega
            subst b
            change recordKey true heavyFrame08Block0019[255]!<recordKey true heavyFrame08Block0020[0]!
            have h := of_decide_eq_true heavyFrame08Block0020_boundary_checked
            rw [(beq_iff_eq.mp heavyFrame08Block0019_size_checked)] at h
            exact h
          ·
            by_cases h20_22 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change recordKey true heavyFrame08Block0020[255]!<recordKey true heavyFrame08Block0021[0]!
              have h := of_decide_eq_true heavyFrame08Block0021_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame08Block0020_size_checked)] at h
              exact h
            ·
              have he : b=21 := by omega
              subst b
              change recordKey true heavyFrame08Block0021[255]!<recordKey true heavyFrame08Block0022[0]!
              have h := of_decide_eq_true heavyFrame08Block0022_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame08Block0021_size_checked)] at h
              exact h
        ·
          by_cases h22_26 : b<24
          ·
            by_cases h22_24 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change recordKey true heavyFrame08Block0022[255]!<recordKey true heavyFrame08Block0023[0]!
              have h := of_decide_eq_true heavyFrame08Block0023_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame08Block0022_size_checked)] at h
              exact h
            ·
              have he : b=23 := by omega
              subst b
              change recordKey true heavyFrame08Block0023[255]!<recordKey true heavyFrame08Block0024[0]!
              have h := of_decide_eq_true heavyFrame08Block0024_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame08Block0023_size_checked)] at h
              exact h
          ·
            by_cases h24_26 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change recordKey true heavyFrame08Block0024[255]!<recordKey true heavyFrame08Block0025[0]!
              have h := of_decide_eq_true heavyFrame08Block0025_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame08Block0024_size_checked)] at h
              exact h
            ·
              have he : b=25 := by omega
              subst b
              change recordKey true heavyFrame08Block0025[255]!<recordKey true heavyFrame08Block0026[0]!
              have h := of_decide_eq_true heavyFrame08Block0026_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame08Block0025_size_checked)] at h
              exact h
  ·
    by_cases h26_52 : b<39
    ·
      by_cases h26_39 : b<32
      ·
        by_cases h26_32 : b<29
        ·
          by_cases h26_29 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change recordKey true heavyFrame08Block0026[255]!<recordKey true heavyFrame08Block0027[0]!
            have h := of_decide_eq_true heavyFrame08Block0027_boundary_checked
            rw [(beq_iff_eq.mp heavyFrame08Block0026_size_checked)] at h
            exact h
          ·
            by_cases h27_29 : b<28
            ·
              have he : b=27 := by omega
              subst b
              change recordKey true heavyFrame08Block0027[255]!<recordKey true heavyFrame08Block0028[0]!
              have h := of_decide_eq_true heavyFrame08Block0028_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame08Block0027_size_checked)] at h
              exact h
            ·
              have he : b=28 := by omega
              subst b
              change recordKey true heavyFrame08Block0028[255]!<recordKey true heavyFrame08Block0029[0]!
              have h := of_decide_eq_true heavyFrame08Block0029_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame08Block0028_size_checked)] at h
              exact h
        ·
          by_cases h29_32 : b<30
          ·
            have he : b=29 := by omega
            subst b
            change recordKey true heavyFrame08Block0029[255]!<recordKey true heavyFrame08Block0030[0]!
            have h := of_decide_eq_true heavyFrame08Block0030_boundary_checked
            rw [(beq_iff_eq.mp heavyFrame08Block0029_size_checked)] at h
            exact h
          ·
            by_cases h30_32 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change recordKey true heavyFrame08Block0030[255]!<recordKey true heavyFrame08Block0031[0]!
              have h := of_decide_eq_true heavyFrame08Block0031_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame08Block0030_size_checked)] at h
              exact h
            ·
              have he : b=31 := by omega
              subst b
              change recordKey true heavyFrame08Block0031[255]!<recordKey true heavyFrame08Block0032[0]!
              have h := of_decide_eq_true heavyFrame08Block0032_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame08Block0031_size_checked)] at h
              exact h
      ·
        by_cases h32_39 : b<35
        ·
          by_cases h32_35 : b<33
          ·
            have he : b=32 := by omega
            subst b
            change recordKey true heavyFrame08Block0032[255]!<recordKey true heavyFrame08Block0033[0]!
            have h := of_decide_eq_true heavyFrame08Block0033_boundary_checked
            rw [(beq_iff_eq.mp heavyFrame08Block0032_size_checked)] at h
            exact h
          ·
            by_cases h33_35 : b<34
            ·
              have he : b=33 := by omega
              subst b
              change recordKey true heavyFrame08Block0033[255]!<recordKey true heavyFrame08Block0034[0]!
              have h := of_decide_eq_true heavyFrame08Block0034_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame08Block0033_size_checked)] at h
              exact h
            ·
              have he : b=34 := by omega
              subst b
              change recordKey true heavyFrame08Block0034[255]!<recordKey true heavyFrame08Block0035[0]!
              have h := of_decide_eq_true heavyFrame08Block0035_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame08Block0034_size_checked)] at h
              exact h
        ·
          by_cases h35_39 : b<37
          ·
            by_cases h35_37 : b<36
            ·
              have he : b=35 := by omega
              subst b
              change recordKey true heavyFrame08Block0035[255]!<recordKey true heavyFrame08Block0036[0]!
              have h := of_decide_eq_true heavyFrame08Block0036_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame08Block0035_size_checked)] at h
              exact h
            ·
              have he : b=36 := by omega
              subst b
              change recordKey true heavyFrame08Block0036[255]!<recordKey true heavyFrame08Block0037[0]!
              have h := of_decide_eq_true heavyFrame08Block0037_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame08Block0036_size_checked)] at h
              exact h
          ·
            by_cases h37_39 : b<38
            ·
              have he : b=37 := by omega
              subst b
              change recordKey true heavyFrame08Block0037[255]!<recordKey true heavyFrame08Block0038[0]!
              have h := of_decide_eq_true heavyFrame08Block0038_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame08Block0037_size_checked)] at h
              exact h
            ·
              have he : b=38 := by omega
              subst b
              change recordKey true heavyFrame08Block0038[255]!<recordKey true heavyFrame08Block0039[0]!
              have h := of_decide_eq_true heavyFrame08Block0039_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame08Block0038_size_checked)] at h
              exact h
    ·
      by_cases h39_52 : b<45
      ·
        by_cases h39_45 : b<42
        ·
          by_cases h39_42 : b<40
          ·
            have he : b=39 := by omega
            subst b
            change recordKey true heavyFrame08Block0039[255]!<recordKey true heavyFrame08Block0040[0]!
            have h := of_decide_eq_true heavyFrame08Block0040_boundary_checked
            rw [(beq_iff_eq.mp heavyFrame08Block0039_size_checked)] at h
            exact h
          ·
            by_cases h40_42 : b<41
            ·
              have he : b=40 := by omega
              subst b
              change recordKey true heavyFrame08Block0040[255]!<recordKey true heavyFrame08Block0041[0]!
              have h := of_decide_eq_true heavyFrame08Block0041_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame08Block0040_size_checked)] at h
              exact h
            ·
              have he : b=41 := by omega
              subst b
              change recordKey true heavyFrame08Block0041[255]!<recordKey true heavyFrame08Block0042[0]!
              have h := of_decide_eq_true heavyFrame08Block0042_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame08Block0041_size_checked)] at h
              exact h
        ·
          by_cases h42_45 : b<43
          ·
            have he : b=42 := by omega
            subst b
            change recordKey true heavyFrame08Block0042[255]!<recordKey true heavyFrame08Block0043[0]!
            have h := of_decide_eq_true heavyFrame08Block0043_boundary_checked
            rw [(beq_iff_eq.mp heavyFrame08Block0042_size_checked)] at h
            exact h
          ·
            by_cases h43_45 : b<44
            ·
              have he : b=43 := by omega
              subst b
              change recordKey true heavyFrame08Block0043[255]!<recordKey true heavyFrame08Block0044[0]!
              have h := of_decide_eq_true heavyFrame08Block0044_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame08Block0043_size_checked)] at h
              exact h
            ·
              have he : b=44 := by omega
              subst b
              change recordKey true heavyFrame08Block0044[255]!<recordKey true heavyFrame08Block0045[0]!
              have h := of_decide_eq_true heavyFrame08Block0045_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame08Block0044_size_checked)] at h
              exact h
      ·
        by_cases h45_52 : b<48
        ·
          by_cases h45_48 : b<46
          ·
            have he : b=45 := by omega
            subst b
            change recordKey true heavyFrame08Block0045[255]!<recordKey true heavyFrame08Block0046[0]!
            have h := of_decide_eq_true heavyFrame08Block0046_boundary_checked
            rw [(beq_iff_eq.mp heavyFrame08Block0045_size_checked)] at h
            exact h
          ·
            by_cases h46_48 : b<47
            ·
              have he : b=46 := by omega
              subst b
              change recordKey true heavyFrame08Block0046[255]!<recordKey true heavyFrame08Block0047[0]!
              have h := of_decide_eq_true heavyFrame08Block0047_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame08Block0046_size_checked)] at h
              exact h
            ·
              have he : b=47 := by omega
              subst b
              change recordKey true heavyFrame08Block0047[255]!<recordKey true heavyFrame08Block0048[0]!
              have h := of_decide_eq_true heavyFrame08Block0048_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame08Block0047_size_checked)] at h
              exact h
        ·
          by_cases h48_52 : b<50
          ·
            by_cases h48_50 : b<49
            ·
              have he : b=48 := by omega
              subst b
              change recordKey true heavyFrame08Block0048[255]!<recordKey true heavyFrame08Block0049[0]!
              have h := of_decide_eq_true heavyFrame08Block0049_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame08Block0048_size_checked)] at h
              exact h
            ·
              have he : b=49 := by omega
              subst b
              change recordKey true heavyFrame08Block0049[255]!<recordKey true heavyFrame08Block0050[0]!
              have h := of_decide_eq_true heavyFrame08Block0050_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame08Block0049_size_checked)] at h
              exact h
          ·
            by_cases h50_52 : b<51
            ·
              have he : b=50 := by omega
              subst b
              change recordKey true heavyFrame08Block0050[255]!<recordKey true heavyFrame08Block0051[0]!
              have h := of_decide_eq_true heavyFrame08Block0051_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame08Block0050_size_checked)] at h
              exact h
            ·
              have he : b=51 := by omega
              subst b
              change recordKey true heavyFrame08Block0051[255]!<recordKey true heavyFrame08Block0052[0]!
              have h := of_decide_eq_true heavyFrame08Block0052_boundary_checked
              rw [(beq_iff_eq.mp heavyFrame08Block0051_size_checked)] at h
              exact h

theorem frame08_stream : FiniteCertificateBlocks.CheckedStream 13485 heavyFrame08Block (recordCheck true 3) (recordKey true) := by
  refine ⟨frame08_blocks_size,?_,?_,frame08_blocks_boundary⟩
  · intro b i hi
    exact block_records_sound _ _ _ (frame08_blocks_checked b) i hi
  · intro b i hi
    exact block_adjacent_sound _ _ _ (frame08_blocks_checked b) i hi

theorem frame08_accepted : AcceptedFrame true 3 13485 (fun i => FiniteCertificateBlocks.get heavyFrame08Block i.val) := by
  apply accepted_frame_of_stream _ _ _ _ frame08_stream
  decide +kernel

#print axioms frame08_stream
#print axioms frame08_accepted

end TanukiP62.HeavyShapeCover.CertificateData
