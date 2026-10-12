import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00085Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part085Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part084Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00085_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00085Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2720=true
              exact rawFrame00Block2720_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2721=true
              exact rawFrame00Block2721_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2722=true
              exact rawFrame00Block2722_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2723=true
              exact rawFrame00Block2723_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2724=true
              exact rawFrame00Block2724_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2725=true
              exact rawFrame00Block2725_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2726=true
              exact rawFrame00Block2726_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2727=true
              exact rawFrame00Block2727_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2728=true
              exact rawFrame00Block2728_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2729=true
              exact rawFrame00Block2729_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2730=true
              exact rawFrame00Block2730_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2731=true
              exact rawFrame00Block2731_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2732=true
              exact rawFrame00Block2732_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2733=true
              exact rawFrame00Block2733_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2734=true
              exact rawFrame00Block2734_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2735=true
              exact rawFrame00Block2735_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2736=true
              exact rawFrame00Block2736_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2737=true
              exact rawFrame00Block2737_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2738=true
              exact rawFrame00Block2738_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2739=true
              exact rawFrame00Block2739_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2740=true
              exact rawFrame00Block2740_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2741=true
              exact rawFrame00Block2741_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2742=true
              exact rawFrame00Block2742_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2743=true
              exact rawFrame00Block2743_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2744=true
              exact rawFrame00Block2744_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2745=true
              exact rawFrame00Block2745_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2746=true
              exact rawFrame00Block2746_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2747=true
              exact rawFrame00Block2747_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2748=true
              exact rawFrame00Block2748_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2749=true
              exact rawFrame00Block2749_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2750=true
              exact rawFrame00Block2750_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2751=true
              exact rawFrame00Block2751_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00085Lookup b)=true
    rw [show rawPart00085Lookup b=#[] by simp only [rawPart00085Lookup,if_neg hc]]
    rfl

theorem RawPart00085_size (b : Nat) (hb : b<32) : (rawPart00085Lookup b).size=min 256 (1562275-256*(2720+b)) := by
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
              change rawFrame00Block2720.size=min 256 (1562275-256*(2720+0))
              have he : min 256 (1562275-256*(2720+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2720_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block2721.size=min 256 (1562275-256*(2720+1))
              have he : min 256 (1562275-256*(2720+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2721_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block2722.size=min 256 (1562275-256*(2720+2))
              have he : min 256 (1562275-256*(2720+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2722_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block2723.size=min 256 (1562275-256*(2720+3))
              have he : min 256 (1562275-256*(2720+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2723_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block2724.size=min 256 (1562275-256*(2720+4))
              have he : min 256 (1562275-256*(2720+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2724_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block2725.size=min 256 (1562275-256*(2720+5))
              have he : min 256 (1562275-256*(2720+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2725_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block2726.size=min 256 (1562275-256*(2720+6))
              have he : min 256 (1562275-256*(2720+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2726_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block2727.size=min 256 (1562275-256*(2720+7))
              have he : min 256 (1562275-256*(2720+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2727_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block2728.size=min 256 (1562275-256*(2720+8))
              have he : min 256 (1562275-256*(2720+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2728_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block2729.size=min 256 (1562275-256*(2720+9))
              have he : min 256 (1562275-256*(2720+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2729_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block2730.size=min 256 (1562275-256*(2720+10))
              have he : min 256 (1562275-256*(2720+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2730_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block2731.size=min 256 (1562275-256*(2720+11))
              have he : min 256 (1562275-256*(2720+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2731_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block2732.size=min 256 (1562275-256*(2720+12))
              have he : min 256 (1562275-256*(2720+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2732_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block2733.size=min 256 (1562275-256*(2720+13))
              have he : min 256 (1562275-256*(2720+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2733_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block2734.size=min 256 (1562275-256*(2720+14))
              have he : min 256 (1562275-256*(2720+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2734_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block2735.size=min 256 (1562275-256*(2720+15))
              have he : min 256 (1562275-256*(2720+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2735_size_checked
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
              change rawFrame00Block2736.size=min 256 (1562275-256*(2720+16))
              have he : min 256 (1562275-256*(2720+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2736_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block2737.size=min 256 (1562275-256*(2720+17))
              have he : min 256 (1562275-256*(2720+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2737_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block2738.size=min 256 (1562275-256*(2720+18))
              have he : min 256 (1562275-256*(2720+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2738_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block2739.size=min 256 (1562275-256*(2720+19))
              have he : min 256 (1562275-256*(2720+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2739_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block2740.size=min 256 (1562275-256*(2720+20))
              have he : min 256 (1562275-256*(2720+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2740_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block2741.size=min 256 (1562275-256*(2720+21))
              have he : min 256 (1562275-256*(2720+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2741_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block2742.size=min 256 (1562275-256*(2720+22))
              have he : min 256 (1562275-256*(2720+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2742_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block2743.size=min 256 (1562275-256*(2720+23))
              have he : min 256 (1562275-256*(2720+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2743_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block2744.size=min 256 (1562275-256*(2720+24))
              have he : min 256 (1562275-256*(2720+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2744_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block2745.size=min 256 (1562275-256*(2720+25))
              have he : min 256 (1562275-256*(2720+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2745_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block2746.size=min 256 (1562275-256*(2720+26))
              have he : min 256 (1562275-256*(2720+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2746_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block2747.size=min 256 (1562275-256*(2720+27))
              have he : min 256 (1562275-256*(2720+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2747_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block2748.size=min 256 (1562275-256*(2720+28))
              have he : min 256 (1562275-256*(2720+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2748_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block2749.size=min 256 (1562275-256*(2720+29))
              have he : min 256 (1562275-256*(2720+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2749_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block2750.size=min 256 (1562275-256*(2720+30))
              have he : min 256 (1562275-256*(2720+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2750_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block2751.size=min 256 (1562275-256*(2720+31))
              have he : min 256 (1562275-256*(2720+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2751_size_checked
  ·
    have he : 1562275≤256*(2720+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00085Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00085_boundary (b : Nat) (hb : b<32) (hpos : 0<2720+b) (hactive : 256*(2720+b)<1562275) :
    ((if b=0 then rawPart00085Previous else rawPart00085Lookup (b-1))[255]!).singletonWord <
      ((rawPart00085Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block2719[255]!).singletonWord<(rawFrame00Block2720[0]!).singletonWord
            have hs : rawFrame00Block2719.size=256 := beq_iff_eq.mp rawFrame00Block2719_size_checked
            have hh := of_decide_eq_true rawFrame00Block2720_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block2720[255]!).singletonWord<(rawFrame00Block2721[0]!).singletonWord
            have hs : rawFrame00Block2720.size=256 := beq_iff_eq.mp rawFrame00Block2720_size_checked
            have hh := of_decide_eq_true rawFrame00Block2721_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block2721[255]!).singletonWord<(rawFrame00Block2722[0]!).singletonWord
            have hs : rawFrame00Block2721.size=256 := beq_iff_eq.mp rawFrame00Block2721_size_checked
            have hh := of_decide_eq_true rawFrame00Block2722_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block2722[255]!).singletonWord<(rawFrame00Block2723[0]!).singletonWord
            have hs : rawFrame00Block2722.size=256 := beq_iff_eq.mp rawFrame00Block2722_size_checked
            have hh := of_decide_eq_true rawFrame00Block2723_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block2723[255]!).singletonWord<(rawFrame00Block2724[0]!).singletonWord
            have hs : rawFrame00Block2723.size=256 := beq_iff_eq.mp rawFrame00Block2723_size_checked
            have hh := of_decide_eq_true rawFrame00Block2724_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block2724[255]!).singletonWord<(rawFrame00Block2725[0]!).singletonWord
            have hs : rawFrame00Block2724.size=256 := beq_iff_eq.mp rawFrame00Block2724_size_checked
            have hh := of_decide_eq_true rawFrame00Block2725_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block2725[255]!).singletonWord<(rawFrame00Block2726[0]!).singletonWord
            have hs : rawFrame00Block2725.size=256 := beq_iff_eq.mp rawFrame00Block2725_size_checked
            have hh := of_decide_eq_true rawFrame00Block2726_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block2726[255]!).singletonWord<(rawFrame00Block2727[0]!).singletonWord
            have hs : rawFrame00Block2726.size=256 := beq_iff_eq.mp rawFrame00Block2726_size_checked
            have hh := of_decide_eq_true rawFrame00Block2727_boundary_checked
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
            change (rawFrame00Block2727[255]!).singletonWord<(rawFrame00Block2728[0]!).singletonWord
            have hs : rawFrame00Block2727.size=256 := beq_iff_eq.mp rawFrame00Block2727_size_checked
            have hh := of_decide_eq_true rawFrame00Block2728_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block2728[255]!).singletonWord<(rawFrame00Block2729[0]!).singletonWord
            have hs : rawFrame00Block2728.size=256 := beq_iff_eq.mp rawFrame00Block2728_size_checked
            have hh := of_decide_eq_true rawFrame00Block2729_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block2729[255]!).singletonWord<(rawFrame00Block2730[0]!).singletonWord
            have hs : rawFrame00Block2729.size=256 := beq_iff_eq.mp rawFrame00Block2729_size_checked
            have hh := of_decide_eq_true rawFrame00Block2730_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block2730[255]!).singletonWord<(rawFrame00Block2731[0]!).singletonWord
            have hs : rawFrame00Block2730.size=256 := beq_iff_eq.mp rawFrame00Block2730_size_checked
            have hh := of_decide_eq_true rawFrame00Block2731_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block2731[255]!).singletonWord<(rawFrame00Block2732[0]!).singletonWord
            have hs : rawFrame00Block2731.size=256 := beq_iff_eq.mp rawFrame00Block2731_size_checked
            have hh := of_decide_eq_true rawFrame00Block2732_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block2732[255]!).singletonWord<(rawFrame00Block2733[0]!).singletonWord
            have hs : rawFrame00Block2732.size=256 := beq_iff_eq.mp rawFrame00Block2732_size_checked
            have hh := of_decide_eq_true rawFrame00Block2733_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block2733[255]!).singletonWord<(rawFrame00Block2734[0]!).singletonWord
            have hs : rawFrame00Block2733.size=256 := beq_iff_eq.mp rawFrame00Block2733_size_checked
            have hh := of_decide_eq_true rawFrame00Block2734_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block2734[255]!).singletonWord<(rawFrame00Block2735[0]!).singletonWord
            have hs : rawFrame00Block2734.size=256 := beq_iff_eq.mp rawFrame00Block2734_size_checked
            have hh := of_decide_eq_true rawFrame00Block2735_boundary_checked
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
            change (rawFrame00Block2735[255]!).singletonWord<(rawFrame00Block2736[0]!).singletonWord
            have hs : rawFrame00Block2735.size=256 := beq_iff_eq.mp rawFrame00Block2735_size_checked
            have hh := of_decide_eq_true rawFrame00Block2736_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block2736[255]!).singletonWord<(rawFrame00Block2737[0]!).singletonWord
            have hs : rawFrame00Block2736.size=256 := beq_iff_eq.mp rawFrame00Block2736_size_checked
            have hh := of_decide_eq_true rawFrame00Block2737_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block2737[255]!).singletonWord<(rawFrame00Block2738[0]!).singletonWord
            have hs : rawFrame00Block2737.size=256 := beq_iff_eq.mp rawFrame00Block2737_size_checked
            have hh := of_decide_eq_true rawFrame00Block2738_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block2738[255]!).singletonWord<(rawFrame00Block2739[0]!).singletonWord
            have hs : rawFrame00Block2738.size=256 := beq_iff_eq.mp rawFrame00Block2738_size_checked
            have hh := of_decide_eq_true rawFrame00Block2739_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block2739[255]!).singletonWord<(rawFrame00Block2740[0]!).singletonWord
            have hs : rawFrame00Block2739.size=256 := beq_iff_eq.mp rawFrame00Block2739_size_checked
            have hh := of_decide_eq_true rawFrame00Block2740_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block2740[255]!).singletonWord<(rawFrame00Block2741[0]!).singletonWord
            have hs : rawFrame00Block2740.size=256 := beq_iff_eq.mp rawFrame00Block2740_size_checked
            have hh := of_decide_eq_true rawFrame00Block2741_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block2741[255]!).singletonWord<(rawFrame00Block2742[0]!).singletonWord
            have hs : rawFrame00Block2741.size=256 := beq_iff_eq.mp rawFrame00Block2741_size_checked
            have hh := of_decide_eq_true rawFrame00Block2742_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block2742[255]!).singletonWord<(rawFrame00Block2743[0]!).singletonWord
            have hs : rawFrame00Block2742.size=256 := beq_iff_eq.mp rawFrame00Block2742_size_checked
            have hh := of_decide_eq_true rawFrame00Block2743_boundary_checked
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
            change (rawFrame00Block2743[255]!).singletonWord<(rawFrame00Block2744[0]!).singletonWord
            have hs : rawFrame00Block2743.size=256 := beq_iff_eq.mp rawFrame00Block2743_size_checked
            have hh := of_decide_eq_true rawFrame00Block2744_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block2744[255]!).singletonWord<(rawFrame00Block2745[0]!).singletonWord
            have hs : rawFrame00Block2744.size=256 := beq_iff_eq.mp rawFrame00Block2744_size_checked
            have hh := of_decide_eq_true rawFrame00Block2745_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block2745[255]!).singletonWord<(rawFrame00Block2746[0]!).singletonWord
            have hs : rawFrame00Block2745.size=256 := beq_iff_eq.mp rawFrame00Block2745_size_checked
            have hh := of_decide_eq_true rawFrame00Block2746_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block2746[255]!).singletonWord<(rawFrame00Block2747[0]!).singletonWord
            have hs : rawFrame00Block2746.size=256 := beq_iff_eq.mp rawFrame00Block2746_size_checked
            have hh := of_decide_eq_true rawFrame00Block2747_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block2747[255]!).singletonWord<(rawFrame00Block2748[0]!).singletonWord
            have hs : rawFrame00Block2747.size=256 := beq_iff_eq.mp rawFrame00Block2747_size_checked
            have hh := of_decide_eq_true rawFrame00Block2748_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block2748[255]!).singletonWord<(rawFrame00Block2749[0]!).singletonWord
            have hs : rawFrame00Block2748.size=256 := beq_iff_eq.mp rawFrame00Block2748_size_checked
            have hh := of_decide_eq_true rawFrame00Block2749_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block2749[255]!).singletonWord<(rawFrame00Block2750[0]!).singletonWord
            have hs : rawFrame00Block2749.size=256 := beq_iff_eq.mp rawFrame00Block2749_size_checked
            have hh := of_decide_eq_true rawFrame00Block2750_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block2750[255]!).singletonWord<(rawFrame00Block2751[0]!).singletonWord
            have hs : rawFrame00Block2750.size=256 := beq_iff_eq.mp rawFrame00Block2750_size_checked
            have hh := of_decide_eq_true rawFrame00Block2751_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00085_checked
#print axioms RawPart00085_size
#print axioms RawPart00085_boundary

end TanukiP62.RawSyndromeCover.CertificateData
