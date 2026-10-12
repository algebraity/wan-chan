import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00097Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part097Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part096Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00097_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00097Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3104=true
              exact rawFrame00Block3104_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3105=true
              exact rawFrame00Block3105_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3106=true
              exact rawFrame00Block3106_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3107=true
              exact rawFrame00Block3107_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3108=true
              exact rawFrame00Block3108_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3109=true
              exact rawFrame00Block3109_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3110=true
              exact rawFrame00Block3110_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3111=true
              exact rawFrame00Block3111_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3112=true
              exact rawFrame00Block3112_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3113=true
              exact rawFrame00Block3113_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3114=true
              exact rawFrame00Block3114_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3115=true
              exact rawFrame00Block3115_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3116=true
              exact rawFrame00Block3116_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3117=true
              exact rawFrame00Block3117_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3118=true
              exact rawFrame00Block3118_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3119=true
              exact rawFrame00Block3119_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3120=true
              exact rawFrame00Block3120_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3121=true
              exact rawFrame00Block3121_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3122=true
              exact rawFrame00Block3122_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3123=true
              exact rawFrame00Block3123_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3124=true
              exact rawFrame00Block3124_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3125=true
              exact rawFrame00Block3125_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3126=true
              exact rawFrame00Block3126_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3127=true
              exact rawFrame00Block3127_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3128=true
              exact rawFrame00Block3128_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3129=true
              exact rawFrame00Block3129_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3130=true
              exact rawFrame00Block3130_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3131=true
              exact rawFrame00Block3131_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3132=true
              exact rawFrame00Block3132_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3133=true
              exact rawFrame00Block3133_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3134=true
              exact rawFrame00Block3134_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3135=true
              exact rawFrame00Block3135_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00097Lookup b)=true
    rw [show rawPart00097Lookup b=#[] by simp only [rawPart00097Lookup,if_neg hc]]
    rfl

theorem RawPart00097_size (b : Nat) (hb : b<32) : (rawPart00097Lookup b).size=min 256 (1562275-256*(3104+b)) := by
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
              change rawFrame00Block3104.size=min 256 (1562275-256*(3104+0))
              have he : min 256 (1562275-256*(3104+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3104_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block3105.size=min 256 (1562275-256*(3104+1))
              have he : min 256 (1562275-256*(3104+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3105_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block3106.size=min 256 (1562275-256*(3104+2))
              have he : min 256 (1562275-256*(3104+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3106_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block3107.size=min 256 (1562275-256*(3104+3))
              have he : min 256 (1562275-256*(3104+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3107_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block3108.size=min 256 (1562275-256*(3104+4))
              have he : min 256 (1562275-256*(3104+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3108_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block3109.size=min 256 (1562275-256*(3104+5))
              have he : min 256 (1562275-256*(3104+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3109_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block3110.size=min 256 (1562275-256*(3104+6))
              have he : min 256 (1562275-256*(3104+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3110_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block3111.size=min 256 (1562275-256*(3104+7))
              have he : min 256 (1562275-256*(3104+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3111_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block3112.size=min 256 (1562275-256*(3104+8))
              have he : min 256 (1562275-256*(3104+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3112_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block3113.size=min 256 (1562275-256*(3104+9))
              have he : min 256 (1562275-256*(3104+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3113_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block3114.size=min 256 (1562275-256*(3104+10))
              have he : min 256 (1562275-256*(3104+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3114_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block3115.size=min 256 (1562275-256*(3104+11))
              have he : min 256 (1562275-256*(3104+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3115_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block3116.size=min 256 (1562275-256*(3104+12))
              have he : min 256 (1562275-256*(3104+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3116_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block3117.size=min 256 (1562275-256*(3104+13))
              have he : min 256 (1562275-256*(3104+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3117_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block3118.size=min 256 (1562275-256*(3104+14))
              have he : min 256 (1562275-256*(3104+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3118_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block3119.size=min 256 (1562275-256*(3104+15))
              have he : min 256 (1562275-256*(3104+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3119_size_checked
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
              change rawFrame00Block3120.size=min 256 (1562275-256*(3104+16))
              have he : min 256 (1562275-256*(3104+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3120_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block3121.size=min 256 (1562275-256*(3104+17))
              have he : min 256 (1562275-256*(3104+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3121_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block3122.size=min 256 (1562275-256*(3104+18))
              have he : min 256 (1562275-256*(3104+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3122_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block3123.size=min 256 (1562275-256*(3104+19))
              have he : min 256 (1562275-256*(3104+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3123_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block3124.size=min 256 (1562275-256*(3104+20))
              have he : min 256 (1562275-256*(3104+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3124_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block3125.size=min 256 (1562275-256*(3104+21))
              have he : min 256 (1562275-256*(3104+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3125_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block3126.size=min 256 (1562275-256*(3104+22))
              have he : min 256 (1562275-256*(3104+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3126_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block3127.size=min 256 (1562275-256*(3104+23))
              have he : min 256 (1562275-256*(3104+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3127_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block3128.size=min 256 (1562275-256*(3104+24))
              have he : min 256 (1562275-256*(3104+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3128_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block3129.size=min 256 (1562275-256*(3104+25))
              have he : min 256 (1562275-256*(3104+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3129_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block3130.size=min 256 (1562275-256*(3104+26))
              have he : min 256 (1562275-256*(3104+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3130_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block3131.size=min 256 (1562275-256*(3104+27))
              have he : min 256 (1562275-256*(3104+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3131_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block3132.size=min 256 (1562275-256*(3104+28))
              have he : min 256 (1562275-256*(3104+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3132_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block3133.size=min 256 (1562275-256*(3104+29))
              have he : min 256 (1562275-256*(3104+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3133_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block3134.size=min 256 (1562275-256*(3104+30))
              have he : min 256 (1562275-256*(3104+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3134_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block3135.size=min 256 (1562275-256*(3104+31))
              have he : min 256 (1562275-256*(3104+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3135_size_checked
  ·
    have he : 1562275≤256*(3104+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00097Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00097_boundary (b : Nat) (hb : b<32) (hpos : 0<3104+b) (hactive : 256*(3104+b)<1562275) :
    ((if b=0 then rawPart00097Previous else rawPart00097Lookup (b-1))[255]!).singletonWord <
      ((rawPart00097Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block3103[255]!).singletonWord<(rawFrame00Block3104[0]!).singletonWord
            have hs : rawFrame00Block3103.size=256 := beq_iff_eq.mp rawFrame00Block3103_size_checked
            have hh := of_decide_eq_true rawFrame00Block3104_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block3104[255]!).singletonWord<(rawFrame00Block3105[0]!).singletonWord
            have hs : rawFrame00Block3104.size=256 := beq_iff_eq.mp rawFrame00Block3104_size_checked
            have hh := of_decide_eq_true rawFrame00Block3105_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block3105[255]!).singletonWord<(rawFrame00Block3106[0]!).singletonWord
            have hs : rawFrame00Block3105.size=256 := beq_iff_eq.mp rawFrame00Block3105_size_checked
            have hh := of_decide_eq_true rawFrame00Block3106_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block3106[255]!).singletonWord<(rawFrame00Block3107[0]!).singletonWord
            have hs : rawFrame00Block3106.size=256 := beq_iff_eq.mp rawFrame00Block3106_size_checked
            have hh := of_decide_eq_true rawFrame00Block3107_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block3107[255]!).singletonWord<(rawFrame00Block3108[0]!).singletonWord
            have hs : rawFrame00Block3107.size=256 := beq_iff_eq.mp rawFrame00Block3107_size_checked
            have hh := of_decide_eq_true rawFrame00Block3108_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block3108[255]!).singletonWord<(rawFrame00Block3109[0]!).singletonWord
            have hs : rawFrame00Block3108.size=256 := beq_iff_eq.mp rawFrame00Block3108_size_checked
            have hh := of_decide_eq_true rawFrame00Block3109_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block3109[255]!).singletonWord<(rawFrame00Block3110[0]!).singletonWord
            have hs : rawFrame00Block3109.size=256 := beq_iff_eq.mp rawFrame00Block3109_size_checked
            have hh := of_decide_eq_true rawFrame00Block3110_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block3110[255]!).singletonWord<(rawFrame00Block3111[0]!).singletonWord
            have hs : rawFrame00Block3110.size=256 := beq_iff_eq.mp rawFrame00Block3110_size_checked
            have hh := of_decide_eq_true rawFrame00Block3111_boundary_checked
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
            change (rawFrame00Block3111[255]!).singletonWord<(rawFrame00Block3112[0]!).singletonWord
            have hs : rawFrame00Block3111.size=256 := beq_iff_eq.mp rawFrame00Block3111_size_checked
            have hh := of_decide_eq_true rawFrame00Block3112_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block3112[255]!).singletonWord<(rawFrame00Block3113[0]!).singletonWord
            have hs : rawFrame00Block3112.size=256 := beq_iff_eq.mp rawFrame00Block3112_size_checked
            have hh := of_decide_eq_true rawFrame00Block3113_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block3113[255]!).singletonWord<(rawFrame00Block3114[0]!).singletonWord
            have hs : rawFrame00Block3113.size=256 := beq_iff_eq.mp rawFrame00Block3113_size_checked
            have hh := of_decide_eq_true rawFrame00Block3114_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block3114[255]!).singletonWord<(rawFrame00Block3115[0]!).singletonWord
            have hs : rawFrame00Block3114.size=256 := beq_iff_eq.mp rawFrame00Block3114_size_checked
            have hh := of_decide_eq_true rawFrame00Block3115_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block3115[255]!).singletonWord<(rawFrame00Block3116[0]!).singletonWord
            have hs : rawFrame00Block3115.size=256 := beq_iff_eq.mp rawFrame00Block3115_size_checked
            have hh := of_decide_eq_true rawFrame00Block3116_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block3116[255]!).singletonWord<(rawFrame00Block3117[0]!).singletonWord
            have hs : rawFrame00Block3116.size=256 := beq_iff_eq.mp rawFrame00Block3116_size_checked
            have hh := of_decide_eq_true rawFrame00Block3117_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block3117[255]!).singletonWord<(rawFrame00Block3118[0]!).singletonWord
            have hs : rawFrame00Block3117.size=256 := beq_iff_eq.mp rawFrame00Block3117_size_checked
            have hh := of_decide_eq_true rawFrame00Block3118_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block3118[255]!).singletonWord<(rawFrame00Block3119[0]!).singletonWord
            have hs : rawFrame00Block3118.size=256 := beq_iff_eq.mp rawFrame00Block3118_size_checked
            have hh := of_decide_eq_true rawFrame00Block3119_boundary_checked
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
            change (rawFrame00Block3119[255]!).singletonWord<(rawFrame00Block3120[0]!).singletonWord
            have hs : rawFrame00Block3119.size=256 := beq_iff_eq.mp rawFrame00Block3119_size_checked
            have hh := of_decide_eq_true rawFrame00Block3120_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block3120[255]!).singletonWord<(rawFrame00Block3121[0]!).singletonWord
            have hs : rawFrame00Block3120.size=256 := beq_iff_eq.mp rawFrame00Block3120_size_checked
            have hh := of_decide_eq_true rawFrame00Block3121_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block3121[255]!).singletonWord<(rawFrame00Block3122[0]!).singletonWord
            have hs : rawFrame00Block3121.size=256 := beq_iff_eq.mp rawFrame00Block3121_size_checked
            have hh := of_decide_eq_true rawFrame00Block3122_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block3122[255]!).singletonWord<(rawFrame00Block3123[0]!).singletonWord
            have hs : rawFrame00Block3122.size=256 := beq_iff_eq.mp rawFrame00Block3122_size_checked
            have hh := of_decide_eq_true rawFrame00Block3123_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block3123[255]!).singletonWord<(rawFrame00Block3124[0]!).singletonWord
            have hs : rawFrame00Block3123.size=256 := beq_iff_eq.mp rawFrame00Block3123_size_checked
            have hh := of_decide_eq_true rawFrame00Block3124_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block3124[255]!).singletonWord<(rawFrame00Block3125[0]!).singletonWord
            have hs : rawFrame00Block3124.size=256 := beq_iff_eq.mp rawFrame00Block3124_size_checked
            have hh := of_decide_eq_true rawFrame00Block3125_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block3125[255]!).singletonWord<(rawFrame00Block3126[0]!).singletonWord
            have hs : rawFrame00Block3125.size=256 := beq_iff_eq.mp rawFrame00Block3125_size_checked
            have hh := of_decide_eq_true rawFrame00Block3126_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block3126[255]!).singletonWord<(rawFrame00Block3127[0]!).singletonWord
            have hs : rawFrame00Block3126.size=256 := beq_iff_eq.mp rawFrame00Block3126_size_checked
            have hh := of_decide_eq_true rawFrame00Block3127_boundary_checked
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
            change (rawFrame00Block3127[255]!).singletonWord<(rawFrame00Block3128[0]!).singletonWord
            have hs : rawFrame00Block3127.size=256 := beq_iff_eq.mp rawFrame00Block3127_size_checked
            have hh := of_decide_eq_true rawFrame00Block3128_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block3128[255]!).singletonWord<(rawFrame00Block3129[0]!).singletonWord
            have hs : rawFrame00Block3128.size=256 := beq_iff_eq.mp rawFrame00Block3128_size_checked
            have hh := of_decide_eq_true rawFrame00Block3129_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block3129[255]!).singletonWord<(rawFrame00Block3130[0]!).singletonWord
            have hs : rawFrame00Block3129.size=256 := beq_iff_eq.mp rawFrame00Block3129_size_checked
            have hh := of_decide_eq_true rawFrame00Block3130_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block3130[255]!).singletonWord<(rawFrame00Block3131[0]!).singletonWord
            have hs : rawFrame00Block3130.size=256 := beq_iff_eq.mp rawFrame00Block3130_size_checked
            have hh := of_decide_eq_true rawFrame00Block3131_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block3131[255]!).singletonWord<(rawFrame00Block3132[0]!).singletonWord
            have hs : rawFrame00Block3131.size=256 := beq_iff_eq.mp rawFrame00Block3131_size_checked
            have hh := of_decide_eq_true rawFrame00Block3132_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block3132[255]!).singletonWord<(rawFrame00Block3133[0]!).singletonWord
            have hs : rawFrame00Block3132.size=256 := beq_iff_eq.mp rawFrame00Block3132_size_checked
            have hh := of_decide_eq_true rawFrame00Block3133_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block3133[255]!).singletonWord<(rawFrame00Block3134[0]!).singletonWord
            have hs : rawFrame00Block3133.size=256 := beq_iff_eq.mp rawFrame00Block3133_size_checked
            have hh := of_decide_eq_true rawFrame00Block3134_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block3134[255]!).singletonWord<(rawFrame00Block3135[0]!).singletonWord
            have hs : rawFrame00Block3134.size=256 := beq_iff_eq.mp rawFrame00Block3134_size_checked
            have hh := of_decide_eq_true rawFrame00Block3135_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00097_checked
#print axioms RawPart00097_size
#print axioms RawPart00097_boundary

end TanukiP62.RawSyndromeCover.CertificateData
