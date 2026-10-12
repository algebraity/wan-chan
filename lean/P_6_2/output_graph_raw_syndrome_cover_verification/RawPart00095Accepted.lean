import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00095Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part095Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part094Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00095_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00095Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3040=true
              exact rawFrame00Block3040_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3041=true
              exact rawFrame00Block3041_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3042=true
              exact rawFrame00Block3042_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3043=true
              exact rawFrame00Block3043_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3044=true
              exact rawFrame00Block3044_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3045=true
              exact rawFrame00Block3045_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3046=true
              exact rawFrame00Block3046_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3047=true
              exact rawFrame00Block3047_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3048=true
              exact rawFrame00Block3048_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3049=true
              exact rawFrame00Block3049_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3050=true
              exact rawFrame00Block3050_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3051=true
              exact rawFrame00Block3051_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3052=true
              exact rawFrame00Block3052_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3053=true
              exact rawFrame00Block3053_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3054=true
              exact rawFrame00Block3054_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3055=true
              exact rawFrame00Block3055_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3056=true
              exact rawFrame00Block3056_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3057=true
              exact rawFrame00Block3057_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3058=true
              exact rawFrame00Block3058_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3059=true
              exact rawFrame00Block3059_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3060=true
              exact rawFrame00Block3060_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3061=true
              exact rawFrame00Block3061_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3062=true
              exact rawFrame00Block3062_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3063=true
              exact rawFrame00Block3063_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3064=true
              exact rawFrame00Block3064_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3065=true
              exact rawFrame00Block3065_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3066=true
              exact rawFrame00Block3066_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3067=true
              exact rawFrame00Block3067_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3068=true
              exact rawFrame00Block3068_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3069=true
              exact rawFrame00Block3069_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3070=true
              exact rawFrame00Block3070_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3071=true
              exact rawFrame00Block3071_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00095Lookup b)=true
    rw [show rawPart00095Lookup b=#[] by simp only [rawPart00095Lookup,if_neg hc]]
    rfl

theorem RawPart00095_size (b : Nat) (hb : b<32) : (rawPart00095Lookup b).size=min 256 (1562275-256*(3040+b)) := by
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
              change rawFrame00Block3040.size=min 256 (1562275-256*(3040+0))
              have he : min 256 (1562275-256*(3040+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3040_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block3041.size=min 256 (1562275-256*(3040+1))
              have he : min 256 (1562275-256*(3040+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3041_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block3042.size=min 256 (1562275-256*(3040+2))
              have he : min 256 (1562275-256*(3040+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3042_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block3043.size=min 256 (1562275-256*(3040+3))
              have he : min 256 (1562275-256*(3040+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3043_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block3044.size=min 256 (1562275-256*(3040+4))
              have he : min 256 (1562275-256*(3040+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3044_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block3045.size=min 256 (1562275-256*(3040+5))
              have he : min 256 (1562275-256*(3040+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3045_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block3046.size=min 256 (1562275-256*(3040+6))
              have he : min 256 (1562275-256*(3040+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3046_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block3047.size=min 256 (1562275-256*(3040+7))
              have he : min 256 (1562275-256*(3040+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3047_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block3048.size=min 256 (1562275-256*(3040+8))
              have he : min 256 (1562275-256*(3040+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3048_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block3049.size=min 256 (1562275-256*(3040+9))
              have he : min 256 (1562275-256*(3040+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3049_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block3050.size=min 256 (1562275-256*(3040+10))
              have he : min 256 (1562275-256*(3040+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3050_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block3051.size=min 256 (1562275-256*(3040+11))
              have he : min 256 (1562275-256*(3040+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3051_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block3052.size=min 256 (1562275-256*(3040+12))
              have he : min 256 (1562275-256*(3040+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3052_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block3053.size=min 256 (1562275-256*(3040+13))
              have he : min 256 (1562275-256*(3040+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3053_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block3054.size=min 256 (1562275-256*(3040+14))
              have he : min 256 (1562275-256*(3040+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3054_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block3055.size=min 256 (1562275-256*(3040+15))
              have he : min 256 (1562275-256*(3040+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3055_size_checked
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
              change rawFrame00Block3056.size=min 256 (1562275-256*(3040+16))
              have he : min 256 (1562275-256*(3040+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3056_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block3057.size=min 256 (1562275-256*(3040+17))
              have he : min 256 (1562275-256*(3040+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3057_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block3058.size=min 256 (1562275-256*(3040+18))
              have he : min 256 (1562275-256*(3040+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3058_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block3059.size=min 256 (1562275-256*(3040+19))
              have he : min 256 (1562275-256*(3040+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3059_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block3060.size=min 256 (1562275-256*(3040+20))
              have he : min 256 (1562275-256*(3040+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3060_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block3061.size=min 256 (1562275-256*(3040+21))
              have he : min 256 (1562275-256*(3040+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3061_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block3062.size=min 256 (1562275-256*(3040+22))
              have he : min 256 (1562275-256*(3040+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3062_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block3063.size=min 256 (1562275-256*(3040+23))
              have he : min 256 (1562275-256*(3040+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3063_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block3064.size=min 256 (1562275-256*(3040+24))
              have he : min 256 (1562275-256*(3040+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3064_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block3065.size=min 256 (1562275-256*(3040+25))
              have he : min 256 (1562275-256*(3040+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3065_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block3066.size=min 256 (1562275-256*(3040+26))
              have he : min 256 (1562275-256*(3040+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3066_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block3067.size=min 256 (1562275-256*(3040+27))
              have he : min 256 (1562275-256*(3040+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3067_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block3068.size=min 256 (1562275-256*(3040+28))
              have he : min 256 (1562275-256*(3040+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3068_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block3069.size=min 256 (1562275-256*(3040+29))
              have he : min 256 (1562275-256*(3040+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3069_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block3070.size=min 256 (1562275-256*(3040+30))
              have he : min 256 (1562275-256*(3040+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3070_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block3071.size=min 256 (1562275-256*(3040+31))
              have he : min 256 (1562275-256*(3040+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3071_size_checked
  ·
    have he : 1562275≤256*(3040+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00095Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00095_boundary (b : Nat) (hb : b<32) (hpos : 0<3040+b) (hactive : 256*(3040+b)<1562275) :
    ((if b=0 then rawPart00095Previous else rawPart00095Lookup (b-1))[255]!).singletonWord <
      ((rawPart00095Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block3039[255]!).singletonWord<(rawFrame00Block3040[0]!).singletonWord
            have hs : rawFrame00Block3039.size=256 := beq_iff_eq.mp rawFrame00Block3039_size_checked
            have hh := of_decide_eq_true rawFrame00Block3040_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block3040[255]!).singletonWord<(rawFrame00Block3041[0]!).singletonWord
            have hs : rawFrame00Block3040.size=256 := beq_iff_eq.mp rawFrame00Block3040_size_checked
            have hh := of_decide_eq_true rawFrame00Block3041_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block3041[255]!).singletonWord<(rawFrame00Block3042[0]!).singletonWord
            have hs : rawFrame00Block3041.size=256 := beq_iff_eq.mp rawFrame00Block3041_size_checked
            have hh := of_decide_eq_true rawFrame00Block3042_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block3042[255]!).singletonWord<(rawFrame00Block3043[0]!).singletonWord
            have hs : rawFrame00Block3042.size=256 := beq_iff_eq.mp rawFrame00Block3042_size_checked
            have hh := of_decide_eq_true rawFrame00Block3043_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block3043[255]!).singletonWord<(rawFrame00Block3044[0]!).singletonWord
            have hs : rawFrame00Block3043.size=256 := beq_iff_eq.mp rawFrame00Block3043_size_checked
            have hh := of_decide_eq_true rawFrame00Block3044_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block3044[255]!).singletonWord<(rawFrame00Block3045[0]!).singletonWord
            have hs : rawFrame00Block3044.size=256 := beq_iff_eq.mp rawFrame00Block3044_size_checked
            have hh := of_decide_eq_true rawFrame00Block3045_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block3045[255]!).singletonWord<(rawFrame00Block3046[0]!).singletonWord
            have hs : rawFrame00Block3045.size=256 := beq_iff_eq.mp rawFrame00Block3045_size_checked
            have hh := of_decide_eq_true rawFrame00Block3046_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block3046[255]!).singletonWord<(rawFrame00Block3047[0]!).singletonWord
            have hs : rawFrame00Block3046.size=256 := beq_iff_eq.mp rawFrame00Block3046_size_checked
            have hh := of_decide_eq_true rawFrame00Block3047_boundary_checked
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
            change (rawFrame00Block3047[255]!).singletonWord<(rawFrame00Block3048[0]!).singletonWord
            have hs : rawFrame00Block3047.size=256 := beq_iff_eq.mp rawFrame00Block3047_size_checked
            have hh := of_decide_eq_true rawFrame00Block3048_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block3048[255]!).singletonWord<(rawFrame00Block3049[0]!).singletonWord
            have hs : rawFrame00Block3048.size=256 := beq_iff_eq.mp rawFrame00Block3048_size_checked
            have hh := of_decide_eq_true rawFrame00Block3049_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block3049[255]!).singletonWord<(rawFrame00Block3050[0]!).singletonWord
            have hs : rawFrame00Block3049.size=256 := beq_iff_eq.mp rawFrame00Block3049_size_checked
            have hh := of_decide_eq_true rawFrame00Block3050_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block3050[255]!).singletonWord<(rawFrame00Block3051[0]!).singletonWord
            have hs : rawFrame00Block3050.size=256 := beq_iff_eq.mp rawFrame00Block3050_size_checked
            have hh := of_decide_eq_true rawFrame00Block3051_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block3051[255]!).singletonWord<(rawFrame00Block3052[0]!).singletonWord
            have hs : rawFrame00Block3051.size=256 := beq_iff_eq.mp rawFrame00Block3051_size_checked
            have hh := of_decide_eq_true rawFrame00Block3052_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block3052[255]!).singletonWord<(rawFrame00Block3053[0]!).singletonWord
            have hs : rawFrame00Block3052.size=256 := beq_iff_eq.mp rawFrame00Block3052_size_checked
            have hh := of_decide_eq_true rawFrame00Block3053_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block3053[255]!).singletonWord<(rawFrame00Block3054[0]!).singletonWord
            have hs : rawFrame00Block3053.size=256 := beq_iff_eq.mp rawFrame00Block3053_size_checked
            have hh := of_decide_eq_true rawFrame00Block3054_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block3054[255]!).singletonWord<(rawFrame00Block3055[0]!).singletonWord
            have hs : rawFrame00Block3054.size=256 := beq_iff_eq.mp rawFrame00Block3054_size_checked
            have hh := of_decide_eq_true rawFrame00Block3055_boundary_checked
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
            change (rawFrame00Block3055[255]!).singletonWord<(rawFrame00Block3056[0]!).singletonWord
            have hs : rawFrame00Block3055.size=256 := beq_iff_eq.mp rawFrame00Block3055_size_checked
            have hh := of_decide_eq_true rawFrame00Block3056_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block3056[255]!).singletonWord<(rawFrame00Block3057[0]!).singletonWord
            have hs : rawFrame00Block3056.size=256 := beq_iff_eq.mp rawFrame00Block3056_size_checked
            have hh := of_decide_eq_true rawFrame00Block3057_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block3057[255]!).singletonWord<(rawFrame00Block3058[0]!).singletonWord
            have hs : rawFrame00Block3057.size=256 := beq_iff_eq.mp rawFrame00Block3057_size_checked
            have hh := of_decide_eq_true rawFrame00Block3058_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block3058[255]!).singletonWord<(rawFrame00Block3059[0]!).singletonWord
            have hs : rawFrame00Block3058.size=256 := beq_iff_eq.mp rawFrame00Block3058_size_checked
            have hh := of_decide_eq_true rawFrame00Block3059_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block3059[255]!).singletonWord<(rawFrame00Block3060[0]!).singletonWord
            have hs : rawFrame00Block3059.size=256 := beq_iff_eq.mp rawFrame00Block3059_size_checked
            have hh := of_decide_eq_true rawFrame00Block3060_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block3060[255]!).singletonWord<(rawFrame00Block3061[0]!).singletonWord
            have hs : rawFrame00Block3060.size=256 := beq_iff_eq.mp rawFrame00Block3060_size_checked
            have hh := of_decide_eq_true rawFrame00Block3061_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block3061[255]!).singletonWord<(rawFrame00Block3062[0]!).singletonWord
            have hs : rawFrame00Block3061.size=256 := beq_iff_eq.mp rawFrame00Block3061_size_checked
            have hh := of_decide_eq_true rawFrame00Block3062_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block3062[255]!).singletonWord<(rawFrame00Block3063[0]!).singletonWord
            have hs : rawFrame00Block3062.size=256 := beq_iff_eq.mp rawFrame00Block3062_size_checked
            have hh := of_decide_eq_true rawFrame00Block3063_boundary_checked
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
            change (rawFrame00Block3063[255]!).singletonWord<(rawFrame00Block3064[0]!).singletonWord
            have hs : rawFrame00Block3063.size=256 := beq_iff_eq.mp rawFrame00Block3063_size_checked
            have hh := of_decide_eq_true rawFrame00Block3064_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block3064[255]!).singletonWord<(rawFrame00Block3065[0]!).singletonWord
            have hs : rawFrame00Block3064.size=256 := beq_iff_eq.mp rawFrame00Block3064_size_checked
            have hh := of_decide_eq_true rawFrame00Block3065_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block3065[255]!).singletonWord<(rawFrame00Block3066[0]!).singletonWord
            have hs : rawFrame00Block3065.size=256 := beq_iff_eq.mp rawFrame00Block3065_size_checked
            have hh := of_decide_eq_true rawFrame00Block3066_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block3066[255]!).singletonWord<(rawFrame00Block3067[0]!).singletonWord
            have hs : rawFrame00Block3066.size=256 := beq_iff_eq.mp rawFrame00Block3066_size_checked
            have hh := of_decide_eq_true rawFrame00Block3067_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block3067[255]!).singletonWord<(rawFrame00Block3068[0]!).singletonWord
            have hs : rawFrame00Block3067.size=256 := beq_iff_eq.mp rawFrame00Block3067_size_checked
            have hh := of_decide_eq_true rawFrame00Block3068_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block3068[255]!).singletonWord<(rawFrame00Block3069[0]!).singletonWord
            have hs : rawFrame00Block3068.size=256 := beq_iff_eq.mp rawFrame00Block3068_size_checked
            have hh := of_decide_eq_true rawFrame00Block3069_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block3069[255]!).singletonWord<(rawFrame00Block3070[0]!).singletonWord
            have hs : rawFrame00Block3069.size=256 := beq_iff_eq.mp rawFrame00Block3069_size_checked
            have hh := of_decide_eq_true rawFrame00Block3070_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block3070[255]!).singletonWord<(rawFrame00Block3071[0]!).singletonWord
            have hs : rawFrame00Block3070.size=256 := beq_iff_eq.mp rawFrame00Block3070_size_checked
            have hh := of_decide_eq_true rawFrame00Block3071_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00095_checked
#print axioms RawPart00095_size
#print axioms RawPart00095_boundary

end TanukiP62.RawSyndromeCover.CertificateData
