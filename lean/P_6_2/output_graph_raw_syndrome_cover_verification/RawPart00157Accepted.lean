import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00157Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part157Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part156Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00157_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00157Lookup b)=true := by
  by_cases hc : b<32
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5024=true
              exact rawFrame00Block5024_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5025=true
              exact rawFrame00Block5025_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5026=true
              exact rawFrame00Block5026_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5027=true
              exact rawFrame00Block5027_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5028=true
              exact rawFrame00Block5028_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5029=true
              exact rawFrame00Block5029_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5030=true
              exact rawFrame00Block5030_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5031=true
              exact rawFrame00Block5031_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5032=true
              exact rawFrame00Block5032_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5033=true
              exact rawFrame00Block5033_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5034=true
              exact rawFrame00Block5034_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5035=true
              exact rawFrame00Block5035_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5036=true
              exact rawFrame00Block5036_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5037=true
              exact rawFrame00Block5037_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5038=true
              exact rawFrame00Block5038_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5039=true
              exact rawFrame00Block5039_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5040=true
              exact rawFrame00Block5040_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5041=true
              exact rawFrame00Block5041_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5042=true
              exact rawFrame00Block5042_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5043=true
              exact rawFrame00Block5043_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5044=true
              exact rawFrame00Block5044_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5045=true
              exact rawFrame00Block5045_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5046=true
              exact rawFrame00Block5046_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5047=true
              exact rawFrame00Block5047_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5048=true
              exact rawFrame00Block5048_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5049=true
              exact rawFrame00Block5049_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5050=true
              exact rawFrame00Block5050_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5051=true
              exact rawFrame00Block5051_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5052=true
              exact rawFrame00Block5052_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5053=true
              exact rawFrame00Block5053_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5054=true
              exact rawFrame00Block5054_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5055=true
              exact rawFrame00Block5055_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00157Lookup b)=true
    rw [show rawPart00157Lookup b=#[] by simp only [rawPart00157Lookup,if_neg hc]]
    rfl

theorem RawPart00157_size (b : Nat) (hb : b<32) : (rawPart00157Lookup b).size=min 256 (1562275-256*(5024+b)) := by
  by_cases hc : b<32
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
              change rawFrame00Block5024.size=min 256 (1562275-256*(5024+0))
              have he : min 256 (1562275-256*(5024+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5024_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block5025.size=min 256 (1562275-256*(5024+1))
              have he : min 256 (1562275-256*(5024+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5025_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block5026.size=min 256 (1562275-256*(5024+2))
              have he : min 256 (1562275-256*(5024+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5026_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block5027.size=min 256 (1562275-256*(5024+3))
              have he : min 256 (1562275-256*(5024+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5027_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block5028.size=min 256 (1562275-256*(5024+4))
              have he : min 256 (1562275-256*(5024+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5028_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block5029.size=min 256 (1562275-256*(5024+5))
              have he : min 256 (1562275-256*(5024+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5029_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block5030.size=min 256 (1562275-256*(5024+6))
              have he : min 256 (1562275-256*(5024+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5030_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block5031.size=min 256 (1562275-256*(5024+7))
              have he : min 256 (1562275-256*(5024+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5031_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block5032.size=min 256 (1562275-256*(5024+8))
              have he : min 256 (1562275-256*(5024+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5032_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block5033.size=min 256 (1562275-256*(5024+9))
              have he : min 256 (1562275-256*(5024+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5033_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block5034.size=min 256 (1562275-256*(5024+10))
              have he : min 256 (1562275-256*(5024+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5034_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block5035.size=min 256 (1562275-256*(5024+11))
              have he : min 256 (1562275-256*(5024+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5035_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block5036.size=min 256 (1562275-256*(5024+12))
              have he : min 256 (1562275-256*(5024+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5036_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block5037.size=min 256 (1562275-256*(5024+13))
              have he : min 256 (1562275-256*(5024+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5037_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block5038.size=min 256 (1562275-256*(5024+14))
              have he : min 256 (1562275-256*(5024+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5038_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block5039.size=min 256 (1562275-256*(5024+15))
              have he : min 256 (1562275-256*(5024+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5039_size_checked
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
              change rawFrame00Block5040.size=min 256 (1562275-256*(5024+16))
              have he : min 256 (1562275-256*(5024+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5040_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block5041.size=min 256 (1562275-256*(5024+17))
              have he : min 256 (1562275-256*(5024+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5041_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block5042.size=min 256 (1562275-256*(5024+18))
              have he : min 256 (1562275-256*(5024+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5042_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block5043.size=min 256 (1562275-256*(5024+19))
              have he : min 256 (1562275-256*(5024+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5043_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block5044.size=min 256 (1562275-256*(5024+20))
              have he : min 256 (1562275-256*(5024+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5044_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block5045.size=min 256 (1562275-256*(5024+21))
              have he : min 256 (1562275-256*(5024+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5045_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block5046.size=min 256 (1562275-256*(5024+22))
              have he : min 256 (1562275-256*(5024+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5046_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block5047.size=min 256 (1562275-256*(5024+23))
              have he : min 256 (1562275-256*(5024+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5047_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block5048.size=min 256 (1562275-256*(5024+24))
              have he : min 256 (1562275-256*(5024+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5048_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block5049.size=min 256 (1562275-256*(5024+25))
              have he : min 256 (1562275-256*(5024+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5049_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block5050.size=min 256 (1562275-256*(5024+26))
              have he : min 256 (1562275-256*(5024+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5050_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block5051.size=min 256 (1562275-256*(5024+27))
              have he : min 256 (1562275-256*(5024+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5051_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block5052.size=min 256 (1562275-256*(5024+28))
              have he : min 256 (1562275-256*(5024+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5052_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block5053.size=min 256 (1562275-256*(5024+29))
              have he : min 256 (1562275-256*(5024+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5053_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block5054.size=min 256 (1562275-256*(5024+30))
              have he : min 256 (1562275-256*(5024+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5054_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block5055.size=min 256 (1562275-256*(5024+31))
              have he : min 256 (1562275-256*(5024+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5055_size_checked
  ·
    have he : 1562275≤256*(5024+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00157Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00157_boundary (b : Nat) (hb : b<32) (hpos : 0<5024+b) (hactive : 256*(5024+b)<1562275) :
    ((if b=0 then rawPart00157Previous else rawPart00157Lookup (b-1))[255]!).singletonWord <
      ((rawPart00157Lookup b)[0]!).singletonWord := by
  have hc : b<32 := by omega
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
            change (rawFrame00Block5023[255]!).singletonWord<(rawFrame00Block5024[0]!).singletonWord
            have hs : rawFrame00Block5023.size=256 := beq_iff_eq.mp rawFrame00Block5023_size_checked
            have hh := of_decide_eq_true rawFrame00Block5024_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block5024[255]!).singletonWord<(rawFrame00Block5025[0]!).singletonWord
            have hs : rawFrame00Block5024.size=256 := beq_iff_eq.mp rawFrame00Block5024_size_checked
            have hh := of_decide_eq_true rawFrame00Block5025_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block5025[255]!).singletonWord<(rawFrame00Block5026[0]!).singletonWord
            have hs : rawFrame00Block5025.size=256 := beq_iff_eq.mp rawFrame00Block5025_size_checked
            have hh := of_decide_eq_true rawFrame00Block5026_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block5026[255]!).singletonWord<(rawFrame00Block5027[0]!).singletonWord
            have hs : rawFrame00Block5026.size=256 := beq_iff_eq.mp rawFrame00Block5026_size_checked
            have hh := of_decide_eq_true rawFrame00Block5027_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block5027[255]!).singletonWord<(rawFrame00Block5028[0]!).singletonWord
            have hs : rawFrame00Block5027.size=256 := beq_iff_eq.mp rawFrame00Block5027_size_checked
            have hh := of_decide_eq_true rawFrame00Block5028_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block5028[255]!).singletonWord<(rawFrame00Block5029[0]!).singletonWord
            have hs : rawFrame00Block5028.size=256 := beq_iff_eq.mp rawFrame00Block5028_size_checked
            have hh := of_decide_eq_true rawFrame00Block5029_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block5029[255]!).singletonWord<(rawFrame00Block5030[0]!).singletonWord
            have hs : rawFrame00Block5029.size=256 := beq_iff_eq.mp rawFrame00Block5029_size_checked
            have hh := of_decide_eq_true rawFrame00Block5030_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block5030[255]!).singletonWord<(rawFrame00Block5031[0]!).singletonWord
            have hs : rawFrame00Block5030.size=256 := beq_iff_eq.mp rawFrame00Block5030_size_checked
            have hh := of_decide_eq_true rawFrame00Block5031_boundary_checked
            simpa only [hs] using hh
    ·
      by_cases h12 : b<12
      ·
        by_cases h10 : b<10
        ·
          by_cases h9 : b<9
          ·
            have he : b=8 := by omega
            subst b
            change (rawFrame00Block5031[255]!).singletonWord<(rawFrame00Block5032[0]!).singletonWord
            have hs : rawFrame00Block5031.size=256 := beq_iff_eq.mp rawFrame00Block5031_size_checked
            have hh := of_decide_eq_true rawFrame00Block5032_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block5032[255]!).singletonWord<(rawFrame00Block5033[0]!).singletonWord
            have hs : rawFrame00Block5032.size=256 := beq_iff_eq.mp rawFrame00Block5032_size_checked
            have hh := of_decide_eq_true rawFrame00Block5033_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block5033[255]!).singletonWord<(rawFrame00Block5034[0]!).singletonWord
            have hs : rawFrame00Block5033.size=256 := beq_iff_eq.mp rawFrame00Block5033_size_checked
            have hh := of_decide_eq_true rawFrame00Block5034_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block5034[255]!).singletonWord<(rawFrame00Block5035[0]!).singletonWord
            have hs : rawFrame00Block5034.size=256 := beq_iff_eq.mp rawFrame00Block5034_size_checked
            have hh := of_decide_eq_true rawFrame00Block5035_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block5035[255]!).singletonWord<(rawFrame00Block5036[0]!).singletonWord
            have hs : rawFrame00Block5035.size=256 := beq_iff_eq.mp rawFrame00Block5035_size_checked
            have hh := of_decide_eq_true rawFrame00Block5036_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block5036[255]!).singletonWord<(rawFrame00Block5037[0]!).singletonWord
            have hs : rawFrame00Block5036.size=256 := beq_iff_eq.mp rawFrame00Block5036_size_checked
            have hh := of_decide_eq_true rawFrame00Block5037_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block5037[255]!).singletonWord<(rawFrame00Block5038[0]!).singletonWord
            have hs : rawFrame00Block5037.size=256 := beq_iff_eq.mp rawFrame00Block5037_size_checked
            have hh := of_decide_eq_true rawFrame00Block5038_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block5038[255]!).singletonWord<(rawFrame00Block5039[0]!).singletonWord
            have hs : rawFrame00Block5038.size=256 := beq_iff_eq.mp rawFrame00Block5038_size_checked
            have hh := of_decide_eq_true rawFrame00Block5039_boundary_checked
            simpa only [hs] using hh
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
            change (rawFrame00Block5039[255]!).singletonWord<(rawFrame00Block5040[0]!).singletonWord
            have hs : rawFrame00Block5039.size=256 := beq_iff_eq.mp rawFrame00Block5039_size_checked
            have hh := of_decide_eq_true rawFrame00Block5040_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block5040[255]!).singletonWord<(rawFrame00Block5041[0]!).singletonWord
            have hs : rawFrame00Block5040.size=256 := beq_iff_eq.mp rawFrame00Block5040_size_checked
            have hh := of_decide_eq_true rawFrame00Block5041_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block5041[255]!).singletonWord<(rawFrame00Block5042[0]!).singletonWord
            have hs : rawFrame00Block5041.size=256 := beq_iff_eq.mp rawFrame00Block5041_size_checked
            have hh := of_decide_eq_true rawFrame00Block5042_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block5042[255]!).singletonWord<(rawFrame00Block5043[0]!).singletonWord
            have hs : rawFrame00Block5042.size=256 := beq_iff_eq.mp rawFrame00Block5042_size_checked
            have hh := of_decide_eq_true rawFrame00Block5043_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block5043[255]!).singletonWord<(rawFrame00Block5044[0]!).singletonWord
            have hs : rawFrame00Block5043.size=256 := beq_iff_eq.mp rawFrame00Block5043_size_checked
            have hh := of_decide_eq_true rawFrame00Block5044_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block5044[255]!).singletonWord<(rawFrame00Block5045[0]!).singletonWord
            have hs : rawFrame00Block5044.size=256 := beq_iff_eq.mp rawFrame00Block5044_size_checked
            have hh := of_decide_eq_true rawFrame00Block5045_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block5045[255]!).singletonWord<(rawFrame00Block5046[0]!).singletonWord
            have hs : rawFrame00Block5045.size=256 := beq_iff_eq.mp rawFrame00Block5045_size_checked
            have hh := of_decide_eq_true rawFrame00Block5046_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block5046[255]!).singletonWord<(rawFrame00Block5047[0]!).singletonWord
            have hs : rawFrame00Block5046.size=256 := beq_iff_eq.mp rawFrame00Block5046_size_checked
            have hh := of_decide_eq_true rawFrame00Block5047_boundary_checked
            simpa only [hs] using hh
    ·
      by_cases h28 : b<28
      ·
        by_cases h26 : b<26
        ·
          by_cases h25 : b<25
          ·
            have he : b=24 := by omega
            subst b
            change (rawFrame00Block5047[255]!).singletonWord<(rawFrame00Block5048[0]!).singletonWord
            have hs : rawFrame00Block5047.size=256 := beq_iff_eq.mp rawFrame00Block5047_size_checked
            have hh := of_decide_eq_true rawFrame00Block5048_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block5048[255]!).singletonWord<(rawFrame00Block5049[0]!).singletonWord
            have hs : rawFrame00Block5048.size=256 := beq_iff_eq.mp rawFrame00Block5048_size_checked
            have hh := of_decide_eq_true rawFrame00Block5049_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block5049[255]!).singletonWord<(rawFrame00Block5050[0]!).singletonWord
            have hs : rawFrame00Block5049.size=256 := beq_iff_eq.mp rawFrame00Block5049_size_checked
            have hh := of_decide_eq_true rawFrame00Block5050_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block5050[255]!).singletonWord<(rawFrame00Block5051[0]!).singletonWord
            have hs : rawFrame00Block5050.size=256 := beq_iff_eq.mp rawFrame00Block5050_size_checked
            have hh := of_decide_eq_true rawFrame00Block5051_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block5051[255]!).singletonWord<(rawFrame00Block5052[0]!).singletonWord
            have hs : rawFrame00Block5051.size=256 := beq_iff_eq.mp rawFrame00Block5051_size_checked
            have hh := of_decide_eq_true rawFrame00Block5052_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block5052[255]!).singletonWord<(rawFrame00Block5053[0]!).singletonWord
            have hs : rawFrame00Block5052.size=256 := beq_iff_eq.mp rawFrame00Block5052_size_checked
            have hh := of_decide_eq_true rawFrame00Block5053_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block5053[255]!).singletonWord<(rawFrame00Block5054[0]!).singletonWord
            have hs : rawFrame00Block5053.size=256 := beq_iff_eq.mp rawFrame00Block5053_size_checked
            have hh := of_decide_eq_true rawFrame00Block5054_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block5054[255]!).singletonWord<(rawFrame00Block5055[0]!).singletonWord
            have hs : rawFrame00Block5054.size=256 := beq_iff_eq.mp rawFrame00Block5054_size_checked
            have hh := of_decide_eq_true rawFrame00Block5055_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00157_checked
#print axioms RawPart00157_size
#print axioms RawPart00157_boundary

end TanukiP62.RawSyndromeCover.CertificateData
