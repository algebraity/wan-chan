import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00104Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part104Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part103Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00104_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00104Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3328=true
              exact rawFrame00Block3328_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3329=true
              exact rawFrame00Block3329_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3330=true
              exact rawFrame00Block3330_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3331=true
              exact rawFrame00Block3331_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3332=true
              exact rawFrame00Block3332_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3333=true
              exact rawFrame00Block3333_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3334=true
              exact rawFrame00Block3334_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3335=true
              exact rawFrame00Block3335_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3336=true
              exact rawFrame00Block3336_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3337=true
              exact rawFrame00Block3337_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3338=true
              exact rawFrame00Block3338_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3339=true
              exact rawFrame00Block3339_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3340=true
              exact rawFrame00Block3340_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3341=true
              exact rawFrame00Block3341_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3342=true
              exact rawFrame00Block3342_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3343=true
              exact rawFrame00Block3343_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3344=true
              exact rawFrame00Block3344_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3345=true
              exact rawFrame00Block3345_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3346=true
              exact rawFrame00Block3346_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3347=true
              exact rawFrame00Block3347_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3348=true
              exact rawFrame00Block3348_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3349=true
              exact rawFrame00Block3349_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3350=true
              exact rawFrame00Block3350_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3351=true
              exact rawFrame00Block3351_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3352=true
              exact rawFrame00Block3352_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3353=true
              exact rawFrame00Block3353_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3354=true
              exact rawFrame00Block3354_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3355=true
              exact rawFrame00Block3355_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3356=true
              exact rawFrame00Block3356_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3357=true
              exact rawFrame00Block3357_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3358=true
              exact rawFrame00Block3358_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3359=true
              exact rawFrame00Block3359_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00104Lookup b)=true
    rw [show rawPart00104Lookup b=#[] by simp only [rawPart00104Lookup,if_neg hc]]
    rfl

theorem RawPart00104_size (b : Nat) (hb : b<32) : (rawPart00104Lookup b).size=min 256 (1562275-256*(3328+b)) := by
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
              change rawFrame00Block3328.size=min 256 (1562275-256*(3328+0))
              have he : min 256 (1562275-256*(3328+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3328_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block3329.size=min 256 (1562275-256*(3328+1))
              have he : min 256 (1562275-256*(3328+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3329_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block3330.size=min 256 (1562275-256*(3328+2))
              have he : min 256 (1562275-256*(3328+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3330_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block3331.size=min 256 (1562275-256*(3328+3))
              have he : min 256 (1562275-256*(3328+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3331_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block3332.size=min 256 (1562275-256*(3328+4))
              have he : min 256 (1562275-256*(3328+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3332_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block3333.size=min 256 (1562275-256*(3328+5))
              have he : min 256 (1562275-256*(3328+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3333_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block3334.size=min 256 (1562275-256*(3328+6))
              have he : min 256 (1562275-256*(3328+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3334_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block3335.size=min 256 (1562275-256*(3328+7))
              have he : min 256 (1562275-256*(3328+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3335_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block3336.size=min 256 (1562275-256*(3328+8))
              have he : min 256 (1562275-256*(3328+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3336_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block3337.size=min 256 (1562275-256*(3328+9))
              have he : min 256 (1562275-256*(3328+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3337_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block3338.size=min 256 (1562275-256*(3328+10))
              have he : min 256 (1562275-256*(3328+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3338_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block3339.size=min 256 (1562275-256*(3328+11))
              have he : min 256 (1562275-256*(3328+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3339_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block3340.size=min 256 (1562275-256*(3328+12))
              have he : min 256 (1562275-256*(3328+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3340_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block3341.size=min 256 (1562275-256*(3328+13))
              have he : min 256 (1562275-256*(3328+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3341_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block3342.size=min 256 (1562275-256*(3328+14))
              have he : min 256 (1562275-256*(3328+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3342_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block3343.size=min 256 (1562275-256*(3328+15))
              have he : min 256 (1562275-256*(3328+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3343_size_checked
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
              change rawFrame00Block3344.size=min 256 (1562275-256*(3328+16))
              have he : min 256 (1562275-256*(3328+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3344_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block3345.size=min 256 (1562275-256*(3328+17))
              have he : min 256 (1562275-256*(3328+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3345_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block3346.size=min 256 (1562275-256*(3328+18))
              have he : min 256 (1562275-256*(3328+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3346_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block3347.size=min 256 (1562275-256*(3328+19))
              have he : min 256 (1562275-256*(3328+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3347_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block3348.size=min 256 (1562275-256*(3328+20))
              have he : min 256 (1562275-256*(3328+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3348_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block3349.size=min 256 (1562275-256*(3328+21))
              have he : min 256 (1562275-256*(3328+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3349_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block3350.size=min 256 (1562275-256*(3328+22))
              have he : min 256 (1562275-256*(3328+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3350_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block3351.size=min 256 (1562275-256*(3328+23))
              have he : min 256 (1562275-256*(3328+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3351_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block3352.size=min 256 (1562275-256*(3328+24))
              have he : min 256 (1562275-256*(3328+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3352_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block3353.size=min 256 (1562275-256*(3328+25))
              have he : min 256 (1562275-256*(3328+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3353_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block3354.size=min 256 (1562275-256*(3328+26))
              have he : min 256 (1562275-256*(3328+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3354_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block3355.size=min 256 (1562275-256*(3328+27))
              have he : min 256 (1562275-256*(3328+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3355_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block3356.size=min 256 (1562275-256*(3328+28))
              have he : min 256 (1562275-256*(3328+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3356_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block3357.size=min 256 (1562275-256*(3328+29))
              have he : min 256 (1562275-256*(3328+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3357_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block3358.size=min 256 (1562275-256*(3328+30))
              have he : min 256 (1562275-256*(3328+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3358_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block3359.size=min 256 (1562275-256*(3328+31))
              have he : min 256 (1562275-256*(3328+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3359_size_checked
  ·
    have he : 1562275≤256*(3328+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00104Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00104_boundary (b : Nat) (hb : b<32) (hpos : 0<3328+b) (hactive : 256*(3328+b)<1562275) :
    ((if b=0 then rawPart00104Previous else rawPart00104Lookup (b-1))[255]!).singletonWord <
      ((rawPart00104Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block3327[255]!).singletonWord<(rawFrame00Block3328[0]!).singletonWord
            have hs : rawFrame00Block3327.size=256 := beq_iff_eq.mp rawFrame00Block3327_size_checked
            have hh := of_decide_eq_true rawFrame00Block3328_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block3328[255]!).singletonWord<(rawFrame00Block3329[0]!).singletonWord
            have hs : rawFrame00Block3328.size=256 := beq_iff_eq.mp rawFrame00Block3328_size_checked
            have hh := of_decide_eq_true rawFrame00Block3329_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block3329[255]!).singletonWord<(rawFrame00Block3330[0]!).singletonWord
            have hs : rawFrame00Block3329.size=256 := beq_iff_eq.mp rawFrame00Block3329_size_checked
            have hh := of_decide_eq_true rawFrame00Block3330_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block3330[255]!).singletonWord<(rawFrame00Block3331[0]!).singletonWord
            have hs : rawFrame00Block3330.size=256 := beq_iff_eq.mp rawFrame00Block3330_size_checked
            have hh := of_decide_eq_true rawFrame00Block3331_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block3331[255]!).singletonWord<(rawFrame00Block3332[0]!).singletonWord
            have hs : rawFrame00Block3331.size=256 := beq_iff_eq.mp rawFrame00Block3331_size_checked
            have hh := of_decide_eq_true rawFrame00Block3332_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block3332[255]!).singletonWord<(rawFrame00Block3333[0]!).singletonWord
            have hs : rawFrame00Block3332.size=256 := beq_iff_eq.mp rawFrame00Block3332_size_checked
            have hh := of_decide_eq_true rawFrame00Block3333_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block3333[255]!).singletonWord<(rawFrame00Block3334[0]!).singletonWord
            have hs : rawFrame00Block3333.size=256 := beq_iff_eq.mp rawFrame00Block3333_size_checked
            have hh := of_decide_eq_true rawFrame00Block3334_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block3334[255]!).singletonWord<(rawFrame00Block3335[0]!).singletonWord
            have hs : rawFrame00Block3334.size=256 := beq_iff_eq.mp rawFrame00Block3334_size_checked
            have hh := of_decide_eq_true rawFrame00Block3335_boundary_checked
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
            change (rawFrame00Block3335[255]!).singletonWord<(rawFrame00Block3336[0]!).singletonWord
            have hs : rawFrame00Block3335.size=256 := beq_iff_eq.mp rawFrame00Block3335_size_checked
            have hh := of_decide_eq_true rawFrame00Block3336_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block3336[255]!).singletonWord<(rawFrame00Block3337[0]!).singletonWord
            have hs : rawFrame00Block3336.size=256 := beq_iff_eq.mp rawFrame00Block3336_size_checked
            have hh := of_decide_eq_true rawFrame00Block3337_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block3337[255]!).singletonWord<(rawFrame00Block3338[0]!).singletonWord
            have hs : rawFrame00Block3337.size=256 := beq_iff_eq.mp rawFrame00Block3337_size_checked
            have hh := of_decide_eq_true rawFrame00Block3338_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block3338[255]!).singletonWord<(rawFrame00Block3339[0]!).singletonWord
            have hs : rawFrame00Block3338.size=256 := beq_iff_eq.mp rawFrame00Block3338_size_checked
            have hh := of_decide_eq_true rawFrame00Block3339_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block3339[255]!).singletonWord<(rawFrame00Block3340[0]!).singletonWord
            have hs : rawFrame00Block3339.size=256 := beq_iff_eq.mp rawFrame00Block3339_size_checked
            have hh := of_decide_eq_true rawFrame00Block3340_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block3340[255]!).singletonWord<(rawFrame00Block3341[0]!).singletonWord
            have hs : rawFrame00Block3340.size=256 := beq_iff_eq.mp rawFrame00Block3340_size_checked
            have hh := of_decide_eq_true rawFrame00Block3341_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block3341[255]!).singletonWord<(rawFrame00Block3342[0]!).singletonWord
            have hs : rawFrame00Block3341.size=256 := beq_iff_eq.mp rawFrame00Block3341_size_checked
            have hh := of_decide_eq_true rawFrame00Block3342_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block3342[255]!).singletonWord<(rawFrame00Block3343[0]!).singletonWord
            have hs : rawFrame00Block3342.size=256 := beq_iff_eq.mp rawFrame00Block3342_size_checked
            have hh := of_decide_eq_true rawFrame00Block3343_boundary_checked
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
            change (rawFrame00Block3343[255]!).singletonWord<(rawFrame00Block3344[0]!).singletonWord
            have hs : rawFrame00Block3343.size=256 := beq_iff_eq.mp rawFrame00Block3343_size_checked
            have hh := of_decide_eq_true rawFrame00Block3344_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block3344[255]!).singletonWord<(rawFrame00Block3345[0]!).singletonWord
            have hs : rawFrame00Block3344.size=256 := beq_iff_eq.mp rawFrame00Block3344_size_checked
            have hh := of_decide_eq_true rawFrame00Block3345_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block3345[255]!).singletonWord<(rawFrame00Block3346[0]!).singletonWord
            have hs : rawFrame00Block3345.size=256 := beq_iff_eq.mp rawFrame00Block3345_size_checked
            have hh := of_decide_eq_true rawFrame00Block3346_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block3346[255]!).singletonWord<(rawFrame00Block3347[0]!).singletonWord
            have hs : rawFrame00Block3346.size=256 := beq_iff_eq.mp rawFrame00Block3346_size_checked
            have hh := of_decide_eq_true rawFrame00Block3347_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block3347[255]!).singletonWord<(rawFrame00Block3348[0]!).singletonWord
            have hs : rawFrame00Block3347.size=256 := beq_iff_eq.mp rawFrame00Block3347_size_checked
            have hh := of_decide_eq_true rawFrame00Block3348_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block3348[255]!).singletonWord<(rawFrame00Block3349[0]!).singletonWord
            have hs : rawFrame00Block3348.size=256 := beq_iff_eq.mp rawFrame00Block3348_size_checked
            have hh := of_decide_eq_true rawFrame00Block3349_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block3349[255]!).singletonWord<(rawFrame00Block3350[0]!).singletonWord
            have hs : rawFrame00Block3349.size=256 := beq_iff_eq.mp rawFrame00Block3349_size_checked
            have hh := of_decide_eq_true rawFrame00Block3350_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block3350[255]!).singletonWord<(rawFrame00Block3351[0]!).singletonWord
            have hs : rawFrame00Block3350.size=256 := beq_iff_eq.mp rawFrame00Block3350_size_checked
            have hh := of_decide_eq_true rawFrame00Block3351_boundary_checked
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
            change (rawFrame00Block3351[255]!).singletonWord<(rawFrame00Block3352[0]!).singletonWord
            have hs : rawFrame00Block3351.size=256 := beq_iff_eq.mp rawFrame00Block3351_size_checked
            have hh := of_decide_eq_true rawFrame00Block3352_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block3352[255]!).singletonWord<(rawFrame00Block3353[0]!).singletonWord
            have hs : rawFrame00Block3352.size=256 := beq_iff_eq.mp rawFrame00Block3352_size_checked
            have hh := of_decide_eq_true rawFrame00Block3353_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block3353[255]!).singletonWord<(rawFrame00Block3354[0]!).singletonWord
            have hs : rawFrame00Block3353.size=256 := beq_iff_eq.mp rawFrame00Block3353_size_checked
            have hh := of_decide_eq_true rawFrame00Block3354_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block3354[255]!).singletonWord<(rawFrame00Block3355[0]!).singletonWord
            have hs : rawFrame00Block3354.size=256 := beq_iff_eq.mp rawFrame00Block3354_size_checked
            have hh := of_decide_eq_true rawFrame00Block3355_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block3355[255]!).singletonWord<(rawFrame00Block3356[0]!).singletonWord
            have hs : rawFrame00Block3355.size=256 := beq_iff_eq.mp rawFrame00Block3355_size_checked
            have hh := of_decide_eq_true rawFrame00Block3356_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block3356[255]!).singletonWord<(rawFrame00Block3357[0]!).singletonWord
            have hs : rawFrame00Block3356.size=256 := beq_iff_eq.mp rawFrame00Block3356_size_checked
            have hh := of_decide_eq_true rawFrame00Block3357_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block3357[255]!).singletonWord<(rawFrame00Block3358[0]!).singletonWord
            have hs : rawFrame00Block3357.size=256 := beq_iff_eq.mp rawFrame00Block3357_size_checked
            have hh := of_decide_eq_true rawFrame00Block3358_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block3358[255]!).singletonWord<(rawFrame00Block3359[0]!).singletonWord
            have hs : rawFrame00Block3358.size=256 := beq_iff_eq.mp rawFrame00Block3358_size_checked
            have hh := of_decide_eq_true rawFrame00Block3359_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00104_checked
#print axioms RawPart00104_size
#print axioms RawPart00104_boundary

end TanukiP62.RawSyndromeCover.CertificateData
