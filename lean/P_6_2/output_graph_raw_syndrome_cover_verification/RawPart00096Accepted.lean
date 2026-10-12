import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00096Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part096Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part095Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00096_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00096Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3072=true
              exact rawFrame00Block3072_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3073=true
              exact rawFrame00Block3073_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3074=true
              exact rawFrame00Block3074_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3075=true
              exact rawFrame00Block3075_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3076=true
              exact rawFrame00Block3076_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3077=true
              exact rawFrame00Block3077_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3078=true
              exact rawFrame00Block3078_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3079=true
              exact rawFrame00Block3079_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3080=true
              exact rawFrame00Block3080_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3081=true
              exact rawFrame00Block3081_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3082=true
              exact rawFrame00Block3082_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3083=true
              exact rawFrame00Block3083_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3084=true
              exact rawFrame00Block3084_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3085=true
              exact rawFrame00Block3085_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3086=true
              exact rawFrame00Block3086_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3087=true
              exact rawFrame00Block3087_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3088=true
              exact rawFrame00Block3088_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3089=true
              exact rawFrame00Block3089_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3090=true
              exact rawFrame00Block3090_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3091=true
              exact rawFrame00Block3091_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3092=true
              exact rawFrame00Block3092_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3093=true
              exact rawFrame00Block3093_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3094=true
              exact rawFrame00Block3094_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3095=true
              exact rawFrame00Block3095_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3096=true
              exact rawFrame00Block3096_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3097=true
              exact rawFrame00Block3097_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3098=true
              exact rawFrame00Block3098_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3099=true
              exact rawFrame00Block3099_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3100=true
              exact rawFrame00Block3100_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3101=true
              exact rawFrame00Block3101_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3102=true
              exact rawFrame00Block3102_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3103=true
              exact rawFrame00Block3103_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00096Lookup b)=true
    rw [show rawPart00096Lookup b=#[] by simp only [rawPart00096Lookup,if_neg hc]]
    rfl

theorem RawPart00096_size (b : Nat) (hb : b<32) : (rawPart00096Lookup b).size=min 256 (1562275-256*(3072+b)) := by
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
              change rawFrame00Block3072.size=min 256 (1562275-256*(3072+0))
              have he : min 256 (1562275-256*(3072+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3072_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block3073.size=min 256 (1562275-256*(3072+1))
              have he : min 256 (1562275-256*(3072+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3073_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block3074.size=min 256 (1562275-256*(3072+2))
              have he : min 256 (1562275-256*(3072+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3074_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block3075.size=min 256 (1562275-256*(3072+3))
              have he : min 256 (1562275-256*(3072+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3075_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block3076.size=min 256 (1562275-256*(3072+4))
              have he : min 256 (1562275-256*(3072+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3076_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block3077.size=min 256 (1562275-256*(3072+5))
              have he : min 256 (1562275-256*(3072+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3077_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block3078.size=min 256 (1562275-256*(3072+6))
              have he : min 256 (1562275-256*(3072+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3078_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block3079.size=min 256 (1562275-256*(3072+7))
              have he : min 256 (1562275-256*(3072+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3079_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block3080.size=min 256 (1562275-256*(3072+8))
              have he : min 256 (1562275-256*(3072+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3080_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block3081.size=min 256 (1562275-256*(3072+9))
              have he : min 256 (1562275-256*(3072+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3081_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block3082.size=min 256 (1562275-256*(3072+10))
              have he : min 256 (1562275-256*(3072+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3082_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block3083.size=min 256 (1562275-256*(3072+11))
              have he : min 256 (1562275-256*(3072+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3083_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block3084.size=min 256 (1562275-256*(3072+12))
              have he : min 256 (1562275-256*(3072+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3084_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block3085.size=min 256 (1562275-256*(3072+13))
              have he : min 256 (1562275-256*(3072+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3085_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block3086.size=min 256 (1562275-256*(3072+14))
              have he : min 256 (1562275-256*(3072+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3086_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block3087.size=min 256 (1562275-256*(3072+15))
              have he : min 256 (1562275-256*(3072+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3087_size_checked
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
              change rawFrame00Block3088.size=min 256 (1562275-256*(3072+16))
              have he : min 256 (1562275-256*(3072+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3088_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block3089.size=min 256 (1562275-256*(3072+17))
              have he : min 256 (1562275-256*(3072+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3089_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block3090.size=min 256 (1562275-256*(3072+18))
              have he : min 256 (1562275-256*(3072+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3090_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block3091.size=min 256 (1562275-256*(3072+19))
              have he : min 256 (1562275-256*(3072+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3091_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block3092.size=min 256 (1562275-256*(3072+20))
              have he : min 256 (1562275-256*(3072+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3092_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block3093.size=min 256 (1562275-256*(3072+21))
              have he : min 256 (1562275-256*(3072+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3093_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block3094.size=min 256 (1562275-256*(3072+22))
              have he : min 256 (1562275-256*(3072+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3094_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block3095.size=min 256 (1562275-256*(3072+23))
              have he : min 256 (1562275-256*(3072+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3095_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block3096.size=min 256 (1562275-256*(3072+24))
              have he : min 256 (1562275-256*(3072+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3096_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block3097.size=min 256 (1562275-256*(3072+25))
              have he : min 256 (1562275-256*(3072+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3097_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block3098.size=min 256 (1562275-256*(3072+26))
              have he : min 256 (1562275-256*(3072+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3098_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block3099.size=min 256 (1562275-256*(3072+27))
              have he : min 256 (1562275-256*(3072+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3099_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block3100.size=min 256 (1562275-256*(3072+28))
              have he : min 256 (1562275-256*(3072+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3100_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block3101.size=min 256 (1562275-256*(3072+29))
              have he : min 256 (1562275-256*(3072+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3101_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block3102.size=min 256 (1562275-256*(3072+30))
              have he : min 256 (1562275-256*(3072+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3102_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block3103.size=min 256 (1562275-256*(3072+31))
              have he : min 256 (1562275-256*(3072+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3103_size_checked
  ·
    have he : 1562275≤256*(3072+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00096Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00096_boundary (b : Nat) (hb : b<32) (hpos : 0<3072+b) (hactive : 256*(3072+b)<1562275) :
    ((if b=0 then rawPart00096Previous else rawPart00096Lookup (b-1))[255]!).singletonWord <
      ((rawPart00096Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block3071[255]!).singletonWord<(rawFrame00Block3072[0]!).singletonWord
            have hs : rawFrame00Block3071.size=256 := beq_iff_eq.mp rawFrame00Block3071_size_checked
            have hh := of_decide_eq_true rawFrame00Block3072_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block3072[255]!).singletonWord<(rawFrame00Block3073[0]!).singletonWord
            have hs : rawFrame00Block3072.size=256 := beq_iff_eq.mp rawFrame00Block3072_size_checked
            have hh := of_decide_eq_true rawFrame00Block3073_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block3073[255]!).singletonWord<(rawFrame00Block3074[0]!).singletonWord
            have hs : rawFrame00Block3073.size=256 := beq_iff_eq.mp rawFrame00Block3073_size_checked
            have hh := of_decide_eq_true rawFrame00Block3074_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block3074[255]!).singletonWord<(rawFrame00Block3075[0]!).singletonWord
            have hs : rawFrame00Block3074.size=256 := beq_iff_eq.mp rawFrame00Block3074_size_checked
            have hh := of_decide_eq_true rawFrame00Block3075_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block3075[255]!).singletonWord<(rawFrame00Block3076[0]!).singletonWord
            have hs : rawFrame00Block3075.size=256 := beq_iff_eq.mp rawFrame00Block3075_size_checked
            have hh := of_decide_eq_true rawFrame00Block3076_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block3076[255]!).singletonWord<(rawFrame00Block3077[0]!).singletonWord
            have hs : rawFrame00Block3076.size=256 := beq_iff_eq.mp rawFrame00Block3076_size_checked
            have hh := of_decide_eq_true rawFrame00Block3077_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block3077[255]!).singletonWord<(rawFrame00Block3078[0]!).singletonWord
            have hs : rawFrame00Block3077.size=256 := beq_iff_eq.mp rawFrame00Block3077_size_checked
            have hh := of_decide_eq_true rawFrame00Block3078_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block3078[255]!).singletonWord<(rawFrame00Block3079[0]!).singletonWord
            have hs : rawFrame00Block3078.size=256 := beq_iff_eq.mp rawFrame00Block3078_size_checked
            have hh := of_decide_eq_true rawFrame00Block3079_boundary_checked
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
            change (rawFrame00Block3079[255]!).singletonWord<(rawFrame00Block3080[0]!).singletonWord
            have hs : rawFrame00Block3079.size=256 := beq_iff_eq.mp rawFrame00Block3079_size_checked
            have hh := of_decide_eq_true rawFrame00Block3080_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block3080[255]!).singletonWord<(rawFrame00Block3081[0]!).singletonWord
            have hs : rawFrame00Block3080.size=256 := beq_iff_eq.mp rawFrame00Block3080_size_checked
            have hh := of_decide_eq_true rawFrame00Block3081_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block3081[255]!).singletonWord<(rawFrame00Block3082[0]!).singletonWord
            have hs : rawFrame00Block3081.size=256 := beq_iff_eq.mp rawFrame00Block3081_size_checked
            have hh := of_decide_eq_true rawFrame00Block3082_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block3082[255]!).singletonWord<(rawFrame00Block3083[0]!).singletonWord
            have hs : rawFrame00Block3082.size=256 := beq_iff_eq.mp rawFrame00Block3082_size_checked
            have hh := of_decide_eq_true rawFrame00Block3083_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block3083[255]!).singletonWord<(rawFrame00Block3084[0]!).singletonWord
            have hs : rawFrame00Block3083.size=256 := beq_iff_eq.mp rawFrame00Block3083_size_checked
            have hh := of_decide_eq_true rawFrame00Block3084_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block3084[255]!).singletonWord<(rawFrame00Block3085[0]!).singletonWord
            have hs : rawFrame00Block3084.size=256 := beq_iff_eq.mp rawFrame00Block3084_size_checked
            have hh := of_decide_eq_true rawFrame00Block3085_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block3085[255]!).singletonWord<(rawFrame00Block3086[0]!).singletonWord
            have hs : rawFrame00Block3085.size=256 := beq_iff_eq.mp rawFrame00Block3085_size_checked
            have hh := of_decide_eq_true rawFrame00Block3086_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block3086[255]!).singletonWord<(rawFrame00Block3087[0]!).singletonWord
            have hs : rawFrame00Block3086.size=256 := beq_iff_eq.mp rawFrame00Block3086_size_checked
            have hh := of_decide_eq_true rawFrame00Block3087_boundary_checked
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
            change (rawFrame00Block3087[255]!).singletonWord<(rawFrame00Block3088[0]!).singletonWord
            have hs : rawFrame00Block3087.size=256 := beq_iff_eq.mp rawFrame00Block3087_size_checked
            have hh := of_decide_eq_true rawFrame00Block3088_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block3088[255]!).singletonWord<(rawFrame00Block3089[0]!).singletonWord
            have hs : rawFrame00Block3088.size=256 := beq_iff_eq.mp rawFrame00Block3088_size_checked
            have hh := of_decide_eq_true rawFrame00Block3089_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block3089[255]!).singletonWord<(rawFrame00Block3090[0]!).singletonWord
            have hs : rawFrame00Block3089.size=256 := beq_iff_eq.mp rawFrame00Block3089_size_checked
            have hh := of_decide_eq_true rawFrame00Block3090_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block3090[255]!).singletonWord<(rawFrame00Block3091[0]!).singletonWord
            have hs : rawFrame00Block3090.size=256 := beq_iff_eq.mp rawFrame00Block3090_size_checked
            have hh := of_decide_eq_true rawFrame00Block3091_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block3091[255]!).singletonWord<(rawFrame00Block3092[0]!).singletonWord
            have hs : rawFrame00Block3091.size=256 := beq_iff_eq.mp rawFrame00Block3091_size_checked
            have hh := of_decide_eq_true rawFrame00Block3092_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block3092[255]!).singletonWord<(rawFrame00Block3093[0]!).singletonWord
            have hs : rawFrame00Block3092.size=256 := beq_iff_eq.mp rawFrame00Block3092_size_checked
            have hh := of_decide_eq_true rawFrame00Block3093_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block3093[255]!).singletonWord<(rawFrame00Block3094[0]!).singletonWord
            have hs : rawFrame00Block3093.size=256 := beq_iff_eq.mp rawFrame00Block3093_size_checked
            have hh := of_decide_eq_true rawFrame00Block3094_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block3094[255]!).singletonWord<(rawFrame00Block3095[0]!).singletonWord
            have hs : rawFrame00Block3094.size=256 := beq_iff_eq.mp rawFrame00Block3094_size_checked
            have hh := of_decide_eq_true rawFrame00Block3095_boundary_checked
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
            change (rawFrame00Block3095[255]!).singletonWord<(rawFrame00Block3096[0]!).singletonWord
            have hs : rawFrame00Block3095.size=256 := beq_iff_eq.mp rawFrame00Block3095_size_checked
            have hh := of_decide_eq_true rawFrame00Block3096_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block3096[255]!).singletonWord<(rawFrame00Block3097[0]!).singletonWord
            have hs : rawFrame00Block3096.size=256 := beq_iff_eq.mp rawFrame00Block3096_size_checked
            have hh := of_decide_eq_true rawFrame00Block3097_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block3097[255]!).singletonWord<(rawFrame00Block3098[0]!).singletonWord
            have hs : rawFrame00Block3097.size=256 := beq_iff_eq.mp rawFrame00Block3097_size_checked
            have hh := of_decide_eq_true rawFrame00Block3098_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block3098[255]!).singletonWord<(rawFrame00Block3099[0]!).singletonWord
            have hs : rawFrame00Block3098.size=256 := beq_iff_eq.mp rawFrame00Block3098_size_checked
            have hh := of_decide_eq_true rawFrame00Block3099_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block3099[255]!).singletonWord<(rawFrame00Block3100[0]!).singletonWord
            have hs : rawFrame00Block3099.size=256 := beq_iff_eq.mp rawFrame00Block3099_size_checked
            have hh := of_decide_eq_true rawFrame00Block3100_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block3100[255]!).singletonWord<(rawFrame00Block3101[0]!).singletonWord
            have hs : rawFrame00Block3100.size=256 := beq_iff_eq.mp rawFrame00Block3100_size_checked
            have hh := of_decide_eq_true rawFrame00Block3101_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block3101[255]!).singletonWord<(rawFrame00Block3102[0]!).singletonWord
            have hs : rawFrame00Block3101.size=256 := beq_iff_eq.mp rawFrame00Block3101_size_checked
            have hh := of_decide_eq_true rawFrame00Block3102_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block3102[255]!).singletonWord<(rawFrame00Block3103[0]!).singletonWord
            have hs : rawFrame00Block3102.size=256 := beq_iff_eq.mp rawFrame00Block3102_size_checked
            have hh := of_decide_eq_true rawFrame00Block3103_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00096_checked
#print axioms RawPart00096_size
#print axioms RawPart00096_boundary

end TanukiP62.RawSyndromeCover.CertificateData
