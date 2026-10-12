import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00120Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part120Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part119Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00120_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00120Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3840=true
              exact rawFrame00Block3840_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3841=true
              exact rawFrame00Block3841_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3842=true
              exact rawFrame00Block3842_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3843=true
              exact rawFrame00Block3843_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3844=true
              exact rawFrame00Block3844_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3845=true
              exact rawFrame00Block3845_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3846=true
              exact rawFrame00Block3846_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3847=true
              exact rawFrame00Block3847_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3848=true
              exact rawFrame00Block3848_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3849=true
              exact rawFrame00Block3849_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3850=true
              exact rawFrame00Block3850_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3851=true
              exact rawFrame00Block3851_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3852=true
              exact rawFrame00Block3852_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3853=true
              exact rawFrame00Block3853_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3854=true
              exact rawFrame00Block3854_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3855=true
              exact rawFrame00Block3855_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3856=true
              exact rawFrame00Block3856_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3857=true
              exact rawFrame00Block3857_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3858=true
              exact rawFrame00Block3858_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3859=true
              exact rawFrame00Block3859_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3860=true
              exact rawFrame00Block3860_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3861=true
              exact rawFrame00Block3861_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3862=true
              exact rawFrame00Block3862_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3863=true
              exact rawFrame00Block3863_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3864=true
              exact rawFrame00Block3864_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3865=true
              exact rawFrame00Block3865_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3866=true
              exact rawFrame00Block3866_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3867=true
              exact rawFrame00Block3867_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3868=true
              exact rawFrame00Block3868_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3869=true
              exact rawFrame00Block3869_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3870=true
              exact rawFrame00Block3870_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3871=true
              exact rawFrame00Block3871_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00120Lookup b)=true
    rw [show rawPart00120Lookup b=#[] by simp only [rawPart00120Lookup,if_neg hc]]
    rfl

theorem RawPart00120_size (b : Nat) (hb : b<32) : (rawPart00120Lookup b).size=min 256 (1562275-256*(3840+b)) := by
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
              change rawFrame00Block3840.size=min 256 (1562275-256*(3840+0))
              have he : min 256 (1562275-256*(3840+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3840_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block3841.size=min 256 (1562275-256*(3840+1))
              have he : min 256 (1562275-256*(3840+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3841_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block3842.size=min 256 (1562275-256*(3840+2))
              have he : min 256 (1562275-256*(3840+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3842_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block3843.size=min 256 (1562275-256*(3840+3))
              have he : min 256 (1562275-256*(3840+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3843_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block3844.size=min 256 (1562275-256*(3840+4))
              have he : min 256 (1562275-256*(3840+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3844_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block3845.size=min 256 (1562275-256*(3840+5))
              have he : min 256 (1562275-256*(3840+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3845_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block3846.size=min 256 (1562275-256*(3840+6))
              have he : min 256 (1562275-256*(3840+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3846_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block3847.size=min 256 (1562275-256*(3840+7))
              have he : min 256 (1562275-256*(3840+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3847_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block3848.size=min 256 (1562275-256*(3840+8))
              have he : min 256 (1562275-256*(3840+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3848_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block3849.size=min 256 (1562275-256*(3840+9))
              have he : min 256 (1562275-256*(3840+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3849_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block3850.size=min 256 (1562275-256*(3840+10))
              have he : min 256 (1562275-256*(3840+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3850_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block3851.size=min 256 (1562275-256*(3840+11))
              have he : min 256 (1562275-256*(3840+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3851_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block3852.size=min 256 (1562275-256*(3840+12))
              have he : min 256 (1562275-256*(3840+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3852_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block3853.size=min 256 (1562275-256*(3840+13))
              have he : min 256 (1562275-256*(3840+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3853_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block3854.size=min 256 (1562275-256*(3840+14))
              have he : min 256 (1562275-256*(3840+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3854_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block3855.size=min 256 (1562275-256*(3840+15))
              have he : min 256 (1562275-256*(3840+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3855_size_checked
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
              change rawFrame00Block3856.size=min 256 (1562275-256*(3840+16))
              have he : min 256 (1562275-256*(3840+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3856_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block3857.size=min 256 (1562275-256*(3840+17))
              have he : min 256 (1562275-256*(3840+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3857_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block3858.size=min 256 (1562275-256*(3840+18))
              have he : min 256 (1562275-256*(3840+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3858_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block3859.size=min 256 (1562275-256*(3840+19))
              have he : min 256 (1562275-256*(3840+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3859_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block3860.size=min 256 (1562275-256*(3840+20))
              have he : min 256 (1562275-256*(3840+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3860_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block3861.size=min 256 (1562275-256*(3840+21))
              have he : min 256 (1562275-256*(3840+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3861_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block3862.size=min 256 (1562275-256*(3840+22))
              have he : min 256 (1562275-256*(3840+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3862_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block3863.size=min 256 (1562275-256*(3840+23))
              have he : min 256 (1562275-256*(3840+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3863_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block3864.size=min 256 (1562275-256*(3840+24))
              have he : min 256 (1562275-256*(3840+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3864_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block3865.size=min 256 (1562275-256*(3840+25))
              have he : min 256 (1562275-256*(3840+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3865_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block3866.size=min 256 (1562275-256*(3840+26))
              have he : min 256 (1562275-256*(3840+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3866_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block3867.size=min 256 (1562275-256*(3840+27))
              have he : min 256 (1562275-256*(3840+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3867_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block3868.size=min 256 (1562275-256*(3840+28))
              have he : min 256 (1562275-256*(3840+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3868_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block3869.size=min 256 (1562275-256*(3840+29))
              have he : min 256 (1562275-256*(3840+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3869_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block3870.size=min 256 (1562275-256*(3840+30))
              have he : min 256 (1562275-256*(3840+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3870_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block3871.size=min 256 (1562275-256*(3840+31))
              have he : min 256 (1562275-256*(3840+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3871_size_checked
  ·
    have he : 1562275≤256*(3840+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00120Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00120_boundary (b : Nat) (hb : b<32) (hpos : 0<3840+b) (hactive : 256*(3840+b)<1562275) :
    ((if b=0 then rawPart00120Previous else rawPart00120Lookup (b-1))[255]!).singletonWord <
      ((rawPart00120Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block3839[255]!).singletonWord<(rawFrame00Block3840[0]!).singletonWord
            have hs : rawFrame00Block3839.size=256 := beq_iff_eq.mp rawFrame00Block3839_size_checked
            have hh := of_decide_eq_true rawFrame00Block3840_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block3840[255]!).singletonWord<(rawFrame00Block3841[0]!).singletonWord
            have hs : rawFrame00Block3840.size=256 := beq_iff_eq.mp rawFrame00Block3840_size_checked
            have hh := of_decide_eq_true rawFrame00Block3841_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block3841[255]!).singletonWord<(rawFrame00Block3842[0]!).singletonWord
            have hs : rawFrame00Block3841.size=256 := beq_iff_eq.mp rawFrame00Block3841_size_checked
            have hh := of_decide_eq_true rawFrame00Block3842_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block3842[255]!).singletonWord<(rawFrame00Block3843[0]!).singletonWord
            have hs : rawFrame00Block3842.size=256 := beq_iff_eq.mp rawFrame00Block3842_size_checked
            have hh := of_decide_eq_true rawFrame00Block3843_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block3843[255]!).singletonWord<(rawFrame00Block3844[0]!).singletonWord
            have hs : rawFrame00Block3843.size=256 := beq_iff_eq.mp rawFrame00Block3843_size_checked
            have hh := of_decide_eq_true rawFrame00Block3844_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block3844[255]!).singletonWord<(rawFrame00Block3845[0]!).singletonWord
            have hs : rawFrame00Block3844.size=256 := beq_iff_eq.mp rawFrame00Block3844_size_checked
            have hh := of_decide_eq_true rawFrame00Block3845_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block3845[255]!).singletonWord<(rawFrame00Block3846[0]!).singletonWord
            have hs : rawFrame00Block3845.size=256 := beq_iff_eq.mp rawFrame00Block3845_size_checked
            have hh := of_decide_eq_true rawFrame00Block3846_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block3846[255]!).singletonWord<(rawFrame00Block3847[0]!).singletonWord
            have hs : rawFrame00Block3846.size=256 := beq_iff_eq.mp rawFrame00Block3846_size_checked
            have hh := of_decide_eq_true rawFrame00Block3847_boundary_checked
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
            change (rawFrame00Block3847[255]!).singletonWord<(rawFrame00Block3848[0]!).singletonWord
            have hs : rawFrame00Block3847.size=256 := beq_iff_eq.mp rawFrame00Block3847_size_checked
            have hh := of_decide_eq_true rawFrame00Block3848_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block3848[255]!).singletonWord<(rawFrame00Block3849[0]!).singletonWord
            have hs : rawFrame00Block3848.size=256 := beq_iff_eq.mp rawFrame00Block3848_size_checked
            have hh := of_decide_eq_true rawFrame00Block3849_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block3849[255]!).singletonWord<(rawFrame00Block3850[0]!).singletonWord
            have hs : rawFrame00Block3849.size=256 := beq_iff_eq.mp rawFrame00Block3849_size_checked
            have hh := of_decide_eq_true rawFrame00Block3850_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block3850[255]!).singletonWord<(rawFrame00Block3851[0]!).singletonWord
            have hs : rawFrame00Block3850.size=256 := beq_iff_eq.mp rawFrame00Block3850_size_checked
            have hh := of_decide_eq_true rawFrame00Block3851_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block3851[255]!).singletonWord<(rawFrame00Block3852[0]!).singletonWord
            have hs : rawFrame00Block3851.size=256 := beq_iff_eq.mp rawFrame00Block3851_size_checked
            have hh := of_decide_eq_true rawFrame00Block3852_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block3852[255]!).singletonWord<(rawFrame00Block3853[0]!).singletonWord
            have hs : rawFrame00Block3852.size=256 := beq_iff_eq.mp rawFrame00Block3852_size_checked
            have hh := of_decide_eq_true rawFrame00Block3853_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block3853[255]!).singletonWord<(rawFrame00Block3854[0]!).singletonWord
            have hs : rawFrame00Block3853.size=256 := beq_iff_eq.mp rawFrame00Block3853_size_checked
            have hh := of_decide_eq_true rawFrame00Block3854_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block3854[255]!).singletonWord<(rawFrame00Block3855[0]!).singletonWord
            have hs : rawFrame00Block3854.size=256 := beq_iff_eq.mp rawFrame00Block3854_size_checked
            have hh := of_decide_eq_true rawFrame00Block3855_boundary_checked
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
            change (rawFrame00Block3855[255]!).singletonWord<(rawFrame00Block3856[0]!).singletonWord
            have hs : rawFrame00Block3855.size=256 := beq_iff_eq.mp rawFrame00Block3855_size_checked
            have hh := of_decide_eq_true rawFrame00Block3856_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block3856[255]!).singletonWord<(rawFrame00Block3857[0]!).singletonWord
            have hs : rawFrame00Block3856.size=256 := beq_iff_eq.mp rawFrame00Block3856_size_checked
            have hh := of_decide_eq_true rawFrame00Block3857_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block3857[255]!).singletonWord<(rawFrame00Block3858[0]!).singletonWord
            have hs : rawFrame00Block3857.size=256 := beq_iff_eq.mp rawFrame00Block3857_size_checked
            have hh := of_decide_eq_true rawFrame00Block3858_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block3858[255]!).singletonWord<(rawFrame00Block3859[0]!).singletonWord
            have hs : rawFrame00Block3858.size=256 := beq_iff_eq.mp rawFrame00Block3858_size_checked
            have hh := of_decide_eq_true rawFrame00Block3859_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block3859[255]!).singletonWord<(rawFrame00Block3860[0]!).singletonWord
            have hs : rawFrame00Block3859.size=256 := beq_iff_eq.mp rawFrame00Block3859_size_checked
            have hh := of_decide_eq_true rawFrame00Block3860_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block3860[255]!).singletonWord<(rawFrame00Block3861[0]!).singletonWord
            have hs : rawFrame00Block3860.size=256 := beq_iff_eq.mp rawFrame00Block3860_size_checked
            have hh := of_decide_eq_true rawFrame00Block3861_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block3861[255]!).singletonWord<(rawFrame00Block3862[0]!).singletonWord
            have hs : rawFrame00Block3861.size=256 := beq_iff_eq.mp rawFrame00Block3861_size_checked
            have hh := of_decide_eq_true rawFrame00Block3862_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block3862[255]!).singletonWord<(rawFrame00Block3863[0]!).singletonWord
            have hs : rawFrame00Block3862.size=256 := beq_iff_eq.mp rawFrame00Block3862_size_checked
            have hh := of_decide_eq_true rawFrame00Block3863_boundary_checked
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
            change (rawFrame00Block3863[255]!).singletonWord<(rawFrame00Block3864[0]!).singletonWord
            have hs : rawFrame00Block3863.size=256 := beq_iff_eq.mp rawFrame00Block3863_size_checked
            have hh := of_decide_eq_true rawFrame00Block3864_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block3864[255]!).singletonWord<(rawFrame00Block3865[0]!).singletonWord
            have hs : rawFrame00Block3864.size=256 := beq_iff_eq.mp rawFrame00Block3864_size_checked
            have hh := of_decide_eq_true rawFrame00Block3865_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block3865[255]!).singletonWord<(rawFrame00Block3866[0]!).singletonWord
            have hs : rawFrame00Block3865.size=256 := beq_iff_eq.mp rawFrame00Block3865_size_checked
            have hh := of_decide_eq_true rawFrame00Block3866_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block3866[255]!).singletonWord<(rawFrame00Block3867[0]!).singletonWord
            have hs : rawFrame00Block3866.size=256 := beq_iff_eq.mp rawFrame00Block3866_size_checked
            have hh := of_decide_eq_true rawFrame00Block3867_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block3867[255]!).singletonWord<(rawFrame00Block3868[0]!).singletonWord
            have hs : rawFrame00Block3867.size=256 := beq_iff_eq.mp rawFrame00Block3867_size_checked
            have hh := of_decide_eq_true rawFrame00Block3868_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block3868[255]!).singletonWord<(rawFrame00Block3869[0]!).singletonWord
            have hs : rawFrame00Block3868.size=256 := beq_iff_eq.mp rawFrame00Block3868_size_checked
            have hh := of_decide_eq_true rawFrame00Block3869_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block3869[255]!).singletonWord<(rawFrame00Block3870[0]!).singletonWord
            have hs : rawFrame00Block3869.size=256 := beq_iff_eq.mp rawFrame00Block3869_size_checked
            have hh := of_decide_eq_true rawFrame00Block3870_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block3870[255]!).singletonWord<(rawFrame00Block3871[0]!).singletonWord
            have hs : rawFrame00Block3870.size=256 := beq_iff_eq.mp rawFrame00Block3870_size_checked
            have hh := of_decide_eq_true rawFrame00Block3871_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00120_checked
#print axioms RawPart00120_size
#print axioms RawPart00120_boundary

end TanukiP62.RawSyndromeCover.CertificateData
