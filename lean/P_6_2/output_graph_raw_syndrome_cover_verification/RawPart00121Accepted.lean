import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00121Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part121Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part120Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00121_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00121Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3872=true
              exact rawFrame00Block3872_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3873=true
              exact rawFrame00Block3873_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3874=true
              exact rawFrame00Block3874_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3875=true
              exact rawFrame00Block3875_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3876=true
              exact rawFrame00Block3876_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3877=true
              exact rawFrame00Block3877_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3878=true
              exact rawFrame00Block3878_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3879=true
              exact rawFrame00Block3879_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3880=true
              exact rawFrame00Block3880_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3881=true
              exact rawFrame00Block3881_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3882=true
              exact rawFrame00Block3882_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3883=true
              exact rawFrame00Block3883_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3884=true
              exact rawFrame00Block3884_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3885=true
              exact rawFrame00Block3885_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3886=true
              exact rawFrame00Block3886_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3887=true
              exact rawFrame00Block3887_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3888=true
              exact rawFrame00Block3888_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3889=true
              exact rawFrame00Block3889_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3890=true
              exact rawFrame00Block3890_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3891=true
              exact rawFrame00Block3891_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3892=true
              exact rawFrame00Block3892_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3893=true
              exact rawFrame00Block3893_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3894=true
              exact rawFrame00Block3894_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3895=true
              exact rawFrame00Block3895_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3896=true
              exact rawFrame00Block3896_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3897=true
              exact rawFrame00Block3897_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3898=true
              exact rawFrame00Block3898_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3899=true
              exact rawFrame00Block3899_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3900=true
              exact rawFrame00Block3900_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3901=true
              exact rawFrame00Block3901_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3902=true
              exact rawFrame00Block3902_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3903=true
              exact rawFrame00Block3903_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00121Lookup b)=true
    rw [show rawPart00121Lookup b=#[] by simp only [rawPart00121Lookup,if_neg hc]]
    rfl

theorem RawPart00121_size (b : Nat) (hb : b<32) : (rawPart00121Lookup b).size=min 256 (1562275-256*(3872+b)) := by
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
              change rawFrame00Block3872.size=min 256 (1562275-256*(3872+0))
              have he : min 256 (1562275-256*(3872+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3872_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block3873.size=min 256 (1562275-256*(3872+1))
              have he : min 256 (1562275-256*(3872+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3873_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block3874.size=min 256 (1562275-256*(3872+2))
              have he : min 256 (1562275-256*(3872+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3874_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block3875.size=min 256 (1562275-256*(3872+3))
              have he : min 256 (1562275-256*(3872+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3875_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block3876.size=min 256 (1562275-256*(3872+4))
              have he : min 256 (1562275-256*(3872+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3876_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block3877.size=min 256 (1562275-256*(3872+5))
              have he : min 256 (1562275-256*(3872+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3877_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block3878.size=min 256 (1562275-256*(3872+6))
              have he : min 256 (1562275-256*(3872+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3878_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block3879.size=min 256 (1562275-256*(3872+7))
              have he : min 256 (1562275-256*(3872+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3879_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block3880.size=min 256 (1562275-256*(3872+8))
              have he : min 256 (1562275-256*(3872+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3880_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block3881.size=min 256 (1562275-256*(3872+9))
              have he : min 256 (1562275-256*(3872+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3881_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block3882.size=min 256 (1562275-256*(3872+10))
              have he : min 256 (1562275-256*(3872+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3882_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block3883.size=min 256 (1562275-256*(3872+11))
              have he : min 256 (1562275-256*(3872+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3883_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block3884.size=min 256 (1562275-256*(3872+12))
              have he : min 256 (1562275-256*(3872+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3884_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block3885.size=min 256 (1562275-256*(3872+13))
              have he : min 256 (1562275-256*(3872+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3885_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block3886.size=min 256 (1562275-256*(3872+14))
              have he : min 256 (1562275-256*(3872+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3886_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block3887.size=min 256 (1562275-256*(3872+15))
              have he : min 256 (1562275-256*(3872+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3887_size_checked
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
              change rawFrame00Block3888.size=min 256 (1562275-256*(3872+16))
              have he : min 256 (1562275-256*(3872+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3888_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block3889.size=min 256 (1562275-256*(3872+17))
              have he : min 256 (1562275-256*(3872+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3889_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block3890.size=min 256 (1562275-256*(3872+18))
              have he : min 256 (1562275-256*(3872+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3890_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block3891.size=min 256 (1562275-256*(3872+19))
              have he : min 256 (1562275-256*(3872+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3891_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block3892.size=min 256 (1562275-256*(3872+20))
              have he : min 256 (1562275-256*(3872+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3892_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block3893.size=min 256 (1562275-256*(3872+21))
              have he : min 256 (1562275-256*(3872+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3893_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block3894.size=min 256 (1562275-256*(3872+22))
              have he : min 256 (1562275-256*(3872+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3894_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block3895.size=min 256 (1562275-256*(3872+23))
              have he : min 256 (1562275-256*(3872+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3895_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block3896.size=min 256 (1562275-256*(3872+24))
              have he : min 256 (1562275-256*(3872+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3896_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block3897.size=min 256 (1562275-256*(3872+25))
              have he : min 256 (1562275-256*(3872+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3897_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block3898.size=min 256 (1562275-256*(3872+26))
              have he : min 256 (1562275-256*(3872+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3898_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block3899.size=min 256 (1562275-256*(3872+27))
              have he : min 256 (1562275-256*(3872+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3899_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block3900.size=min 256 (1562275-256*(3872+28))
              have he : min 256 (1562275-256*(3872+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3900_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block3901.size=min 256 (1562275-256*(3872+29))
              have he : min 256 (1562275-256*(3872+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3901_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block3902.size=min 256 (1562275-256*(3872+30))
              have he : min 256 (1562275-256*(3872+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3902_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block3903.size=min 256 (1562275-256*(3872+31))
              have he : min 256 (1562275-256*(3872+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3903_size_checked
  ·
    have he : 1562275≤256*(3872+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00121Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00121_boundary (b : Nat) (hb : b<32) (hpos : 0<3872+b) (hactive : 256*(3872+b)<1562275) :
    ((if b=0 then rawPart00121Previous else rawPart00121Lookup (b-1))[255]!).singletonWord <
      ((rawPart00121Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block3871[255]!).singletonWord<(rawFrame00Block3872[0]!).singletonWord
            have hs : rawFrame00Block3871.size=256 := beq_iff_eq.mp rawFrame00Block3871_size_checked
            have hh := of_decide_eq_true rawFrame00Block3872_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block3872[255]!).singletonWord<(rawFrame00Block3873[0]!).singletonWord
            have hs : rawFrame00Block3872.size=256 := beq_iff_eq.mp rawFrame00Block3872_size_checked
            have hh := of_decide_eq_true rawFrame00Block3873_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block3873[255]!).singletonWord<(rawFrame00Block3874[0]!).singletonWord
            have hs : rawFrame00Block3873.size=256 := beq_iff_eq.mp rawFrame00Block3873_size_checked
            have hh := of_decide_eq_true rawFrame00Block3874_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block3874[255]!).singletonWord<(rawFrame00Block3875[0]!).singletonWord
            have hs : rawFrame00Block3874.size=256 := beq_iff_eq.mp rawFrame00Block3874_size_checked
            have hh := of_decide_eq_true rawFrame00Block3875_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block3875[255]!).singletonWord<(rawFrame00Block3876[0]!).singletonWord
            have hs : rawFrame00Block3875.size=256 := beq_iff_eq.mp rawFrame00Block3875_size_checked
            have hh := of_decide_eq_true rawFrame00Block3876_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block3876[255]!).singletonWord<(rawFrame00Block3877[0]!).singletonWord
            have hs : rawFrame00Block3876.size=256 := beq_iff_eq.mp rawFrame00Block3876_size_checked
            have hh := of_decide_eq_true rawFrame00Block3877_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block3877[255]!).singletonWord<(rawFrame00Block3878[0]!).singletonWord
            have hs : rawFrame00Block3877.size=256 := beq_iff_eq.mp rawFrame00Block3877_size_checked
            have hh := of_decide_eq_true rawFrame00Block3878_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block3878[255]!).singletonWord<(rawFrame00Block3879[0]!).singletonWord
            have hs : rawFrame00Block3878.size=256 := beq_iff_eq.mp rawFrame00Block3878_size_checked
            have hh := of_decide_eq_true rawFrame00Block3879_boundary_checked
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
            change (rawFrame00Block3879[255]!).singletonWord<(rawFrame00Block3880[0]!).singletonWord
            have hs : rawFrame00Block3879.size=256 := beq_iff_eq.mp rawFrame00Block3879_size_checked
            have hh := of_decide_eq_true rawFrame00Block3880_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block3880[255]!).singletonWord<(rawFrame00Block3881[0]!).singletonWord
            have hs : rawFrame00Block3880.size=256 := beq_iff_eq.mp rawFrame00Block3880_size_checked
            have hh := of_decide_eq_true rawFrame00Block3881_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block3881[255]!).singletonWord<(rawFrame00Block3882[0]!).singletonWord
            have hs : rawFrame00Block3881.size=256 := beq_iff_eq.mp rawFrame00Block3881_size_checked
            have hh := of_decide_eq_true rawFrame00Block3882_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block3882[255]!).singletonWord<(rawFrame00Block3883[0]!).singletonWord
            have hs : rawFrame00Block3882.size=256 := beq_iff_eq.mp rawFrame00Block3882_size_checked
            have hh := of_decide_eq_true rawFrame00Block3883_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block3883[255]!).singletonWord<(rawFrame00Block3884[0]!).singletonWord
            have hs : rawFrame00Block3883.size=256 := beq_iff_eq.mp rawFrame00Block3883_size_checked
            have hh := of_decide_eq_true rawFrame00Block3884_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block3884[255]!).singletonWord<(rawFrame00Block3885[0]!).singletonWord
            have hs : rawFrame00Block3884.size=256 := beq_iff_eq.mp rawFrame00Block3884_size_checked
            have hh := of_decide_eq_true rawFrame00Block3885_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block3885[255]!).singletonWord<(rawFrame00Block3886[0]!).singletonWord
            have hs : rawFrame00Block3885.size=256 := beq_iff_eq.mp rawFrame00Block3885_size_checked
            have hh := of_decide_eq_true rawFrame00Block3886_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block3886[255]!).singletonWord<(rawFrame00Block3887[0]!).singletonWord
            have hs : rawFrame00Block3886.size=256 := beq_iff_eq.mp rawFrame00Block3886_size_checked
            have hh := of_decide_eq_true rawFrame00Block3887_boundary_checked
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
            change (rawFrame00Block3887[255]!).singletonWord<(rawFrame00Block3888[0]!).singletonWord
            have hs : rawFrame00Block3887.size=256 := beq_iff_eq.mp rawFrame00Block3887_size_checked
            have hh := of_decide_eq_true rawFrame00Block3888_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block3888[255]!).singletonWord<(rawFrame00Block3889[0]!).singletonWord
            have hs : rawFrame00Block3888.size=256 := beq_iff_eq.mp rawFrame00Block3888_size_checked
            have hh := of_decide_eq_true rawFrame00Block3889_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block3889[255]!).singletonWord<(rawFrame00Block3890[0]!).singletonWord
            have hs : rawFrame00Block3889.size=256 := beq_iff_eq.mp rawFrame00Block3889_size_checked
            have hh := of_decide_eq_true rawFrame00Block3890_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block3890[255]!).singletonWord<(rawFrame00Block3891[0]!).singletonWord
            have hs : rawFrame00Block3890.size=256 := beq_iff_eq.mp rawFrame00Block3890_size_checked
            have hh := of_decide_eq_true rawFrame00Block3891_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block3891[255]!).singletonWord<(rawFrame00Block3892[0]!).singletonWord
            have hs : rawFrame00Block3891.size=256 := beq_iff_eq.mp rawFrame00Block3891_size_checked
            have hh := of_decide_eq_true rawFrame00Block3892_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block3892[255]!).singletonWord<(rawFrame00Block3893[0]!).singletonWord
            have hs : rawFrame00Block3892.size=256 := beq_iff_eq.mp rawFrame00Block3892_size_checked
            have hh := of_decide_eq_true rawFrame00Block3893_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block3893[255]!).singletonWord<(rawFrame00Block3894[0]!).singletonWord
            have hs : rawFrame00Block3893.size=256 := beq_iff_eq.mp rawFrame00Block3893_size_checked
            have hh := of_decide_eq_true rawFrame00Block3894_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block3894[255]!).singletonWord<(rawFrame00Block3895[0]!).singletonWord
            have hs : rawFrame00Block3894.size=256 := beq_iff_eq.mp rawFrame00Block3894_size_checked
            have hh := of_decide_eq_true rawFrame00Block3895_boundary_checked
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
            change (rawFrame00Block3895[255]!).singletonWord<(rawFrame00Block3896[0]!).singletonWord
            have hs : rawFrame00Block3895.size=256 := beq_iff_eq.mp rawFrame00Block3895_size_checked
            have hh := of_decide_eq_true rawFrame00Block3896_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block3896[255]!).singletonWord<(rawFrame00Block3897[0]!).singletonWord
            have hs : rawFrame00Block3896.size=256 := beq_iff_eq.mp rawFrame00Block3896_size_checked
            have hh := of_decide_eq_true rawFrame00Block3897_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block3897[255]!).singletonWord<(rawFrame00Block3898[0]!).singletonWord
            have hs : rawFrame00Block3897.size=256 := beq_iff_eq.mp rawFrame00Block3897_size_checked
            have hh := of_decide_eq_true rawFrame00Block3898_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block3898[255]!).singletonWord<(rawFrame00Block3899[0]!).singletonWord
            have hs : rawFrame00Block3898.size=256 := beq_iff_eq.mp rawFrame00Block3898_size_checked
            have hh := of_decide_eq_true rawFrame00Block3899_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block3899[255]!).singletonWord<(rawFrame00Block3900[0]!).singletonWord
            have hs : rawFrame00Block3899.size=256 := beq_iff_eq.mp rawFrame00Block3899_size_checked
            have hh := of_decide_eq_true rawFrame00Block3900_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block3900[255]!).singletonWord<(rawFrame00Block3901[0]!).singletonWord
            have hs : rawFrame00Block3900.size=256 := beq_iff_eq.mp rawFrame00Block3900_size_checked
            have hh := of_decide_eq_true rawFrame00Block3901_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block3901[255]!).singletonWord<(rawFrame00Block3902[0]!).singletonWord
            have hs : rawFrame00Block3901.size=256 := beq_iff_eq.mp rawFrame00Block3901_size_checked
            have hh := of_decide_eq_true rawFrame00Block3902_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block3902[255]!).singletonWord<(rawFrame00Block3903[0]!).singletonWord
            have hs : rawFrame00Block3902.size=256 := beq_iff_eq.mp rawFrame00Block3902_size_checked
            have hh := of_decide_eq_true rawFrame00Block3903_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00121_checked
#print axioms RawPart00121_size
#print axioms RawPart00121_boundary

end TanukiP62.RawSyndromeCover.CertificateData
