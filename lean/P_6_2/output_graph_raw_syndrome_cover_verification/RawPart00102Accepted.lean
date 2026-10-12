import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00102Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part102Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part101Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00102_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00102Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3264=true
              exact rawFrame00Block3264_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3265=true
              exact rawFrame00Block3265_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3266=true
              exact rawFrame00Block3266_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3267=true
              exact rawFrame00Block3267_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3268=true
              exact rawFrame00Block3268_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3269=true
              exact rawFrame00Block3269_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3270=true
              exact rawFrame00Block3270_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3271=true
              exact rawFrame00Block3271_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3272=true
              exact rawFrame00Block3272_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3273=true
              exact rawFrame00Block3273_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3274=true
              exact rawFrame00Block3274_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3275=true
              exact rawFrame00Block3275_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3276=true
              exact rawFrame00Block3276_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3277=true
              exact rawFrame00Block3277_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3278=true
              exact rawFrame00Block3278_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3279=true
              exact rawFrame00Block3279_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3280=true
              exact rawFrame00Block3280_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3281=true
              exact rawFrame00Block3281_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3282=true
              exact rawFrame00Block3282_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3283=true
              exact rawFrame00Block3283_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3284=true
              exact rawFrame00Block3284_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3285=true
              exact rawFrame00Block3285_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3286=true
              exact rawFrame00Block3286_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3287=true
              exact rawFrame00Block3287_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3288=true
              exact rawFrame00Block3288_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3289=true
              exact rawFrame00Block3289_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3290=true
              exact rawFrame00Block3290_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3291=true
              exact rawFrame00Block3291_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3292=true
              exact rawFrame00Block3292_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3293=true
              exact rawFrame00Block3293_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3294=true
              exact rawFrame00Block3294_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3295=true
              exact rawFrame00Block3295_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00102Lookup b)=true
    rw [show rawPart00102Lookup b=#[] by simp only [rawPart00102Lookup,if_neg hc]]
    rfl

theorem RawPart00102_size (b : Nat) (hb : b<32) : (rawPart00102Lookup b).size=min 256 (1562275-256*(3264+b)) := by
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
              change rawFrame00Block3264.size=min 256 (1562275-256*(3264+0))
              have he : min 256 (1562275-256*(3264+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3264_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block3265.size=min 256 (1562275-256*(3264+1))
              have he : min 256 (1562275-256*(3264+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3265_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block3266.size=min 256 (1562275-256*(3264+2))
              have he : min 256 (1562275-256*(3264+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3266_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block3267.size=min 256 (1562275-256*(3264+3))
              have he : min 256 (1562275-256*(3264+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3267_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block3268.size=min 256 (1562275-256*(3264+4))
              have he : min 256 (1562275-256*(3264+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3268_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block3269.size=min 256 (1562275-256*(3264+5))
              have he : min 256 (1562275-256*(3264+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3269_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block3270.size=min 256 (1562275-256*(3264+6))
              have he : min 256 (1562275-256*(3264+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3270_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block3271.size=min 256 (1562275-256*(3264+7))
              have he : min 256 (1562275-256*(3264+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3271_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block3272.size=min 256 (1562275-256*(3264+8))
              have he : min 256 (1562275-256*(3264+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3272_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block3273.size=min 256 (1562275-256*(3264+9))
              have he : min 256 (1562275-256*(3264+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3273_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block3274.size=min 256 (1562275-256*(3264+10))
              have he : min 256 (1562275-256*(3264+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3274_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block3275.size=min 256 (1562275-256*(3264+11))
              have he : min 256 (1562275-256*(3264+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3275_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block3276.size=min 256 (1562275-256*(3264+12))
              have he : min 256 (1562275-256*(3264+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3276_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block3277.size=min 256 (1562275-256*(3264+13))
              have he : min 256 (1562275-256*(3264+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3277_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block3278.size=min 256 (1562275-256*(3264+14))
              have he : min 256 (1562275-256*(3264+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3278_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block3279.size=min 256 (1562275-256*(3264+15))
              have he : min 256 (1562275-256*(3264+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3279_size_checked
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
              change rawFrame00Block3280.size=min 256 (1562275-256*(3264+16))
              have he : min 256 (1562275-256*(3264+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3280_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block3281.size=min 256 (1562275-256*(3264+17))
              have he : min 256 (1562275-256*(3264+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3281_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block3282.size=min 256 (1562275-256*(3264+18))
              have he : min 256 (1562275-256*(3264+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3282_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block3283.size=min 256 (1562275-256*(3264+19))
              have he : min 256 (1562275-256*(3264+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3283_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block3284.size=min 256 (1562275-256*(3264+20))
              have he : min 256 (1562275-256*(3264+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3284_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block3285.size=min 256 (1562275-256*(3264+21))
              have he : min 256 (1562275-256*(3264+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3285_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block3286.size=min 256 (1562275-256*(3264+22))
              have he : min 256 (1562275-256*(3264+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3286_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block3287.size=min 256 (1562275-256*(3264+23))
              have he : min 256 (1562275-256*(3264+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3287_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block3288.size=min 256 (1562275-256*(3264+24))
              have he : min 256 (1562275-256*(3264+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3288_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block3289.size=min 256 (1562275-256*(3264+25))
              have he : min 256 (1562275-256*(3264+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3289_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block3290.size=min 256 (1562275-256*(3264+26))
              have he : min 256 (1562275-256*(3264+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3290_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block3291.size=min 256 (1562275-256*(3264+27))
              have he : min 256 (1562275-256*(3264+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3291_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block3292.size=min 256 (1562275-256*(3264+28))
              have he : min 256 (1562275-256*(3264+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3292_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block3293.size=min 256 (1562275-256*(3264+29))
              have he : min 256 (1562275-256*(3264+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3293_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block3294.size=min 256 (1562275-256*(3264+30))
              have he : min 256 (1562275-256*(3264+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3294_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block3295.size=min 256 (1562275-256*(3264+31))
              have he : min 256 (1562275-256*(3264+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3295_size_checked
  ·
    have he : 1562275≤256*(3264+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00102Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00102_boundary (b : Nat) (hb : b<32) (hpos : 0<3264+b) (hactive : 256*(3264+b)<1562275) :
    ((if b=0 then rawPart00102Previous else rawPart00102Lookup (b-1))[255]!).singletonWord <
      ((rawPart00102Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block3263[255]!).singletonWord<(rawFrame00Block3264[0]!).singletonWord
            have hs : rawFrame00Block3263.size=256 := beq_iff_eq.mp rawFrame00Block3263_size_checked
            have hh := of_decide_eq_true rawFrame00Block3264_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block3264[255]!).singletonWord<(rawFrame00Block3265[0]!).singletonWord
            have hs : rawFrame00Block3264.size=256 := beq_iff_eq.mp rawFrame00Block3264_size_checked
            have hh := of_decide_eq_true rawFrame00Block3265_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block3265[255]!).singletonWord<(rawFrame00Block3266[0]!).singletonWord
            have hs : rawFrame00Block3265.size=256 := beq_iff_eq.mp rawFrame00Block3265_size_checked
            have hh := of_decide_eq_true rawFrame00Block3266_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block3266[255]!).singletonWord<(rawFrame00Block3267[0]!).singletonWord
            have hs : rawFrame00Block3266.size=256 := beq_iff_eq.mp rawFrame00Block3266_size_checked
            have hh := of_decide_eq_true rawFrame00Block3267_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block3267[255]!).singletonWord<(rawFrame00Block3268[0]!).singletonWord
            have hs : rawFrame00Block3267.size=256 := beq_iff_eq.mp rawFrame00Block3267_size_checked
            have hh := of_decide_eq_true rawFrame00Block3268_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block3268[255]!).singletonWord<(rawFrame00Block3269[0]!).singletonWord
            have hs : rawFrame00Block3268.size=256 := beq_iff_eq.mp rawFrame00Block3268_size_checked
            have hh := of_decide_eq_true rawFrame00Block3269_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block3269[255]!).singletonWord<(rawFrame00Block3270[0]!).singletonWord
            have hs : rawFrame00Block3269.size=256 := beq_iff_eq.mp rawFrame00Block3269_size_checked
            have hh := of_decide_eq_true rawFrame00Block3270_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block3270[255]!).singletonWord<(rawFrame00Block3271[0]!).singletonWord
            have hs : rawFrame00Block3270.size=256 := beq_iff_eq.mp rawFrame00Block3270_size_checked
            have hh := of_decide_eq_true rawFrame00Block3271_boundary_checked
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
            change (rawFrame00Block3271[255]!).singletonWord<(rawFrame00Block3272[0]!).singletonWord
            have hs : rawFrame00Block3271.size=256 := beq_iff_eq.mp rawFrame00Block3271_size_checked
            have hh := of_decide_eq_true rawFrame00Block3272_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block3272[255]!).singletonWord<(rawFrame00Block3273[0]!).singletonWord
            have hs : rawFrame00Block3272.size=256 := beq_iff_eq.mp rawFrame00Block3272_size_checked
            have hh := of_decide_eq_true rawFrame00Block3273_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block3273[255]!).singletonWord<(rawFrame00Block3274[0]!).singletonWord
            have hs : rawFrame00Block3273.size=256 := beq_iff_eq.mp rawFrame00Block3273_size_checked
            have hh := of_decide_eq_true rawFrame00Block3274_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block3274[255]!).singletonWord<(rawFrame00Block3275[0]!).singletonWord
            have hs : rawFrame00Block3274.size=256 := beq_iff_eq.mp rawFrame00Block3274_size_checked
            have hh := of_decide_eq_true rawFrame00Block3275_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block3275[255]!).singletonWord<(rawFrame00Block3276[0]!).singletonWord
            have hs : rawFrame00Block3275.size=256 := beq_iff_eq.mp rawFrame00Block3275_size_checked
            have hh := of_decide_eq_true rawFrame00Block3276_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block3276[255]!).singletonWord<(rawFrame00Block3277[0]!).singletonWord
            have hs : rawFrame00Block3276.size=256 := beq_iff_eq.mp rawFrame00Block3276_size_checked
            have hh := of_decide_eq_true rawFrame00Block3277_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block3277[255]!).singletonWord<(rawFrame00Block3278[0]!).singletonWord
            have hs : rawFrame00Block3277.size=256 := beq_iff_eq.mp rawFrame00Block3277_size_checked
            have hh := of_decide_eq_true rawFrame00Block3278_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block3278[255]!).singletonWord<(rawFrame00Block3279[0]!).singletonWord
            have hs : rawFrame00Block3278.size=256 := beq_iff_eq.mp rawFrame00Block3278_size_checked
            have hh := of_decide_eq_true rawFrame00Block3279_boundary_checked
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
            change (rawFrame00Block3279[255]!).singletonWord<(rawFrame00Block3280[0]!).singletonWord
            have hs : rawFrame00Block3279.size=256 := beq_iff_eq.mp rawFrame00Block3279_size_checked
            have hh := of_decide_eq_true rawFrame00Block3280_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block3280[255]!).singletonWord<(rawFrame00Block3281[0]!).singletonWord
            have hs : rawFrame00Block3280.size=256 := beq_iff_eq.mp rawFrame00Block3280_size_checked
            have hh := of_decide_eq_true rawFrame00Block3281_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block3281[255]!).singletonWord<(rawFrame00Block3282[0]!).singletonWord
            have hs : rawFrame00Block3281.size=256 := beq_iff_eq.mp rawFrame00Block3281_size_checked
            have hh := of_decide_eq_true rawFrame00Block3282_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block3282[255]!).singletonWord<(rawFrame00Block3283[0]!).singletonWord
            have hs : rawFrame00Block3282.size=256 := beq_iff_eq.mp rawFrame00Block3282_size_checked
            have hh := of_decide_eq_true rawFrame00Block3283_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block3283[255]!).singletonWord<(rawFrame00Block3284[0]!).singletonWord
            have hs : rawFrame00Block3283.size=256 := beq_iff_eq.mp rawFrame00Block3283_size_checked
            have hh := of_decide_eq_true rawFrame00Block3284_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block3284[255]!).singletonWord<(rawFrame00Block3285[0]!).singletonWord
            have hs : rawFrame00Block3284.size=256 := beq_iff_eq.mp rawFrame00Block3284_size_checked
            have hh := of_decide_eq_true rawFrame00Block3285_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block3285[255]!).singletonWord<(rawFrame00Block3286[0]!).singletonWord
            have hs : rawFrame00Block3285.size=256 := beq_iff_eq.mp rawFrame00Block3285_size_checked
            have hh := of_decide_eq_true rawFrame00Block3286_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block3286[255]!).singletonWord<(rawFrame00Block3287[0]!).singletonWord
            have hs : rawFrame00Block3286.size=256 := beq_iff_eq.mp rawFrame00Block3286_size_checked
            have hh := of_decide_eq_true rawFrame00Block3287_boundary_checked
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
            change (rawFrame00Block3287[255]!).singletonWord<(rawFrame00Block3288[0]!).singletonWord
            have hs : rawFrame00Block3287.size=256 := beq_iff_eq.mp rawFrame00Block3287_size_checked
            have hh := of_decide_eq_true rawFrame00Block3288_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block3288[255]!).singletonWord<(rawFrame00Block3289[0]!).singletonWord
            have hs : rawFrame00Block3288.size=256 := beq_iff_eq.mp rawFrame00Block3288_size_checked
            have hh := of_decide_eq_true rawFrame00Block3289_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block3289[255]!).singletonWord<(rawFrame00Block3290[0]!).singletonWord
            have hs : rawFrame00Block3289.size=256 := beq_iff_eq.mp rawFrame00Block3289_size_checked
            have hh := of_decide_eq_true rawFrame00Block3290_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block3290[255]!).singletonWord<(rawFrame00Block3291[0]!).singletonWord
            have hs : rawFrame00Block3290.size=256 := beq_iff_eq.mp rawFrame00Block3290_size_checked
            have hh := of_decide_eq_true rawFrame00Block3291_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block3291[255]!).singletonWord<(rawFrame00Block3292[0]!).singletonWord
            have hs : rawFrame00Block3291.size=256 := beq_iff_eq.mp rawFrame00Block3291_size_checked
            have hh := of_decide_eq_true rawFrame00Block3292_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block3292[255]!).singletonWord<(rawFrame00Block3293[0]!).singletonWord
            have hs : rawFrame00Block3292.size=256 := beq_iff_eq.mp rawFrame00Block3292_size_checked
            have hh := of_decide_eq_true rawFrame00Block3293_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block3293[255]!).singletonWord<(rawFrame00Block3294[0]!).singletonWord
            have hs : rawFrame00Block3293.size=256 := beq_iff_eq.mp rawFrame00Block3293_size_checked
            have hh := of_decide_eq_true rawFrame00Block3294_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block3294[255]!).singletonWord<(rawFrame00Block3295[0]!).singletonWord
            have hs : rawFrame00Block3294.size=256 := beq_iff_eq.mp rawFrame00Block3294_size_checked
            have hh := of_decide_eq_true rawFrame00Block3295_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00102_checked
#print axioms RawPart00102_size
#print axioms RawPart00102_boundary

end TanukiP62.RawSyndromeCover.CertificateData
