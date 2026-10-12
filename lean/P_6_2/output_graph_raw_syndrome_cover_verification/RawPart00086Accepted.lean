import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00086Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part086Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part085Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00086_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00086Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2752=true
              exact rawFrame00Block2752_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2753=true
              exact rawFrame00Block2753_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2754=true
              exact rawFrame00Block2754_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2755=true
              exact rawFrame00Block2755_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2756=true
              exact rawFrame00Block2756_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2757=true
              exact rawFrame00Block2757_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2758=true
              exact rawFrame00Block2758_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2759=true
              exact rawFrame00Block2759_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2760=true
              exact rawFrame00Block2760_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2761=true
              exact rawFrame00Block2761_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2762=true
              exact rawFrame00Block2762_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2763=true
              exact rawFrame00Block2763_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2764=true
              exact rawFrame00Block2764_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2765=true
              exact rawFrame00Block2765_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2766=true
              exact rawFrame00Block2766_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2767=true
              exact rawFrame00Block2767_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2768=true
              exact rawFrame00Block2768_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2769=true
              exact rawFrame00Block2769_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2770=true
              exact rawFrame00Block2770_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2771=true
              exact rawFrame00Block2771_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2772=true
              exact rawFrame00Block2772_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2773=true
              exact rawFrame00Block2773_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2774=true
              exact rawFrame00Block2774_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2775=true
              exact rawFrame00Block2775_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2776=true
              exact rawFrame00Block2776_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2777=true
              exact rawFrame00Block2777_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2778=true
              exact rawFrame00Block2778_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2779=true
              exact rawFrame00Block2779_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2780=true
              exact rawFrame00Block2780_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2781=true
              exact rawFrame00Block2781_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2782=true
              exact rawFrame00Block2782_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2783=true
              exact rawFrame00Block2783_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00086Lookup b)=true
    rw [show rawPart00086Lookup b=#[] by simp only [rawPart00086Lookup,if_neg hc]]
    rfl

theorem RawPart00086_size (b : Nat) (hb : b<32) : (rawPart00086Lookup b).size=min 256 (1562275-256*(2752+b)) := by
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
              change rawFrame00Block2752.size=min 256 (1562275-256*(2752+0))
              have he : min 256 (1562275-256*(2752+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2752_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block2753.size=min 256 (1562275-256*(2752+1))
              have he : min 256 (1562275-256*(2752+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2753_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block2754.size=min 256 (1562275-256*(2752+2))
              have he : min 256 (1562275-256*(2752+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2754_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block2755.size=min 256 (1562275-256*(2752+3))
              have he : min 256 (1562275-256*(2752+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2755_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block2756.size=min 256 (1562275-256*(2752+4))
              have he : min 256 (1562275-256*(2752+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2756_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block2757.size=min 256 (1562275-256*(2752+5))
              have he : min 256 (1562275-256*(2752+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2757_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block2758.size=min 256 (1562275-256*(2752+6))
              have he : min 256 (1562275-256*(2752+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2758_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block2759.size=min 256 (1562275-256*(2752+7))
              have he : min 256 (1562275-256*(2752+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2759_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block2760.size=min 256 (1562275-256*(2752+8))
              have he : min 256 (1562275-256*(2752+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2760_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block2761.size=min 256 (1562275-256*(2752+9))
              have he : min 256 (1562275-256*(2752+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2761_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block2762.size=min 256 (1562275-256*(2752+10))
              have he : min 256 (1562275-256*(2752+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2762_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block2763.size=min 256 (1562275-256*(2752+11))
              have he : min 256 (1562275-256*(2752+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2763_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block2764.size=min 256 (1562275-256*(2752+12))
              have he : min 256 (1562275-256*(2752+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2764_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block2765.size=min 256 (1562275-256*(2752+13))
              have he : min 256 (1562275-256*(2752+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2765_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block2766.size=min 256 (1562275-256*(2752+14))
              have he : min 256 (1562275-256*(2752+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2766_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block2767.size=min 256 (1562275-256*(2752+15))
              have he : min 256 (1562275-256*(2752+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2767_size_checked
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
              change rawFrame00Block2768.size=min 256 (1562275-256*(2752+16))
              have he : min 256 (1562275-256*(2752+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2768_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block2769.size=min 256 (1562275-256*(2752+17))
              have he : min 256 (1562275-256*(2752+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2769_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block2770.size=min 256 (1562275-256*(2752+18))
              have he : min 256 (1562275-256*(2752+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2770_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block2771.size=min 256 (1562275-256*(2752+19))
              have he : min 256 (1562275-256*(2752+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2771_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block2772.size=min 256 (1562275-256*(2752+20))
              have he : min 256 (1562275-256*(2752+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2772_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block2773.size=min 256 (1562275-256*(2752+21))
              have he : min 256 (1562275-256*(2752+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2773_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block2774.size=min 256 (1562275-256*(2752+22))
              have he : min 256 (1562275-256*(2752+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2774_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block2775.size=min 256 (1562275-256*(2752+23))
              have he : min 256 (1562275-256*(2752+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2775_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block2776.size=min 256 (1562275-256*(2752+24))
              have he : min 256 (1562275-256*(2752+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2776_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block2777.size=min 256 (1562275-256*(2752+25))
              have he : min 256 (1562275-256*(2752+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2777_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block2778.size=min 256 (1562275-256*(2752+26))
              have he : min 256 (1562275-256*(2752+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2778_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block2779.size=min 256 (1562275-256*(2752+27))
              have he : min 256 (1562275-256*(2752+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2779_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block2780.size=min 256 (1562275-256*(2752+28))
              have he : min 256 (1562275-256*(2752+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2780_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block2781.size=min 256 (1562275-256*(2752+29))
              have he : min 256 (1562275-256*(2752+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2781_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block2782.size=min 256 (1562275-256*(2752+30))
              have he : min 256 (1562275-256*(2752+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2782_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block2783.size=min 256 (1562275-256*(2752+31))
              have he : min 256 (1562275-256*(2752+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2783_size_checked
  ·
    have he : 1562275≤256*(2752+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00086Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00086_boundary (b : Nat) (hb : b<32) (hpos : 0<2752+b) (hactive : 256*(2752+b)<1562275) :
    ((if b=0 then rawPart00086Previous else rawPart00086Lookup (b-1))[255]!).singletonWord <
      ((rawPart00086Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block2751[255]!).singletonWord<(rawFrame00Block2752[0]!).singletonWord
            have hs : rawFrame00Block2751.size=256 := beq_iff_eq.mp rawFrame00Block2751_size_checked
            have hh := of_decide_eq_true rawFrame00Block2752_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block2752[255]!).singletonWord<(rawFrame00Block2753[0]!).singletonWord
            have hs : rawFrame00Block2752.size=256 := beq_iff_eq.mp rawFrame00Block2752_size_checked
            have hh := of_decide_eq_true rawFrame00Block2753_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block2753[255]!).singletonWord<(rawFrame00Block2754[0]!).singletonWord
            have hs : rawFrame00Block2753.size=256 := beq_iff_eq.mp rawFrame00Block2753_size_checked
            have hh := of_decide_eq_true rawFrame00Block2754_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block2754[255]!).singletonWord<(rawFrame00Block2755[0]!).singletonWord
            have hs : rawFrame00Block2754.size=256 := beq_iff_eq.mp rawFrame00Block2754_size_checked
            have hh := of_decide_eq_true rawFrame00Block2755_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block2755[255]!).singletonWord<(rawFrame00Block2756[0]!).singletonWord
            have hs : rawFrame00Block2755.size=256 := beq_iff_eq.mp rawFrame00Block2755_size_checked
            have hh := of_decide_eq_true rawFrame00Block2756_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block2756[255]!).singletonWord<(rawFrame00Block2757[0]!).singletonWord
            have hs : rawFrame00Block2756.size=256 := beq_iff_eq.mp rawFrame00Block2756_size_checked
            have hh := of_decide_eq_true rawFrame00Block2757_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block2757[255]!).singletonWord<(rawFrame00Block2758[0]!).singletonWord
            have hs : rawFrame00Block2757.size=256 := beq_iff_eq.mp rawFrame00Block2757_size_checked
            have hh := of_decide_eq_true rawFrame00Block2758_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block2758[255]!).singletonWord<(rawFrame00Block2759[0]!).singletonWord
            have hs : rawFrame00Block2758.size=256 := beq_iff_eq.mp rawFrame00Block2758_size_checked
            have hh := of_decide_eq_true rawFrame00Block2759_boundary_checked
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
            change (rawFrame00Block2759[255]!).singletonWord<(rawFrame00Block2760[0]!).singletonWord
            have hs : rawFrame00Block2759.size=256 := beq_iff_eq.mp rawFrame00Block2759_size_checked
            have hh := of_decide_eq_true rawFrame00Block2760_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block2760[255]!).singletonWord<(rawFrame00Block2761[0]!).singletonWord
            have hs : rawFrame00Block2760.size=256 := beq_iff_eq.mp rawFrame00Block2760_size_checked
            have hh := of_decide_eq_true rawFrame00Block2761_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block2761[255]!).singletonWord<(rawFrame00Block2762[0]!).singletonWord
            have hs : rawFrame00Block2761.size=256 := beq_iff_eq.mp rawFrame00Block2761_size_checked
            have hh := of_decide_eq_true rawFrame00Block2762_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block2762[255]!).singletonWord<(rawFrame00Block2763[0]!).singletonWord
            have hs : rawFrame00Block2762.size=256 := beq_iff_eq.mp rawFrame00Block2762_size_checked
            have hh := of_decide_eq_true rawFrame00Block2763_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block2763[255]!).singletonWord<(rawFrame00Block2764[0]!).singletonWord
            have hs : rawFrame00Block2763.size=256 := beq_iff_eq.mp rawFrame00Block2763_size_checked
            have hh := of_decide_eq_true rawFrame00Block2764_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block2764[255]!).singletonWord<(rawFrame00Block2765[0]!).singletonWord
            have hs : rawFrame00Block2764.size=256 := beq_iff_eq.mp rawFrame00Block2764_size_checked
            have hh := of_decide_eq_true rawFrame00Block2765_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block2765[255]!).singletonWord<(rawFrame00Block2766[0]!).singletonWord
            have hs : rawFrame00Block2765.size=256 := beq_iff_eq.mp rawFrame00Block2765_size_checked
            have hh := of_decide_eq_true rawFrame00Block2766_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block2766[255]!).singletonWord<(rawFrame00Block2767[0]!).singletonWord
            have hs : rawFrame00Block2766.size=256 := beq_iff_eq.mp rawFrame00Block2766_size_checked
            have hh := of_decide_eq_true rawFrame00Block2767_boundary_checked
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
            change (rawFrame00Block2767[255]!).singletonWord<(rawFrame00Block2768[0]!).singletonWord
            have hs : rawFrame00Block2767.size=256 := beq_iff_eq.mp rawFrame00Block2767_size_checked
            have hh := of_decide_eq_true rawFrame00Block2768_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block2768[255]!).singletonWord<(rawFrame00Block2769[0]!).singletonWord
            have hs : rawFrame00Block2768.size=256 := beq_iff_eq.mp rawFrame00Block2768_size_checked
            have hh := of_decide_eq_true rawFrame00Block2769_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block2769[255]!).singletonWord<(rawFrame00Block2770[0]!).singletonWord
            have hs : rawFrame00Block2769.size=256 := beq_iff_eq.mp rawFrame00Block2769_size_checked
            have hh := of_decide_eq_true rawFrame00Block2770_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block2770[255]!).singletonWord<(rawFrame00Block2771[0]!).singletonWord
            have hs : rawFrame00Block2770.size=256 := beq_iff_eq.mp rawFrame00Block2770_size_checked
            have hh := of_decide_eq_true rawFrame00Block2771_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block2771[255]!).singletonWord<(rawFrame00Block2772[0]!).singletonWord
            have hs : rawFrame00Block2771.size=256 := beq_iff_eq.mp rawFrame00Block2771_size_checked
            have hh := of_decide_eq_true rawFrame00Block2772_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block2772[255]!).singletonWord<(rawFrame00Block2773[0]!).singletonWord
            have hs : rawFrame00Block2772.size=256 := beq_iff_eq.mp rawFrame00Block2772_size_checked
            have hh := of_decide_eq_true rawFrame00Block2773_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block2773[255]!).singletonWord<(rawFrame00Block2774[0]!).singletonWord
            have hs : rawFrame00Block2773.size=256 := beq_iff_eq.mp rawFrame00Block2773_size_checked
            have hh := of_decide_eq_true rawFrame00Block2774_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block2774[255]!).singletonWord<(rawFrame00Block2775[0]!).singletonWord
            have hs : rawFrame00Block2774.size=256 := beq_iff_eq.mp rawFrame00Block2774_size_checked
            have hh := of_decide_eq_true rawFrame00Block2775_boundary_checked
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
            change (rawFrame00Block2775[255]!).singletonWord<(rawFrame00Block2776[0]!).singletonWord
            have hs : rawFrame00Block2775.size=256 := beq_iff_eq.mp rawFrame00Block2775_size_checked
            have hh := of_decide_eq_true rawFrame00Block2776_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block2776[255]!).singletonWord<(rawFrame00Block2777[0]!).singletonWord
            have hs : rawFrame00Block2776.size=256 := beq_iff_eq.mp rawFrame00Block2776_size_checked
            have hh := of_decide_eq_true rawFrame00Block2777_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block2777[255]!).singletonWord<(rawFrame00Block2778[0]!).singletonWord
            have hs : rawFrame00Block2777.size=256 := beq_iff_eq.mp rawFrame00Block2777_size_checked
            have hh := of_decide_eq_true rawFrame00Block2778_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block2778[255]!).singletonWord<(rawFrame00Block2779[0]!).singletonWord
            have hs : rawFrame00Block2778.size=256 := beq_iff_eq.mp rawFrame00Block2778_size_checked
            have hh := of_decide_eq_true rawFrame00Block2779_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block2779[255]!).singletonWord<(rawFrame00Block2780[0]!).singletonWord
            have hs : rawFrame00Block2779.size=256 := beq_iff_eq.mp rawFrame00Block2779_size_checked
            have hh := of_decide_eq_true rawFrame00Block2780_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block2780[255]!).singletonWord<(rawFrame00Block2781[0]!).singletonWord
            have hs : rawFrame00Block2780.size=256 := beq_iff_eq.mp rawFrame00Block2780_size_checked
            have hh := of_decide_eq_true rawFrame00Block2781_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block2781[255]!).singletonWord<(rawFrame00Block2782[0]!).singletonWord
            have hs : rawFrame00Block2781.size=256 := beq_iff_eq.mp rawFrame00Block2781_size_checked
            have hh := of_decide_eq_true rawFrame00Block2782_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block2782[255]!).singletonWord<(rawFrame00Block2783[0]!).singletonWord
            have hs : rawFrame00Block2782.size=256 := beq_iff_eq.mp rawFrame00Block2782_size_checked
            have hh := of_decide_eq_true rawFrame00Block2783_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00086_checked
#print axioms RawPart00086_size
#print axioms RawPart00086_boundary

end TanukiP62.RawSyndromeCover.CertificateData
